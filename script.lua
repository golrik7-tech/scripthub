loadstring([==[

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local StatsService = game:GetService("Stats")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
if not player then
    local _plDeadline = os.clock() + 10
    while not player and os.clock() < _plDeadline do
        task.wait(0.1)
        player = Players.LocalPlayer
    end
end

-- Безопасное ожидание объекта: не блокирует бесконечно, возвращает nil при
-- таймауте. Защищает скрипт от "висячего" WaitForChild при старте.
local function waitForSafe(inst, name, timeout)
    if not inst then return nil end
    local deadline = timeout and (os.clock() + timeout) or nil
    local child = inst:FindFirstChild(name)
    while not child do
        if deadline and os.clock() >= deadline then return nil end
        task.wait(0.05)
        child = inst:FindFirstChild(name)
    end
    return child
end
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ControlRemote = ReplicatedStorage:FindFirstChild("AP_ControlRemote")
local RemoteControl = { active = false, target = nil }

----------------------------------------------------------------------
-- НАСТРОЙКИ
----------------------------------------------------------------------
local CONFIG = {
    RequireAdmin = false, -- БЕТА: панель доступна каждому игроку; перед релизом включи проверку прав.
    AdminIds = {}, -- например: {123456789, 987654321}
    GroupId = 0, -- 0 = проверка группы выключена
    MinGroupRank = 200, -- минимальный ранг в группе
    AllowInStudio = true,
    Version = "v4.0 Beta",
    Keys = {
        Menu = Enum.KeyCode.RightShift,
        Fly = Enum.KeyCode.F,
        Noclip = Enum.KeyCode.N,
        Freecam = Enum.KeyCode.P,
    },
}

-- ВХОД ПО КЛЮЧУ ЧЕРЕЗ API.
-- ВАЖНО: API_BASE по умолчанию указывает на ваш локальный сервер.
-- 127.0.0.1 виден только с вашего компьютера — покупатели его НЕ достучятся.
-- Перед выдачей скрипта покупателям ЗАМЕНИТЕ API_BASE на публичный адрес
-- (например, https://xxx.tryngrok.com, который получается через ngrok).
local API_BASE = "https://taps-plastic-exes.ngrok-free.dev"

-- Минимальный JSON-декодер (ответ /api/keys — JSON-массив объектов).
-- Roblox-Lua не имеет встроенного JSON, поэтому разбираем вручную.
local JSON = {}

local function jsonError(msg)
    error("JSON: " .. tostring(msg))
end

local jsonParser = {
    text = "",
    pos = 1,
}

local function jsonSkipWs()
    local t, p = jsonParser.text, jsonParser.pos
    while p <= #t do
        local c = t:sub(p, p)
        if c == " " or c == "\t" or c == "\r" or c == "\n" then
            p += 1
        else
            break
        end
    end
    jsonParser.pos = p
end

local function jsonParseString()
    local t, p = jsonParser.text, jsonParser.pos
    if t:sub(p, p) ~= '"' then
        jsonError("ожидалась кавычка")
    end
    p += 1
    local out = {}
    while p <= #t do
        local c = t:sub(p, p)
        p += 1
        if c == '"' then
            break
        elseif c == "\\" then
            local e = t:sub(p, p)
            p += 1
            if e == "n" then
                table.insert(out, "\n")
            elseif e == "t" then
                table.insert(out, "\t")
            elseif e == "r" then
                table.insert(out, "\r")
            elseif e == "b" then
                table.insert(out, "\b")
            elseif e == "f" then
                table.insert(out, "\f")
            elseif e == "/" then
                table.insert(out, "/")
            elseif e == '"' then
                table.insert(out, '"')
            elseif e == "\\" then
                table.insert(out, "\\")
            else
                table.insert(out, e)
            end
        else
            table.insert(out, c)
        end
    end
    jsonParser.pos = p
    return table.concat(out)
end

local function jsonParseNumber()
    local t, p = jsonParser.text, jsonParser.pos
    local start = p
    while p <= #t do
        local c = t:sub(p, p)
        if (c >= "0" and c <= "9") or c == "-" or c == "." or c == "e" or c == "E" or c == "+" then
            p += 1
        else
            break
        end
    end
    jsonParser.pos = p
    local num = tonumber(t:sub(start, p - 1))
    if not num then
        jsonError("ошибка числа")
    end
    return num
end

local function jsonParseValue()
    jsonSkipWs()
    local t, p = jsonParser.text, jsonParser.pos
    local c = t:sub(p, p)
    if c == '"' then
        return jsonParseString()
    elseif c == "{" then
        p += 1
        local obj = {}
        jsonSkipWs()
        if t:sub(p, p) == "}" then
            p += 1
            jsonParser.pos = p
            return obj
        end
        while true do
            jsonSkipWs()
            local key = jsonParseString()
            jsonSkipWs()
            if t:sub(p, p) ~= ":" then
                jsonError("ожидался :")
            end
            p += 1
            obj[key] = jsonParseValue()
            jsonSkipWs()
            local d = t:sub(p, p)
            if d == "," then
                p += 1
            elseif d == "}" then
                p += 1
                break
            else
                jsonError("ожидался }")
            end
        end
        jsonParser.pos = p
        return obj
    elseif c == "[" then
        p += 1
        local arr = {}
        jsonSkipWs()
        if t:sub(p, p) == "]" then
            p += 1
            jsonParser.pos = p
            return arr
        end
        while true do
            table.insert(arr, jsonParseValue())
            jsonSkipWs()
            local d = t:sub(p, p)
            if d == "," then
                p += 1
            elseif d == "]" then
                p += 1
                break
            else
                jsonError("ожидался ]")
            end
        end
        jsonParser.pos = p
        return arr
    elseif c == "t" then
        if t:sub(p, p + 3) == "true" then
            p += 4
            jsonParser.pos = p
            return true
        end
        jsonError("ожидалось true")
    elseif c == "f" then
        if t:sub(p, p + 4) == "false" then
            p += 5
            jsonParser.pos = p
            return false
        end
        jsonError("ожидалось false")
    elseif c == "n" then
        if t:sub(p, p + 3) == "null" then
            p += 4
            jsonParser.pos = p
            return nil
        end
        jsonError("ожидалось null")
    elseif c == "" then
        jsonError("конец данных")
    else
        return jsonParseNumber()
    end
end

function JSON.decode(text)
    jsonParser.text = text or ""
    jsonParser.pos = 1
    local value = jsonParseValue()
    jsonSkipWs()
    return value
end

-- Приведём значение expires_at к UNIX-времени (секунды).
-- Принимает либо число (epoch или epoch-миллисекунды), либо строку ISO.
local function toUnixTime(value)
    if type(value) == "number" then
        if value > 1e12 then
            return value / 1000
        end
        return value
    end
    if type(value) == "string" then
        local digits = string.match(value, "(%d+)%-(%d+)%-(%d+)")
        if digits then
            local y, m, d = tonumber(digits[1]), tonumber(digits[2]), tonumber(digits[3])
            local ts = os.time({ year = y, month = m, day = d })
            if ts then
                local time = string.match(value, "%d+%-%d+%-%d+[T ]%d+:%d+:%d+")
                if time then
                    local hh, mm, ss = string.match(time, "%d+%-%d+%-%d+[T ](%d+):(%d+):(%d+)")
                    ts = os.time({ year = y, month = m, day = d, hour = tonumber(hh), min = tonumber(mm), sec = tonumber(ss) })
                end
                return ts
            end
        end
        local epoch = tonumber(value)
        if epoch then
            if epoch > 1e12 then
                return epoch / 1000
            end
            return epoch
        end
    end
    return nil
end

-- Проверка ключа на сервере. Возвращает true/false и сообщение.
-- Использует публичный endpoint /api/verify: он проверяет ОДИН ключ и
-- отвечает только valid/reason — никогда не выдаёт список ключей.
local function checkKeyOnServer(key)
    -- Заголовок ngrok-skip-browser-warning: если ngrok подставляет
    -- страницу блокировки ERR_NGROK_6024 (для браузеров), этот заголовок
    -- заставляет ngrok пропустить её и отдать реальный ответ API.
    local ok, result = pcall(function()
        return HttpService:RequestAsync({
            Method = "Get",
            Url = API_BASE .. "/api/verify?key=" .. HttpService:URLEncode(key),
            Headers = {
                ["ngrok-skip-browser-warning"] = "1",
            },
        })
    end)
    if not ok then
        return false, "Не удалось связаться с сервером ключей: " .. tostring(result)
    end
    if not result then
        return false, "Не удалось связаться с сервером ключей"
    end
    if result.StatusCode ~= 200 then
        return false, "Сервер ключей вернул ошибку (" .. tostring(result.StatusCode) .. ")"
    end
    local okDecode, data = pcall(JSON.decode, result.Body)
    if not okDecode or type(data) ~= "table" then
        return false, "Некорректный ответ сервера ключей"
    end
    return data.valid == true, tostring(data.reason or "Неверный ключ")
end

local function showKeyLogin()
    local playerGui = waitForSafe(player, "PlayerGui", 10)
    if not playerGui then return false end
    local old = playerGui:FindFirstChild("NovaKeyLogin")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "NovaKeyLogin"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 10000
    gui.Parent = playerGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.fromScale(1, 1)
    bg.BackgroundColor3 = Color3.fromRGB(8, 9, 14)
    bg.BackgroundTransparency = 0.12
    bg.Parent = gui

    local panel = Instance.new("Frame")
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.Size = UDim2.fromOffset(360, 230)
    panel.BackgroundColor3 = Color3.fromRGB(20, 22, 32)
    panel.Parent = bg
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 14)
    local outline = Instance.new("UIStroke", panel)
    outline.Color = Color3.fromRGB(75, 105, 190)
    outline.Transparency = 0.25

    local title = Instance.new("TextLabel")
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(20, 18)
    title.Size = UDim2.new(1, -40, 0, 36)
    title.Font = Enum.Font.GothamBold
    title.Text = "NOVA ACCESS"
    title.TextColor3 = Color3.fromRGB(245, 247, 255)
    title.TextSize = 24
    title.Parent = panel

    local subtitle = Instance.new("TextLabel")
    subtitle.BackgroundTransparency = 1
    subtitle.Position = UDim2.fromOffset(20, 55)
    subtitle.Size = UDim2.new(1, -40, 0, 24)
    subtitle.Font = Enum.Font.Gotham
    subtitle.Text = "Введите ключ доступа"
    subtitle.TextColor3 = Color3.fromRGB(155, 163, 185)
    subtitle.TextSize = 13
    subtitle.Parent = panel

    local input = Instance.new("TextBox")
    input.Position = UDim2.fromOffset(22, 94)
    input.Size = UDim2.new(1, -44, 0, 43)
    input.BackgroundColor3 = Color3.fromRGB(31, 35, 49)
    input.TextColor3 = Color3.fromRGB(245, 247, 255)
    input.PlaceholderColor3 = Color3.fromRGB(125, 133, 155)
    input.PlaceholderText = "NOVA-XXXX-XXXX"
    input.Font = Enum.Font.GothamMedium
    input.TextSize = 14
    input.ClearTextOnFocus = false
    input.Text = ""
    input.Parent = panel
    Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

    local button = Instance.new("TextButton")
    button.Position = UDim2.fromOffset(22, 150)
    button.Size = UDim2.new(1, -44, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(65, 103, 210)
    button.Text = "ВОЙТИ"
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.AutoButtonColor = true
    button.Parent = panel
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local status = Instance.new("TextLabel")
    status.BackgroundTransparency = 1
    status.Position = UDim2.fromOffset(20, 195)
    status.Size = UDim2.new(1, -40, 0, 22)
    status.Font = Enum.Font.Gotham
    status.Text = "Ключ проверяется по серверу"
    status.TextColor3 = Color3.fromRGB(145, 153, 175)
    status.TextSize = 11
    status.Parent = panel

    local finished = false
    local busy = false
    local function tryKey()
        if finished or busy then return end
        busy = true
        local key = string.upper((input.Text or ""):gsub("%s+", ""))
        if key == "" then
            status.Text = "Введите ключ"
            status.TextColor3 = Color3.fromRGB(255, 105, 115)
            busy = false
            return
        end
        local ok, message = checkKeyOnServer(key)
        if ok then
            finished = true
            status.Text = "Доступ разрешён"
            status.TextColor3 = Color3.fromRGB(90, 225, 150)
            task.wait(0.25)
            gui:Destroy()
        else
            status.Text = message
            status.TextColor3 = Color3.fromRGB(255, 105, 115)
        end
        busy = false
    end
    button.Activated:Connect(tryKey)
    input.FocusLost:Connect(function(enterPressed)
        if enterPressed then tryKey() end
    end)

    while not finished do
        task.wait(0.1)
        if not gui.Parent then return false end
    end
    return true
end

if not showKeyLogin() then
    return
end

local camera = workspace.CurrentCamera
if not camera then
    local _camDeadline = os.clock() + 5
    while not camera and os.clock() < _camDeadline do
        task.wait(0.1)
        camera = workspace.CurrentCamera
    end
end
camera = camera or workspace:FindFirstChild("Camera") or workspace:WaitForChild("Camera", 5)
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    camera = workspace.CurrentCamera or camera
end)

----------------------------------------------------------------------
-- УТИЛИТЫ
----------------------------------------------------------------------
local C = {
    Bg = Color3.fromRGB(14, 14, 21),
    Card = Color3.fromRGB(23, 23, 35),
    Item = Color3.fromRGB(33, 33, 48),
    ItemHover = Color3.fromRGB(46, 46, 67),
    Text = Color3.fromRGB(240, 240, 250),
    Sub = Color3.fromRGB(148, 148, 176),
    Off = Color3.fromRGB(58, 58, 82),
    Good = Color3.fromRGB(70, 220, 140),
    Bad = Color3.fromRGB(255, 84, 100),
    Warn = Color3.fromRGB(255, 190, 70),
    White = Color3.new(1, 1, 1),
}

local function new(class, props, children)
    local inst = Instance.new(class)
    for k, v in props do
        if k ~= "Parent" then
            inst[k] = v
        end
    end
    if children then
        for _, child in children do
            child.Parent = inst
        end
    end
    if props.Parent then
        inst.Parent = props.Parent
    end
    return inst
end

local function corner(r)
    return new("UICorner", { CornerRadius = UDim.new(0, r) })
end

local function stroke(color, transparency, thickness)
    return new("UIStroke", {
        Color = color,
        Transparency = transparency,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

local function padding(l, t, r, b)
    return new("UIPadding", {
        PaddingLeft = UDim.new(0, l),
        PaddingTop = UDim.new(0, t or l),
        PaddingRight = UDim.new(0, r or l),
        PaddingBottom = UDim.new(0, b or t or l),
    })
end

local function tween(obj, props, t, style, dir)
    local tw = TweenService:Create(
        obj,
        TweenInfo.new(t or 0.18, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out),
        props
    )
    tw:Play()
    return tw
end

local orderCounter = 0
local function nextOrder()
    orderCounter += 1
    return orderCounter
end

local function getChar()
    return player.Character
end

local function getHum()
    local c = player.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function getRoot()
    local c = player.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function isPress(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function isMove(input)
    return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

-- луч из камеры в точку, где нажали (мышь / палец)
local function pointerRay(input)
    return camera:ScreenPointToRay(input.Position.X, input.Position.Y)
end

local function castRay(ray)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local char = getChar()
    if char then
        params.FilterDescendantsInstances = { char }
    end
    return workspace:Raycast(ray.Origin, ray.Direction * 3000, params)
end

local function fmtVec(v)
    return string.format("%.1f, %.1f, %.1f", v.X, v.Y, v.Z)
end

local function formatTime(sec)
    sec = math.floor(sec)
    return string.format("%02d:%02d:%02d", sec // 3600, (sec // 60) % 60, sec % 60)
end

local function parseVec(text)
    local nums = {}
    for n in string.gmatch(text or "", "-?%d+%.?%d*") do
        table.insert(nums, tonumber(n))
    end
    if #nums >= 3 then
        return Vector3.new(nums[1], nums[2], nums[3])
    end
    return nil
end

local function escapeRich(s)
    s = tostring(s)
    s = string.gsub(s, "&", "&amp;")
    s = string.gsub(s, "<", "&lt;")
    s = string.gsub(s, ">", "&gt;")
    return s
end

local function findPlayer(query)
    query = string.lower(query or "")
    if query == "" then
        return nil
    end
    local partial
    for _, plr in Players:GetPlayers() do
        local n, d = string.lower(plr.Name), string.lower(plr.DisplayName)
        if n == query or d == query then
            return plr
        end
        if not partial and (string.sub(n, 1, #query) == query or string.sub(d, 1, #query) == query) then
            partial = plr
        end
    end
    if partial then
        return partial
    end
    for _, plr in Players:GetPlayers() do
        if
            string.find(string.lower(plr.Name), query, 1, true)
            or string.find(string.lower(plr.DisplayName), query, 1, true)
        then
            return plr
        end
    end
    return nil
end

local KEY_SHORT = {
    LeftControl = "Ctrl",
    RightControl = "RCtrl",
    LeftShift = "LShift",
    RightShift = "RShift",
    LeftAlt = "Alt",
    Semicolon = ";",
    Return = "Enter",
    Backquote = "`",
}
local function keyLabel(code)
    return KEY_SHORT[code.Name] or code.Name
end

local KeyChips = {}
local function registerChip(name, lbl)
    KeyChips[name] = KeyChips[name] or {}
    table.insert(KeyChips[name], lbl)
end
local function refreshChips()
    for name, list in KeyChips do
        for _, lbl in list do
            lbl.Text = keyLabel(CONFIG.Keys[name])
        end
    end
end

----------------------------------------------------------------------
-- СОСТОЯНИЕ
----------------------------------------------------------------------
local State = {
    Fly = false,
    FlySpeed = 70,
    Noclip = false,
    Freeze = false,
    CustomMove = false,
    WalkSpeed = 32,
    JumpPower = 90,
    InfJump = false,
    ClickTP = false,
    Gravity = workspace.Gravity,
    ESP = false,
    ESPNames = true,
    Tracers = false,
    ESPDistance = 1500,
    Fullbright = false,
    NoFog = false,
    FOV = camera.FieldOfView,
    TimeOfDay = Lighting.ClockTime,
    Freecam = false,
    FreecamSpeed = 60,
    Crosshair = false,
    HUD = false,
    Inspector = false,
    CamMaxZoom = math.clamp(player.CameraMaxZoomDistance, 10, 1000),
    AntiAFK = false,
    UIScale = 1,
    AimCircle = false,
    AimRadius = 180,
    InterfaceBrightness = 1.2,
    InterfaceExposure = -0.2,
    InterfaceFog = 0.25,
    InterfaceBloom = 0.25,
    InterfaceBlur = 0,
    InterfaceSaturation = 0.15,
    InterfaceContrast = 0.1,
    AutoUseHealing = false,
    AutoEquipBest = false,
}
local Defaults = table.clone(State)

local Setters = {} -- Setters.Fly(true) - обновляет и UI, и логику
local SliderSetters = {} -- SliderSetters.FOV(90)
local Modified = {} -- какие ползунки трогал пользователь (чтобы сброс не ломал игру)
local Hooks = {} -- функции, которые определяются позже (список игроков и т.д.)
local Drag = {} -- активное перетаскивание (окно / ползунок)
local Keybinding = {} -- ожидание новой клавиши

----------------------------------------------------------------------
-- ТЕМЫ (цвета интерфейса)
----------------------------------------------------------------------
local Themes = {
    { name = "Фиолет", A = Color3.fromRGB(124, 92, 255), B = Color3.fromRGB(255, 95, 162) },
    { name = "Океан", A = Color3.fromRGB(45, 212, 255), B = Color3.fromRGB(106, 123, 255) },
    { name = "Мята", A = Color3.fromRGB(43, 227, 154), B = Color3.fromRGB(45, 212, 255) },
    { name = "Закат", A = Color3.fromRGB(255, 138, 61), B = Color3.fromRGB(255, 61, 113) },
    { name = "Роза", A = Color3.fromRGB(255, 95, 162), B = Color3.fromRGB(176, 92, 255) },
    { name = "Золото", A = Color3.fromRGB(255, 205, 64), B = Color3.fromRGB(255, 130, 60) },
}
local Theme = { A = Themes[1].A, B = Themes[1].B }
local themeListeners = {}

local function bindTheme(fn)
    table.insert(themeListeners, fn)
    fn()
end

local function setTheme(t)
    Theme.A, Theme.B = t.A, t.B
    for _, fn in themeListeners do
        fn()
    end
end

local function themeSeq()
    return ColorSequence.new(Theme.A, Theme.B)
end

----------------------------------------------------------------------
-- КОРНЕВОЙ GUI
----------------------------------------------------------------------
local playerGui = waitForSafe(player, "PlayerGui", 10)
if not playerGui then
    logLine("Не удалось загрузить PlayerGui — панель не создана", "error")
    return
end
for _, name in { "AdminPanel", "AdminPanelESP" } do
    local old = playerGui:FindFirstChild(name)
    if old and old ~= script then
        old:Destroy()
    end
end

local gui = new("ScreenGui", {
    Name = "AdminPanel",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
    Parent = playerGui,
})
local espFolder = new("Folder", { Name = "AdminPanelESP", Parent = playerGui })

local function viewportSize()
    local s = gui.AbsoluteSize
    if s.X < 10 or s.Y < 10 then
        s = camera.ViewportSize
    end
    return s
end

local tracerLayer = new("Frame", {
    Name = "Tracers",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    ZIndex = 1,
    Parent = gui,
})

-- FPS / пинг (общий счётчик для шапки и HUD)
local Perf = { fps = 0, ping = 0 }
do
    local frames, acc = 0, 0
    RunService.RenderStepped:Connect(function(dt)
        frames += 1
        acc += dt
        if acc >= 0.5 then
            Perf.fps = math.floor(frames / acc + 0.5)
            local ping = 0
            pcall(function()
                ping = math.floor(player:GetNetworkPing() * 2000 + 0.5)
            end)
            Perf.ping = ping
            frames, acc = 0, 0
        end
    end)
end

-- Прицел
local crosshair = new("Frame", {
    Name = "Crosshair",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(26, 26),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 20,
    Parent = gui,
})
do
    local parts = {}
    local specs = {
        { Vector2.new(0.5, 0), UDim2.fromScale(0.5, 0), UDim2.fromOffset(2, 8) },
        { Vector2.new(0.5, 1), UDim2.fromScale(0.5, 1), UDim2.fromOffset(2, 8) },
        { Vector2.new(0, 0.5), UDim2.fromScale(0, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(1, 0.5), UDim2.fromScale(1, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(2, 2) },
    }
    for _, s in specs do
        local bar = new("Frame", {
            AnchorPoint = s[1],
            Position = s[2],
            Size = s[3],
            BackgroundColor3 = Theme.A,
            BorderSizePixel = 0,
            ZIndex = 20,
            Parent = crosshair,
        }, { stroke(Color3.new(0, 0, 0), 0.55, 1) })
        table.insert(parts, bar)
    end
    bindTheme(function()
        for _, bar in parts do
            bar.BackgroundColor3 = Theme.A
        end
    end)
end

-- Визуальный круг радиуса (только оверлей; не наводит камеру и не выбирает цели автоматически)
local aimCircle = new("Frame", {
    Name = "AimTestRadius",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(State.AimRadius * 2, State.AimRadius * 2),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 19,
    Parent = gui,
}, { corner(999), stroke(Theme.A, 0.18, 1.5) })
bindTheme(function()
    local st = aimCircle:FindFirstChildOfClass("UIStroke")
    if st then st.Color = Theme.A end
end)

-- HUD (позиция, скорость, FPS, пинг...)
local hud = new("Frame", {
    Name = "HUD",
    Position = UDim2.fromOffset(12, 70),
    Size = UDim2.fromOffset(210, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = C.Bg,
    BackgroundTransparency = 0.2,
    Visible = false,
    ZIndex = 15,
    Parent = gui,
}, { corner(10), stroke(C.White, 0.9, 1), padding(10, 8) })
local hudLabel = new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    Text = "",
    TextColor3 = C.Text,
    Font = Enum.Font.GothamMedium,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    ZIndex = 16,
    Parent = hud,
})

-- Уведомления
local toastHolder = new("Frame", {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -20),
    Size = UDim2.fromOffset(280, 220),
    BackgroundTransparency = 1,
    ZIndex = 50,
    Parent = gui,
}, {
    new("UIListLayout", {
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }),
})

local function notify(text, kind)
    local dotColor = Theme.A
    if kind == "on" then
        dotColor = C.Good
    elseif kind == "off" then
        dotColor = C.Bad
    elseif kind == "warn" then
        dotColor = C.Warn
    end

    local old = {}
    for _, ch in toastHolder:GetChildren() do
        if ch:IsA("Frame") then
            table.insert(old, ch)
        end
    end
    if #old >= 4 then
        old[1]:Destroy()
    end

    local toast = new("Frame", {
        Size = UDim2.fromOffset(270, 0),
        BackgroundColor3 = C.Card,
        BackgroundTransparency = 0.04,
        ClipsDescendants = true,
        LayoutOrder = nextOrder(),
        ZIndex = 50,
        Parent = toastHolder,
    }, { corner(10), stroke(C.White, 0.88, 1) })

    new("Frame", {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 3, 1, 0),
        BackgroundColor3 = dotColor,
        BorderSizePixel = 0,
        ZIndex = 51,
        Parent = toast,
    })

    new("TextLabel", {
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -24, 0, 36),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 51,
        Parent = toast,
    })

    tween(toast, { Size = UDim2.fromOffset(270, 36) }, 0.22, Enum.EasingStyle.Back)
    task.delay(2.4, function()
        if toast.Parent then
            tween(toast, { Size = UDim2.fromOffset(270, 0) }, 0.2)
            task.wait(0.25)
            toast:Destroy()
        end
    end)
end

-- Лог консоли (текст сюда пишут команды)
local Console = { lines = {} }

local function logLine(text, kind)
    local color = "#9696B2"
    if kind == "err" then
        color = "#FF5464"
    elseif kind == "ok" then
        color = "#46DC8C"
    end
    table.insert(Console.lines, string.format('<font color="%s">%s</font>', color, text))
    while #Console.lines > 80 do
        table.remove(Console.lines, 1)
    end
    if Console.label then
        Console.label.Text = table.concat(Console.lines, "\n")
        task.defer(function()
            if Console.page then
                Console.page.CanvasPosition = Vector2.new(0, 1e6)
            end
        end)
    end
end

----------------------------------------------------------------------
-- МОДУЛИ ФУНКЦИЙ
----------------------------------------------------------------------
local Fly = { up = false, down = false, vel = Vector3.zero }
local Free = { yaw = 0, pitch = 0, pos = Vector3.zero, looking = false }
local Noclip = { touched = {} }
local ESP = { data = {} }
local Env = {}
local Tele = { back = nil, points = {} }
local Spec = { target = nil }
local Inspect = { part = nil, hidden = {} }
local Misc = {}
local flyPad -- кнопки вверх/вниз для телефона (создаются в разделе UI)

----------------------------------------------------------------------
-- УПРАВЛЕНИЕ: общий вектор движения для полёта и свободной камеры
----------------------------------------------------------------------
local Ctl = {}
task.spawn(function()
    local ok, result = pcall(function()
        local scripts = player:WaitForChild("PlayerScripts")
        local module = require(scripts:WaitForChild("PlayerModule", 10))
        return module:GetControls()
    end)
    if ok then
        Ctl.controls = result
    end
end)

local function getMoveVector()
    if Ctl.controls then
        local v = Ctl.controls:GetMoveVector()
        if typeof(v) == "Vector3" then
            return v
        end
    end
    local hum = getHum()
    if hum then
        local rel = camera.CFrame:VectorToObjectSpace(hum.MoveDirection)
        return Vector3.new(rel.X, 0, rel.Z)
    end
    return Vector3.zero
end

-- направление от клавиатуры / стика / кнопок на экране относительно cf
local function inputDirection(cf)
    local mv = getMoveVector()
    local dir = cf.RightVector * mv.X - cf.LookVector * mv.Z
    if UserInputService:GetFocusedTextBox() == nil then
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsKeyDown(Enum.KeyCode.E) then
            dir += Vector3.yAxis
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.Q) then
            dir -= Vector3.yAxis
        end
    end
    if Fly.up then
        dir += Vector3.yAxis
    end
    if Fly.down then
        dir -= Vector3.yAxis
    end
    return dir
end

local function updateFlyPad()
    if flyPad then
        flyPad.Visible = (State.Fly or State.Freecam) and UserInputService.TouchEnabled
    end
end

-- закрепляем персонажа, если включена заморозка или свободная камера
local function applyAnchor()
    local root = getRoot()
    if root then
        root.Anchored = State.Freeze or State.Freecam
    end
end

----------------------------------------------------------------------
-- ПОЛЁТ
----------------------------------------------------------------------
function Fly.stop()
    for _, k in { "att", "lv", "al" } do
        if Fly[k] then
            Fly[k]:Destroy()
            Fly[k] = nil
        end
    end
    Fly.vel = Vector3.zero
    local hum = getHum()
    if hum and hum.Health > 0 then
        hum.PlatformStand = false
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

function Fly.start()
    Fly.stop()
    local root, hum = getRoot(), getHum()
    if not root or not hum then
        return
    end

    Fly.att = new("Attachment", { Name = "AP_FlyAttachment", Parent = root })
    Fly.lv = new("LinearVelocity", {
        Attachment0 = Fly.att,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        VelocityConstraintMode = Enum.VelocityConstraintMode.Vector,
        MaxForce = math.huge,
        VectorVelocity = Vector3.zero,
        Parent = root,
    })
    Fly.al = new("AlignOrientation", {
        Mode = Enum.OrientationAlignmentMode.OneAttachment,
        Attachment0 = Fly.att,
        MaxTorque = math.huge,
        Responsiveness = 40,
        CFrame = root.CFrame.Rotation,
        Parent = root,
    })
    hum.PlatformStand = true
end

----------------------------------------------------------------------
-- СВОБОДНАЯ КАМЕРА
----------------------------------------------------------------------
function Free.start()
    if Spec.target then
        Spec.stop()
    end
    local cf = camera.CFrame
    local look = cf.LookVector
    Free.yaw = math.atan2(-look.X, -look.Z)
    Free.pitch = math.asin(math.clamp(look.Y, -1, 1))
    Free.pos = cf.Position
    Free.prevType = camera.CameraType
    camera.CameraType = Enum.CameraType.Scriptable
    applyAnchor()
end

function Free.stop()
    if Free.looking then
        Free.looking = false
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
    local t = Free.prevType
    if not t or t == Enum.CameraType.Scriptable then
        t = Enum.CameraType.Custom
    end
    camera.CameraType = t
    local hum = getHum()
    if hum then
        camera.CameraSubject = hum
    end
    applyAnchor()
end

-- Один цикл на кадр: свободная камера или полёт
RunService.RenderStepped:Connect(function(dt)
    if State.Freecam then
        local rot = CFrame.fromEulerAnglesYXZ(Free.pitch, Free.yaw, 0)
        local dir = inputDirection(rot)
        if dir.Magnitude > 1 then
            dir = dir.Unit
        end
        local mult = 1
        if UserInputService:GetFocusedTextBox() == nil and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            mult = 3
        end
        Free.pos += dir * State.FreecamSpeed * mult * dt
        camera.CFrame = CFrame.new(Free.pos) * rot
        if Fly.lv then
            Fly.lv.VectorVelocity = Vector3.zero
        end
        return
    end

    if not (State.Fly and Fly.lv and Fly.lv.Parent) then
        return
    end
    local cf = camera.CFrame
    local dir = inputDirection(cf)
    if dir.Magnitude > 1 then
        dir = dir.Unit
    end
    Fly.vel = Fly.vel:Lerp(dir * State.FlySpeed, math.clamp(dt * 10, 0, 1))
    Fly.lv.VectorVelocity = Fly.vel

    local look = cf.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude > 0.01 and Fly.al then
        Fly.al.CFrame = CFrame.lookAt(Vector3.zero, flat.Unit)
    end
end)

----------------------------------------------------------------------
-- НОКЛИП
----------------------------------------------------------------------
RunService.Stepped:Connect(function()
    if not State.Noclip then
        return
    end
    local char = getChar()
    if not char then
        return
    end
    for _, part in char:GetDescendants() do
        if part:IsA("BasePart") and part.CanCollide then
            Noclip.touched[part] = true
            part.CanCollide = false
        end
    end
end)

function Noclip.restore()
    for part in Noclip.touched do
        if part.Parent then
            part.CanCollide = true
        end
    end
    table.clear(Noclip.touched)
end

----------------------------------------------------------------------
-- ESP
----------------------------------------------------------------------
function ESP.teamColor(plr)
    if plr.Team then
        return plr.TeamColor.Color
    end
    return Color3.fromRGB(255, 90, 110)
end

function ESP.remove(plr)
    local data = ESP.data[plr]
    if data then
        for _, obj in data.objs do
            obj:Destroy()
        end
        ESP.data[plr] = nil
    end
end

function ESP.apply(plr)
    ESP.remove(plr)
    if plr == player or not State.ESP then
        return
    end
    local char = plr.Character
    local head = char and char:FindFirstChild("Head")
    if not char or not head then
        return
    end

    local color = ESP.teamColor(plr)

    local highlight = new("Highlight", {
        Name = "AP_ESP",
        Adornee = char,
        FillColor = color,
        FillTransparency = 0.7,
        OutlineColor = C.White,
        OutlineTransparency = 0,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
        Parent = char,
    })

    local billboard = new("BillboardGui", {
        Name = "AP_Tag",
        Adornee = head,
        Size = UDim2.fromOffset(170, 44),
        StudsOffset = Vector3.new(0, 2.8, 0),
        AlwaysOnTop = true,
        ResetOnSpawn = false,
        Enabled = State.ESPNames,
        Parent = espFolder,
    })

    local nameLabel = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        Text = plr.DisplayName,
        TextColor3 = color,
        TextStrokeTransparency = 0.35,
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        Parent = billboard,
    })

    local infoLabel = new("TextLabel", {
        Position = UDim2.fromOffset(0, 16),
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundTransparency = 1,
        Text = "",
        TextColor3 = C.Text,
        TextStrokeTransparency = 0.5,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        Parent = billboard,
    })

    local barBack = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 34),
        Size = UDim2.fromOffset(80, 5),
        BackgroundColor3 = Color3.fromRGB(18, 18, 26),
        BorderSizePixel = 0,
        Parent = billboard,
    }, { corner(3), stroke(Color3.new(0, 0, 0), 0.3, 1) })

    local barFill = new("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = C.Good,
        BorderSizePixel = 0,
        Parent = barBack,
    }, { corner(3) })

    local line = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(0, 1.5),
        BackgroundColor3 = color,
        BorderSizePixel = 0,
        Visible = false,
        Parent = tracerLayer,
    })

    ESP.data[plr] = {
        objs = { highlight, billboard, line },
        highlight = highlight,
        billboard = billboard,
        nameLabel = nameLabel,
        infoLabel = infoLabel,
        barFill = barFill,
        line = line,
        dist = 0,
    }
end

function ESP.refresh()
    for _, plr in Players:GetPlayers() do
        if State.ESP then
            ESP.apply(plr)
        else
            ESP.remove(plr)
        end
    end
end

local function hookPlayerESP(plr)
    plr.CharacterAdded:Connect(function(char)
        char:WaitForChild("Head", 5)
        task.wait(0.1)
        ESP.apply(plr)
    end)
    if plr.Character then
        task.defer(ESP.apply, plr)
    end
end

for _, plr in Players:GetPlayers() do
    hookPlayerESP(plr)
end
Players.PlayerAdded:Connect(hookPlayerESP)
Players.PlayerRemoving:Connect(ESP.remove)

-- Обновление текста / здоровья / дистанции (10 раз в секунду)
do
    local timer = 0
    RunService.Heartbeat:Connect(function(dt)
        if not State.ESP then
            return
        end
        timer += dt
        if timer < 0.1 then
            return
        end
        timer = 0

        local myRoot = getRoot()
        for plr, data in ESP.data do
            local char = plr.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if root and hum then
                local color = ESP.teamColor(plr)
                data.nameLabel.TextColor3 = color
                data.highlight.FillColor = color
                data.line.BackgroundColor3 = color

                local dist = myRoot and (root.Position - myRoot.Position).Magnitude or 0
                data.dist = dist
                local inRange = dist <= State.ESPDistance
                data.highlight.Enabled = inRange
                data.billboard.Enabled = inRange and State.ESPNames
                data.infoLabel.Text = string.format("%d m  ·  %d HP", math.floor(dist), math.floor(hum.Health))

                local frac = 0
                if hum.MaxHealth > 0 then
                    frac = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                end
                data.barFill.Size = UDim2.fromScale(frac, 1)
                data.barFill.BackgroundColor3 = Color3.fromHSV(frac * 0.33, 0.75, 1)
            else
                data.dist = math.huge
            end
        end
    end)
end

-- Линии (tracers) - каждый кадр, чтобы не дёргались
RunService.RenderStepped:Connect(function()
    if not (State.ESP and State.Tracers) then
        return
    end
    local vp = viewportSize()
    local origin = Vector2.new(vp.X / 2, vp.Y - 8)
    for plr, data in ESP.data do
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local line = data.line
        if root and data.dist <= State.ESPDistance then
            local pos = camera:WorldToViewportPoint(root.Position)
            if pos.Z > 0 then
                local target = Vector2.new(pos.X, pos.Y)
                local delta = target - origin
                line.Size = UDim2.fromOffset(delta.Magnitude, 1.5)
                line.Position = UDim2.fromOffset((origin.X + target.X) / 2, (origin.Y + target.Y) / 2)
                line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
                line.Visible = true
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    end
end)

----------------------------------------------------------------------
-- ОКРУЖЕНИЕ: Fullbright / без тумана
----------------------------------------------------------------------
function Env.setFullbright(on)
    if on then
        Env.fb = {
            Brightness = Lighting.Brightness,
            GlobalShadows = Lighting.GlobalShadows,
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
        }
        Lighting.Brightness = 2
        Lighting.GlobalShadows = false
        Lighting.Ambient = C.White
        Lighting.OutdoorAmbient = C.White
    elseif Env.fb then
        for prop, value in Env.fb do
            Lighting[prop] = value
        end
        Env.fb = nil
    end
end

function Env.setNoFog(on)
    if on then
        Env.fog = { FogEnd = Lighting.FogEnd, atm = {} }
        for _, obj in Lighting:GetChildren() do
            if obj:IsA("Atmosphere") then
                Env.fog.atm[obj] = { Density = obj.Density, Haze = obj.Haze }
                obj.Density = 0
                obj.Haze = 0
            end
        end
        Lighting.FogEnd = 1e6
    elseif Env.fog then
        Lighting.FogEnd = Env.fog.FogEnd
        for obj, vals in Env.fog.atm do
            if obj.Parent then
                obj.Density = vals.Density
                obj.Haze = vals.Haze
            end
        end
        Env.fog = nil
    end
end

----------------------------------------------------------------------
-- ТЕЛЕПОРТ И ТОЧКИ
----------------------------------------------------------------------
function Tele.go(cf)
    local root = getRoot()
    if not root then
        return false
    end
    Tele.back = root.CFrame
    root.CFrame = cf
    return true
end

function Tele.toPlayer(plr)
    local target = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    if target and Tele.go(target.CFrame * CFrame.new(0, 0, 3)) then
        notify("Телепорт к " .. plr.DisplayName, "info")
        return true
    end
    notify("Не удалось: у игрока нет персонажа", "warn")
    return false
end

function Tele.toPos(v)
    if Tele.go(CFrame.new(v)) then
        notify("Телепорт: " .. fmtVec(v), "info")
        return true
    end
    return false
end

function Tele.toSpawn()
    local spawnPart = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
    if spawnPart then
        Tele.go(spawnPart.CFrame + Vector3.new(0, spawnPart.Size.Y / 2 + 4, 0))
        notify("Телепорт на спавн", "info")
        return true
    end
    notify("SpawnLocation на карте не найден", "warn")
    return false
end

function Tele.goBack()
    local root = getRoot()
    if root and Tele.back then
        local here = root.CFrame
        root.CFrame = Tele.back
        Tele.back = here
        notify("Вернулся на прошлую позицию", "info")
        return true
    end
    notify("Нет сохранённой позиции", "warn")
    return false
end

function Tele.save(name)
    local root = getRoot()
    if not root then
        return false
    end
    if #Tele.points >= 25 then
        notify("Максимум 25 точек", "warn")
        return false
    end
    if not name or name == "" then
        name = "Точка " .. (#Tele.points + 1)
    end
    table.insert(Tele.points, { name = name, cf = root.CFrame })
    if Hooks.rebuildPoints then
        Hooks.rebuildPoints()
    end
    notify("Точка сохранена: " .. name, "on")
    return true, name
end

function Tele.find(name)
    name = string.lower(name or "")
    for _, p in Tele.points do
        if string.lower(p.name) == name then
            return p
        end
    end
    for _, p in Tele.points do
        if string.find(string.lower(p.name), name, 1, true) then
            return p
        end
    end
    return nil
end

----------------------------------------------------------------------
-- НАБЛЮДЕНИЕ
----------------------------------------------------------------------
function Spec.stop()
    Spec.target = nil
    local hum = getHum()
    if hum then
        camera.CameraSubject = hum
    end
    if Hooks.rebuildPlayers then
        Hooks.rebuildPlayers()
    end
end

function Spec.toggle(plr)
    if Spec.target == plr then
        Spec.stop()
        notify("Наблюдение выключено", "info")
        return
    end
    local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        if State.Freecam and Setters.Freecam then
            Setters.Freecam(false, true)
        end
        Spec.target = plr
        camera.CameraSubject = hum
        notify("Наблюдаю за " .. plr.DisplayName, "info")
        if Hooks.rebuildPlayers then
            Hooks.rebuildPlayers()
        end
    end
end

-- Если наблюдаемый респавнится - камера следует за ним
RunService.Heartbeat:Connect(function()
    if Spec.target then
        local hum = Spec.target.Character and Spec.target.Character:FindFirstChildOfClass("Humanoid")
        if hum and camera.CameraSubject ~= hum then
            camera.CameraSubject = hum
        end
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    if Spec.target == plr then
        Spec.stop()
    end
    if RemoteControl.target == plr.Name and ControlRemote then
        ControlRemote:FireServer("Stop")
    end
end)

----------------------------------------------------------------------
-- ИНСПЕКТОР ОБЪЕКТОВ
----------------------------------------------------------------------
local inspectBox = new("SelectionBox", {
    Name = "AP_Inspect",
    LineThickness = 0.04,
    Color3 = Theme.A,
    SurfaceColor3 = Theme.A,
    SurfaceTransparency = 0.82,
    Parent = espFolder,
})
bindTheme(function()
    inspectBox.Color3 = Theme.A
    inspectBox.SurfaceColor3 = Theme.A
end)

function Inspect.select(part)
    Inspect.part = part
    inspectBox.Adornee = part
    if Hooks.inspectInfo then
        Hooks.inspectInfo(part)
    end
end

function Inspect.teleport()
    local part = Inspect.part
    if part and part.Parent and part:IsA("BasePart") then
        Tele.go(CFrame.new(part.Position + Vector3.new(0, part.Size.Y / 2 + 4, 0)))
        notify("Телепорт к объекту", "info")
    else
        notify("Сначала выбери объект", "warn")
    end
end

function Inspect.hide()
    local part = Inspect.part
    if part and part:IsA("BasePart") then
        Inspect.hidden[part] = true
        part.LocalTransparencyModifier = 1
        notify("Скрыто только у тебя", "info")
    else
        notify("Сначала выбери объект", "warn")
    end
end

function Inspect.restore()
    local n = 0
    for part in Inspect.hidden do
        if part.Parent then
            part.LocalTransparencyModifier = 0
        end
        n += 1
    end
    table.clear(Inspect.hidden)
    notify("Показано объектов: " .. n, "info")
end

----------------------------------------------------------------------
-- ПРОЧЕЕ: скорость / прыжок, перезаход
----------------------------------------------------------------------
function Misc.setCustomMove(on)
    local hum = getHum()
    if on then
        if hum and not Misc.prev then
            Misc.prev = {
                WalkSpeed = hum.WalkSpeed,
                UseJumpPower = hum.UseJumpPower,
                JumpPower = hum.JumpPower,
                JumpHeight = hum.JumpHeight,
            }
        end
    elseif hum and Misc.prev then
        hum.UseJumpPower = Misc.prev.UseJumpPower
        hum.WalkSpeed = Misc.prev.WalkSpeed
        hum.JumpPower = Misc.prev.JumpPower
        hum.JumpHeight = Misc.prev.JumpHeight
        Misc.prev = nil
    end
end

function Misc.rejoin()
    local ok = pcall(function()
        if game.JobId ~= "" then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
        else
            TeleportService:Teleport(game.PlaceId, player)
        end
    end)
    if not ok then
        notify("Не удалось перезайти (в Studio недоступно)", "off")
    end
end

function Misc.newServer()
    local ok = pcall(function()
        TeleportService:Teleport(game.PlaceId, player)
    end)
    if not ok then
        notify("Не удалось сменить сервер (в Studio недоступно)", "off")
    end
end

function Misc.respawn()
    local hum = getHum()
    if hum then
        hum.Health = 0
    end
end

RunService.Heartbeat:Connect(function()
    if State.CustomMove then
        local hum = getHum()
        if hum then
            hum.WalkSpeed = State.WalkSpeed
            hum.UseJumpPower = true
            hum.JumpPower = State.JumpPower
        end
    end
end)

-- Бесконечный прыжок
UserInputService.JumpRequest:Connect(function()
    if State.InfJump then
        local hum = getHum()
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Анти-АФК
player.Idled:Connect(function()
    if State.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.zero)
    end
end)

-- Респавн своего персонажа: возвращаем полёт, заморозку, камеру
player.CharacterAdded:Connect(function(char)
    Fly.att, Fly.lv, Fly.al = nil, nil, nil
    Fly.vel = Vector3.zero
    table.clear(Noclip.touched)
    Spec.target = nil
    if Hooks.rebuildPlayers then
        Hooks.rebuildPlayers()
    end
    char:WaitForChild("HumanoidRootPart", 5)
    task.wait(0.3)
    if State.Fly then
        Fly.start()
    end
    if State.Freeze or State.Freecam then
        applyAnchor()
    end
    if State.Freecam then
        camera.CameraType = Enum.CameraType.Scriptable
    end
end)

----------------------------------------------------------------------
-- UI: ОКНО
----------------------------------------------------------------------
local TOP_H = 52

local window = new("Frame", {
    Name = "Window",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(580, 420),
    BackgroundTransparency = 1,
    ZIndex = 5,
    Parent = gui,
})
local userScale = new("UIScale", { Scale = State.UIScale, Parent = window })

local main = new("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = C.White,
    ClipsDescendants = true,
    ZIndex = 5,
    Parent = window,
}, {
    corner(16),
    new("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new(Color3.fromRGB(26, 26, 41), Color3.fromRGB(12, 12, 19)),
    }),
})
local animScale = new("UIScale", { Scale = 1, Parent = main })

-- Анимированная градиентная рамка
local borderStroke = new("UIStroke", {
    Color = C.White,
    Thickness = 1.5,
    Transparency = 0.25,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    Parent = main,
})
local borderGrad = new("UIGradient", { Parent = borderStroke })
bindTheme(function()
    borderGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Theme.A),
        ColorSequenceKeypoint.new(0.5, Theme.B),
        ColorSequenceKeypoint.new(1, Theme.A),
    })
end)
RunService.RenderStepped:Connect(function()
    if window.Visible then
        borderGrad.Rotation = (os.clock() * 50) % 360
    end
end)

-- Шапка
local topBar = new("Frame", {
    Name = "TopBar",
    Size = UDim2.new(1, 0, 0, TOP_H),
    BackgroundTransparency = 1,
    Parent = main,
})
new("Frame", {
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BackgroundColor3 = C.White,
    BackgroundTransparency = 0.92,
    BorderSizePixel = 0,
    Parent = topBar,
})

local logo = new("Frame", {
    Position = UDim2.fromOffset(14, 10),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = C.White,
    Parent = topBar,
}, { corner(10) })
local logoGrad = new("UIGradient", { Rotation = 45, Parent = logo })
bindTheme(function()
    logoGrad.Color = themeSeq()
end)
new("TextLabel", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "A",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBlack,
    TextSize = 18,
    Parent = logo,
})
new("TextLabel", {
    Position = UDim2.fromOffset(56, 8),
    Size = UDim2.fromOffset(200, 18),
    BackgroundTransparency = 1,
    Text = "ADMIN PANEL",
    TextColor3 = C.Text,
    Font = Enum.Font.GothamBlack,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = topBar,
})
local subtitle = new("TextLabel", {
    Position = UDim2.fromOffset(56, 27),
    Size = UDim2.fromOffset(200, 14),
    BackgroundTransparency = 1,
    Text = CONFIG.Version,
    TextColor3 = C.Sub,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = topBar,
})
local function refreshSubtitle()
    subtitle.Text = CONFIG.Version .. "  ·  " .. keyLabel(CONFIG.Keys.Menu) .. " - меню"
end
refreshSubtitle()

local closeBtn = new("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -12, 0.5, 0),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = C.Item,
    BackgroundTransparency = 0.3,
    Text = "×",
    TextColor3 = C.Sub,
    Font = Enum.Font.GothamBold,
    TextSize = 22,
    AutoButtonColor = false,
    Parent = topBar,
}, { corner(9) })
closeBtn.MouseEnter:Connect(function()
    tween(closeBtn, { BackgroundColor3 = C.Bad, BackgroundTransparency = 0, TextColor3 = C.White })
end)
closeBtn.MouseLeave:Connect(function()
    tween(closeBtn, { BackgroundColor3 = C.Item, BackgroundTransparency = 0.3, TextColor3 = C.Sub })
end)

-- FPS / пинг
local statsPill = new("Frame", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -52, 0.5, 0),
    Size = UDim2.fromOffset(0, 26),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = C.Item,
    BackgroundTransparency = 0.3,
    Parent = topBar,
}, { corner(8), padding(10, 0) })
local statsLabel = new("TextLabel", {
    Size = UDim2.fromOffset(0, 26),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    Text = "-- FPS",
    TextColor3 = C.Sub,
    Font = Enum.Font.GothamMedium,
    TextSize = 11,
    Parent = statsPill,
})

-- Перетаскивание окна (с ограничением по экрану)
topBar.InputBegan:Connect(function(input)
    if isPress(input) then
        local dragStart, startPos = input.Position, window.Position
        Drag.finish = nil
        Drag.move = function(i)
            local delta = i.Position - dragStart
            local vp = viewportSize()
            local size = window.AbsoluteSize
            local maxX = math.max((vp.X - size.X) / 2, 0)
            local maxY = math.max((vp.Y - size.Y) / 2, 0)
            window.Position = UDim2.new(
                0.5,
                math.clamp(startPos.X.Offset + delta.X, -maxX, maxX),
                0.5,
                math.clamp(startPos.Y.Offset + delta.Y, -maxY, maxY)
            )
        end
    end
end)

-- Боковая панель
local sidebar = new("Frame", {
    Name = "Sidebar",
    Position = UDim2.fromOffset(0, TOP_H),
    Size = UDim2.new(0, 156, 1, -TOP_H),
    BackgroundColor3 = Color3.fromRGB(9, 9, 15),
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Parent = main,
})
new("Frame", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.fromScale(1, 0),
    Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = C.White,
    BackgroundTransparency = 0.93,
    BorderSizePixel = 0,
    Parent = sidebar,
})

local tabList = new("ScrollingFrame", {
    Position = UDim2.fromOffset(8, 10),
    Size = UDim2.new(1, -16, 1, -72),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 0,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(),
    Parent = sidebar,
}, {
    new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
})

-- Карточка игрока внизу
local userCard = new("Frame", {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 8, 1, -10),
    Size = UDim2.new(1, -16, 0, 46),
    BackgroundColor3 = C.Card,
    Parent = sidebar,
}, { corner(12), stroke(C.White, 0.93, 1) })

local avatar = new("ImageLabel", {
    Position = UDim2.fromOffset(7, 7),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = C.Item,
    Image = "",
    Parent = userCard,
}, { corner(16) })
local userName = new("TextLabel", {
    Position = UDim2.fromOffset(46, 7),
    Size = UDim2.new(1, -52, 0, 16),
    BackgroundTransparency = 1,
    Text = player.DisplayName,
    TextColor3 = C.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = userCard,
})
local userSub = new("TextLabel", {
    Position = UDim2.fromOffset(46, 23),
    Size = UDim2.new(1, -52, 0, 14),
    BackgroundTransparency = 1,
    Text = "@" .. player.Name,
    TextColor3 = C.Sub,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = userCard,
})

local thumbCache = {}
local function loadThumb(userId, imageLabel)
    if thumbCache[userId] then
        imageLabel.Image = thumbCache[userId]
        return
    end
    task.spawn(function()
        local ok, url = pcall(function()
            return Players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
        end)
        if ok and url then
            thumbCache[userId] = url
            if imageLabel.Parent then
                imageLabel.Image = url
            end
        end
    end)
end
loadThumb(player.UserId, avatar)

-- Область контента
local content = new("Frame", {
    Name = "Content",
    Position = UDim2.fromOffset(156, TOP_H),
    Size = UDim2.new(1, -156, 1, -TOP_H),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    Parent = main,
})

-- Кнопка-открывалка (три полоски, рисуются фреймами)
local openBtn = new("TextButton", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 6),
    Size = UDim2.fromOffset(46, 32),
    BackgroundColor3 = C.Card,
    Text = "",
    AutoButtonColor = false,
    ZIndex = 6,
    Parent = gui,
}, { corner(10), stroke(C.White, 0.85, 1) })
for i = 1, 3 do
    new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, (i - 2) * 6),
        Size = UDim2.fromOffset(18, 2),
        BackgroundColor3 = C.Text,
        BorderSizePixel = 0,
        ZIndex = 7,
        Parent = openBtn,
    }, { corner(1) })
end

-- Открыть / закрыть меню с анимацией
local menuOpen = true
local allUiHidden = false
local function setMenu(open)
    menuOpen = open
    if open then
        window.Visible = true
        animScale.Scale = 0.92
        tween(animScale, { Scale = 1 }, 0.22, Enum.EasingStyle.Back)
    else
        tween(animScale, { Scale = 0.92 }, 0.12)
        task.delay(0.13, function()
            if not menuOpen then
                window.Visible = false
            end
        end)
    end
end

-- Полностью скрывает интерфейс NOVA. Вернуть его можно клавишей Menu (RightShift по умолчанию).
local function hideAllNovaUI()
    allUiHidden = true
    gui.Enabled = false
end

local function showAllNovaUI()
    allUiHidden = false
    gui.Enabled = true
    setMenu(true)
end

openBtn.Activated:Connect(function()
    setMenu(not menuOpen)
end)
closeBtn.Activated:Connect(function()
    setMenu(false)
end)

----------------------------------------------------------------------
-- UI: ВКЛАДКИ И СТРАНИЦЫ
----------------------------------------------------------------------
local pages = {}
local tabParts = {}
local currentTab

local function makePage(name)
    local page = new("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(),
        Visible = false,
        Parent = content,
    }, {
        new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
        new("UIPadding", {
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 14),
        }),
    })
    bindTheme(function()
        page.ScrollBarImageColor3 = Theme.A
    end)
    pages[name] = page
    return page
end

local function selectTab(name)
    currentTab = name
    for pageName, page in pages do
        if pageName == name then
            if not page.Visible then
                page.Position = UDim2.fromOffset(16, 0)
                page.Visible = true
                tween(page, { Position = UDim2.fromOffset(0, 0) }, 0.25)
            end
        else
            page.Visible = false
        end
    end
    for tabName, parts in tabParts do
        local active = tabName == name
        tween(parts.glow, { BackgroundTransparency = active and 0.8 or 1 })
        tween(parts.bar, { BackgroundTransparency = active and 0 or 1 })
        tween(parts.text, { TextColor3 = active and C.Text or C.Sub })
        tween(parts.btn, { BackgroundTransparency = 1 })
    end
end

local function makeTab(name, icon, label)
    local btn = new("TextButton", {
        Name = name,
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = nextOrder(),
        Parent = tabList,
    }, { corner(10) })

    local glow = new("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 1,
        Parent = btn,
    }, { corner(10) })
    local glowGrad = new("UIGradient", { Rotation = 0, Parent = glow })

    local bar = new("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(3, 18),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = btn,
    }, { corner(2) })
    local barGrad = new("UIGradient", { Rotation = 90, Parent = bar })

    bindTheme(function()
        glowGrad.Color = themeSeq()
        barGrad.Color = themeSeq()
    end)

    local iconLabel = new("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 22, 0.5, 0),
        Size = UDim2.fromOffset(24, 24),
        BackgroundTransparency = 1,
        Text = icon,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 16,
        Parent = btn,
    })
    local textLabel = new("TextLabel", {
        Position = UDim2.fromOffset(42, 0),
        Size = UDim2.new(1, -46, 1, 0),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = C.Sub,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = btn,
    })

    tabParts[name] = { btn = btn, glow = glow, bar = bar, icon = iconLabel, text = textLabel }

    btn.Activated:Connect(function()
        selectTab(name)
    end)
    btn.MouseEnter:Connect(function()
        if currentTab ~= name then
            tween(btn, { BackgroundTransparency = 0.6 })
        end
    end)
    btn.MouseLeave:Connect(function()
        tween(btn, { BackgroundTransparency = 1 })
    end)
end

----------------------------------------------------------------------
-- UI: КОМПОНЕНТЫ
----------------------------------------------------------------------
local function makeCard(page, title)
    local card = new("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = C.Card,
        LayoutOrder = nextOrder(),
        Parent = page,
    }, {
        corner(12),
        stroke(C.White, 0.93, 1),
        new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
        padding(10),
    })
    local label = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.A,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = nextOrder(),
        Parent = card,
    })
    bindTheme(function()
        label.TextColor3 = Theme.A
    end)
    return card, label
end

local function infoText(parent, text)
    return new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = C.Sub,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        LayoutOrder = nextOrder(),
        Parent = parent,
    })
end

local function makeToggle(parent, label, key, opts, extra)
    opts = opts or {}
    local hasDesc = opts.desc ~= nil
    local reserve = opts.bind and 120 or 74

    local row = new("TextButton", {
        Size = UDim2.new(1, 0, 0, hasDesc and 48 or 40),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 0.3,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = nextOrder(),
        Parent = parent,
    }, { corner(9) })

    new("TextLabel", {
        Position = UDim2.fromOffset(12, hasDesc and 7 or 0),
        Size = hasDesc and UDim2.new(1, -reserve, 0, 18) or UDim2.new(1, -reserve, 1, 0),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = row,
    })
    if hasDesc then
        new("TextLabel", {
            Position = UDim2.fromOffset(12, 25),
            Size = UDim2.new(1, -reserve, 0, 14),
            BackgroundTransparency = 1,
            Text = opts.desc,
            TextColor3 = C.Sub,
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = row,
        })
    end

    if opts.bind then
        local chip = new("Frame", {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -64, 0.5, 0),
            Size = UDim2.fromOffset(0, 22),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = C.Card,
            Parent = row,
        }, { corner(6), stroke(C.White, 0.9, 1), padding(8, 0) })
        local chipLabel = new("TextLabel", {
            Size = UDim2.fromOffset(0, 22),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            Text = keyLabel(CONFIG.Keys[opts.bind]),
            TextColor3 = C.Sub,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            Parent = chip,
        })
        registerChip(opts.bind, chipLabel)
    end

    local track = new("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(44, 24),
        BackgroundColor3 = C.Off,
        Parent = row,
    }, { corner(12) })
    local fillOn = new("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = C.White,
        BackgroundTransparency = 1,
        Parent = track,
    }, { corner(12) })
    local fillGrad = new("UIGradient", { Parent = fillOn })
    bindTheme(function()
        fillGrad.Color = themeSeq()
    end)
    local knob = new("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = C.White,
        Parent = track,
    }, { corner(9) })

    local function knobPos(v)
        return v and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
    end

    Setters[key] = function(v, silent)
        State[key] = v
        tween(fillOn, { BackgroundTransparency = v and 0 or 1 }, 0.2)
        tween(knob, { Position = knobPos(v) }, 0.22, Enum.EasingStyle.Back)
        if extra then
            extra(v)
        end
        if not silent then
            notify(label .. (v and ": ВКЛ" or ": ВЫКЛ"), v and "on" or "off")
        end
    end

    row.Activated:Connect(function()
        Setters[key](not State[key])
    end)
    row.MouseEnter:Connect(function()
        tween(row, { BackgroundColor3 = C.ItemHover })
    end)
    row.MouseLeave:Connect(function()
        tween(row, { BackgroundColor3 = C.Item })
    end)

    fillOn.BackgroundTransparency = State[key] and 0 or 1
    knob.Position = knobPos(State[key])
    return row
end

local function makeSlider(parent, label, key, min, max, extra, step)
    step = step or 1
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 0.3,
        LayoutOrder = nextOrder(),
        Parent = parent,
    }, { corner(9) })

    new("TextLabel", {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -90, 0, 18),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = row,
    })

    -- значение можно вписать руками
    local valueBox = new("TextBox", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 6),
        Size = UDim2.fromOffset(56, 22),
        BackgroundColor3 = C.Card,
        Text = "",
        TextColor3 = Theme.A,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        ClearTextOnFocus = true,
        Parent = row,
    }, { corner(6), stroke(C.White, 0.92, 1) })

    local bar = new("Frame", {
        Position = UDim2.fromOffset(12, 40),
        Size = UDim2.new(1, -24, 0, 6),
        BackgroundColor3 = C.Off,
        Parent = row,
    }, { corner(3) })
    local fill = new("Frame", {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = C.White,
        BorderSizePixel = 0,
        Parent = bar,
    }, { corner(3) })
    local fillGrad = new("UIGradient", { Parent = fill })
    local knob = new("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = C.White,
        Parent = bar,
    }, { corner(8) })
    local knobStroke = new("UIStroke", { Thickness = 2, Parent = knob })

    bindTheme(function()
        fillGrad.Color = themeSeq()
        knobStroke.Color = Theme.A
        valueBox.TextColor3 = Theme.A
    end)

    local hit = new("TextButton", {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundTransparency = 1,
        Text = "",
        Parent = row,
    })

    local function fmt(v)
        if step < 0.1 then
            return string.format("%.2f", v)
        elseif step < 1 then
            return string.format("%.1f", v)
        end
        return tostring(math.floor(v + 0.5))
    end

    local function visual(v)
        local rel = math.clamp((v - min) / (max - min), 0, 1)
        fill.Size = UDim2.fromScale(rel, 1)
        knob.Position = UDim2.fromScale(rel, 0.5)
        valueBox.Text = fmt(v)
    end

    -- isReset = true: значение возвращается к стандартному (extra вызываем,
    -- только если пользователь реально менял ползунок)
    local function apply(v, isReset)
        if not isReset then
            v = math.floor(v / step + 0.5) * step
        end
        v = math.clamp(v, min, max)
        State[key] = v
        visual(v)
        if isReset then
            if Modified[key] then
                Modified[key] = nil
                if extra then
                    extra(v)
                end
            end
        else
            Modified[key] = true
            if extra then
                extra(v)
            end
        end
    end
    SliderSetters[key] = apply

    local scroller = parent:FindFirstAncestorOfClass("ScrollingFrame")

    local function setFromX(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        apply(min + (max - min) * rel)
    end

    hit.InputBegan:Connect(function(input)
        if isPress(input) then
            if scroller then
                scroller.ScrollingEnabled = false
            end
            tween(knob, { Size = UDim2.fromOffset(20, 20) }, 0.12)
            setFromX(input.Position.X)
            Drag.move = function(i)
                setFromX(i.Position.X)
            end
            Drag.finish = function()
                if scroller then
                    scroller.ScrollingEnabled = true
                end
                tween(knob, { Size = UDim2.fromOffset(16, 16) }, 0.12)
            end
        end
    end)

    valueBox.FocusLost:Connect(function()
        local n = tonumber(valueBox.Text)
        if n then
            apply(n)
        else
            visual(State[key])
        end
    end)

    visual(State[key])
    return row
end

local function buttonCore(parent, text, callback, style, size, order)
    style = style or "ghost"
    local baseColor = C.Item
    local hoverColor = C.ItemHover
    if style == "danger" then
        baseColor = Color3.fromRGB(66, 28, 40)
        hoverColor = Color3.fromRGB(104, 38, 56)
    elseif style == "primary" then
        baseColor = C.White
    end

    local btn = new("TextButton", {
        Size = size or UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = baseColor,
        BackgroundTransparency = style == "primary" and 0 or 0.3,
        Text = text,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        AutoButtonColor = false,
        LayoutOrder = order or nextOrder(),
        Parent = parent,
    }, { corner(9) })

    if style == "primary" then
        local g = new("UIGradient", { Parent = btn })
        bindTheme(function()
            g.Color = themeSeq()
        end)
    end

    btn.MouseEnter:Connect(function()
        if style == "primary" then
            tween(btn, { BackgroundTransparency = 0.15 })
        else
            tween(btn, { BackgroundColor3 = hoverColor, BackgroundTransparency = 0.1 })
        end
    end)
    btn.MouseLeave:Connect(function()
        if style == "primary" then
            tween(btn, { BackgroundTransparency = 0 })
        else
            tween(btn, { BackgroundColor3 = baseColor, BackgroundTransparency = 0.3 })
        end
    end)
    btn.Activated:Connect(callback)
    return btn
end

local function makeButton(parent, text, callback, style)
    return buttonCore(parent, text, callback, style)
end

-- несколько кнопок в один ряд: defs = { {"Текст", функция, "стиль"}, ... }
local function makeButtonRow(parent, defs)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
        Parent = parent,
    }, {
        new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    local n = #defs
    for i, d in defs do
        buttonCore(row, d[1], d[2], d[3], UDim2.new(1 / n, -(6 * (n - 1)) / n, 1, 0), i)
    end
    return row
end

-- маленькая кнопка внутри строки списка (прижата к правому краю)
local function pillButton(parent, text, rightOffset, width, style, callback)
    local b = new("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -rightOffset, 0.5, 0),
        Size = UDim2.fromOffset(width, 28),
        BackgroundColor3 = style == "primary" and C.White or C.Card,
        Text = text,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        AutoButtonColor = false,
        Parent = parent,
    }, { corner(8) })
    if style == "primary" then
        new("UIGradient", { Color = themeSeq(), Parent = b })
    end
    b.Activated:Connect(callback)
    return b
end

-- поле ввода + кнопка. opts.keep - не очищать поле, opts.refocus - вернуть фокус
local function makeInput(parent, placeholder, buttonText, onSubmit, opts)
    opts = opts or {}
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
        Parent = parent,
    })
    local btnW = 92
    local box = new("TextBox", {
        Size = UDim2.new(1, -(btnW + 6), 1, 0),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 0.3,
        Text = "",
        PlaceholderText = placeholder,
        PlaceholderColor3 = C.Sub,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        Parent = row,
    }, { corner(9), padding(12, 0) })
    local btn = new("TextButton", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, btnW, 1, 0),
        BackgroundColor3 = C.White,
        Text = buttonText,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        AutoButtonColor = false,
        Parent = row,
    }, { corner(9) })
    local g = new("UIGradient", { Parent = btn })
    bindTheme(function()
        g.Color = themeSeq()
    end)

    local function submit()
        local text = box.Text
        if not opts.keep then
            box.Text = ""
        end
        onSubmit(text)
    end
    btn.Activated:Connect(submit)
    box.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            submit()
            if opts.refocus then
                box:CaptureFocus()
            end
        end
    end)
    return box
end

-- строка «подпись + текст, который можно выделить и скопировать»
local function makeSelectable(parent, label, getText)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 0.3,
        LayoutOrder = nextOrder(),
        Parent = parent,
    }, { corner(9) })
    new("TextLabel", {
        Position = UDim2.fromOffset(12, 6),
        Size = UDim2.new(1, -24, 0, 14),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = C.Sub,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = row,
    })
    local box = new("TextBox", {
        Position = UDim2.fromOffset(12, 24),
        Size = UDim2.new(1, -96, 0, 24),
        BackgroundColor3 = C.Card,
        Text = getText(),
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
        Parent = row,
    }, { corner(6), padding(8, 0) })
    local btn = new("TextButton", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 22),
        Size = UDim2.fromOffset(64, 28),
        BackgroundColor3 = C.Card,
        Text = "COPY",
        TextColor3 = C.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        AutoButtonColor = false,
        Parent = row,
    }, { corner(8) })
    local function refresh()
        box.Text = getText()
    end
    btn.Activated:Connect(function()
        refresh()
        box:CaptureFocus()
        box.CursorPosition = #box.Text + 1
        box.SelectionStart = 1
        notify("Текст выделен - нажми Ctrl+C", "info")
    end)
    return box, refresh
end

-- строка «название - значение» (значение обновляется через возвращённый label)
local function makeInfoRow(parent, label)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
        Parent = parent,
    })
    new("TextLabel", {
        Size = UDim2.new(0.45, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = C.Sub,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = row,
    })
    return new("TextLabel", {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.55, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "-",
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = row,
    })
end

-- смена горячей клавиши: нажми на строку, потом на нужную клавишу
local function makeKeybind(parent, label, keyName)
    local row = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 0.3,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = nextOrder(),
        Parent = parent,
    }, { corner(9) })
    new("TextLabel", {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -90, 1, 0),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = row,
    })
    local chip = new("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(0, 24),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = C.Card,
        Parent = row,
    }, { corner(6), stroke(C.White, 0.9, 1), padding(10, 0) })
    local chipLabel = new("TextLabel", {
        Size = UDim2.fromOffset(0, 24),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        Text = keyLabel(CONFIG.Keys[keyName]),
        TextColor3 = C.Sub,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        Parent = chip,
    })
    registerChip(keyName, chipLabel)

    row.Activated:Connect(function()
        refreshChips()
        Keybinding.waiting = { name = keyName }
        chipLabel.Text = "..."
        notify("Нажми клавишу (Esc - отмена)", "info")
    end)
    row.MouseEnter:Connect(function()
        tween(row, { BackgroundColor3 = C.ItemHover })
    end)
    row.MouseLeave:Connect(function()
        tween(row, { BackgroundColor3 = C.Item })
    end)
end

local function makeThemePicker(parent)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 64),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 0.3,
        LayoutOrder = nextOrder(),
        Parent = parent,
    }, { corner(9) })

    new("TextLabel", {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -24, 0, 18),
        BackgroundTransparency = 1,
        Text = "Цветовая тема",
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = row,
    })

    local holder = new("Frame", {
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 28),
        BackgroundTransparency = 1,
        Parent = row,
    }, {
        new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })

    local strokes = {}
    for i, t in Themes do
        local swatch = new("TextButton", {
            Size = UDim2.fromOffset(26, 26),
            BackgroundColor3 = C.White,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = i,
            Parent = holder,
        }, {
            corner(13),
            new("UIGradient", { Rotation = 45, Color = ColorSequence.new(t.A, t.B) }),
        })
        strokes[i] = new("UIStroke", {
            Color = C.White,
            Thickness = 2,
            Transparency = i == 1 and 0 or 1,
            Parent = swatch,
        })
        swatch.Activated:Connect(function()
            setTheme(t)
            for j, st in strokes do
                st.Transparency = j == i and 0 or 1
            end
            notify("Тема: " .. t.name, "info")
        end)
    end
end

----------------------------------------------------------------------
-- UI: КНОПКИ ВВЕРХ/ВНИЗ ДЛЯ ТЕЛЕФОНА
----------------------------------------------------------------------
flyPad = new("Frame", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -16, 0.5, 0),
    Size = UDim2.fromOffset(76, 130),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 4,
    Parent = gui,
}, {
    new("UIListLayout", {
        Padding = UDim.new(0, 10),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }),
})

local function padButton(text, setHeld)
    local b = new("TextButton", {
        Size = UDim2.fromOffset(72, 54),
        BackgroundColor3 = C.Card,
        BackgroundTransparency = 0.15,
        Text = text,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        AutoButtonColor = false,
        ZIndex = 4,
        Parent = flyPad,
    }, { corner(14), stroke(C.White, 0.85, 1) })
    b.InputBegan:Connect(function(input)
        if isPress(input) then
            setHeld(true)
            local conn
            conn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    setHeld(false)
                    conn:Disconnect()
                end
            end)
        end
    end)
end
padButton("ВВЕРХ", function(v)
    Fly.up = v
end)
padButton("ВНИЗ", function(v)
    Fly.down = v
end)

----------------------------------------------------------------------
-- ВКЛАДКИ (порядок в боковой панели)
----------------------------------------------------------------------
makeTab("move", "🏃", "Движение")
makeTab("tp", "📍", "Телепорт")
makeTab("players", "👥", "Игроки")
makeTab("visual", "👁", "Визуал")
makeTab("interface", "🎨", "Интерфейс")
makeTab("combat", "🛡", "Выживание")
makeTab("aimtest", "◎", "Aim Test")
makeTab("tools", "🛠", "Инструменты")
makeTab("console", "⌨", "Консоль")
makeTab("settings", "⚙", "Настройки")

----------------------------------------------------------------------
-- СБРОС ВСЕХ НАСТРОЕК
----------------------------------------------------------------------
local function resetAll()
    local toggles = {
        "Fly", "Noclip", "Freeze", "Freecam", "CustomMove", "InfJump", "ClickTP",
        "ESP", "Tracers", "Fullbright", "NoFog", "Crosshair", "HUD", "Inspector", "AntiAFK", "AimCircle",
        "AutoUseHealing", "AutoEquipBest",
    }
    for _, key in toggles do
        if State[key] and Setters[key] then
            Setters[key](false, true)
        end
    end
    if State.ESPNames ~= Defaults.ESPNames and Setters.ESPNames then
        Setters.ESPNames(Defaults.ESPNames, true)
    end
    local sliders = {
        "FlySpeed", "WalkSpeed", "JumpPower", "Gravity", "FOV", "TimeOfDay",
        "ESPDistance", "FreecamSpeed", "CamMaxZoom",
    }
    for _, key in sliders do
        local setter = SliderSetters[key]
        if setter then
            setter(Defaults[key], true)
        end
    end
    notify("Все настройки сброшены", "info")
end

----------------------------------------------------------------------
-- СТРАНИЦА: ДВИЖЕНИЕ
----------------------------------------------------------------------
do
    local page = makePage("move")

    local flyCard = makeCard(page, "ПОЛЁТ И КОЛЛИЗИИ")
    makeToggle(flyCard, "Полёт", "Fly", { desc = "WASD / стик + Space, Ctrl", bind = "Fly" }, function(v)
        if v then
            Fly.start()
        else
            Fly.stop()
        end
        updateFlyPad()
    end)
    makeSlider(flyCard, "Скорость полёта", "FlySpeed", 10, 300)
    makeToggle(flyCard, "Ноклип", "Noclip", { desc = "Проходить сквозь стены", bind = "Noclip" }, function(v)
        if not v then
            Noclip.restore()
        end
    end)
    makeToggle(flyCard, "Заморозить персонажа", "Freeze", { desc = "Закрепить на месте (Anchored)" }, function()
        applyAnchor()
    end)

    local charCard = makeCard(page, "ПЕРСОНАЖ")
    makeToggle(charCard, "Своя скорость и прыжок", "CustomMove", { desc = "Использовать ползунки ниже" }, Misc.setCustomMove)
    makeSlider(charCard, "Скорость бега", "WalkSpeed", 8, 250)
    makeSlider(charCard, "Сила прыжка", "JumpPower", 20, 400)
    local function preset(speed)
        return function()
            SliderSetters.WalkSpeed(speed)
            if not State.CustomMove then
                Setters.CustomMove(true, true)
            end
            notify("Скорость: " .. speed, "info")
        end
    end
    makeButtonRow(charCard, {
        { "16", preset(16) },
        { "50", preset(50) },
        { "100", preset(100) },
        { "200", preset(200) },
    })
    makeToggle(charCard, "Бесконечный прыжок", "InfJump", { desc = "Прыгать прямо в воздухе" })
    makeToggle(charCard, "Click TP", "ClickTP", { desc = "Ctrl + клик по земле" })
    makeSlider(charCard, "Гравитация", "Gravity", 0, 400, function(v)
        workspace.Gravity = v
    end)
end

----------------------------------------------------------------------
-- СТРАНИЦА: ТЕЛЕПОРТ
----------------------------------------------------------------------
do
    local page = makePage("tp")

    local card = makeCard(page, "ТЕЛЕПОРТ")
    makeButtonRow(card, {
        {
            "НАЗАД",
            function()
                Tele.goBack()
            end,
        },
        {
            "НА СПАВН",
            function()
                Tele.toSpawn()
            end,
        },
    })
    makeInput(card, "X, Y, Z  (например 0, 50, 0)", "ТЕЛЕПОРТ", function(text)
        local v = parseVec(text)
        if v then
            Tele.toPos(v)
        else
            notify("Формат: X, Y, Z", "warn")
        end
    end, { keep = true })
    makeSelectable(card, "Моя позиция (COPY, затем Ctrl+C)", function()
        local root = getRoot()
        return root and fmtVec(root.Position) or "-"
    end)

    local pointsCard = makeCard(page, "СОХРАНЁННЫЕ ТОЧКИ")
    makeInput(pointsCard, "Название точки", "СОХРАНИТЬ", function(text)
        Tele.save((string.match(text, "^%s*(.-)%s*$")))
    end)
    local pointsHolder = new("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
        Parent = pointsCard,
    }, {
        new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    Hooks.rebuildPoints = function()
        for _, child in pointsHolder:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end
        if #Tele.points == 0 then
            new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                Text = "Точек пока нет - сохрани текущую позицию",
                TextColor3 = C.Sub,
                Font = Enum.Font.Gotham,
                TextSize = 12,
                Parent = pointsHolder,
            })
            return
        end
        for i, p in Tele.points do
            local row = new("Frame", {
                Size = UDim2.new(1, 0, 0, 46),
                BackgroundColor3 = C.Item,
                BackgroundTransparency = 0.3,
                LayoutOrder = i,
                Parent = pointsHolder,
            }, { corner(10) })
            new("TextLabel", {
                Position = UDim2.fromOffset(12, 6),
                Size = UDim2.new(1, -110, 0, 18),
                BackgroundTransparency = 1,
                Text = p.name,
                TextColor3 = C.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = row,
            })
            new("TextLabel", {
                Position = UDim2.fromOffset(12, 25),
                Size = UDim2.new(1, -110, 0, 14),
                BackgroundTransparency = 1,
                Text = fmtVec(p.cf.Position),
                TextColor3 = C.Sub,
                Font = Enum.Font.Gotham,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = row,
            })
            pillButton(row, "TP", 50, 40, "primary", function()
                if Tele.go(p.cf + Vector3.new(0, 2, 0)) then
                    notify("Телепорт: " .. p.name, "info")
                end
            end)
            pillButton(row, "×", 8, 34, "ghost", function()
                table.remove(Tele.points, i)
                Hooks.rebuildPoints()
            end)
        end
    end
    Hooks.rebuildPoints()
end

----------------------------------------------------------------------
-- СТРАНИЦА: ИГРОКИ
----------------------------------------------------------------------
do
    local page = makePage("players")
    local card, title = makeCard(page, "ИГРОКИ")
    local playerFilter = ""
    local PlayerRows = {}

    local search = new("TextBox", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = C.Item,
        BackgroundTransparency = 0.3,
        Text = "",
        PlaceholderText = "Поиск по нику...",
        PlaceholderColor3 = C.Sub,
        TextColor3 = C.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        LayoutOrder = nextOrder(),
        Parent = card,
    }, { corner(9), padding(12, 0) })

    local holder = new("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
        Parent = card,
    }, {
        new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    local controlCard = makeCard(page, "УПРАВЛЕНИЕ С СОГЛАСИЯ")
    local controlStatus = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundTransparency = 1,
        Text = "Выбери игрока и включи наблюдение.",
        TextColor3 = C.Sub,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = controlCard,
    })
    local controlButton = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = C.White,
        Text = "ЗАПРОСИТЬ УПРАВЛЕНИЕ",
        TextColor3 = C.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        AutoButtonColor = false,
        Parent = controlCard,
    }, { corner(10) })
    new("UIGradient", { Color = themeSeq(), Parent = controlButton })
    controlButton.Activated:Connect(function()
        if not ControlRemote then
            notify("Серверный модуль не установлен", "warn")
            return
        end
        if RemoteControl.active then
            ControlRemote:FireServer("Stop")
            return
        end
        if not Spec.target then
            notify("Сначала выбери игрока и нажми «ВИД»", "warn")
            return
        end
        ControlRemote:FireServer("Request", Spec.target.UserId)
        controlStatus.Text = "Запрос отправлен: " .. Spec.target.DisplayName .. ". Ждём согласия."
        notify("Запрос отправлен игроку", "info")
    end)
    if ControlRemote then
        ControlRemote.OnClientEvent:Connect(function(action, data)
            if action == "Granted" then
                RemoteControl.active = true
                RemoteControl.target = data and data.name or "игрок"
                controlButton.Text = "ЗАВЕРШИТЬ УПРАВЛЕНИЕ"
                controlStatus.Text = "Управление разрешено: " .. RemoteControl.target .. ". WASD / стик — движение."
                notify("Игрок разрешил управление", "on")
            elseif action == "Denied" then
                controlStatus.Text = "Игрок отклонил запрос."
                notify("Игрок отказал в управлении", "warn")
            elseif action == "Stopped" then
                RemoteControl.active = false
                RemoteControl.target = nil
                controlButton.Text = "ЗАПРОСИТЬ УПРАВЛЕНИЕ"
                controlStatus.Text = "Сеанс управления завершён."
                notify("Управление завершено", "info")
            elseif action == "Info" then
                controlStatus.Text = tostring(data or "")
            end
        end)
    end

    task.spawn(function()
        while gui and gui.Parent do
            task.wait(0.08)
            if RemoteControl.active and ControlRemote and UserInputService:GetFocusedTextBox() == nil then
                local mv = getMoveVector()
                local cf = camera.CFrame
                local dir = cf.RightVector * mv.X - cf.LookVector * mv.Z
                dir = Vector3.new(dir.X, 0, dir.Z)
                if dir.Magnitude > 1 then dir = dir.Unit end
                ControlRemote:FireServer("Input", dir)
            end
        end
    end)

    Hooks.rebuildPlayers = function()
        for _, child in holder:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end
        table.clear(PlayerRows)

        local list = Players:GetPlayers()
        table.sort(list, function(a, b)
            return string.lower(a.DisplayName) < string.lower(b.DisplayName)
        end)
        title.Text = "ИГРОКИ  ·  " .. math.max(#list - 1, 0)

        local shown = 0
        for _, plr in list do
            local haystack = string.lower(plr.DisplayName .. " " .. plr.Name)
            if plr ~= player and (playerFilter == "" or string.find(haystack, playerFilter, 1, true)) then
                shown += 1
                local row = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 52),
                    BackgroundColor3 = C.Item,
                    BackgroundTransparency = 0.3,
                    LayoutOrder = shown,
                    Parent = holder,
                }, { corner(10) })

                local pic = new("ImageLabel", {
                    Position = UDim2.fromOffset(8, 8),
                    Size = UDim2.fromOffset(36, 36),
                    BackgroundColor3 = C.Card,
                    Image = "",
                    Parent = row,
                }, { corner(18) })
                loadThumb(plr.UserId, pic)

                new("TextLabel", {
                    Position = UDim2.fromOffset(54, 9),
                    Size = UDim2.new(1, -214, 0, 18),
                    BackgroundTransparency = 1,
                    Text = plr.DisplayName,
                    TextColor3 = C.Text,
                    Font = Enum.Font.GothamBold,
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })
                PlayerRows[plr] = new("TextLabel", {
                    Position = UDim2.fromOffset(54, 27),
                    Size = UDim2.new(1, -214, 0, 14),
                    BackgroundTransparency = 1,
                    Text = "@" .. plr.Name,
                    TextColor3 = C.Sub,
                    Font = Enum.Font.Gotham,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })

                local watching = Spec.target == plr
                pillButton(row, "TP", 118, 36, "ghost", function()
                    Tele.toPlayer(plr)
                end)
                pillButton(row, "ИНФО", 60, 52, "ghost", function()
                    local ok = pcall(function()
                        GuiService:InspectPlayerFromUserId(plr.UserId)
                    end)
                    if not ok then
                        notify("Осмотр профиля недоступен", "warn")
                    end
                end)
                pillButton(row, watching and "СТОП" or "ВИД", 8, 46, watching and "primary" or "ghost", function()
                    Spec.toggle(plr)
                end)
            end
        end

        if shown == 0 then
            new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundTransparency = 1,
                Text = #list <= 1 and "Других игроков на сервере нет" or "Никого не найдено",
                TextColor3 = C.Sub,
                Font = Enum.Font.Gotham,
                TextSize = 13,
                Parent = holder,
            })
        end
    end

    -- дистанции до игроков (вызывается раз в секунду, пока вкладка открыта)
    Hooks.playersRefresh = function()
        local myRoot = getRoot()
        for plr, lbl in PlayerRows do
            if lbl.Parent then
                local root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                local text = "@" .. plr.Name
                if root and myRoot then
                    text ..= "  ·  " .. math.floor((root.Position - myRoot.Position).Magnitude) .. " m"
                end
                lbl.Text = text
            end
        end
    end

    search:GetPropertyChangedSignal("Text"):Connect(function()
        playerFilter = string.lower(search.Text)
        Hooks.rebuildPlayers()
    end)
    Players.PlayerAdded:Connect(function()
        task.delay(0.2, Hooks.rebuildPlayers)
    end)
    Players.PlayerRemoving:Connect(function()
        task.delay(0.2, Hooks.rebuildPlayers)
    end)
    -- при смене темы перерисовываем список (кнопки с градиентом)
    bindTheme(function()
        Hooks.rebuildPlayers()
    end)
end

----------------------------------------------------------------------
-- СТРАНИЦА: ВИЗУАЛ
----------------------------------------------------------------------
do
    local page = makePage("visual")

    local espCard = makeCard(page, "ESP")
    makeToggle(espCard, "ESP игроков", "ESP", { desc = "Подсветка сквозь стены" }, function()
        ESP.refresh()
    end)
    makeToggle(espCard, "Имена и здоровье", "ESPNames", { desc = "Ник, дистанция и HP" }, function(v)
        for _, data in ESP.data do
            data.billboard.Enabled = v
        end
    end)
    makeToggle(espCard, "Линии к игрокам", "Tracers", { desc = "Tracers от низа экрана" }, function(v)
        for _, data in ESP.data do
            data.line.Visible = v and State.ESP
        end
    end)
    makeSlider(espCard, "Дальность ESP", "ESPDistance", 50, 5000)

    local camCard = makeCard(page, "КАМЕРА")
    makeToggle(camCard, "Свободная камера", "Freecam", { desc = "Летай камерой, персонаж стоит", bind = "Freecam" }, function(v)
        if v then
            Free.start()
        else
            Free.stop()
        end
        updateFlyPad()
    end)
    makeSlider(camCard, "Скорость камеры", "FreecamSpeed", 5, 300)
    makeSlider(camCard, "Поле зрения (FOV)", "FOV", 30, 120, function(v)
        camera.FieldOfView = v
    end)
    makeToggle(camCard, "Прицел", "Crosshair", { desc = "Точка-прицел в центре экрана" }, function(v)
        crosshair.Visible = v
    end)

    local envCard = makeCard(page, "ОКРУЖЕНИЕ")
    makeToggle(envCard, "Fullbright", "Fullbright", { desc = "Убрать темноту и тени" }, Env.setFullbright)
    makeToggle(envCard, "Убрать туман", "NoFog", { desc = "Туман и дымку (Atmosphere)" }, Env.setNoFog)
    makeSlider(envCard, "Время суток", "TimeOfDay", 0, 24, function(v)
        Lighting.ClockTime = v
    end, 0.1)
end

----------------------------------------------------------------------
-- СТРАНИЦА: ИНТЕРФЕЙС (локальная настройка окружения и эффектов)
----------------------------------------------------------------------
do
    local page = makePage("interface")
    local interfaceState = { snapshot = nil, atmosphere = nil }
    local effectNames = { "NovaBloom", "NovaBlur", "NovaColor", "NovaSunRays" }

    local function rememberLighting()
        if interfaceState.snapshot then return end
        interfaceState.snapshot = {
            Brightness = Lighting.Brightness,
            ExposureCompensation = Lighting.ExposureCompensation,
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            ColorShift_Top = Lighting.ColorShift_Top,
            ColorShift_Bottom = Lighting.ColorShift_Bottom,
            FogColor = Lighting.FogColor,
            FogStart = Lighting.FogStart,
            FogEnd = Lighting.FogEnd,
            ClockTime = Lighting.ClockTime,
        }
        local atm = Lighting:FindFirstChildOfClass("Atmosphere")
        if atm then interfaceState.atmosphere = atm:Clone() end
    end

    local function effect(className, name)
        local obj = Lighting:FindFirstChild(name)
        if obj and obj.ClassName == className then return obj end
        if obj then obj:Destroy() end
        obj = Instance.new(className)
        obj.Name = name
        obj.Parent = Lighting
        return obj
    end

    local function atmosphere()
        local atm = Lighting:FindFirstChild("NovaLocalAtmosphere")
        if atm and atm:IsA("Atmosphere") then return atm end
        atm = Instance.new("Atmosphere")
        atm.Name = "NovaLocalAtmosphere"
        atm.Parent = Lighting
        return atm
    end

    local function applyPreset(name)
        rememberLighting()
        local atm = atmosphere()
        if name == "DARK" then
            Lighting.ClockTime = 0
            Lighting.Brightness = 0.55
            Lighting.ExposureCompensation = -0.65
            Lighting.Ambient = Color3.fromRGB(18, 20, 35)
            Lighting.OutdoorAmbient = Color3.fromRGB(12, 14, 28)
            Lighting.FogColor = Color3.fromRGB(9, 12, 25)
            Lighting.FogStart, Lighting.FogEnd = 0, 650
            atm.Color = Color3.fromRGB(65, 75, 125)
            atm.Decay = Color3.fromRGB(15, 20, 45)
            atm.Density, atm.Haze, atm.Glare = 0.32, 1.2, 0
        elseif name == "NIGHT" then
            Lighting.ClockTime = 1
            Lighting.Brightness = 1
            Lighting.ExposureCompensation = -0.25
            Lighting.Ambient = Color3.fromRGB(45, 55, 90)
            Lighting.OutdoorAmbient = Color3.fromRGB(30, 38, 70)
            atm.Color = Color3.fromRGB(115, 135, 190)
            atm.Density, atm.Haze, atm.Glare = 0.18, 0.7, 0
        elseif name == "CYBER" then
            Lighting.ClockTime = 0
            Lighting.Brightness = 1.35
            Lighting.ExposureCompensation = 0.05
            Lighting.Ambient = Color3.fromRGB(35, 15, 65)
            Lighting.OutdoorAmbient = Color3.fromRGB(15, 35, 65)
            Lighting.ColorShift_Top = Color3.fromRGB(70, 25, 130)
            Lighting.ColorShift_Bottom = Color3.fromRGB(0, 95, 125)
            atm.Color = Color3.fromRGB(130, 65, 180)
            atm.Decay = Color3.fromRGB(20, 95, 145)
            atm.Density, atm.Haze, atm.Glare = 0.28, 1.5, 0.1
        elseif name == "SPACE" then
            Lighting.ClockTime = 0
            Lighting.Brightness = 0.35
            Lighting.ExposureCompensation = -0.9
            Lighting.Ambient = Color3.fromRGB(8, 8, 22)
            Lighting.OutdoorAmbient = Color3.fromRGB(5, 5, 18)
            Lighting.FogColor = Color3.fromRGB(5, 5, 18)
            Lighting.FogStart, Lighting.FogEnd = 0, 420
            atm.Color = Color3.fromRGB(35, 45, 100)
            atm.Decay = Color3.fromRGB(8, 10, 35)
            atm.Density, atm.Haze, atm.Glare = 0.38, 2, 0
        end
        local cc = effect("ColorCorrectionEffect", "NovaColor")
        cc.Enabled = true
        cc.Saturation = 0.2
        cc.Contrast = 0.12
        local bloom = effect("BloomEffect", "NovaBloom")
        bloom.Enabled = true
        bloom.Intensity, bloom.Size, bloom.Threshold = 0.25, 24, 1.1
    end

    local function restoreInterface()
        if interfaceState.snapshot then
            for prop, value in pairs(interfaceState.snapshot) do
                pcall(function() Lighting[prop] = value end)
            end
            interfaceState.snapshot = nil
        end
        local localAtm = Lighting:FindFirstChild("NovaLocalAtmosphere")
        if localAtm then localAtm:Destroy() end
        if interfaceState.atmosphere then
            local old = Lighting:FindFirstChildOfClass("Atmosphere")
            if old then old:Destroy() end
            interfaceState.atmosphere.Parent = Lighting
            interfaceState.atmosphere = nil
        end
        for _, name in effectNames do
            local obj = Lighting:FindFirstChild(name)
            if obj then obj:Destroy() end
        end
        SliderSetters.InterfaceBrightness(1.2, true)
        SliderSetters.InterfaceExposure(-0.2, true)
        SliderSetters.InterfaceFog(0.25, true)
        SliderSetters.InterfaceBloom(0.25, true)
        SliderSetters.InterfaceBlur(0, true)
        SliderSetters.InterfaceSaturation(0.15, true)
        SliderSetters.InterfaceContrast(0.1, true)
        notify("Локальные эффекты сброшены", "info")
    end

    infoText(makeCard(page, "ЛОКАЛЬНЫЕ ПРЕСЕТЫ"), "Эти изменения относятся только к твоему клиенту. Они не меняют серверные настройки и не гарантируют одинаковый вид другим игрокам.")
    local presetCard = makeCard(page, "СТИЛИ ОКРУЖЕНИЯ")
    makeButtonRow(presetCard, {
        { "DARK", function() applyPreset("DARK") end, "primary" },
        { "NIGHT", function() applyPreset("NIGHT") end, "ghost" },
    })
    makeButtonRow(presetCard, {
        { "CYBERPUNK", function() applyPreset("CYBER") end, "ghost" },
        { "SPACE", function() applyPreset("SPACE") end, "ghost" },
    })
    makeButton(presetCard, "СБРОСИТЬ ЛОКАЛЬНЫЙ ВИД", restoreInterface, "ghost")

    local lightCard = makeCard(page, "СВЕТ И НЕБО")
    makeSlider(lightCard, "Яркость окружения", "InterfaceBrightness", 0, 5, function(v)
        rememberLighting(); Lighting.Brightness = v
    end, 0.05)
    makeSlider(lightCard, "Экспозиция", "InterfaceExposure", -2, 2, function(v)
        rememberLighting(); Lighting.ExposureCompensation = v
    end, 0.05)
    makeSlider(lightCard, "Плотность атмосферы", "InterfaceFog", 0, 1, function(v)
        rememberLighting(); atmosphere().Density = v
    end, 0.01)

    local fxCard = makeCard(page, "ПОСТОБРАБОТКА")
    makeSlider(fxCard, "Bloom — свечение", "InterfaceBloom", 0, 3, function(v)
        local obj = effect("BloomEffect", "NovaBloom")
        obj.Enabled = v > 0; obj.Intensity = v; obj.Size = 24; obj.Threshold = 1
    end, 0.05)
    makeSlider(fxCard, "Blur — размытие", "InterfaceBlur", 0, 56, function(v)
        local obj = effect("BlurEffect", "NovaBlur")
        obj.Enabled = v > 0; obj.Size = v
    end, 1)
    makeSlider(fxCard, "Насыщенность цвета", "InterfaceSaturation", -1, 1, function(v)
        local obj = effect("ColorCorrectionEffect", "NovaColor")
        obj.Enabled = true; obj.Saturation = v
    end, 0.05)
    makeSlider(fxCard, "Контрастность", "InterfaceContrast", -1, 1, function(v)
        local obj = effect("ColorCorrectionEffect", "NovaColor")
        obj.Enabled = true; obj.Contrast = v
    end, 0.05)
    makeToggle(fxCard, "Лучи солнца", "NovaSunRaysEnabled", { desc = "Локальный SunRaysEffect" }, function(v)
        local obj = effect("SunRaysEffect", "NovaSunRays")
        obj.Enabled = v; obj.Intensity = 0.08; obj.Spread = 0.8
    end)

    local noteCard = makeCard(page, "ВАЖНО")
    infoText(noteCard, "Настройки не подменяют игровые права и не перемещают других игроков. Некоторые эффекты зависят от графики, типа освещения и ограничений клиента. При выходе из игры Roblox восстановит исходное окружение.")
end

----------------------------------------------------------------------
-- СТРАНИЦА: ВЫЖИВАНИЕ (только предметы, уже выданные игрой)
----------------------------------------------------------------------
do
    local page = makePage("combat")
    local healCard = makeCard(page, "АВТОМАТИЧЕСКОЕ ЛЕЧЕНИЕ")
    infoText(healCard, "При потере HP панель попробует активировать лечебный Tool, который уже находится в твоём Backpack или персонаже. Если игра лечит только через серверную логику, решение остаётся за сервером.")

    local healingBusy = false
    local lastHealAttempt = 0
    local function findHealingTool()
        local backpack = player:FindFirstChildOfClass("Backpack")
        local containers = { getChar(), backpack }
        for _, container in containers do
            if container then
                for _, item in container:GetChildren() do
                    if item:IsA("Tool") then
                        local n = string.lower(item.Name)
                        if string.find(n, "heal") or string.find(n, "med") or string.find(n, "bandage")
                            or string.find(n, "potion") or string.find(n, " апт") or string.find(n, "бинт")
                            or string.find(n, "леч") then
                            return item
                        end
                    end
                end
            end
        end
        return nil
    end

    local function tryHeal()
        if not State.AutoUseHealing or healingBusy or os.clock() - lastHealAttempt < 1.2 then return end
        local hum = getHum()
        if not hum or hum.Health <= 0 or hum.Health >= hum.MaxHealth then return end
        local tool = findHealingTool()
        if not tool then return end
        lastHealAttempt = os.clock()
        healingBusy = true
        task.spawn(function()
            pcall(function()
                local character = getChar()
                local backpack = player:FindFirstChildOfClass("Backpack")
                if character and tool.Parent == backpack then
                    local currentHum = character:FindFirstChildOfClass("Humanoid")
                    if currentHum then currentHum:EquipTool(tool) end
                end
                task.wait(0.12)
                if tool.Parent then tool:Activate() end
            end)
            task.wait(0.45)
            healingBusy = false
        end)
    end

    makeToggle(healCard, "Автоиспользование аптечек", "AutoUseHealing", { desc = "Пробует лечиться при получении урона" })
    makeButton(healCard, "ИСПОЛЬЗОВАТЬ ЛЕЧЕБНЫЙ ПРЕДМЕТ", function()
        lastHealAttempt = 0
        tryHeal()
        notify(findHealingTool() and "Попытка использовать лечебный предмет" or "Лечебный Tool в инвентаре не найден", "info")
    end, "ghost")

    local weaponCard = makeCard(page, "ЛУЧШЕЕ ДОСТУПНОЕ ОРУЖИЕ")
    infoText(weaponCard, "Автовыбор ищет оружие только среди Tool, уже выданных тебе игрой. Он не может выдать оружие из серверного хранилища или повысить урон на сервере.")

    local function weaponScore(tool)
        local score = 0
        for _, key in { "Damage", "DamagePerShot", "Power", "WeaponLevel", "Level" } do
            local value = tool:GetAttribute(key)
            if typeof(value) == "number" then score += value * 100 end
        end
        local n = string.lower(tool.Name)
        local tiers = { "mythic", "legendary", "ultimate", "god", "divine", "epic", "rare", "common" }
        for i, tier in tiers do
            if string.find(n, tier) then score += (#tiers - i + 1) * 1000; break end
        end
        local digits = string.match(n, "%d+")
        if digits then score += tonumber(digits) or 0 end
        return score
    end

    local function equipBestWeapon()
        local backpack = player:FindFirstChildOfClass("Backpack")
        local character = getChar()
        local hum = getHum()
        if not hum then notify("Персонаж ещё не готов", "warn"); return false end
        local best, bestScore = nil, -math.huge
        for _, container in { backpack, character } do
            if container then
                for _, item in container:GetChildren() do
                    if item:IsA("Tool") then
                        local n = string.lower(item.Name)
                        local looksLikeWeapon = item:GetAttribute("Damage") ~= nil or item:GetAttribute("DamagePerShot") ~= nil
                            or string.find(n, "sword") or string.find(n, "gun") or string.find(n, "rifle")
                            or string.find(n, "bow") or string.find(n, "weapon") or string.find(n, "меч")
                            or string.find(n, "пист") or string.find(n, "руж")
                        if looksLikeWeapon then
                            local score = weaponScore(item)
                            if score > bestScore then best, bestScore = item, score end
                        end
                    end
                end
            end
        end
        if not best then notify("Оружие в инвентаре не найдено", "warn"); return false end
        pcall(function() hum:EquipTool(best) end)
        notify("Экипировано доступное оружие: " .. best.Name, "success")
        return true
    end

    makeToggle(weaponCard, "Автоэкипировать лучшее доступное", "AutoEquipBest", { desc = "При появлении Tool выбирает лучший по атрибутам/названию" })
    makeButton(weaponCard, "ЭКИПИРОВАТЬ ЛУЧШЕЕ СЕЙЧАС", equipBestWeapon, "primary")

    local noteCard = makeCard(page, "ОГРАНИЧЕНИЯ КЛИЕНТА")
    infoText(noteCard, "Мгновенно восстановить HP или получить самое сильное оружие напрямую из Solara нельзя гарантированно: здоровье, урон и инвентарь обычно контролирует сервер игры. Эти переключатели используют только лечебные предметы и оружие, которые игра уже выдала твоему персонажу.")

    local function bindCombatCharacter(character)
        local hum = character:WaitForChild("Humanoid", 8)
        if not hum then return end
        local previousHealth = hum.Health
        hum.HealthChanged:Connect(function(newHealth)
            if newHealth < previousHealth then tryHeal() end
            previousHealth = newHealth
        end)
        if State.AutoEquipBest then task.delay(0.5, equipBestWeapon) end
    end
    if player.Character then task.spawn(bindCombatCharacter, player.Character) end
    player.CharacterAdded:Connect(bindCombatCharacter)

    player:WaitForChild("Backpack").ChildAdded:Connect(function(child)
        if State.AutoEquipBest and child:IsA("Tool") then task.delay(0.2, equipBestWeapon) end
    end)
end

----------------------------------------------------------------------
-- СТРАНИЦА: AIM TEST (наблюдение и визуальный радиус, без автоприцеливания)
----------------------------------------------------------------------
do
    local page = makePage("aimtest")
    local selectCard = makeCard(page, "ВЫБОР ИГРОКА ДЛЯ НАБЛЮДЕНИЯ")
    infoText(selectCard, "Выбери игрока, чтобы посмотреть его персонажа и информацию. Камера только переключается в режим наблюдения.")
    local selectedInfo = infoText(selectCard, "Цель: не выбрана")
    local emptyLabel = infoText(selectCard, "")
    local listHolder = new("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        LayoutOrder = nextOrder(),
        Parent = selectCard,
    }, { new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })

    local function rebuildAimPlayers()
        for _, child in listHolder:GetChildren() do
            if child:IsA("GuiObject") then child:Destroy() end
        end
        local list = Players:GetPlayers()
        table.sort(list, function(a, b)
            return string.lower(a.DisplayName) < string.lower(b.DisplayName)
        end)
        local count = 0
        for _, plr in list do
            if plr ~= player then
                count += 1
                local row = new("Frame", {
                    Size = UDim2.new(1, 0, 0, 42),
                    BackgroundColor3 = C.Item,
                    BackgroundTransparency = 0.3,
                    LayoutOrder = count,
                    Parent = listHolder,
                }, { corner(8) })
                new("TextLabel", {
                    Position = UDim2.fromOffset(10, 0),
                    Size = UDim2.new(1, -112, 1, 0),
                    BackgroundTransparency = 1,
                    Text = plr.DisplayName .. "  (@" .. plr.Name .. ")",
                    TextColor3 = C.Text,
                    Font = Enum.Font.GothamMedium,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = row,
                })
                pillButton(row, Spec.target == plr and "СТОП" or "СМОТРЕТЬ", 7, 92, Spec.target == plr and "primary" or "ghost", function()
                    Spec.toggle(plr)
                    rebuildAimPlayers()
                end)
            end
        end
        emptyLabel.Text = count == 0 and "На сервере пока нет других игроков." or ""
    end
    rebuildAimPlayers()
    Players.PlayerAdded:Connect(function() task.defer(rebuildAimPlayers) end)
    Players.PlayerRemoving:Connect(function() task.defer(rebuildAimPlayers) end)

    local radiusCard = makeCard(page, "ВИЗУАЛЬНЫЙ РАДИУС")
    makeToggle(radiusCard, "Показывать круг вокруг прицела", "AimCircle", { desc = "Только графический индикатор" }, function(v)
        aimCircle.Visible = v
    end)
    makeSlider(radiusCard, "Радиус круга (пиксели)", "AimRadius", 40, 500, function(v)
        aimCircle.Size = UDim2.fromOffset(v * 2, v * 2)
    end)
    infoText(radiusCard, "Круг не отслеживает игроков, не меняет направление камеры и не выполняет автоматическое наведение.")

    RunService.Heartbeat:Connect(function()
        local target = Spec.target
        if target and target.Parent == Players then
            local char = target.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local myRoot = getRoot()
            local dist = (root and myRoot) and math.floor((root.Position - myRoot.Position).Magnitude) or nil
            selectedInfo.Text = string.format("Цель: %s (@%s)\nЗдоровье: %s\nДистанция: %s", target.DisplayName, target.Name, hum and (math.floor(hum.Health) .. " / " .. math.floor(hum.MaxHealth)) or "нет данных", dist and (dist .. " м") or "нет данных")
        else
            selectedInfo.Text = "Цель: не выбрана"
        end
    end)
end

----------------------------------------------------------------------
-- СТРАНИЦА: ИНСТРУМЕНТЫ
----------------------------------------------------------------------
do
    local page = makePage("tools")

    -- Инспектор объектов
    local inspCard = makeCard(page, "ИНСПЕКТОР ОБЪЕКТОВ")
    makeToggle(inspCard, "Инспектор", "Inspector", { desc = "Клик по объекту в мире" }, function(v)
        if not v then
            Inspect.select(nil)
        end
    end)
    local inspInfo = infoText(inspCard, "Включи инспектор и кликни по любому объекту.")
    local _, refreshPath = makeSelectable(inspCard, "Путь в Explorer (COPY, затем Ctrl+C)", function()
        local part = Inspect.part
        return part and part:GetFullName() or ""
    end)
    makeButtonRow(inspCard, {
        {
            "ТП К ОБЪЕКТУ",
            function()
                Inspect.teleport()
            end,
        },
        {
            "СКРЫТЬ",
            function()
                Inspect.hide()
            end,
        },
        {
            "ВЕРНУТЬ",
            function()
                Inspect.restore()
            end,
        },
    })
    Hooks.inspectInfo = function(part)
        if not part then
            inspInfo.Text = "Включи инспектор и кликни по любому объекту."
            refreshPath()
            return
        end
        local lines = {
            "Имя: " .. part.Name,
            "Класс: " .. part.ClassName,
        }
        if part:IsA("BasePart") then
            table.insert(lines, "Размер: " .. fmtVec(part.Size))
            table.insert(lines, "Позиция: " .. fmtVec(part.Position))
            table.insert(lines, "Материал: " .. part.Material.Name)
            table.insert(lines, "Anchored: " .. tostring(part.Anchored) .. "   CanCollide: " .. tostring(part.CanCollide))
            table.insert(lines, "Прозрачность: " .. string.format("%.2f", part.Transparency))
        end
        inspInfo.Text = table.concat(lines, "\n")
        refreshPath()
    end

    -- HUD и камера
    local viewCard = makeCard(page, "ЭКРАН И КАМЕРА")
    makeToggle(viewCard, "HUD", "HUD", { desc = "Позиция, скорость, FPS, пинг" }, function(v)
        hud.Visible = v
    end)
    makeSlider(viewCard, "Макс. отдаление камеры", "CamMaxZoom", 10, 1000, function(v)
        player.CameraMaxZoomDistance = v
    end)

    -- Сервер
    local serverCard = makeCard(page, "СЕРВЕР")
    local vGame = makeInfoRow(serverCard, "Игра")
    local vPlace = makeInfoRow(serverCard, "PlaceId")
    local vVer = makeInfoRow(serverCard, "Версия места")
    local vPlayers = makeInfoRow(serverCard, "Игроков")
    local vUptime = makeInfoRow(serverCard, "Сервер работает")
    local vPing = makeInfoRow(serverCard, "Пинг")
    makeSelectable(serverCard, "JobId (ID сервера)", function()
        return game.JobId ~= "" and game.JobId or "Studio"
    end)
    makeButtonRow(serverCard, {
        { "ПЕРЕЗАЙТИ", Misc.rejoin },
        { "НОВЫЙ СЕРВЕР", Misc.newServer, "danger" },
    })

    vPlace.Text = tostring(game.PlaceId)
    task.spawn(function()
        local ok, info = pcall(function()
            return MarketplaceService:GetProductInfo(game.PlaceId)
        end)
        vGame.Text = (ok and info and info.Name) or "Studio / не опубликовано"
    end)

    Hooks.serverRefresh = function()
        vVer.Text = tostring(game.PlaceVersion)
        vPlayers.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
        vUptime.Text = formatTime(workspace.DistributedGameTime)
        vPing.Text = Perf.ping .. " ms"
    end
    Hooks.serverRefresh()
end

----------------------------------------------------------------------
-- СТРАНИЦА: КОНСОЛЬ
----------------------------------------------------------------------
do
    local page = makePage("console")
    Console.page = page

    local card = makeCard(page, "КОМАНДЫ")
    infoText(card, "Введи команду и нажми Enter. Список всех команд: help")
    makeInput(card, "например: speed 50", "ВЫПОЛНИТЬ", function(text)
        if Console.run then
            Console.run(text)
        end
    end, { refocus = true })

    local logCard = makeCard(page, "ВЫВОД")
    Console.label = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Text = "",
        RichText = true,
        TextWrapped = true,
        TextColor3 = C.Sub,
        Font = Enum.Font.Code,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        LayoutOrder = nextOrder(),
        Parent = logCard,
    })
end

----------------------------------------------------------------------
-- СТРАНИЦА: НАСТРОЙКИ
----------------------------------------------------------------------
do
    local page = makePage("settings")

    local lookCard = makeCard(page, "ОФОРМЛЕНИЕ")
    makeThemePicker(lookCard)
    makeSlider(lookCard, "Масштаб интерфейса", "UIScale", 0.7, 1.4, function(v)
        userScale.Scale = v
        if Hooks.applyLayout then
            Hooks.applyLayout()
        end
    end, 0.05)

    local keysCard = makeCard(page, "ГОРЯЧИЕ КЛАВИШИ (нажми на строку)")
    makeKeybind(keysCard, "Открыть / закрыть меню", "Menu")
    makeKeybind(keysCard, "Полёт", "Fly")
    makeKeybind(keysCard, "Ноклип", "Noclip")
    makeKeybind(keysCard, "Свободная камера", "Freecam")
    infoText(
        keysCard,
        "Space / E - вверх, Ctrl / Q - вниз, Shift - ускорение камеры\nCtrl + клик - телепорт (Click TP)\nЗначение ползунка можно вписать руками"
    )

    local utilCard = makeCard(page, "УТИЛИТЫ")
    makeToggle(utilCard, "Анти-АФК", "AntiAFK", { desc = "Не даёт кикнуть за бездействие" })
    makeButtonRow(utilCard, {
        {
            "СТОП НАБЛЮДЕНИЕ",
            function()
                Spec.stop()
                notify("Камера возвращена", "info")
            end,
        },
        {
            "ВОЗРОДИТЬ",
            function()
                Misc.respawn()
            end,
        },
    })
    makeButton(utilCard, "СКРЫТЬ ВСЁ UI NOVA", function()
        hideAllNovaUI()
    end, "ghost")
    infoText(utilCard, "Чтобы вернуть интерфейс NOVA, нажми RightShift (или назначенную клавишу меню).")
    makeButton(utilCard, "СБРОСИТЬ ВСЕ НАСТРОЙКИ", resetAll, "primary")

    local aboutCard = makeCard(page, "О ПАНЕЛИ")
    infoText(
        aboutCard,
        "Admin Panel " .. CONFIG.Version .. "\nВсе функции работают на клиенте и видны только тебе. Для действий над другими игроками (кик, бан, выдача предметов) нужен серверный скрипт с проверкой прав."
    )
end

----------------------------------------------------------------------
-- КОНСОЛЬ: КОМАНДЫ
----------------------------------------------------------------------
local Commands = {}
local CommandList = {}

local function cmd(names, usage, desc, fn)
    table.insert(CommandList, { usage = usage, desc = desc })
    for _, n in names do
        Commands[n] = fn
    end
end

local function runCommand(line)
    line = string.match(line or "", "^%s*(.-)%s*$")
    if line == "" then
        return
    end
    logLine("> " .. escapeRich(line), "info")
    local args = {}
    for word in string.gmatch(line, "%S+") do
        table.insert(args, word)
    end
    local name = string.lower(table.remove(args, 1))
    local fn = Commands[name]
    if not fn then
        logLine("Неизвестная команда: " .. escapeRich(name) .. ". Напиши help", "err")
        return
    end
    local ok, err = pcall(fn, args)
    if not ok then
        logLine("Ошибка: " .. escapeRich(err), "err")
    end
end
Console.run = runCommand

local function toggleState(key, args, title)
    local want = args[1] and string.lower(args[1])
    local v
    if want == "on" or want == "1" then
        v = true
    elseif want == "off" or want == "0" then
        v = false
    else
        v = not State[key]
    end
    Setters[key](v)
    logLine(title .. (v and ": ВКЛ" or ": ВЫКЛ"), v and "ok" or "info")
end

local toggleDefs = {
    { "noclip", "Noclip", "Ноклип" },
    { "freecam", "Freecam", "Свободная камера" },
    { "esp", "ESP", "ESP" },
    { "tracers", "Tracers", "Линии к игрокам" },
    { "fb", "Fullbright", "Fullbright" },
    { "nofog", "NoFog", "Без тумана" },
    { "freeze", "Freeze", "Заморозка" },
    { "infjump", "InfJump", "Бесконечный прыжок" },
    { "clicktp", "ClickTP", "Click TP" },
    { "hud", "HUD", "HUD" },
    { "crosshair", "Crosshair", "Прицел" },
    { "inspect", "Inspector", "Инспектор" },
    { "afk", "AntiAFK", "Анти-АФК" },
}
for _, t in toggleDefs do
    cmd({ t[1] }, t[1] .. " [on/off]", "переключить: " .. t[3], function(args)
        toggleState(t[2], args, t[3])
    end)
end

cmd({ "help", "?" }, "help", "список команд", function()
    for _, c in CommandList do
        logLine(escapeRich(c.usage) .. "  -  " .. escapeRich(c.desc), "info")
    end
end)

cmd({ "clear", "cls" }, "clear", "очистить вывод", function()
    Console.lines = {}
    if Console.label then
        Console.label.Text = ""
    end
end)

cmd({ "fly" }, "fly [скорость]", "полёт вкл/выкл или задать скорость", function(args)
    local n = tonumber(args[1])
    if n then
        SliderSetters.FlySpeed(n)
        if not State.Fly then
            Setters.Fly(true)
        end
        logLine("Полёт: скорость " .. State.FlySpeed, "ok")
    else
        toggleState("Fly", args, "Полёт")
    end
end)

local function numCmd(names, key, usage, desc, pre)
    cmd(names, usage, desc, function(args)
        local n = tonumber(args[1])
        if not n then
            logLine("Нужно число. Пример: " .. escapeRich(usage), "err")
            return
        end
        if pre then
            pre()
        end
        SliderSetters[key](n)
        logLine(key .. " = " .. tostring(State[key]), "ok")
    end)
end

local function enableCustomMove()
    if not State.CustomMove then
        Setters.CustomMove(true, true)
    end
end
numCmd({ "speed", "ws" }, "WalkSpeed", "speed <число>", "скорость бега", enableCustomMove)
numCmd({ "jump", "jp" }, "JumpPower", "jump <число>", "сила прыжка", enableCustomMove)
numCmd({ "grav", "gravity" }, "Gravity", "grav <число>", "гравитация")
numCmd({ "fov" }, "FOV", "fov <число>", "поле зрения")
numCmd({ "time" }, "TimeOfDay", "time <0-24>", "время суток")
numCmd({ "flyspeed", "fs" }, "FlySpeed", "flyspeed <число>", "скорость полёта")
numCmd({ "camspeed" }, "FreecamSpeed", "camspeed <число>", "скорость свободной камеры")
numCmd({ "zoom" }, "CamMaxZoom", "zoom <число>", "макс. отдаление камеры")

cmd({ "tp", "to" }, "tp <игрок>", "телепорт к игроку (можно часть ника)", function(args)
    local plr = findPlayer(args[1])
    if not plr then
        logLine("Игрок не найден", "err")
        return
    end
    if Tele.toPlayer(plr) then
        logLine("Телепорт к " .. escapeRich(plr.DisplayName), "ok")
    else
        logLine("У игрока нет персонажа", "err")
    end
end)

cmd({ "goto" }, "goto x y z", "телепорт по координатам", function(args)
    local v = parseVec(table.concat(args, " "))
    if not v then
        logLine("Формат: goto 0 50 0", "err")
        return
    end
    Tele.toPos(v)
    logLine("Телепорт: " .. fmtVec(v), "ok")
end)

cmd({ "back" }, "back", "вернуться на прошлую позицию", function()
    if Tele.goBack() then
        logLine("Готово", "ok")
    else
        logLine("Нет сохранённой позиции", "err")
    end
end)

cmd({ "spawn" }, "spawn", "телепорт на спавн", function()
    if Tele.toSpawn() then
        logLine("Готово", "ok")
    else
        logLine("SpawnLocation не найден", "err")
    end
end)

cmd({ "pos" }, "pos", "показать свою позицию", function()
    local root = getRoot()
    if root then
        logLine("Позиция: " .. fmtVec(root.Position), "ok")
    else
        logLine("Нет персонажа", "err")
    end
end)

cmd({ "save", "setpoint" }, "save <название>", "сохранить текущую позицию", function(args)
    local ok, name = Tele.save(table.concat(args, " "))
    if ok then
        logLine("Точка сохранена: " .. escapeRich(name), "ok")
    else
        logLine("Не удалось сохранить точку", "err")
    end
end)

cmd({ "wp", "point" }, "wp <название>", "телепорт к сохранённой точке", function(args)
    local p = Tele.find(table.concat(args, " "))
    if not p then
        logLine("Точка не найдена. Список: points", "err")
        return
    end
    Tele.go(p.cf + Vector3.new(0, 2, 0))
    logLine("Телепорт: " .. escapeRich(p.name), "ok")
end)

cmd({ "points", "wps" }, "points", "список сохранённых точек", function()
    if #Tele.points == 0 then
        logLine("Точек нет", "info")
        return
    end
    for i, p in Tele.points do
        logLine(i .. ". " .. escapeRich(p.name) .. "  (" .. fmtVec(p.cf.Position) .. ")", "info")
    end
end)

cmd({ "view", "spectate" }, "view <игрок>", "наблюдать за игроком", function(args)
    local plr = findPlayer(args[1])
    if not plr then
        logLine("Игрок не найден", "err")
        return
    end
    if Spec.target ~= plr then
        Spec.toggle(plr)
    end
    logLine("Наблюдаю за " .. escapeRich(plr.DisplayName), "ok")
end)

cmd({ "unview" }, "unview", "вернуть свою камеру", function()
    Spec.stop()
    logLine("Камера возвращена", "ok")
end)

cmd({ "players", "list" }, "players", "список игроков на сервере", function()
    for _, plr in Players:GetPlayers() do
        logLine(escapeRich(plr.DisplayName) .. "  (@" .. escapeRich(plr.Name) .. ")  id " .. plr.UserId, "info")
    end
end)

cmd({ "respawn", "re" }, "respawn", "возродить персонажа", function()
    Misc.respawn()
    logLine("Готово", "ok")
end)

cmd({ "rejoin", "rj" }, "rejoin", "перезайти на этот сервер", function()
    Misc.rejoin()
end)

cmd({ "reset" }, "reset", "сбросить все настройки панели", function()
    resetAll()
    logLine("Настройки сброшены", "ok")
end)

----------------------------------------------------------------------
-- АДАПТИВНОСТЬ (телефон / ПК)
----------------------------------------------------------------------
local function applyLayout()
    local vp = viewportSize()
    local s = State.UIScale
    local w = math.clamp(vp.X / s - 24, 300, 600)
    local h = math.clamp(vp.Y / s - 90, 250, 440)
    local compact = w < 480
    local sideW = compact and 58 or 156

    window.Size = UDim2.fromOffset(w, h)
    sidebar.Size = UDim2.new(0, sideW, 1, -TOP_H)
    content.Position = UDim2.fromOffset(sideW, TOP_H)
    content.Size = UDim2.new(1, -sideW, 1, -TOP_H)
    statsPill.Visible = not compact

    for _, parts in tabParts do
        parts.text.Visible = not compact
        parts.icon.Position = compact and UDim2.fromScale(0.5, 0.5) or UDim2.new(0, 22, 0.5, 0)
    end
    userName.Visible = not compact
    userSub.Visible = not compact
    avatar.Position = compact and UDim2.fromOffset(5, 7) or UDim2.fromOffset(7, 7)
end
Hooks.applyLayout = applyLayout
applyLayout()
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyLayout)

selectTab("move")

----------------------------------------------------------------------
-- ВВОД: горячие клавиши, клики по миру, перетаскивание
----------------------------------------------------------------------
UserInputService.InputBegan:Connect(function(input, processed)
    -- ожидаем новую клавишу для привязки
    if Keybinding.waiting and input.UserInputType == Enum.UserInputType.Keyboard then
        local w = Keybinding.waiting
        Keybinding.waiting = nil
        if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Unknown then
            CONFIG.Keys[w.name] = input.KeyCode
            notify("Клавиша назначена: " .. keyLabel(input.KeyCode), "on")
        end
        refreshChips()
        refreshSubtitle()
        return
    end

    if processed then
        return
    end

    if input.UserInputType == Enum.UserInputType.Keyboard then
        local kc = input.KeyCode
        if kc == CONFIG.Keys.Menu then
            if allUiHidden then
                showAllNovaUI()
            else
                setMenu(not menuOpen)
            end
        elseif kc == CONFIG.Keys.Fly then
            Setters.Fly(not State.Fly)
        elseif kc == CONFIG.Keys.Noclip then
            Setters.Noclip(not State.Noclip)
        elseif kc == CONFIG.Keys.Freecam then
            Setters.Freecam(not State.Freecam)
        end
        return
    end

    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        if State.Freecam then
            Free.looking = true
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        end
        return
    end

    if isPress(input) then
        if
            State.ClickTP
            and input.UserInputType == Enum.UserInputType.MouseButton1
            and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
        then
            local res = castRay(pointerRay(input))
            if res then
                Tele.go(CFrame.new(res.Position + Vector3.new(0, 3, 0)))
            end
        elseif State.Inspector then
            local res = castRay(pointerRay(input))
            if res and res.Instance then
                Inspect.select(res.Instance)
            end
        end
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Drag.move and isMove(input) then
        Drag.move(input)
    end
    if State.Freecam and Free.looking and input.UserInputType == Enum.UserInputType.MouseMovement then
        Free.yaw -= input.Delta.X * 0.004
        Free.pitch = math.clamp(Free.pitch - input.Delta.Y * 0.004, -1.5, 1.5)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 and Free.looking then
        Free.looking = false
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
    if Drag.move and isPress(input) then
        local finish = Drag.finish
        Drag.move, Drag.finish = nil, nil
        if finish then
            finish()
        end
    end
end)

-- свободная камера на телефоне: тянем пальцем по экрану
UserInputService.TouchMoved:Connect(function(touch, processed)
    if State.Freecam and not processed and not Drag.move then
        Free.yaw -= touch.Delta.X * 0.006
        Free.pitch = math.clamp(Free.pitch - touch.Delta.Y * 0.006, -1.5, 1.5)
    end
end)

----------------------------------------------------------------------
-- ПЕРИОДИЧЕСКОЕ ОБНОВЛЕНИЕ (HUD, шапка, списки)
----------------------------------------------------------------------
task.spawn(function()
    local n = 0
    while gui.Parent do
        task.wait(0.25)
        n += 1

        if State.HUD then
            local root = getRoot()
            local pos = root and root.Position or Vector3.zero
            local speed = root and root.AssemblyLinearVelocity.Magnitude or 0
            local mem = 0
            pcall(function()
                mem = StatsService:GetTotalMemoryUsageMb()
            end)
            hudLabel.Text = string.format(
                "XYZ  %.0f, %.0f, %.0f\nСкорость  %.1f\nFPS  %d    Пинг  %d ms\nИгроки  %d / %d\nПамять  %d MB",
                pos.X,
                pos.Y,
                pos.Z,
                speed,
                Perf.fps,
                Perf.ping,
                #Players:GetPlayers(),
                Players.MaxPlayers,
                math.floor(mem)
            )
        end

        if window.Visible then
            statsLabel.Text = string.format("%d FPS  ·  %d ms", Perf.fps, Perf.ping)
            if n % 4 == 0 then
                if currentTab == "players" and Hooks.playersRefresh then
                    Hooks.playersRefresh()
                elseif currentTab == "tools" and Hooks.serverRefresh then
                    Hooks.serverRefresh()
                end
            end
        end
    end
end)

----------------------------------------------------------------------
-- СТАРТ
----------------------------------------------------------------------
logLine("Admin Panel " .. CONFIG.Version .. " готова. Напиши help, чтобы увидеть команды.", "info")
notify("Admin Panel загружен  ·  " .. keyLabel(CONFIG.Keys.Menu), "info")

]==])()
