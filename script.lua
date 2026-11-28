loadstring([==[
local _0xK9d3 = 165
local function _d(s)
    local o = {}
    for i = 1, #s do
        local a = string.byte(s, i)
        local b = a
        local k = _0xK9d3
        local r = 0
        local p = 1
        while b > 0 or k > 0 do
            if (b % 2) ~= (k % 2) then
                r = r + p
            end
            b = math.floor(b / 2)
            k = math.floor(k / 2)
            p = p * 2
        end
        o[i] = string.char(r)
    end
    return table.concat(o)
end

local Players = game:GetService(_d("9cnE3MDX1g=="))
local RunService = game:GetService(_d("99DL9sDX08zGwA=="))
local _0x0 = game:GetService(_d("8NbA1+zL1dDR9sDX08zGwA=="))
local TweenService = game:GetService(_d("8dLAwMv2wNfTzMbA"))
local Lighting = game:GetService(_d("6czCzdHMy8I="))
local _0x1 = game:GetService(_d("88zX0dDEyfDWwNc="))
local TeleportService = game:GetService(_d("8cDJwNXK19H2wNfTzMbA"))
local GuiService = game:GetService(_d("4tDM9sDX08zGwA=="))
local MarketplaceService = game:GetService(_d("6MTXzsDR1cnExsD2wNfTzMbA"))
local _0x2 = game:GetService(_d("9tHE0dY="))
local HttpService = game:GetService(_d("7dHR1fbA19PMxsA="))

local _0x3 = Players.LocalPlayer
if not _0x3 then
    local _0x4 = os.clock() + 10
    while not _0x3 and os.clock() < _0x4 do
        task.wait(0.1)
        _0x3 = Players.LocalPlayer
    end
end



local function _0x5(_0x6, name, _0x7)
    if not _0x6 then return nil end
    local _0x8 = _0x7 and (os.clock() + _0x7) or nil
    local _0x9 = _0x6:FindFirstChild(name)
    while not _0x9 do
        if _0x8 and os.clock() >= _0x8 then return nil end
        task.wait(0.05)
        _0x9 = _0x6:FindFirstChild(name)
    end
    return _0x9
end
local ReplicatedStorage = game:GetService(_d("98DVyczGxNHAwfbRytfEwsA="))
local _0xa = ReplicatedStorage:FindFirstChild(_d("5PX65srL0dfKyffAyMrRwA=="))
local _0xb = { active = false, target = nil }




local _0xc = {
    RequireAdmin = false, 
    AdminIds = {}, 
    GroupId = 0, 
    MinGroupRank = 200, 
    AllowInStudio = true,
    Version = _d("05GLlYXnwNHE"),
    Keys = {
        Menu = Enum.KeyCode.RightShift,
        Fly = Enum.KeyCode.F,
        Noclip = Enum.KeyCode.N,
        Freecam = Enum.KeyCode.P,
    },
}






local _0xd = _d("zdHR1dafiorRxNXWiNXJxNbRzMaIwN3A1ovLwtfKzojD18DAi8HA0w==")



local _0xe = {}

local function _0xf(_0x10)
    error(_d("7/bq65+F") .. _0x11(_0x10))
end

local _0x12 = {
    text = _d(""),
    pos = 1,
}

local function _0x13()
    local _0x14, _0x15 = _0x12.text, _0x12.pos
    while _0x15 <= #_0x14 do
        local _0x16 = _0x14:sub(_0x15, _0x15)
        if _0x16 == _d("hQ==") or _0x16 == _d("+dE=") or _0x16 == _d("+dc=") or _0x16 == _d("+cs=") then
            _0x15 += 1
        else
            break
        end
    end
    _0x12.pos = _0x15
end

local function _0x17()
    local _0x14, _0x15 = _0x12.text, _0x12.pos
    if _0x14:sub(_0x15, _0x15) ~= _d("hw==") then
        _0xf(_d("dRt1E3UddRF1FXUedRV0JHQphXUfdRV1F3QudCJ1H3UV"))
    end
    _0x15 += 1
    local _0x18 = {}
    while _0x15 <= #_0x14 do
        local _0x16 = _0x14:sub(_0x15, _0x15)
        _0x15 += 1
        if _0x16 == _d("hw==") then
            break
        elseif _0x16 == _d("+fk=") then
            local _0x19 = _0x14:sub(_0x15, _0x15)
            _0x15 += 1
            if _0x19 == _d("yw==") then
                table.insert(_0x18, _d("+cs="))
            elseif _0x19 == _d("0Q==") then
                table.insert(_0x18, _d("+dE="))
            elseif _0x19 == _d("1w==") then
                table.insert(_0x18, _d("+dc="))
            elseif _0x19 == _d("xw==") then
                table.insert(_0x18, _d("+cc="))
            elseif _0x19 == _d("ww==") then
                table.insert(_0x18, _d("+cM="))
            elseif _0x19 == _d("ig==") then
                table.insert(_0x18, _d("ig=="))
            elseif _0x19 == _d("hw==") then
                table.insert(_0x18, _d("hw=="))
            elseif _0x19 == _d("+fk=") then
                table.insert(_0x18, _d("+fk="))
            else
                table.insert(_0x18, _0x19)
            end
        else
            table.insert(_0x18, _0x16)
        end
    end
    _0x12.pos = _0x15
    return table.concat(_0x18)
end

local function _0x1a()
    local _0x14, _0x15 = _0x12.text, _0x12.pos
    local _0x1b = _0x15
    while _0x15 <= #_0x14 do
        local _0x16 = _0x14:sub(_0x15, _0x15)
        if (_0x16 >= _d("lQ==") and _0x16 <= _d("nA==")) or _0x16 == _d("iA==") or _0x16 == _d("iw==") or _0x16 == _d("wA==") or _0x16 == _d("4A==") or _0x16 == _d("jg==") then
            _0x15 += 1
        else
            break
        end
    end
    _0x12.pos = _0x15
    local _0x1c = _0x1d(_0x14:sub(_0x1b, _0x15 - 1))
    if not _0x1c then
        _0xf(_d("dRt0LXUddRR1H3UVhXQidR10JHUedRU="))
    end
    return _0x1c
end

local function _0x1e()
    _0x13()
    local _0x14, _0x15 = _0x12.text, _0x12.pos
    local _0x16 = _0x14:sub(_0x15, _0x15)
    if _0x16 == _d("hw==") then
        return _0x17()
    elseif _0x16 == _d("3g==") then
        _0x15 += 1
        local _0x1f = {}
        _0x13()
        if _0x14:sub(_0x15, _0x15) == _d("2A==") then
            _0x15 += 1
            _0x12.pos = _0x15
            return _0x1f
        end
        while true do
            _0x13()
            local _0x20 = _0x17()
            _0x13()
            if _0x14:sub(_0x15, _0x15) ~= _d("nw==") then
                _0xf(_d("dRt1E3UddRF1FXUedCR0KoWf"))
            end
            _0x15 += 1
            _0x1f[_0x20] = _0x1e()
            _0x13()
            local _0x21 = _0x14:sub(_0x15, _0x15)
            if _0x21 == _d("iQ==") then
                _0x15 += 1
            elseif _0x21 == _d("2A==") then
                _0x15 += 1
                break
            else
                _0xf(_d("dRt1E3UddRF1FXUedCR0KoXY"))
            end
        end
        _0x12.pos = _0x15
        return _0x1f
    elseif _0x16 == _d("/g==") then
        _0x15 += 1
        local _0x22 = {}
        _0x13()
        if _0x14:sub(_0x15, _0x15) == _d("+A==") then
            _0x15 += 1
            _0x12.pos = _0x15
            return _0x22
        end
        while true do
            table.insert(_0x22, _0x1e())
            _0x13()
            local _0x21 = _0x14:sub(_0x15, _0x15)
            if _0x21 == _d("iQ==") then
                _0x15 += 1
            elseif _0x21 == _d("+A==") then
                _0x15 += 1
                break
            else
                _0xf(_d("dRt1E3UddRF1FXUedCR0KoX4"))
            end
        end
        _0x12.pos = _0x15
        return _0x22
    elseif _0x16 == _d("0Q==") then
        if _0x14:sub(_0x15, _0x15 + 3) == _d("0dfQwA==") then
            _0x15 += 4
            _0x12.pos = _0x15
            return true
        end
        _0xf(_d("dRt1E3UddRF1FXUedRt0JHQphdHX0MA="))
    elseif _0x16 == _d("ww==") then
        if _0x14:sub(_0x15, _0x15 + 4) == _d("w8TJ1sA=") then
            _0x15 += 5
            _0x12.pos = _0x15
            return false
        end
        _0xf(_d("dRt1E3UddRF1FXUedRt0JHQphcPEydbA"))
    elseif _0x16 == _d("yw==") then
        if _0x14:sub(_0x15, _0x15 + 3) == _d("y9DJyQ==") then
            _0x15 += 4
            _0x12.pos = _0x15
            return nil
        end
        _0xf(_d("dRt1E3UddRF1FXUedRt0JHQphcvQyck="))
    elseif _0x16 == _d("") then
        _0xf(_d("dR91G3UYdRB0I4V1EXUVdRh1GHQudCA="))
    else
        return _0x1a()
    end
end

function _0xe.decode(text)
    _0x12.text = text or _d("")
    _0x12.pos = 1
    local _0x23 = _0x1e()
    _0x13()
    return _0x23
end



local function _0x24(_0x23)
    if type(_0x23) == _d("y9DIx8DX") then
        if _0x23 > 1e12 then
            return _0x23 / 1000
        end
        return _0x23
    end
    if type(_0x23) == _d("1tHXzMvC") then
        local _0x25 = string.match(_0x23, _d("jYDBjoyAiI2AwY6MgIiNgMGOjA=="))
        if _0x25 then
            local _0x26, _0x27, _0x21 = _0x1d(_0x25[1]), _0x1d(_0x25[2]), _0x1d(_0x25[3])
            local _0x28 = os.time({ year = _0x26, month = _0x27, day = _0x21 })
            if _0x28 then
                local _0x29 = string.match(_0x23, _d("gMGOgIiAwY6AiIDBjv7xhfiAwY6fgMGOn4DBjg=="))
                if _0x29 then
                    local _0x2a, _0x2b, _0x2c = string.match(_0x29, _d("gMGOgIiAwY6AiIDBjv7xhfiNgMGOjJ+NgMGOjJ+NgMGOjA=="))
                    _0x28 = os.time({ year = _0x26, month = _0x27, day = _0x21, hour = _0x1d(_0x2a), _0x2d = _0x1d(_0x2b), _0x2e = _0x1d(_0x2c) })
                end
                return _0x28
            end
        end
        local _0x2f = _0x1d(_0x23)
        if _0x2f then
            if _0x2f > 1e12 then
                return _0x2f / 1000
            end
            return _0x2f
        end
    end
    return nil
end








local _0x30 = {
    _d("6+rz5Ij9/f39iP39/f0="), 
    _d("6+rz5Ij8/Pz8iPz8/Pw="),
}

local function _0x31(_0x20)
    if _0x30[_0x20] then
        return true, _d("dTF1G3QkdCd0JnUahXQldRV1EnQldRB0LXQ0dRg=")
    end
    return false, _d("dTh1EHUXdRB0JXUYdC51HIV1H3UedCt0Ig==")
end

local function _0x32()
    local _0x33 = _0x5(_0x3, _d("9cnE3MDX4tDM"), 10)
    if not _0x33 then return false end
    local _0x34 = _0x33:FindFirstChild(_d("68rTxO7A3OnKwszL"))
    if _0x34 then _0x34:Destroy() end

    local _0x35 = Instance.new(_d("9sbXwMDL4tDM"))
    _0x35.Name = _d("68rTxO7A3OnKwszL")
    _0x35.ResetOnSpawn = false
    _0x35.IgnoreGuiInset = true
    _0x35.DisplayOrder = 10000
    _0x35.Parent = _0x33

    local _0x36 = Instance.new(_d("49fEyMA="))
    _0x36.Size = UDim2.fromScale(1, 1)
    _0x36.BackgroundColor3 = Color3.fromRGB(8, 9, 14)
    _0x36.BackgroundTransparency = 0.12
    _0x36.Parent = _0x35

    local _0x37 = Instance.new(_d("49fEyMA="))
    _0x37.AnchorPoint = Vector2.new(0.5, 0.5)
    _0x37.Position = UDim2.fromScale(0.5, 0.5)
    _0x37.Size = UDim2.fromOffset(360, 230)
    _0x37.BackgroundColor3 = Color3.fromRGB(20, 22, 32)
    _0x37.Parent = _0x36
    Instance.new(_d("8OzmytfLwNc="), _0x37).CornerRadius = UDim.new(0, 14)
    local _0x38 = Instance.new(_d("8Oz20dfKzsA="), _0x37)
    _0x38.Color = Color3.fromRGB(75, 105, 190)
    _0x38.Transparency = 0.25

    local _0x39 = Instance.new(_d("8cDd0enEx8DJ"))
    _0x39.BackgroundTransparency = 1
    _0x39.Position = UDim2.fromOffset(20, 18)
    _0x39.Size = UDim2.new(1, -40, 0, 36)
    _0x39.Font = Enum.Font.GothamBold
    _0x39.Text = _d("6+rz5IXk5ubg9vY=")
    _0x39.TextColor3 = Color3.fromRGB(245, 247, 255)
    _0x39.TextSize = 24
    _0x39.Parent = _0x37

    local _0x3a = Instance.new(_d("8cDd0enEx8DJ"))
    _0x3a.BackgroundTransparency = 1
    _0x3a.Position = UDim2.fromOffset(20, 55)
    _0x3a.Size = UDim2.new(1, -40, 0, 24)
    _0x3a.Font = Enum.Font.Gotham
    _0x3a.Text = _d("dTd1F3UQdRF1HXQndRCFdR91HnQrdCKFdRF1G3QkdCd0JnUadRU=")
    _0x3a.TextColor3 = Color3.fromRGB(155, 163, 185)
    _0x3a.TextSize = 13
    _0x3a.Parent = _0x37

    local _0x3b = Instance.new(_d("8cDd0efK3Q=="))
    _0x3b.Position = UDim2.fromOffset(22, 94)
    _0x3b.Size = UDim2.new(1, -44, 0, 43)
    _0x3b.BackgroundColor3 = Color3.fromRGB(31, 35, 49)
    _0x3b.TextColor3 = Color3.fromRGB(245, 247, 255)
    _0x3b.PlaceholderColor3 = Color3.fromRGB(125, 133, 155)
    _0x3b.PlaceholderText = _d("6+rz5Ij9/f39iP39/f0=")
    _0x3b.Font = Enum.Font.GothamMedium
    _0x3b.TextSize = 14
    _0x3b.ClearTextOnFocus = false
    _0x3b.Text = _d("")
    _0x3b.Parent = _0x37
    Instance.new(_d("8OzmytfLwNc="), _0x3b).CornerRadius = UDim.new(0, 8)

    local _0x3c = Instance.new(_d("8cDd0efQ0dHKyw=="))
    _0x3c.Position = UDim2.fromOffset(22, 150)
    _0x3c.Size = UDim2.new(1, -44, 0, 40)
    _0x3c.BackgroundColor3 = Color3.fromRGB(65, 103, 210)
    _0x3c.Text = _d("dTd1O3U8dQd1PQ==")
    _0x3c.TextColor3 = Color3.new(1, 1, 1)
    _0x3c.Font = Enum.Font.GothamBold
    _0x3c.TextSize = 14
    _0x3c.AutoButtonColor = true
    _0x3c.Parent = _0x37
    Instance.new(_d("8OzmytfLwNc="), _0x3c).CornerRadius = UDim.new(0, 8)

    local _0x3d = Instance.new(_d("8cDd0enEx8DJ"))
    _0x3d.BackgroundTransparency = 1
    _0x3d.Position = UDim2.fromOffset(20, 195)
    _0x3d.Size = UDim2.new(1, -40, 0, 22)
    _0x3d.Font = Enum.Font.Gotham
    _0x3d.Text = _d("dT91HnQrdCKFdRp0JXUbdRd1EHQldCp1EHQndCR0KoV1GnUbhXQkdRB0JXUXdRB0JXQm")
    _0x3d.TextColor3 = Color3.fromRGB(145, 153, 175)
    _0x3d.TextSize = 11
    _0x3d.Parent = _0x37

    local _0x3e = false
    local _0x3f = false
    local function _0x40()
        if _0x3e or _0x3f then return end
        _0x3f = true
        local _0x20 = string.upper((_0x3b.Text or _d("")):gsub(_d("gNaO"), _d("")))
        if _0x20 == _d("") then
            _0x3d.Text = _d("dTd1F3UQdRF1HXQndRCFdR91HnQrdCI=")
            _0x3d.TextColor3 = Color3.fromRGB(255, 105, 115)
            _0x3f = false
            return
        end
        local _0x41, _0x42 = _0x31(_0x20)
        if _0x41 then
            _0x3e = true
            _0x3d.Text = _d("dTF1G3QkdCd0JnUahXQldRV1EnQldRB0LXQ0dRg=")
            _0x3d.TextColor3 = Color3.fromRGB(90, 225, 150)
            task.wait(0.25)
            _0x35:Destroy()
        else
            _0x3d.Text = _0x42
            _0x3d.TextColor3 = Color3.fromRGB(255, 105, 115)
        end
        _0x3f = false
    end
    _0x3c.Activated:Connect(_0x40)
    _0x3b.FocusLost:Connect(function(_0x43)
        if _0x43 then _0x40() end
    end)

    while not _0x3e do
        task.wait(0.1)
        if not _0x35.Parent then return false end
    end
    return true
end

if not _0x32() then
    return
end

local _0x44 = workspace.CurrentCamera
if not _0x44 then
    local _0x45 = os.clock() + 5
    while not _0x44 and os.clock() < _0x45 do
        task.wait(0.1)
        _0x44 = workspace.CurrentCamera
    end
end
_0x44 = _0x44 or workspace:FindFirstChild(_d("5sTIwNfE")) or workspace:WaitForChild(_d("5sTIwNfE"), 5)
workspace:GetPropertyChangedSignal(_d("5tDX18DL0ebEyMDXxA==")):Connect(function()
    _0x44 = workspace.CurrentCamera or _0x44
end)




local _0x46 = {
    Bg = Color3.fromRGB(14, 14, 21),
    _0x47 = Color3.fromRGB(23, 23, 35),
    _0x48 = Color3.fromRGB(33, 33, 48),
    _0x49 = Color3.fromRGB(46, 46, 67),
    _0x4a = Color3.fromRGB(240, 240, 250),
    _0x4b = Color3.fromRGB(148, 148, 176),
    _0x4c = Color3.fromRGB(58, 58, 82),
    _0x4d = Color3.fromRGB(70, 220, 140),
    _0x4e = Color3.fromRGB(255, 84, 100),
    _0x4f = Color3.fromRGB(255, 190, 70),
    _0x50 = Color3.new(1, 1, 1),
}

local function _0x51(_0x52, _0x53, _0x54)
    local _0x6 = Instance.new(_0x52)
    for _0x55, _0x56 in _0x53 do
        if _0x55 ~= _d("9cTXwMvR") then
            _0x6[_0x55] = _0x56
        end
    end
    if _0x54 then
        for _0x57, _0x9 in _0x54 do
            _0x9.Parent = _0x6
        end
    end
    if _0x53.Parent then
        _0x6.Parent = _0x53.Parent
    end
    return _0x6
end

local function _0x58(_0x59)
    return _0x51(_d("8OzmytfLwNc="), { CornerRadius = UDim.new(0, _0x59) })
end

local function _0x5a(_0x5b, _0x5c, _0x5d)
    return _0x51(_d("8Oz20dfKzsA="), {
        Color = _0x5b,
        Transparency = _0x5c,
        Thickness = _0x5d or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

local function _0x5e(_0x5f, _0x14, _0x59, _0x60)
    return _0x51(_d("8Oz1xMHBzMvC"), {
        PaddingLeft = UDim.new(0, _0x5f),
        PaddingTop = UDim.new(0, _0x14 or _0x5f),
        _0x61 = UDim.new(0, _0x59 or _0x5f),
        _0x62 = UDim.new(0, _0x60 or _0x14 or _0x5f),
    })
end

local function _0x63(_0x1f, _0x53, _0x14, _0x64, _0x65)
    local _0x66 = TweenService:Create(
        _0x1f,
        TweenInfo.new(_0x14 or 0.18, _0x64 or Enum.EasingStyle.Quad, _0x65 or Enum.EasingDirection.Out),
        _0x53
    )
    _0x66:Play()
    return _0x66
end

local _0x67 = 0
local function _0x68()
    _0x67 += 1
    return _0x67
end

local function _0x69()
    return _0x3.Character
end

local function _0x6a()
    local _0x16 = _0x3.Character
    return _0x16 and _0x16:FindFirstChildOfClass(_d("7dDIxMvKzME="))
end

local function _0x6b()
    local _0x16 = _0x3.Character
    return _0x16 and _0x16:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
end

local function _0x6c(_0x3b)
    return _0x3b.UserInputType == Enum.UserInputType.MouseButton1 or _0x3b.UserInputType == Enum.UserInputType.Touch
end

local function _0x6d(_0x3b)
    return _0x3b.UserInputType == Enum.UserInputType.MouseMovement or _0x3b.UserInputType == Enum.UserInputType.Touch
end


local function _0x6e(_0x3b)
    return _0x44:ScreenPointToRay(_0x3b.Position.X, _0x3b.Position.Y)
end

local function _0x6f(_0x70)
    local _0x71 = RaycastParams.new()
    _0x71.FilterType = Enum.RaycastFilterType.Exclude
    local _0x72 = _0x69()
    if _0x72 then
        _0x71.FilterDescendantsInstances = { _0x72 }
    end
    return workspace:Raycast(_0x70.Origin, _0x70.Direction * 3000, _0x71)
end

local function _0x73(_0x56)
    return string.format(_d("gIuUw4mFgIuUw4mFgIuUww=="), _0x56.X, _0x56.Y, _0x56.Z)
end

local function _0x74(_0x2e)
    _0x2e = math.floor(_0x2e)
    return string.format(_d("gJWXwZ+AlZfBn4CVl8E="), _0x2e // 3600, (_0x2e // 60) % 60, _0x2e % 60)
end

local function _0x75(text)
    local _0x76 = {}
    for _0x77 in string.gmatch(text or _d(""), _d("iJqAwY6Ai5qAwY8=")) do
        table.insert(_0x76, _0x1d(_0x77))
    end
    if #_0x76 >= 3 then
        return Vector3.new(_0x76[1], _0x76[2], _0x76[3])
    end
    return nil
end

local function _0x78(_0x79)
    _0x79 = _0x11(_0x79)
    _0x79 = string.gsub(_0x79, _d("gw=="), _d("g8TI1Z4="))
    _0x79 = string.gsub(_0x79, _d("mQ=="), _d("g8nRng=="))
    _0x79 = string.gsub(_0x79, _d("mw=="), _d("g8LRng=="))
    return _0x79
end

local function _0x7a(_0x7b)
    _0x7b = string.lower(_0x7b or _d(""))
    if _0x7b == _d("") then
        return nil
    end
    local _0x7c
    for _0x57, _0x7d in Players:GetPlayers() do
        local _0x77, _0x21 = string.lower(_0x7d.Name), string.lower(_0x7d.DisplayName)
        if _0x77 == _0x7b or _0x21 == _0x7b then
            return _0x7d
        end
        if not _0x7c and (string.sub(_0x77, 1, #_0x7b) == _0x7b or string.sub(_0x21, 1, #_0x7b) == _0x7b) then
            _0x7c = _0x7d
        end
    end
    if _0x7c then
        return _0x7c
    end
    for _0x57, _0x7d in Players:GetPlayers() do
        if
            string.find(string.lower(_0x7d.Name), _0x7b, 1, true)
            or string.find(string.lower(_0x7d.DisplayName), _0x7b, 1, true)
        then
            return _0x7d
        end
    end
    return nil
end

local _0x7e = {
    LeftControl = _d("5tHXyQ=="),
    RightControl = _d("9+bR18k="),
    LeftShift = _d("6fbNzMPR"),
    RightShift = _d("9/bNzMPR"),
    LeftAlt = _d("5MnR"),
    Semicolon = _d("ng=="),
    Return = _d("4MvRwNc="),
    Backquote = _d("xQ=="),
}
local function _0x7f(_0x80)
    return _0x7e[_0x80.Name] or _0x80.Name
end

local _0x81 = {}
local function _0x82(name, _0x83)
    _0x81[name] = _0x81[name] or {}
    table.insert(_0x81[name], _0x83)
end
local function _0x84()
    for name, _0x85 in _0x81 do
        for _0x57, _0x83 in _0x85 do
            _0x83.Text = _0x7f(_0xc.Keys[name])
        end
    end
end




local _0x86 = {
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
    FOV = _0x44.FieldOfView,
    TimeOfDay = Lighting.ClockTime,
    Freecam = false,
    FreecamSpeed = 60,
    Crosshair = false,
    HUD = false,
    Inspector = false,
    CamMaxZoom = math.clamp(_0x3.CameraMaxZoomDistance, 10, 1000),
    _0x87 = false,
    _0x88 = 1,
    _0x89 = false,
    _0x8a = 180,
    _0x8b = 1.2,
    _0x8c = -0.2,
    _0x8d = 0.25,
    _0x8e = 0.25,
    _0x8f = 0,
    _0x90 = 0.15,
    _0x91 = 0.1,
    _0x92 = false,
    _0x93 = false,
}
local _0x94 = table.clone(_0x86)

local _0x95 = {} 
local _0x96 = {} 
local _0x97 = {} 
local _0x98 = {} 
local _0x99 = {} 
local _0x9a = {} 




local _0x9b = {
    { name = _d("dQF1HXUbdR51EHQn"), A = Color3.fromRGB(124, 92, 255), B = Color3.fromRGB(255, 95, 162) },
    { name = _d("dTt1H3UQdRV1GA=="), A = Color3.fromRGB(45, 212, 255), B = Color3.fromRGB(106, 123, 255) },
    { name = _d("dTl0KnQndRU="), A = Color3.fromRGB(43, 227, 154), B = Color3.fromRGB(45, 212, 255) },
    { name = _d("dTJ1FXUfdRV0Jw=="), A = Color3.fromRGB(255, 138, 61), B = Color3.fromRGB(255, 61, 113) },
    { name = _d("dQV1G3USdRU="), A = Color3.fromRGB(255, 95, 162), B = Color3.fromRGB(176, 92, 255) },
    { name = _d("dTJ1G3UedRt0J3Ub"), A = Color3.fromRGB(255, 205, 64), B = Color3.fromRGB(255, 130, 60) },
}
local _0x9c = { A = _0x9b[1].A, B = _0x9b[1].B }
local _0x9d = {}

local function _0x9e(_0x9f)
    table.insert(_0x9d, _0x9f)
    _0x9f()
end

local function _0xa0(_0x14)
    _0x9c.A, _0x9c.B = _0x14.A, _0x14.B
    for _0x57, _0x9f in _0x9d do
        _0x9f()
    end
end

local function _0xa1()
    return ColorSequence.new(_0x9c.A, _0x9c.B)
end




local _0x33 = _0x5(_0x3, _d("9cnE3MDX4tDM"), 10)
if not _0x33 then
    _0xa2(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV1EnUVdRZ0JXQmdRJ1HXQndCmF9cnE3MDX4tDMhUclMYV1GnUVdRh1EHUedCmFdRh1EIV0JHUbdRJ1EXUVdRh1FQ=="), _d("wNfXytc="))
    return
end
for _0x57, name in { _d("5MHIzMv1xMvAyQ=="), _d("5MHIzMv1xMvAyeD29Q==") } do
    local _0x34 = _0x33:FindFirstChild(name)
    if _0x34 and _0x34 ~= script then
        _0x34:Destroy()
    end
end

local _0x35 = _0x51(_d("9sbXwMDL4tDM"), {
    Name = _d("5MHIzMv1xMvAyQ=="),
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
    Parent = _0x33,
})
local _0xa3 = _0x51(_d("48rJwcDX"), { Name = _d("5MHIzMv1xMvAyeD29Q=="), Parent = _0x33 })

local function _0xa4()
    local _0x79 = _0x35.AbsoluteSize
    if _0x79.X < 10 or _0x79.Y < 10 then
        _0x79 = _0x44.ViewportSize
    end
    return _0x79
end

local _0xa5 = _0x51(_d("49fEyMA="), {
    Name = _d("8dfExsDX1g=="),
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    _0xa6 = 1,
    Parent = _0x35,
})


local _0xa7 = { fps = 0, ping = 0 }
do
    local _0xa8, _0xa9 = 0, 0
    RunService.RenderStepped:Connect(function(_0xaa)
        _0xa8 += 1
        _0xa9 += _0xaa
        if _0xa9 >= 0.5 then
            _0xa7.fps = math.floor(_0xa8 / _0xa9 + 0.5)
            local ping = 0
            pcall(function()
                ping = math.floor(_0x3:GetNetworkPing() * 2000 + 0.5)
            end)
            _0xa7.ping = ping
            _0xa8, _0xa9 = 0, 0
        end
    end)
end


local _0xab = _0x51(_d("49fEyMA="), {
    Name = _d("5tfK1tbNxMzX"),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(26, 26),
    BackgroundTransparency = 1,
    _0xac = false,
    _0xa6 = 20,
    Parent = _0x35,
})
do
    local _0xad = {}
    local _0xae = {
        { Vector2.new(0.5, 0), UDim2.fromScale(0.5, 0), UDim2.fromOffset(2, 8) },
        { Vector2.new(0.5, 1), UDim2.fromScale(0.5, 1), UDim2.fromOffset(2, 8) },
        { Vector2.new(0, 0.5), UDim2.fromScale(0, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(1, 0.5), UDim2.fromScale(1, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(2, 2) },
    }
    for _0x57, _0x79 in _0xae do
        local bar = _0x51(_d("49fEyMA="), {
            AnchorPoint = _0x79[1],
            Position = _0x79[2],
            Size = _0x79[3],
            BackgroundColor3 = _0x9c.A,
            _0xaf = 0,
            _0xa6 = 20,
            Parent = _0xab,
        }, { _0x5a(Color3.new(0, 0, 0), 0.55, 1) })
        table.insert(_0xad, bar)
    end
    _0x9e(function()
        for _0x57, bar in _0xad do
            bar.BackgroundColor3 = _0x9c.A
        end
    end)
end


local _0xb0 = _0x51(_d("49fEyMA="), {
    Name = _d("5MzI8cDW0ffEwczQ1g=="),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(_0x86.AimRadius * 2, _0x86.AimRadius * 2),
    BackgroundTransparency = 1,
    _0xac = false,
    _0xa6 = 19,
    Parent = _0x35,
}, { _0x58(999), _0x5a(_0x9c.A, 0.18, 1.5) })
_0x9e(function()
    local _0xb1 = _0xb0:FindFirstChildOfClass(_d("8Oz20dfKzsA="))
    if _0xb1 then _0xb1.Color = _0x9c.A end
end)


local _0xb2 = _0x51(_d("49fEyMA="), {
    Name = _d("7fDh"),
    Position = UDim2.fromOffset(12, 70),
    Size = UDim2.fromOffset(210, 0),
    _0xb3 = Enum.AutomaticSize.Y,
    BackgroundColor3 = _0x46.Bg,
    BackgroundTransparency = 0.2,
    _0xac = false,
    _0xa6 = 15,
    Parent = _0x35,
}, { _0x58(10), _0x5a(_0x46.White, 0.9, 1), _0x5e(10, 8) })
local _0xb4 = _0x51(_d("8cDd0enEx8DJ"), {
    Size = UDim2.new(1, 0, 0, 0),
    _0xb3 = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    _0x4a = _d(""),
    TextColor3 = _0x46.Text,
    _0xb5 = Enum.Font.GothamMedium,
    _0xb6 = 12,
    _0xb7 = Enum.TextXAlignment.Left,
    _0xb8 = Enum.TextYAlignment.Top,
    _0xa6 = 16,
    Parent = _0xb2,
})


local _0xb9 = _0x51(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -20),
    Size = UDim2.fromOffset(280, 220),
    BackgroundTransparency = 1,
    _0xa6 = 50,
    Parent = _0x35,
}, {
    _0x51(_d("8OzpzNbR6cTcytDR"), {
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }),
})

local function _0xba(text, _0xbb)
    local _0xbc = _0x9c.A
    if _0xbb == _d("yss=") then
        _0xbc = _0x46.Good
    elseif _0xbb == _d("ysPD") then
        _0xbc = _0x46.Bad
    elseif _0xbb == _d("0sTXyw==") then
        _0xbc = _0x46.Warn
    end

    local _0x34 = {}
    for _0x57, _0xbd in _0xb9:GetChildren() do
        if _0xbd:IsA(_d("49fEyMA=")) then
            table.insert(_0x34, _0xbd)
        end
    end
    if #_0x34 >= 4 then
        _0x34[1]:Destroy()
    end

    local _0xbe = _0x51(_d("49fEyMA="), {
        Size = UDim2.fromOffset(270, 0),
        BackgroundColor3 = _0x46.Card,
        BackgroundTransparency = 0.04,
        _0xbf = true,
        _0xc0 = _0x68(),
        _0xa6 = 50,
        Parent = _0xb9,
    }, { _0x58(10), _0x5a(_0x46.White, 0.88, 1) })

    _0x51(_d("49fEyMA="), {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 3, 1, 0),
        BackgroundColor3 = _0xbc,
        _0xaf = 0,
        _0xa6 = 51,
        Parent = _0xbe,
    })

    _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -24, 0, 36),
        BackgroundTransparency = 1,
        _0x4a = text,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        _0xc1 = Enum.TextTruncate.AtEnd,
        _0xa6 = 51,
        Parent = _0xbe,
    })

    _0x63(_0xbe, { Size = UDim2.fromOffset(270, 36) }, 0.22, Enum.EasingStyle.Back)
    task.delay(2.4, function()
        if _0xbe.Parent then
            _0x63(_0xbe, { Size = UDim2.fromOffset(270, 0) }, 0.2)
            task.wait(0.25)
            _0xbe:Destroy()
        end
    end)
end


local _0xc2 = { lines = {} }

local function _0xa2(text, _0xbb)
    local _0x5b = _d("hpyTnJPnlw==")
    if _0xbb == _d("wNfX") then
        _0x5b = _d("huPjkJGTkQ==")
    elseif _0xbb == _d("ys4=") then
        _0x5b = _d("hpGT4ead5g==")
    end
    table.insert(_0xc2.lines, string.format(_d("mcPKy9GFxsrJyteYh4DWh5uA1pmKw8rL0Zs="), _0x5b, text))
    while #_0xc2.lines > 80 do
        table.remove(_0xc2.lines, 1)
    end
    if _0xc2.label then
        _0xc2.label.Text = table.concat(_0xc2.lines, _d("+cs="))
        task.defer(function()
            if _0xc2.page then
                _0xc2.page.CanvasPosition = Vector2.new(0, 1e6)
            end
        end)
    end
end




local Fly = { up = false, down = false, vel = Vector3.zero }
local _0xc3 = { yaw = 0, pitch = 0, pos = Vector3.zero, looking = false }
local Noclip = { touched = {} }
local ESP = { data = {} }
local _0xc4 = {}
local _0xc5 = { back = nil, points = {} }
local _0xc6 = { target = nil }
local _0xc7 = { part = nil, hidden = {} }
local _0xc8 = {}
local _0xc9 




local _0xca = {}
task.spawn(function()
    local _0x41, _0xcb = pcall(function()
        local _0xcc = _0x3:WaitForChild(_d("9cnE3MDX9sbXzNXR1g=="))
        local _0xcd = require(_0xcc:WaitForChild(_d("9cnE3MDX6MrB0MnA"), 10))
        return _0xcd:GetControls()
    end)
    if _0x41 then
        _0xca.controls = _0xcb
    end
end)

local function _0xce()
    if _0xca.controls then
        local _0x56 = _0xca.controls:GetMoveVector()
        if typeof(_0x56) == _d("88DG0crXlg==") then
            return _0x56
        end
    end
    local _0xcf = _0x6a()
    if _0xcf then
        local _0xd0 = _0x44.CFrame:VectorToObjectSpace(_0xcf.MoveDirection)
        return Vector3.new(_0xd0.X, 0, _0xd0.Z)
    end
    return Vector3.zero
end


local function _0xd1(cf)
    local _0xd2 = _0xce()
    local _0x65 = cf.RightVector * _0xd2.X - cf.LookVector * _0xd2.Z
    if _0x0:GetFocusedTextBox() == nil then
        if _0x0:IsKeyDown(Enum.KeyCode.Space) or _0x0:IsKeyDown(Enum.KeyCode.E) then
            _0x65 += Vector3.yAxis
        end
        if _0x0:IsKeyDown(Enum.KeyCode.LeftControl) or _0x0:IsKeyDown(Enum.KeyCode.Q) then
            _0x65 -= Vector3.yAxis
        end
    end
    if Fly.up then
        _0x65 += Vector3.yAxis
    end
    if Fly.down then
        _0x65 -= Vector3.yAxis
    end
    return _0x65
end

local function _0xd3()
    if _0xc9 then
        _0xc9.Visible = (_0x86.Fly or _0x86.Freecam) and _0x0.TouchEnabled
    end
end


local function _0xd4()
    local _0xd5 = _0x6b()
    if _0xd5 then
        _0xd5.Anchored = _0x86.Freeze or _0x86.Freecam
    end
end




function Fly.stop()
    for _0x57, _0x55 in { _d("xNHR"), _d("ydM="), _d("xMk=") } do
        if Fly[_0x55] then
            Fly[_0x55]:Destroy()
            Fly[_0x55] = nil
        end
    end
    Fly.vel = Vector3.zero
    local _0xcf = _0x6a()
    if _0xcf and _0xcf.Health > 0 then
        _0xcf.PlatformStand = false
        _0xcf:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

function Fly.start()
    Fly.stop()
    local _0xd5, _0xcf = _0x6b(), _0x6a()
    if not _0xd5 or not _0xcf then
        return
    end

    Fly.att = _0x51(_d("5NHRxMbNyMDL0Q=="), { Name = _d("5PX648nc5NHRxMbNyMDL0Q=="), Parent = _0xd5 })
    Fly.lv = _0x51(_d("6czLwMTX88DJysbM0dw="), {
        Attachment0 = Fly.att,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        VelocityConstraintMode = Enum.VelocityConstraintMode.Vector,
        MaxForce = math.huge,
        VectorVelocity = Vector3.zero,
        Parent = _0xd5,
    })
    Fly.al = _0x51(_d("5MnMwsvq18zAy9HE0czKyw=="), {
        Mode = Enum.OrientationAlignmentMode.OneAttachment,
        Attachment0 = Fly.att,
        MaxTorque = math.huge,
        Responsiveness = 40,
        CFrame = _0xd5.CFrame.Rotation,
        Parent = _0xd5,
    })
    _0xcf.PlatformStand = true
end




function _0xc3.start()
    if _0xc6.target then
        _0xc6.stop()
    end
    local cf = _0x44.CFrame
    local _0xd6 = cf.LookVector
    _0xc3.yaw = math.atan2(-_0xd6.X, -_0xd6.Z)
    _0xc3.pitch = math.asin(math.clamp(_0xd6.Y, -1, 1))
    _0xc3.pos = cf.Position
    _0xc3.prevType = _0x44.CameraType
    _0x44.CameraType = Enum.CameraType.Scriptable
    _0xd4()
end

function _0xc3.stop()
    if _0xc3.looking then
        _0xc3.looking = false
        _0x0.MouseBehavior = Enum.MouseBehavior.Default
    end
    local _0x14 = _0xc3.prevType
    if not _0x14 or _0x14 == Enum.CameraType.Scriptable then
        _0x14 = Enum.CameraType.Custom
    end
    _0x44.CameraType = _0x14
    local _0xcf = _0x6a()
    if _0xcf then
        _0x44.CameraSubject = _0xcf
    end
    _0xd4()
end


RunService.RenderStepped:Connect(function(_0xaa)
    if _0x86.Freecam then
        local _0xd7 = CFrame.fromEulerAnglesYXZ(_0xc3.pitch, _0xc3.yaw, 0)
        local _0x65 = _0xd1(_0xd7)
        if _0x65.Magnitude > 1 then
            _0x65 = _0x65.Unit
        end
        local _0xd8 = 1
        if _0x0:GetFocusedTextBox() == nil and _0x0:IsKeyDown(Enum.KeyCode.LeftShift) then
            _0xd8 = 3
        end
        _0xc3.pos += _0x65 * _0x86.FreecamSpeed * _0xd8 * _0xaa
        _0x44.CFrame = CFrame.new(_0xc3.pos) * _0xd7
        if Fly.lv then
            Fly.lv.VectorVelocity = Vector3.zero
        end
        return
    end

    if not (_0x86.Fly and Fly.lv and Fly.lv.Parent) then
        return
    end
    local cf = _0x44.CFrame
    local _0x65 = _0xd1(cf)
    if _0x65.Magnitude > 1 then
        _0x65 = _0x65.Unit
    end
    Fly.vel = Fly.vel:Lerp(_0x65 * _0x86.FlySpeed, math.clamp(_0xaa * 10, 0, 1))
    Fly.lv.VectorVelocity = Fly.vel

    local _0xd6 = cf.LookVector
    local _0xd9 = Vector3.new(_0xd6.X, 0, _0xd6.Z)
    if _0xd9.Magnitude > 0.01 and Fly.al then
        Fly.al.CFrame = CFrame.lookAt(Vector3.zero, _0xd9.Unit)
    end
end)




RunService.Stepped:Connect(function()
    if not _0x86.Noclip then
        return
    end
    local _0x72 = _0x69()
    if not _0x72 then
        return
    end
    for _0x57, part in _0x72:GetDescendants() do
        if part:IsA(_d("58TWwPXE19E=")) and part.CanCollide then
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




function ESP.teamColor(_0x7d)
    if _0x7d.Team then
        return _0x7d.TeamColor.Color
    end
    return Color3.fromRGB(255, 90, 110)
end

function ESP.remove(_0x7d)
    local data = ESP.data[_0x7d]
    if data then
        for _0x57, _0x1f in data.objs do
            _0x1f:Destroy()
        end
        ESP.data[_0x7d] = nil
    end
end

function ESP.apply(_0x7d)
    ESP.remove(_0x7d)
    if _0x7d == _0x3 or not _0x86.ESP then
        return
    end
    local _0x72 = _0x7d.Character
    local _0xda = _0x72 and _0x72:FindFirstChild(_d("7cDEwQ=="))
    if not _0x72 or not _0xda then
        return
    end

    local _0x5b = ESP.teamColor(_0x7d)

    local highlight = _0x51(_d("7czCzcnMws3R"), {
        Name = _d("5PX64Pb1"),
        Adornee = _0x72,
        FillColor = _0x5b,
        FillTransparency = 0.7,
        OutlineColor = _0x46.White,
        OutlineTransparency = 0,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
        Parent = _0x72,
    })

    local billboard = _0x51(_d("58zJycfKxNfB4tDM"), {
        Name = _d("5PX68cTC"),
        Adornee = _0xda,
        Size = UDim2.fromOffset(170, 44),
        _0xdb = Vector3.new(0, 2.8, 0),
        _0xdc = true,
        ResetOnSpawn = false,
        _0xdd = _0x86.ESPNames,
        Parent = _0xa3,
    })

    local nameLabel = _0x51(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        _0x4a = _0x7d.DisplayName,
        TextColor3 = _0x5b,
        _0xde = 0.35,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 14,
        Parent = billboard,
    })

    local infoLabel = _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(0, 16),
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundTransparency = 1,
        _0x4a = _d(""),
        TextColor3 = _0x46.Text,
        _0xde = 0.5,
        _0xb5 = Enum.Font.Gotham,
        _0xb6 = 12,
        Parent = billboard,
    })

    local _0xdf = _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 34),
        Size = UDim2.fromOffset(80, 5),
        BackgroundColor3 = Color3.fromRGB(18, 18, 26),
        _0xaf = 0,
        Parent = billboard,
    }, { _0x58(3), _0x5a(Color3.new(0, 0, 0), 0.3, 1) })

    local barFill = _0x51(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x46.Good,
        _0xaf = 0,
        Parent = _0xdf,
    }, { _0x58(3) })

    local line = _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(0, 1.5),
        BackgroundColor3 = _0x5b,
        _0xaf = 0,
        _0xac = false,
        Parent = _0xa5,
    })

    ESP.data[_0x7d] = {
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
    for _0x57, _0x7d in Players:GetPlayers() do
        if _0x86.ESP then
            ESP.apply(_0x7d)
        else
            ESP.remove(_0x7d)
        end
    end
end

local function _0xe0(_0x7d)
    _0x7d.CharacterAdded:Connect(function(_0x72)
        _0x72:WaitForChild(_d("7cDEwQ=="), 5)
        task.wait(0.1)
        ESP.apply(_0x7d)
    end)
    if _0x7d.Character then
        task.defer(ESP.apply, _0x7d)
    end
end

for _0x57, _0x7d in Players:GetPlayers() do
    _0xe0(_0x7d)
end
Players.PlayerAdded:Connect(_0xe0)
Players.PlayerRemoving:Connect(ESP.remove)


do
    local _0xe1 = 0
    RunService.Heartbeat:Connect(function(_0xaa)
        if not _0x86.ESP then
            return
        end
        _0xe1 += _0xaa
        if _0xe1 < 0.1 then
            return
        end
        _0xe1 = 0

        local _0xe2 = _0x6b()
        for _0x7d, data in ESP.data do
            local _0x72 = _0x7d.Character
            local _0xd5 = _0x72 and _0x72:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
            local _0xcf = _0x72 and _0x72:FindFirstChildOfClass(_d("7dDIxMvKzME="))
            if _0xd5 and _0xcf then
                local _0x5b = ESP.teamColor(_0x7d)
                data.nameLabel.TextColor3 = _0x5b
                data.highlight.FillColor = _0x5b
                data.line.BackgroundColor3 = _0x5b

                local dist = _0xe2 and (_0xd5.Position - _0xe2.Position).Magnitude or 0
                data.dist = dist
                local _0xe3 = dist <= _0x86.ESPDistance
                data.highlight.Enabled = _0xe3
                data.billboard.Enabled = _0xe3 and _0x86.ESPNames
                data.infoLabel.Text = string.format(_d("gMGFyIWFZxKFhYDBhe31"), math.floor(dist), math.floor(_0xcf.Health))

                local _0xe4 = 0
                if _0xcf.MaxHealth > 0 then
                    _0xe4 = math.clamp(_0xcf.Health / _0xcf.MaxHealth, 0, 1)
                end
                data.barFill.Size = UDim2.fromScale(_0xe4, 1)
                data.barFill.BackgroundColor3 = Color3.fromHSV(_0xe4 * 0.33, 0.75, 1)
            else
                data.dist = math.huge
            end
        end
    end)
end


RunService.RenderStepped:Connect(function()
    if not (_0x86.ESP and _0x86.Tracers) then
        return
    end
    local _0xe5 = _0xa4()
    local _0xe6 = Vector2.new(_0xe5.X / 2, _0xe5.Y - 8)
    for _0x7d, data in ESP.data do
        local _0x72 = _0x7d.Character
        local _0xd5 = _0x72 and _0x72:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
        local line = data.line
        if _0xd5 and data.dist <= _0x86.ESPDistance then
            local pos = _0x44:WorldToViewportPoint(_0xd5.Position)
            if pos.Z > 0 then
                local target = Vector2.new(pos.X, pos.Y)
                local _0xe7 = target - _0xe6
                line.Size = UDim2.fromOffset(_0xe7.Magnitude, 1.5)
                line.Position = UDim2.fromOffset((_0xe6.X + target.X) / 2, (_0xe6.Y + target.Y) / 2)
                line.Rotation = math.deg(math.atan2(_0xe7.Y, _0xe7.X))
                line.Visible = true
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    end
end)




function _0xc4.setFullbright(_0xe8)
    if _0xe8 then
        _0xc4.fb = {
            Brightness = Lighting.Brightness,
            GlobalShadows = Lighting.GlobalShadows,
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
        }
        Lighting.Brightness = 2
        Lighting.GlobalShadows = false
        Lighting.Ambient = _0x46.White
        Lighting.OutdoorAmbient = _0x46.White
    elseif _0xc4.fb then
        for _0xe9, _0x23 in _0xc4.fb do
            Lighting[_0xe9] = _0x23
        end
        _0xc4.fb = nil
    end
end

function _0xc4.setNoFog(_0xe8)
    if _0xe8 then
        _0xc4.fog = { FogEnd = Lighting.FogEnd, atm = {} }
        for _0x57, _0x1f in Lighting:GetChildren() do
            if _0x1f:IsA(_d("5NHIytbVzcDXwA==")) then
                _0xc4.fog.atm[_0x1f] = { Density = _0x1f.Density, Haze = _0x1f.Haze }
                _0x1f.Density = 0
                _0x1f.Haze = 0
            end
        end
        Lighting.FogEnd = 1e6
    elseif _0xc4.fog then
        Lighting.FogEnd = _0xc4.fog.FogEnd
        for _0x1f, _0xea in _0xc4.fog.atm do
            if _0x1f.Parent then
                _0x1f.Density = _0xea.Density
                _0x1f.Haze = _0xea.Haze
            end
        end
        _0xc4.fog = nil
    end
end




function _0xc5.go(cf)
    local _0xd5 = _0x6b()
    if not _0xd5 then
        return false
    end
    _0xc5.back = _0xd5.CFrame
    _0xd5.CFrame = cf
    return true
end

function _0xc5.toPlayer(_0x7d)
    local target = _0x7d.Character and _0x7d.Character:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
    if target and _0xc5.go(target.CFrame * CFrame.new(0, 0, 3)) then
        _0xba(_d("dQd1EHUedRB1GnUbdCV0J4V1H4U=") .. _0x7d.DisplayName, _d("zMvDyg=="))
        return true
    end
    _0xba(_d("dTh1EIV0JnURdRV1HnUbdCR0KZ+FdCaFdR11FnQldRt1H3UVhXUYdRB0J4V1GnUQdCV0JHUbdRh1FXUTdRU="), _d("0sTXyw=="))
    return false
end

function _0xc5.toPos(_0x56)
    if _0xc5.go(CFrame.new(_0x56)) then
        _0xba(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x73(_0x56), _d("zMvDyg=="))
        return true
    end
    return false
end

function _0xc5.toSpawn()
    local _0xeb = workspace:FindFirstChildWhichIsA(_d("9tXE0svpysbE0czKyw=="), true)
    if _0xeb then
        _0xc5.go(_0xeb.CFrame + Vector3.new(0, _0xeb.Size.Y / 2 + 4, 0))
        _0xba(_d("dQd1EHUedRB1GnUbdCV0J4V1GHUVhXQkdRp1FXUXdRg="), _d("zMvDyg=="))
        return true
    end
    _0xba(_d("9tXE0svpysbE0czKy4V1GHUVhXUfdRV0JXQndRCFdRh1EIV1GHUVdRx1EXUQdRg="), _d("0sTXyw=="))
    return false
end

function _0xc5.goBack()
    local _0xd5 = _0x6b()
    if _0xd5 and _0xc5.back then
        local _0xec = _0xd5.CFrame
        _0xd5.CFrame = _0xc5.back
        _0xc5.back = _0xec
        _0xba(_d("dTd1EHQldRh0JnUedCR0KoV1GHUVhXUadCV1G3QtdR50JnQrhXUadRt1EnUddCN1HXQr"), _d("zMvDyg=="))
        return true
    end
    _0xba(_d("dTh1EHQnhXQkdRt0IHQldRV1GHQ0dRh1GHUbdRyFdRp1G3USdR10I3UddR0="), _d("0sTXyw=="))
    return false
end

function _0xc5.save(name)
    local _0xd5 = _0x6b()
    if not _0xd5 then
        return false
    end
    if #_0xc5.points >= 25 then
        _0xba(_d("dTl1FXUfdCR1HXUZdCZ1GYWXkIV0J3UbdCJ1EHUf"), _d("0sTXyw=="))
        return false
    end
    if not name or name == _d("") then
        name = _d("dQd1G3QidR91FYU=") .. (#_0xc5.points + 1)
    end
    table.insert(_0xc5.points, { name = name, cf = _0xd5.CFrame })
    if _0x98.rebuildPoints then
        _0x98.rebuildPoints()
    end
    _0xba(_d("dQd1G3QidR91FYV0JHUbdCB0JXUVdRh1EHUYdRWfhQ==") .. name, _d("yss="))
    return true, name
end

function _0xc5.find(name)
    name = string.lower(name or _d(""))
    for _0x57, _0x15 in _0xc5.points do
        if string.lower(_0x15.name) == name then
            return _0x15
        end
    end
    for _0x57, _0x15 in _0xc5.points do
        if string.find(string.lower(_0x15.name), name, 1, true) then
            return _0x15
        end
    end
    return nil
end




function _0xc6.stop()
    _0xc6.target = nil
    local _0xcf = _0x6a()
    if _0xcf then
        _0x44.CameraSubject = _0xcf
    end
    if _0x98.rebuildPlayers then
        _0x98.rebuildPlayers()
    end
end

function _0xc6.toggle(_0x7d)
    if _0xc6.target == _0x7d then
        _0xc6.stop()
        _0xba(_d("dTh1FXUUdR50K3URdRB1GHUddRCFdRd0LnUfdR50K3QidRB1GHUb"), _d("zMvDyg=="))
        return
    end
    local _0xcf = _0x7d.Character and _0x7d.Character:FindFirstChildOfClass(_d("7dDIxMvKzME="))
    if _0xcf then
        if _0x86.Freecam and _0x95.Freecam then
            _0x95.Freecam(false, true)
        end
        _0xc6.target = _0x7d
        _0x44.CameraSubject = _0xcf
        _0xba(_d("dTh1FXUUdR50K3URdRV0K4V1EnUVhQ==") .. _0x7d.DisplayName, _d("zMvDyg=="))
        if _0x98.rebuildPlayers then
            _0x98.rebuildPlayers()
        end
    end
end


RunService.Heartbeat:Connect(function()
    if _0xc6.target then
        local _0xcf = _0xc6.target.Character and _0xc6.target.Character:FindFirstChildOfClass(_d("7dDIxMvKzME="))
        if _0xcf and _0x44.CameraSubject ~= _0xcf then
            _0x44.CameraSubject = _0xcf
        end
    end
end)

Players.PlayerRemoving:Connect(function(_0x7d)
    if _0xc6.target == _0x7d then
        _0xc6.stop()
    end
    if _0xb.target == _0x7d.Name and _0xa then
        _0xa:FireServer(_d("9tHK1Q=="))
    end
end)




local _0xed = _0x51(_d("9sDJwMbRzMrL58rd"), {
    Name = _d("5PX67MvW1cDG0Q=="),
    LineThickness = 0.04,
    Color3 = _0x9c.A,
    SurfaceColor3 = _0x9c.A,
    SurfaceTransparency = 0.82,
    Parent = _0xa3,
})
_0x9e(function()
    _0xed.Color3 = _0x9c.A
    _0xed.SurfaceColor3 = _0x9c.A
end)

function _0xc7.select(part)
    _0xc7.part = part
    _0xed.Adornee = part
    if _0x98.inspectInfo then
        _0x98.inspectInfo(part)
    end
end

function _0xc7.teleport()
    local part = _0xc7.part
    if part and part.Parent and part:IsA(_d("58TWwPXE19E=")) then
        _0xc5.go(CFrame.new(part.Position + Vector3.new(0, part.Size.Y / 2 + 4, 0)))
        _0xba(_d("dQd1EHUedRB1GnUbdCV0J4V1H4V1G3UUdC91EHUfdCd0Jg=="), _d("zMvDyg=="))
    else
        _0xba(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUbdRR0L3UQdR90Jw=="), _d("0sTXyw=="))
    end
end

function _0xc7.hide()
    local part = _0xc7.part
    if part and part:IsA(_d("58TWwPXE19E=")) then
        _0xc7.hidden[part] = true
        part.LocalTransparencyModifier = 1
        _0xba(_d("dQR1H3QldC50J3UbhXQndRt1HnQpdR91G4V0JoV0J3UQdRR0Kg=="), _d("zMvDyg=="))
    else
        _0xba(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUbdRR0L3UQdR90Jw=="), _d("0sTXyw=="))
    end
end

function _0xc7.restore()
    local _0x77 = 0
    for part in _0xc7.hidden do
        if part.Parent then
            part.LocalTransparencyModifier = 0
        end
        _0x77 += 1
    end
    table.clear(_0xc7.hidden)
    _0xba(_d("dTp1G3UfdRV1EnUVdRh1G4V1G3UUdC91EHUfdCd1G3UXn4U=") .. _0x77, _d("zMvDyg=="))
end




function _0xc8.setCustomMove(_0xe8)
    local _0xcf = _0x6a()
    if _0xe8 then
        if _0xcf and not _0xc8.prev then
            _0xc8.prev = {
                WalkSpeed = _0xcf.WalkSpeed,
                UseJumpPower = _0xcf.UseJumpPower,
                JumpPower = _0xcf.JumpPower,
                JumpHeight = _0xcf.JumpHeight,
            }
        end
    elseif _0xcf and _0xc8.prev then
        _0xcf.UseJumpPower = _0xc8.prev.UseJumpPower
        _0xcf.WalkSpeed = _0xc8.prev.WalkSpeed
        _0xcf.JumpPower = _0xc8.prev.JumpPower
        _0xcf.JumpHeight = _0xc8.prev.JumpHeight
        _0xc8.prev = nil
    end
end

function _0xc8.rejoin()
    local _0x41 = pcall(function()
        if game.JobId ~= _d("") then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _0x3)
        else
            TeleportService:Teleport(game.PlaceId, _0x3)
        end
    end)
    if not _0x41 then
        _0xba(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV1GnUQdCV1EHUSdRV1HHQndR2FjXUXhfbR0MHMyoV1GHUQdRF1G3QkdCd0JnUadRh1G4w="), _d("ysPD"))
    end
end

function _0xc8.newServer()
    local _0x41 = pcall(function()
        TeleportService:Teleport(game.PlaceId, _0x3)
    end)
    if not _0x41 then
        _0xba(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV0JHUZdRB1GHUddCd0KYV0JHUQdCV1F3UQdCWFjXUXhfbR0MHMyoV1GHUQdRF1G3QkdCd0JnUadRh1G4w="), _d("ysPD"))
    end
end

function _0xc8.respawn()
    local _0xcf = _0x6a()
    if _0xcf then
        _0xcf.Health = 0
    end
end

RunService.Heartbeat:Connect(function()
    if _0x86.CustomMove then
        local _0xcf = _0x6a()
        if _0xcf then
            _0xcf.WalkSpeed = _0x86.WalkSpeed
            _0xcf.UseJumpPower = true
            _0xcf.JumpPower = _0x86.JumpPower
        end
    end
end)


_0x0.JumpRequest:Connect(function()
    if _0x86.InfJump then
        local _0xcf = _0x6a()
        if _0xcf then
            _0xcf:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)


_0x3.Idled:Connect(function()
    if _0x86.AntiAFK then
        _0x1:CaptureController()
        _0x1:ClickButton2(Vector2.zero)
    end
end)


_0x3.CharacterAdded:Connect(function(_0x72)
    Fly.att, Fly.lv, Fly.al = nil, nil, nil
    Fly.vel = Vector3.zero
    table.clear(Noclip.touched)
    _0xc6.target = nil
    if _0x98.rebuildPlayers then
        _0x98.rebuildPlayers()
    end
    _0x72:WaitForChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="), 5)
    task.wait(0.3)
    if _0x86.Fly then
        Fly.start()
    end
    if _0x86.Freeze or _0x86.Freecam then
        _0xd4()
    end
    if _0x86.Freecam then
        _0x44.CameraType = Enum.CameraType.Scriptable
    end
end)




local _0xee = 52

local _0xef = _0x51(_d("49fEyMA="), {
    Name = _d("8szLwcrS"),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(580, 420),
    BackgroundTransparency = 1,
    _0xa6 = 5,
    Parent = _0x35,
})
local _0xf0 = _0x51(_d("8Oz2xsTJwA=="), { Scale = _0x86.UIScale, Parent = _0xef })

local _0xf1 = _0x51(_d("49fEyMA="), {
    Name = _d("6MTMyw=="),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = _0x46.White,
    _0xbf = true,
    _0xa6 = 5,
    Parent = _0xef,
}, {
    _0x58(16),
    _0x51(_d("8Ozi18TBzMDL0Q=="), {
        Rotation = 90,
        Color = ColorSequence.new(Color3.fromRGB(26, 26, 41), Color3.fromRGB(12, 12, 19)),
    }),
})
local _0xf2 = _0x51(_d("8Oz2xsTJwA=="), { Scale = 1, Parent = _0xf1 })


local _0xf3 = _0x51(_d("8Oz20dfKzsA="), {
    Color = _0x46.White,
    Thickness = 1.5,
    Transparency = 0.25,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    Parent = _0xf1,
})
local _0xf4 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Parent = _0xf3 })
_0x9e(function()
    _0xf4.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, _0x9c.A),
        ColorSequenceKeypoint.new(0.5, _0x9c.B),
        ColorSequenceKeypoint.new(1, _0x9c.A),
    })
end)
RunService.RenderStepped:Connect(function()
    if _0xef.Visible then
        _0xf4.Rotation = (os.clock() * 50) % 360
    end
end)


local _0xf5 = _0x51(_d("49fEyMA="), {
    Name = _d("8crV58TX"),
    Size = UDim2.new(1, 0, 0, _0xee),
    BackgroundTransparency = 1,
    Parent = _0xf1,
})
_0x51(_d("49fEyMA="), {
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BackgroundColor3 = _0x46.White,
    BackgroundTransparency = 0.92,
    _0xaf = 0,
    Parent = _0xf5,
})

local _0xf6 = _0x51(_d("49fEyMA="), {
    Position = UDim2.fromOffset(14, 10),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = _0x46.White,
    Parent = _0xf5,
}, { _0x58(10) })
local _0xf7 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Rotation = 45, Parent = _0xf6 })
_0x9e(function()
    _0xf7.Color = _0xa1()
end)
_0x51(_d("8cDd0enEx8DJ"), {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    _0x4a = _d("5A=="),
    TextColor3 = _0x46.White,
    _0xb5 = Enum.Font.GothamBlack,
    _0xb6 = 18,
    Parent = _0xf6,
})
_0x51(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(56, 8),
    Size = UDim2.fromOffset(200, 18),
    BackgroundTransparency = 1,
    _0x4a = _d("5OHo7OuF9eTr4Ok="),
    TextColor3 = _0x46.Text,
    _0xb5 = Enum.Font.GothamBlack,
    _0xb6 = 15,
    _0xb7 = Enum.TextXAlignment.Left,
    Parent = _0xf5,
})
local _0x3a = _0x51(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(56, 27),
    Size = UDim2.fromOffset(200, 14),
    BackgroundTransparency = 1,
    _0x4a = _0xc.Version,
    TextColor3 = _0x46.Sub,
    _0xb5 = Enum.Font.Gotham,
    _0xb6 = 11,
    _0xb7 = Enum.TextXAlignment.Left,
    Parent = _0xf5,
})
local function _0xf8()
    _0x3a.Text = _0xc.Version .. _d("hYVnEoWF") .. _0x7f(_0xc.Keys.Menu) .. _d("hYiFdRl1EHUYdCs=")
end
_0xf8()

local _0xf9 = _0x51(_d("8cDd0efQ0dHKyw=="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -12, 0.5, 0),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = _0x46.Item,
    BackgroundTransparency = 0.3,
    _0x4a = _d("ZjI="),
    TextColor3 = _0x46.Sub,
    _0xb5 = Enum.Font.GothamBold,
    _0xb6 = 22,
    _0xfa = false,
    Parent = _0xf5,
}, { _0x58(9) })
_0xf9.MouseEnter:Connect(function()
    _0x63(_0xf9, { BackgroundColor3 = _0x46.Bad, BackgroundTransparency = 0, TextColor3 = _0x46.White })
end)
_0xf9.MouseLeave:Connect(function()
    _0x63(_0xf9, { BackgroundColor3 = _0x46.Item, BackgroundTransparency = 0.3, TextColor3 = _0x46.Sub })
end)


local _0xfb = _0x51(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -52, 0.5, 0),
    Size = UDim2.fromOffset(0, 26),
    _0xb3 = Enum.AutomaticSize.X,
    BackgroundColor3 = _0x46.Item,
    BackgroundTransparency = 0.3,
    Parent = _0xf5,
}, { _0x58(8), _0x5e(10, 0) })
local _0xfc = _0x51(_d("8cDd0enEx8DJ"), {
    Size = UDim2.fromOffset(0, 26),
    _0xb3 = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    _0x4a = _d("iIiF4/X2"),
    TextColor3 = _0x46.Sub,
    _0xb5 = Enum.Font.GothamMedium,
    _0xb6 = 11,
    Parent = _0xfb,
})


_0xf5.InputBegan:Connect(function(_0x3b)
    if _0x6c(_0x3b) then
        local _0xfd, _0xfe = _0x3b.Position, _0xef.Position
        _0x99.finish = nil
        _0x99.move = function(_0xff)
            local _0xe7 = _0xff.Position - _0xfd
            local _0xe5 = _0xa4()
            local _0x100 = _0xef.AbsoluteSize
            local _0x101 = math.max((_0xe5.X - _0x100.X) / 2, 0)
            local _0x102 = math.max((_0xe5.Y - _0x100.Y) / 2, 0)
            _0xef.Position = UDim2.new(
                0.5,
                math.clamp(_0xfe.X.Offset + _0xe7.X, -_0x101, _0x101),
                0.5,
                math.clamp(_0xfe.Y.Offset + _0xe7.Y, -_0x102, _0x102)
            )
        end
    end
end)


local _0x103 = _0x51(_d("49fEyMA="), {
    Name = _d("9szBwMfE1w=="),
    Position = UDim2.fromOffset(0, _0xee),
    Size = UDim2.new(0, 156, 1, -_0xee),
    BackgroundColor3 = Color3.fromRGB(9, 9, 15),
    BackgroundTransparency = 0.45,
    _0xaf = 0,
    Parent = _0xf1,
})
_0x51(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.fromScale(1, 0),
    Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = _0x46.White,
    BackgroundTransparency = 0.93,
    _0xaf = 0,
    Parent = _0x103,
})

local _0x104 = _0x51(_d("9sbXysnJzMvC49fEyMA="), {
    Position = UDim2.fromOffset(8, 10),
    Size = UDim2.new(1, -16, 1, -72),
    BackgroundTransparency = 1,
    _0xaf = 0,
    _0x105 = 0,
    _0x106 = Enum.ScrollingDirection.Y,
    _0x107 = Enum.AutomaticSize.Y,
    _0x108 = UDim2.new(),
    Parent = _0x103,
}, {
    _0x51(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
})


local _0x109 = _0x51(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 8, 1, -10),
    Size = UDim2.new(1, -16, 0, 46),
    BackgroundColor3 = _0x46.Card,
    Parent = _0x103,
}, { _0x58(12), _0x5a(_0x46.White, 0.93, 1) })

local _0x10a = _0x51(_d("7MjEwsDpxMfAyQ=="), {
    Position = UDim2.fromOffset(7, 7),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = _0x46.Item,
    _0x10b = _d(""),
    Parent = _0x109,
}, { _0x58(16) })
local _0x10c = _0x51(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(46, 7),
    Size = UDim2.new(1, -52, 0, 16),
    BackgroundTransparency = 1,
    _0x4a = _0x3.DisplayName,
    TextColor3 = _0x46.Text,
    _0xb5 = Enum.Font.GothamBold,
    _0xb6 = 12,
    _0xb7 = Enum.TextXAlignment.Left,
    _0xc1 = Enum.TextTruncate.AtEnd,
    Parent = _0x109,
})
local _0x10d = _0x51(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(46, 23),
    Size = UDim2.new(1, -52, 0, 14),
    BackgroundTransparency = 1,
    _0x4a = _d("5Q==") .. _0x3.Name,
    TextColor3 = _0x46.Sub,
    _0xb5 = Enum.Font.Gotham,
    _0xb6 = 10,
    _0xb7 = Enum.TextXAlignment.Left,
    _0xc1 = Enum.TextTruncate.AtEnd,
    Parent = _0x109,
})

local _0x10e = {}
local function _0x10f(_0x110, _0x111)
    if _0x10e[_0x110] then
        _0x111.Image = _0x10e[_0x110]
        return
    end
    task.spawn(function()
        local _0x41, _0x112 = pcall(function()
            return Players:GetUserThumbnailAsync(_0x110, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
        end)
        if _0x41 and _0x112 then
            _0x10e[_0x110] = _0x112
            if _0x111.Parent then
                _0x111.Image = _0x112
            end
        end
    end)
end
_0x10f(_0x3.UserId, _0x10a)


local _0x113 = _0x51(_d("49fEyMA="), {
    Name = _d("5srL0cDL0Q=="),
    Position = UDim2.fromOffset(156, _0xee),
    Size = UDim2.new(1, -156, 1, -_0xee),
    BackgroundTransparency = 1,
    _0xbf = true,
    Parent = _0xf1,
})


local _0x114 = _0x51(_d("8cDd0efQ0dHKyw=="), {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 6),
    Size = UDim2.fromOffset(46, 32),
    BackgroundColor3 = _0x46.Card,
    _0x4a = _d(""),
    _0xfa = false,
    _0xa6 = 6,
    Parent = _0x35,
}, { _0x58(10), _0x5a(_0x46.White, 0.85, 1) })
for _0xff = 1, 3 do
    _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, (_0xff - 2) * 6),
        Size = UDim2.fromOffset(18, 2),
        BackgroundColor3 = _0x46.Text,
        _0xaf = 0,
        _0xa6 = 7,
        Parent = _0x114,
    }, { _0x58(1) })
end


local _0x115 = true
local _0x116 = false
local function _0x117(_0x118)
    _0x115 = _0x118
    if _0x118 then
        _0xef.Visible = true
        _0xf2.Scale = 0.92
        _0x63(_0xf2, { Scale = 1 }, 0.22, Enum.EasingStyle.Back)
    else
        _0x63(_0xf2, { Scale = 0.92 }, 0.12)
        task.delay(0.13, function()
            if not _0x115 then
                _0xef.Visible = false
            end
        end)
    end
end


local function _0x119()
    _0x116 = true
    _0x35.Enabled = false
end

local function _0x11a()
    _0x116 = false
    _0x35.Enabled = true
    _0x117(true)
end

_0x114.Activated:Connect(function()
    _0x117(not _0x115)
end)
_0xf9.Activated:Connect(function()
    _0x117(false)
end)




local _0x11b = {}
local _0x11c = {}
local _0x11d

local function _0x11e(name)
    local _0x11f = _0x51(_d("9sbXysnJzMvC49fEyMA="), {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        _0xaf = 0,
        _0x105 = 3,
        _0x106 = Enum.ScrollingDirection.Y,
        _0x107 = Enum.AutomaticSize.Y,
        _0x108 = UDim2.new(),
        _0xac = false,
        Parent = _0x113,
    }, {
        _0x51(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
        _0x51(_d("8Oz1xMHBzMvC"), {
            PaddingTop = UDim.new(0, 12),
            _0x62 = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 12),
            _0x61 = UDim.new(0, 14),
        }),
    })
    _0x9e(function()
        _0x11f.ScrollBarImageColor3 = _0x9c.A
    end)
    _0x11b[name] = _0x11f
    return _0x11f
end

local function _0x120(name)
    _0x11d = name
    for _0x121, _0x11f in _0x11b do
        if _0x121 == name then
            if not _0x11f.Visible then
                _0x11f.Position = UDim2.fromOffset(16, 0)
                _0x11f.Visible = true
                _0x63(_0x11f, { Position = UDim2.fromOffset(0, 0) }, 0.25)
            end
        else
            _0x11f.Visible = false
        end
    end
    for _0x122, _0xad in _0x11c do
        local active = _0x122 == name
        _0x63(_0xad.glow, { BackgroundTransparency = active and 0.8 or 1 })
        _0x63(_0xad.bar, { BackgroundTransparency = active and 0 or 1 })
        _0x63(_0xad.text, { TextColor3 = active and _0x46.Text or _0x46.Sub })
        _0x63(_0xad.btn, { BackgroundTransparency = 1 })
    end
end

local function _0x123(name, icon, _0x124)
    local btn = _0x51(_d("8cDd0efQ0dHKyw=="), {
        Name = name,
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 1,
        _0x4a = _d(""),
        _0xfa = false,
        _0xc0 = _0x68(),
        Parent = _0x104,
    }, { _0x58(10) })

    local glow = _0x51(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x46.White,
        BackgroundTransparency = 1,
        Parent = btn,
    }, { _0x58(10) })
    local _0x125 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Rotation = 0, Parent = glow })

    local bar = _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(3, 18),
        BackgroundColor3 = _0x46.White,
        BackgroundTransparency = 1,
        _0xaf = 0,
        Parent = btn,
    }, { _0x58(2) })
    local _0x126 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Rotation = 90, Parent = bar })

    _0x9e(function()
        _0x125.Color = _0xa1()
        _0x126.Color = _0xa1()
    end)

    local _0x127 = _0x51(_d("8cDd0enEx8DJ"), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 22, 0.5, 0),
        Size = UDim2.fromOffset(24, 24),
        BackgroundTransparency = 1,
        _0x4a = icon,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 16,
        Parent = btn,
    })
    local _0x128 = _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(42, 0),
        Size = UDim2.new(1, -46, 1, 0),
        BackgroundTransparency = 1,
        _0x4a = _0x124,
        TextColor3 = _0x46.Sub,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        Parent = btn,
    })

    _0x11c[name] = { btn = btn, glow = glow, bar = bar, icon = _0x127, text = _0x128 }

    btn.Activated:Connect(function()
        _0x120(name)
    end)
    btn.MouseEnter:Connect(function()
        if _0x11d ~= name then
            _0x63(btn, { BackgroundTransparency = 0.6 })
        end
    end)
    btn.MouseLeave:Connect(function()
        _0x63(btn, { BackgroundTransparency = 1 })
    end)
end




local function _0x129(_0x11f, _0x39)
    local _0x12a = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xb3 = Enum.AutomaticSize.Y,
        BackgroundColor3 = _0x46.Card,
        _0xc0 = _0x68(),
        Parent = _0x11f,
    }, {
        _0x58(12),
        _0x5a(_0x46.White, 0.93, 1),
        _0x51(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
        _0x5e(10),
    })
    local _0x124 = _0x51(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        _0x4a = _0x39,
        TextColor3 = _0x9c.A,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 11,
        _0xb7 = Enum.TextXAlignment.Left,
        _0xc0 = _0x68(),
        Parent = _0x12a,
    })
    _0x9e(function()
        _0x124.TextColor3 = _0x9c.A
    end)
    return _0x12a, _0x124
end

local function _0x12b(_0x12c, text)
    return _0x51(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xb3 = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0x4a = text,
        TextColor3 = _0x46.Sub,
        _0xb5 = Enum.Font.Gotham,
        _0xb6 = 12,
        _0x12d = true,
        _0xb7 = Enum.TextXAlignment.Left,
        _0xb8 = Enum.TextYAlignment.Top,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    })
end

local function _0x12e(_0x12c, _0x124, _0x20, _0x12f, _0x130)
    _0x12f = _0x12f or {}
    local _0x131 = _0x12f.desc ~= nil
    local _0x132 = _0x12f.bind and 120 or 74

    local _0x133 = _0x51(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, _0x131 and 48 or 40),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 0.3,
        _0x4a = _d(""),
        _0xfa = false,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    }, { _0x58(9) })

    _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, _0x131 and 7 or 0),
        Size = _0x131 and UDim2.new(1, -_0x132, 0, 18) or UDim2.new(1, -_0x132, 1, 0),
        BackgroundTransparency = 1,
        _0x4a = _0x124,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        _0xc1 = Enum.TextTruncate.AtEnd,
        Parent = _0x133,
    })
    if _0x131 then
        _0x51(_d("8cDd0enEx8DJ"), {
            Position = UDim2.fromOffset(12, 25),
            Size = UDim2.new(1, -_0x132, 0, 14),
            BackgroundTransparency = 1,
            _0x4a = _0x12f.desc,
            TextColor3 = _0x46.Sub,
            _0xb5 = Enum.Font.Gotham,
            _0xb6 = 11,
            _0xb7 = Enum.TextXAlignment.Left,
            _0xc1 = Enum.TextTruncate.AtEnd,
            Parent = _0x133,
        })
    end

    if _0x12f.bind then
        local _0x134 = _0x51(_d("49fEyMA="), {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -64, 0.5, 0),
            Size = UDim2.fromOffset(0, 22),
            _0xb3 = Enum.AutomaticSize.X,
            BackgroundColor3 = _0x46.Card,
            Parent = _0x133,
        }, { _0x58(6), _0x5a(_0x46.White, 0.9, 1), _0x5e(8, 0) })
        local _0x135 = _0x51(_d("8cDd0enEx8DJ"), {
            Size = UDim2.fromOffset(0, 22),
            _0xb3 = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            _0x4a = _0x7f(_0xc.Keys[_0x12f.bind]),
            TextColor3 = _0x46.Sub,
            _0xb5 = Enum.Font.GothamBold,
            _0xb6 = 11,
            Parent = _0x134,
        })
        _0x82(_0x12f.bind, _0x135)
    end

    local _0x136 = _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(44, 24),
        BackgroundColor3 = _0x46.Off,
        Parent = _0x133,
    }, { _0x58(12) })
    local _0x137 = _0x51(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x46.White,
        BackgroundTransparency = 1,
        Parent = _0x136,
    }, { _0x58(12) })
    local _0x138 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Parent = _0x137 })
    _0x9e(function()
        _0x138.Color = _0xa1()
    end)
    local _0x139 = _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = _0x46.White,
        Parent = _0x136,
    }, { _0x58(9) })

    local function _0x13a(_0x56)
        return _0x56 and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
    end

    _0x95[_0x20] = function(_0x56, _0x13b)
        _0x86[_0x20] = _0x56
        _0x63(_0x137, { BackgroundTransparency = _0x56 and 0 or 1 }, 0.2)
        _0x63(_0x139, { Position = _0x13a(_0x56) }, 0.22, Enum.EasingStyle.Back)
        if _0x130 then
            _0x130(_0x56)
        end
        if not _0x13b then
            _0xba(_0x124 .. (_0x56 and _d("n4V1N3U/dT4=") or _d("n4V1N3UOdT91Pg==")), _0x56 and _d("yss=") or _d("ysPD"))
        end
    end

    _0x133.Activated:Connect(function()
        _0x95[_0x20](not _0x86[_0x20])
    end)
    _0x133.MouseEnter:Connect(function()
        _0x63(_0x133, { BackgroundColor3 = _0x46.ItemHover })
    end)
    _0x133.MouseLeave:Connect(function()
        _0x63(_0x133, { BackgroundColor3 = _0x46.Item })
    end)

    _0x137.BackgroundTransparency = _0x86[_0x20] and 0 or 1
    _0x139.Position = _0x13a(_0x86[_0x20])
    return _0x133
end

local function _0x13c(_0x12c, _0x124, _0x20, _0x2d, _0x13d, _0x130, _0x13e)
    _0x13e = _0x13e or 1
    local _0x133 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 0.3,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    }, { _0x58(9) })

    _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -90, 0, 18),
        BackgroundTransparency = 1,
        _0x4a = _0x124,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        _0xc1 = Enum.TextTruncate.AtEnd,
        Parent = _0x133,
    })

    
    local _0x13f = _0x51(_d("8cDd0efK3Q=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 6),
        Size = UDim2.fromOffset(56, 22),
        BackgroundColor3 = _0x46.Card,
        _0x4a = _d(""),
        TextColor3 = _0x9c.A,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 12,
        _0x140 = true,
        Parent = _0x133,
    }, { _0x58(6), _0x5a(_0x46.White, 0.92, 1) })

    local bar = _0x51(_d("49fEyMA="), {
        Position = UDim2.fromOffset(12, 40),
        Size = UDim2.new(1, -24, 0, 6),
        BackgroundColor3 = _0x46.Off,
        Parent = _0x133,
    }, { _0x58(3) })
    local _0x141 = _0x51(_d("49fEyMA="), {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = _0x46.White,
        _0xaf = 0,
        Parent = bar,
    }, { _0x58(3) })
    local _0x138 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Parent = _0x141 })
    local _0x139 = _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = _0x46.White,
        Parent = bar,
    }, { _0x58(8) })
    local _0x142 = _0x51(_d("8Oz20dfKzsA="), { Thickness = 2, Parent = _0x139 })

    _0x9e(function()
        _0x138.Color = _0xa1()
        _0x142.Color = _0x9c.A
        _0x13f.TextColor3 = _0x9c.A
    end)

    local _0x143 = _0x51(_d("8cDd0efQ0dHKyw=="), {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundTransparency = 1,
        _0x4a = _d(""),
        Parent = _0x133,
    })

    local function _0x144(_0x56)
        if _0x13e < 0.1 then
            return string.format(_d("gIuXww=="), _0x56)
        elseif _0x13e < 1 then
            return string.format(_d("gIuUww=="), _0x56)
        end
        return _0x11(math.floor(_0x56 + 0.5))
    end

    local function _0x145(_0x56)
        local _0xd0 = math.clamp((_0x56 - _0x2d) / (_0x13d - _0x2d), 0, 1)
        _0x141.Size = UDim2.fromScale(_0xd0, 1)
        _0x139.Position = UDim2.fromScale(_0xd0, 0.5)
        _0x13f.Text = _0x144(_0x56)
    end

    
    
    local function _0x146(_0x56, _0x147)
        if not _0x147 then
            _0x56 = math.floor(_0x56 / _0x13e + 0.5) * _0x13e
        end
        _0x56 = math.clamp(_0x56, _0x2d, _0x13d)
        _0x86[_0x20] = _0x56
        _0x145(_0x56)
        if _0x147 then
            if _0x97[_0x20] then
                _0x97[_0x20] = nil
                if _0x130 then
                    _0x130(_0x56)
                end
            end
        else
            _0x97[_0x20] = true
            if _0x130 then
                _0x130(_0x56)
            end
        end
    end
    _0x96[_0x20] = _0x146

    local _0x148 = _0x12c:FindFirstAncestorOfClass(_d("9sbXysnJzMvC49fEyMA="))

    local function _0x149(_0x14a)
        local _0xd0 = math.clamp((_0x14a - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        _0x146(_0x2d + (_0x13d - _0x2d) * _0xd0)
    end

    _0x143.InputBegan:Connect(function(_0x3b)
        if _0x6c(_0x3b) then
            if _0x148 then
                _0x148.ScrollingEnabled = false
            end
            _0x63(_0x139, { Size = UDim2.fromOffset(20, 20) }, 0.12)
            _0x149(_0x3b.Position.X)
            _0x99.move = function(_0xff)
                _0x149(_0xff.Position.X)
            end
            _0x99.finish = function()
                if _0x148 then
                    _0x148.ScrollingEnabled = true
                end
                _0x63(_0x139, { Size = UDim2.fromOffset(16, 16) }, 0.12)
            end
        end
    end)

    _0x13f.FocusLost:Connect(function()
        local _0x77 = _0x1d(_0x13f.Text)
        if _0x77 then
            _0x146(_0x77)
        else
            _0x145(_0x86[_0x20])
        end
    end)

    _0x145(_0x86[_0x20])
    return _0x133
end

local function _0x14b(_0x12c, text, _0x14c, _0x64, _0x100, _0x14d)
    _0x64 = _0x64 or _d("ws3K1tE=")
    local _0x14e = _0x46.Item
    local _0x14f = _0x46.ItemHover
    if _0x64 == _d("wcTLwsDX") then
        _0x14e = Color3.fromRGB(66, 28, 40)
        _0x14f = Color3.fromRGB(104, 38, 56)
    elseif _0x64 == _d("1dfMyMTX3A==") then
        _0x14e = _0x46.White
    end

    local btn = _0x51(_d("8cDd0efQ0dHKyw=="), {
        Size = _0x100 or UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x14e,
        BackgroundTransparency = _0x64 == _d("1dfMyMTX3A==") and 0 or 0.3,
        _0x4a = text,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 12,
        _0xfa = false,
        _0xc0 = _0x14d or _0x68(),
        Parent = _0x12c,
    }, { _0x58(9) })

    if _0x64 == _d("1dfMyMTX3A==") then
        local _0x150 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Parent = btn })
        _0x9e(function()
            _0x150.Color = _0xa1()
        end)
    end

    btn.MouseEnter:Connect(function()
        if _0x64 == _d("1dfMyMTX3A==") then
            _0x63(btn, { BackgroundTransparency = 0.15 })
        else
            _0x63(btn, { BackgroundColor3 = _0x14f, BackgroundTransparency = 0.1 })
        end
    end)
    btn.MouseLeave:Connect(function()
        if _0x64 == _d("1dfMyMTX3A==") then
            _0x63(btn, { BackgroundTransparency = 0 })
        else
            _0x63(btn, { BackgroundColor3 = _0x14e, BackgroundTransparency = 0.3 })
        end
    end)
    btn.Activated:Connect(_0x14c)
    return btn
end

local function _0x151(_0x12c, text, _0x14c, _0x64)
    return _0x14b(_0x12c, text, _0x14c, _0x64)
end


local function _0x152(_0x12c, _0x153)
    local _0x133 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    }, {
        _0x51(_d("8OzpzNbR6cTcytDR"), {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    local _0x77 = #_0x153
    for _0xff, _0x21 in _0x153 do
        _0x14b(_0x133, _0x21[1], _0x21[2], _0x21[3], UDim2.new(1 / _0x77, -(6 * (_0x77 - 1)) / _0x77, 1, 0), _0xff)
    end
    return _0x133
end


local function _0x154(_0x12c, text, _0x155, _0x156, _0x64, _0x14c)
    local _0x60 = _0x51(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -_0x155, 0.5, 0),
        Size = UDim2.fromOffset(_0x156, 28),
        BackgroundColor3 = _0x64 == _d("1dfMyMTX3A==") and _0x46.White or _0x46.Card,
        _0x4a = text,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 11,
        _0xfa = false,
        Parent = _0x12c,
    }, { _0x58(8) })
    if _0x64 == _d("1dfMyMTX3A==") then
        _0x51(_d("8Ozi18TBzMDL0Q=="), { Color = _0xa1(), Parent = _0x60 })
    end
    _0x60.Activated:Connect(_0x14c)
    return _0x60
end


local function _0x157(_0x12c, _0x158, _0x159, _0x15a, _0x12f)
    _0x12f = _0x12f or {}
    local _0x133 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    })
    local _0x15b = 92
    local _0x15c = _0x51(_d("8cDd0efK3Q=="), {
        Size = UDim2.new(1, -(_0x15b + 6), 1, 0),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 0.3,
        _0x4a = _d(""),
        _0x15d = _0x158,
        _0x15e = _0x46.Sub,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        _0x140 = false,
        Parent = _0x133,
    }, { _0x58(9), _0x5e(12, 0) })
    local btn = _0x51(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, _0x15b, 1, 0),
        BackgroundColor3 = _0x46.White,
        _0x4a = _0x159,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 12,
        _0xfa = false,
        Parent = _0x133,
    }, { _0x58(9) })
    local _0x150 = _0x51(_d("8Ozi18TBzMDL0Q=="), { Parent = btn })
    _0x9e(function()
        _0x150.Color = _0xa1()
    end)

    local function _0x15f()
        local text = _0x15c.Text
        if not _0x12f.keep then
            _0x15c.Text = _d("")
        end
        _0x15a(text)
    end
    btn.Activated:Connect(_0x15f)
    _0x15c.FocusLost:Connect(function(_0x43)
        if _0x43 then
            _0x15f()
            if _0x12f.refocus then
                _0x15c:CaptureFocus()
            end
        end
    end)
    return _0x15c
end


local function _0x160(_0x12c, _0x124, _0x161)
    local _0x133 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 0.3,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    }, { _0x58(9) })
    _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 6),
        Size = UDim2.new(1, -24, 0, 14),
        BackgroundTransparency = 1,
        _0x4a = _0x124,
        TextColor3 = _0x46.Sub,
        _0xb5 = Enum.Font.Gotham,
        _0xb6 = 11,
        _0xb7 = Enum.TextXAlignment.Left,
        Parent = _0x133,
    })
    local _0x15c = _0x51(_d("8cDd0efK3Q=="), {
        Position = UDim2.fromOffset(12, 24),
        Size = UDim2.new(1, -96, 0, 24),
        BackgroundColor3 = _0x46.Card,
        _0x4a = _0x161(),
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 12,
        _0xb7 = Enum.TextXAlignment.Left,
        _0x140 = false,
        _0xbf = true,
        Parent = _0x133,
    }, { _0x58(6), _0x5e(8, 0) })
    local btn = _0x51(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 22),
        Size = UDim2.fromOffset(64, 28),
        BackgroundColor3 = _0x46.Card,
        _0x4a = _d("5ur1/A=="),
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 11,
        _0xfa = false,
        Parent = _0x133,
    }, { _0x58(8) })
    local function _0x162()
        _0x15c.Text = _0x161()
    end
    btn.Activated:Connect(function()
        _0x162()
        _0x15c:CaptureFocus()
        _0x15c.CursorPosition = #_0x15c.Text + 1
        _0x15c.SelectionStart = 1
        _0xba(_d("dQd1EHUfdCR0J4V1F3QudRF1EHUedRB1GIWIhXUYdRV1E3UZdR2F5tHXyY7m"), _d("zMvDyg=="))
    end)
    return _0x15c, _0x162
end


local function _0x163(_0x12c, _0x124)
    local _0x133 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundTransparency = 1,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    })
    _0x51(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(0.45, 0, 1, 0),
        BackgroundTransparency = 1,
        _0x4a = _0x124,
        TextColor3 = _0x46.Sub,
        _0xb5 = Enum.Font.Gotham,
        _0xb6 = 12,
        _0xb7 = Enum.TextXAlignment.Left,
        Parent = _0x133,
    })
    return _0x51(_d("8cDd0enEx8DJ"), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.55, 0, 1, 0),
        BackgroundTransparency = 1,
        _0x4a = _d("iA=="),
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 12,
        _0xb7 = Enum.TextXAlignment.Right,
        _0xc1 = Enum.TextTruncate.AtEnd,
        Parent = _0x133,
    })
end


local function _0x164(_0x12c, _0x124, _0x165)
    local _0x133 = _0x51(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 0.3,
        _0x4a = _d(""),
        _0xfa = false,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    }, { _0x58(9) })
    _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -90, 1, 0),
        BackgroundTransparency = 1,
        _0x4a = _0x124,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        Parent = _0x133,
    })
    local _0x134 = _0x51(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(0, 24),
        _0xb3 = Enum.AutomaticSize.X,
        BackgroundColor3 = _0x46.Card,
        Parent = _0x133,
    }, { _0x58(6), _0x5a(_0x46.White, 0.9, 1), _0x5e(10, 0) })
    local _0x135 = _0x51(_d("8cDd0enEx8DJ"), {
        Size = UDim2.fromOffset(0, 24),
        _0xb3 = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        _0x4a = _0x7f(_0xc.Keys[_0x165]),
        TextColor3 = _0x46.Sub,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 11,
        Parent = _0x134,
    })
    _0x82(_0x165, _0x135)

    _0x133.Activated:Connect(function()
        _0x84()
        _0x9a.waiting = { name = _0x165 }
        _0x135.Text = _d("i4uL")
        _0xba(_d("dTh1FXUTdRl1HYV1H3UedRV1F3UddC10JoWN4NbGhYiFdRt0J3UZdRB1GHUVjA=="), _d("zMvDyg=="))
    end)
    _0x133.MouseEnter:Connect(function()
        _0x63(_0x133, { BackgroundColor3 = _0x46.ItemHover })
    end)
    _0x133.MouseLeave:Connect(function()
        _0x63(_0x133, { BackgroundColor3 = _0x46.Item })
    end)
end

local function _0x166(_0x12c)
    local _0x133 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 64),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 0.3,
        _0xc0 = _0x68(),
        Parent = _0x12c,
    }, { _0x58(9) })

    _0x51(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -24, 0, 18),
        BackgroundTransparency = 1,
        _0x4a = _d("dQN1F3UQdCd1G3UXdRV0KoV0J3UQdRl1FQ=="),
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        Parent = _0x133,
    })

    local _0x167 = _0x51(_d("49fEyMA="), {
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 28),
        BackgroundTransparency = 1,
        Parent = _0x133,
    }, {
        _0x51(_d("8OzpzNbR6cTcytDR"), {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })

    local _0x168 = {}
    for _0xff, _0x14 in _0x9b do
        local _0x169 = _0x51(_d("8cDd0efQ0dHKyw=="), {
            Size = UDim2.fromOffset(26, 26),
            BackgroundColor3 = _0x46.White,
            _0x4a = _d(""),
            _0xfa = false,
            _0xc0 = _0xff,
            Parent = _0x167,
        }, {
            _0x58(13),
            _0x51(_d("8Ozi18TBzMDL0Q=="), { Rotation = 45, Color = ColorSequence.new(_0x14.A, _0x14.B) }),
        })
        _0x168[_0xff] = _0x51(_d("8Oz20dfKzsA="), {
            Color = _0x46.White,
            Thickness = 2,
            Transparency = _0xff == 1 and 0 or 1,
            Parent = _0x169,
        })
        _0x169.Activated:Connect(function()
            _0xa0(_0x14)
            for _0x16a, _0xb1 in _0x168 do
                _0xb1.Transparency = _0x16a == _0xff and 0 or 1
            end
            _0xba(_d("dQd1EHUZdRWfhQ==") .. _0x14.name, _d("zMvDyg=="))
        end)
    end
end




_0xc9 = _0x51(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -16, 0.5, 0),
    Size = UDim2.fromOffset(76, 130),
    BackgroundTransparency = 1,
    _0xac = false,
    _0xa6 = 4,
    Parent = _0x35,
}, {
    _0x51(_d("8OzpzNbR6cTcytDR"), {
        Padding = UDim.new(0, 10),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }),
})

local function _0x16b(text, _0x16c)
    local _0x60 = _0x51(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.fromOffset(72, 54),
        BackgroundColor3 = _0x46.Card,
        BackgroundTransparency = 0.15,
        _0x4a = text,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 13,
        _0xfa = false,
        _0xa6 = 4,
        Parent = _0xc9,
    }, { _0x58(14), _0x5a(_0x46.White, 0.85, 1) })
    _0x60.InputBegan:Connect(function(_0x3b)
        if _0x6c(_0x3b) then
            _0x16c(true)
            local _0x16d
            _0x16d = _0x3b.Changed:Connect(function()
                if _0x3b.UserInputState == Enum.UserInputState.End then
                    _0x16c(false)
                    _0x16d:Disconnect()
                end
            end)
        end
    end)
end
_0x16b(_d("dTd1N3UwdQV1AA=="), function(_0x56)
    Fly.up = _0x56
end)
_0x16b(_d("dTd1OHU9dTI="), function(_0x56)
    Fly.down = _0x56
end)




_0x123(_d("yMrTwA=="), _d("VToqJg=="), _d("dTF1F3UddRN1EHUYdR11EA=="))
_0x123(_d("0dU="), _d("VTo2KA=="), _d("dQd1EHUedRB1GnUbdCV0Jw=="))
_0x123(_d("1cnE3MDX1g=="), _d("VTo0AA=="), _d("dT11FnQldRt1H3Ud"))
_0x123(_d("08zW0MTJ"), _d("VTo0JA=="), _d("dTd1HXUSdCZ1FXUe"))
_0x123(_d("zMvRwNfDxMbA"), _d("VTorDQ=="), _d("dT11GHQndRB0JXQhdRB1HHQk"))
_0x123(_d("xsrIx8TR"), _d("VTo+BA=="), _d("dTd0LnUTdR11F3UVdRh1HXUQ"))
_0x123(_d("xMzI0cDW0Q=="), _d("RzIr"), _d("5MzIhfHA1tE="))
_0x123(_d("0crKydY="), _d("VTo+BQ=="), _d("dT11GHQkdCd0JXQmdRl1EHUYdCd0Lg=="))
_0x123(_d("xsrL1srJwA=="), _d("RykN"), _d("dT91G3UYdCR1G3UedCk="))
_0x123(_d("1sDR0czLwtY="), _d("Rz88"), _d("dTh1FXQkdCd0JXUbdRx1H3Ud"))




local function _0x16e()
    local _0x16f = {
        _d("48nc"), _d("68rGyczV"), _d("49fAwN/A"), _d("49fAwMbEyA=="), _d("5tDW0crI6MrTwA=="), _d("7MvD79DI1Q=="), _d("5snMxs7x9Q=="),
        _d("4Pb1"), _d("8dfExsDX1g=="), _d("49DJycfXzMLN0Q=="), _d("68rjysI="), _d("5tfK1tbNxMzX"), _d("7fDh"), _d("7MvW1cDG0crX"), _d("5MvRzOTj7g=="), _d("5MzI5szXxsnA"),
        _d("5NDRyvDWwO3AxMnMy8I="), _d("5NDRyuDU0MzV58DW0Q=="),
    }
    for _0x57, _0x20 in _0x16f do
        if _0x86[_0x20] and _0x95[_0x20] then
            _0x95[_0x20](false, true)
        end
    end
    if _0x86.ESPNames ~= _0x94.ESPNames and _0x95.ESPNames then
        _0x95.ESPNames(_0x94.ESPNames, true)
    end
    local _0x170 = {
        _d("48nc9tXAwME="), _d("8sTJzvbVwMDB"), _d("79DI1fXK0sDX"), _d("4tfE08zR3A=="), _d("4+rz"), _d("8czIwOrD4cTc"),
        _d("4Pb14czW0cTLxsA="), _d("49fAwMbEyPbVwMDB"), _d("5sTI6MTd/8rKyA=="),
    }
    for _0x57, _0x20 in _0x170 do
        local _0x171 = _0x96[_0x20]
        if _0x171 then
            _0x171(_0x94[_0x20], true)
        end
    end
    _0xba(_d("dTd0JHUQhXUYdRV0JHQndCV1G3UcdR91HYV0JHUUdCV1G3QtdRB1GHQu"), _d("zMvDyg=="))
end




do
    local _0x11f = _0x11e(_d("yMrTwA=="))

    local _0x172 = _0x129(_0x11f, _d("dTp1O3U+dSR1B4V1PYV1P3U7dT51PnU9dTJ1PXU9"))
    _0x12e(_0x172, _d("dTp1G3UedDR0Jw=="), _d("48nc"), { desc = _d("8uT24YWKhXQkdCd1HXUfhY6F9tXExsCJhebR18k="), bind = _d("48nc") }, function(_0x56)
        if _0x56 then
            Fly.start()
        else
            Fly.stop()
        end
        _0xd3()
    end)
    _0x13c(_0x172, _d("dQR1H3UbdCV1G3QkdCd0KYV1GnUbdR50NHQndRU="), _d("48nc9tXAwME="), 10, 300)
    _0x12e(_0x172, _d("dTh1G3UfdR51HXUa"), _d("68rGyczV"), { desc = _d("dTp0JXUbdCB1G3URdR10J3QphXQkdR91F3UbdRJ0KYV0JHQndRB1GHQu"), bind = _d("68rGyczV") }, function(_0x56)
        if not _0x56 then
            Noclip.restore()
        end
    end)
    _0x12e(_0x172, _d("dTJ1FXUZdRt0JXUbdRJ1HXQndCmFdRp1EHQldCR1G3UYdRV1E3UV"), _d("49fAwN/A"), { desc = _d("dTJ1FXUfdCV1EHUadR10J3QphXUYdRWFdRl1EHQkdCd1EIWN5MvGzcrXwMGM") }, function()
        _0xd4()
    end)

    local _0x173 = _0x129(_0x11f, _d("dTp1MHUFdQR1O3U4dTV1Mw=="))
    _0x12e(_0x173, _d("dQR1F3UbdCqFdCR1H3UbdCV1G3QkdCd0KYV1HYV1GnQldC51E3UbdR8="), _d("5tDW0crI6MrTwA=="), { desc = _d("dT10JHUadRt1HnQpdRJ1G3UXdRV0J3QphXUadRt1HnUSdCZ1GHUfdR2FdRh1HXUTdRA=") }, _0xc8.setCustomMove)
    _0x13c(_0x173, _d("dQR1H3UbdCV1G3QkdCd0KYV1FHUQdRZ1FQ=="), _d("8sTJzvbVwMDB"), 8, 250)
    _0x13c(_0x173, _d("dQR1HXUedRWFdRp0JXQudRN1H3UV"), _d("79DI1fXK0sDX"), 20, 400)
    local function _0x174(_0x175)
        return function()
            _0x96.WalkSpeed(_0x175)
            if not _0x86.CustomMove then
                _0x95.CustomMove(true, true)
            end
            _0xba(_d("dQR1H3UbdCV1G3QkdCd0KZ+F") .. _0x175, _d("zMvDyg=="))
        end
    end
    _0x152(_0x173, {
        { _d("lJM="), _0x174(16) },
        { _d("kJU="), _0x174(50) },
        { _d("lJWV"), _0x174(100) },
        { _d("l5WV"), _0x174(200) },
    })
    _0x12e(_0x173, _d("dTR1EHQkdR91G3UYdRB0InUYdC51HIV1GnQldC51E3UbdR8="), _d("7MvD79DI1Q=="), { desc = _d("dTp0JXQudRZ1FXQndCmFdRp0JXQqdRl1G4V1F4V1F3UbdRJ1EXQmdCB1EA==") })
    _0x12e(_0x173, _d("5snMxs6F8fU="), _d("5snMxs7x9Q=="), { desc = _d("5tHXyYWOhXUfdR51HXUfhXUadRuFdRJ1EHUZdR51EA==") })
    _0x13c(_0x173, _d("dTZ0JXUVdRd1HXQndRV0I3UddCo="), _d("4tfE08zR3A=="), 0, 400, function(_0x56)
        workspace.Gravity = _0x56
    end)
end




do
    local _0x11f = _0x11e(_d("0dU="))

    local _0x12a = _0x129(_0x11f, _d("dQd1MHU+dTB1OnU7dQV1Bw=="))
    _0x152(_0x12a, {
        {
            _d("dTh1NXUydTV1MQ=="),
            function()
                _0xc5.goBack()
            end,
        },
        {
            _d("dTh1NYV1BHU6dTV1N3U4"),
            function()
                _0xc5.toSpawn()
            end,
        },
    })
    _0x157(_0x12a, _d("/YmF/ImF/4WFjXUYdRV1GnQldR11GXUQdCWFlYmFkJWJhZWM"), _d("dQd1MHU+dTB1OnU7dQV1Bw=="), function(text)
        local _0x56 = _0x75(text)
        if _0x56 then
            _0xc5.toPos(_0x56)
        else
            _0xba(_d("dQF1G3QldRl1FXQnn4X9iYX8iYX/"), _d("0sTXyw=="))
        end
    end, { keep = true })
    _0x160(_0x12a, _d("dTl1G3QqhXUadRt1EnUddCN1HXQqhY3m6vX8iYV1EnUVdCd1EHUZhebR18mO5ow="), function()
        local _0xd5 = _0x6b()
        return _0xd5 and _0x73(_0xd5.Position) or _d("iA==")
    end)

    local _0x176 = _0x129(_0x11f, _d("dQR1O3UAdQV1NXU4dSR1OHU4dQ51MIV1B3U7dQJ1P3U9"))
    _0x157(_0x176, _d("dTh1FXUSdRd1FXUYdR11EIV0J3UbdCJ1H3Ud"), _d("dQR1O3UAdQV1NXU4dT11B3UJ"), function(text)
        _0xc5.save((string.match(text, _d("+4DWj42LiIyA1o+B"))))
    end)
    local _0x177 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xb3 = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xc0 = _0x68(),
        Parent = _0x176,
    }, {
        _0x51(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    _0x98.rebuildPoints = function()
        for _0x57, _0x9 in _0x177:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then
                _0x9:Destroy()
            end
        end
        if #_0xc5.points == 0 then
            _0x51(_d("8cDd0enEx8DJ"), {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                _0x4a = _d("dQd1G3QidRB1H4V1GnUbdR91FYV1GHUQdCeFiIV0JHUbdCB0JXUVdRh1HYV0J3UQdR90JnQsdCZ0K4V1GnUbdRJ1HXQjdR10Kw=="),
                TextColor3 = _0x46.Sub,
                _0xb5 = Enum.Font.Gotham,
                _0xb6 = 12,
                Parent = _0x177,
            })
            return
        end
        for _0xff, _0x15 in _0xc5.points do
            local _0x133 = _0x51(_d("49fEyMA="), {
                Size = UDim2.new(1, 0, 0, 46),
                BackgroundColor3 = _0x46.Item,
                BackgroundTransparency = 0.3,
                _0xc0 = _0xff,
                Parent = _0x177,
            }, { _0x58(10) })
            _0x51(_d("8cDd0enEx8DJ"), {
                Position = UDim2.fromOffset(12, 6),
                Size = UDim2.new(1, -110, 0, 18),
                BackgroundTransparency = 1,
                _0x4a = _0x15.name,
                TextColor3 = _0x46.Text,
                _0xb5 = Enum.Font.GothamBold,
                _0xb6 = 13,
                _0xb7 = Enum.TextXAlignment.Left,
                _0xc1 = Enum.TextTruncate.AtEnd,
                Parent = _0x133,
            })
            _0x51(_d("8cDd0enEx8DJ"), {
                Position = UDim2.fromOffset(12, 25),
                Size = UDim2.new(1, -110, 0, 14),
                BackgroundTransparency = 1,
                _0x4a = _0x73(_0x15.cf.Position),
                TextColor3 = _0x46.Sub,
                _0xb5 = Enum.Font.Gotham,
                _0xb6 = 11,
                _0xb7 = Enum.TextXAlignment.Left,
                _0xc1 = Enum.TextTruncate.AtEnd,
                Parent = _0x133,
            })
            _0x154(_0x133, _d("8fU="), 50, 40, _d("1dfMyMTX3A=="), function()
                if _0xc5.go(_0x15.cf + Vector3.new(0, 2, 0)) then
                    _0xba(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x15.name, _d("zMvDyg=="))
                end
            end)
            _0x154(_0x133, _d("ZjI="), 8, 34, _d("ws3K1tE="), function()
                table.remove(_0xc5.points, _0xff)
                _0x98.rebuildPoints()
            end)
        end
    end
    _0x98.rebuildPoints()
end




do
    local _0x11f = _0x11e(_d("1cnE3MDX1g=="))
    local _0x12a, _0x39 = _0x129(_0x11f, _d("dT11NnUFdTt1P3U9"))
    local _0x178 = _d("")
    local _0x179 = {}

    local _0x17a = _0x51(_d("8cDd0efK3Q=="), {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = _0x46.Item,
        BackgroundTransparency = 0.3,
        _0x4a = _d(""),
        _0x15d = _d("dTp1G3UddCR1H4V1GnUbhXUYdR11H3Qmi4uL"),
        _0x15e = _0x46.Sub,
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamMedium,
        _0xb6 = 13,
        _0xb7 = Enum.TextXAlignment.Left,
        _0x140 = false,
        _0xc0 = _0x68(),
        Parent = _0x12a,
    }, { _0x58(9), _0x5e(12, 0) })

    local _0x167 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xb3 = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xc0 = _0x68(),
        Parent = _0x12a,
    }, {
        _0x51(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    local _0x17b = _0x129(_0x11f, _d("dQZ1OnUFdTV1N3U+dTB1OHU9dTCFdQSFdQR1O3U2dT51NXUEdT11Cg=="))
    local _0x17c = _0x51(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundTransparency = 1,
        _0x4a = _d("dTd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYV1HYV1F3UfdR50K3QidR2FdRh1FXUUdR50K3URdRB1GHUddRCL"),
        TextColor3 = _0x46.Sub,
        _0xb5 = Enum.Font.Gotham,
        _0xb6 = 12,
        _0x12d = true,
        _0xb7 = Enum.TextXAlignment.Left,
        Parent = _0x17b,
    })
    local _0x17d = _0x51(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x46.White,
        _0x4a = _d("dTJ1NXU6dQV1O3UEdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw"),
        TextColor3 = _0x46.Text,
        _0xb5 = Enum.Font.GothamBold,
        _0xb6 = 12,
        _0xfa = false,
        Parent = _0x17b,
    }, { _0x58(10) })
    _0x51(_d("8Ozi18TBzMDL0Q=="), { Color = _0xa1(), Parent = _0x17d })
    _0x17d.Activated:Connect(function()
        if not _0xa then
            _0xba(_d("dQR1EHQldRd1EHQldRh0LnUchXUZdRt1EXQmdR50KYV1GHUQhXQmdCR0J3UVdRh1G3UXdR51EHUY"), _d("0sTXyw=="))
            return
        end
        if _0xb.active then
            _0xa:FireServer(_d("9tHK1Q=="))
            return
        end
        if not _0xc6.target then
            _0xba(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYV1HYV1GHUVdRN1GXUdhWcOdTd1PXUxZx4="), _d("0sTXyw=="))
            return
        end
        _0xa:FireServer(_d("98DU0MDW0Q=="), _0xc6.target.UserId)
        _0x17c.Text = _d("dTJ1FXUadCV1G3QkhXUbdCd1GnQldRV1F3UedRB1GJ+F") .. _0xc6.target.DisplayName .. _d("i4V1M3URdDR1GYV0JHUbdRZ1HnUVdCR1HXQqiw==")
        _0xba(_d("dTJ1FXUadCV1G3QkhXUbdCd1GnQldRV1F3UedRB1GIV1HXUWdCV1G3UfdCY="), _d("zMvDyg=="))
    end)
    if _0xa then
        _0xa.OnClientEvent:Connect(function(_0x17e, data)
            if _0x17e == _d("4tfEy9HAwQ==") then
                _0xb.active = true
                _0xb.target = data and data.name or _d("dR11FnQldRt1Hw==")
                _0x17d.Text = _d("dTJ1NXU3dTB1BXUNdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw")
                _0x17c.Text = _d("dQZ1GnQldRV1F3UedRB1GHUddRCFdCV1FXUSdCV1EHQtdRB1GHUbn4U=") .. _0xb.target .. _d("i4Xy5PbhhYqFdCR0J3UddR+FRyUxhXURdRd1HXUTdRB1GHUddRCL")
                _0xba(_d("dT11FnQldRt1H4V0JXUVdRJ0JXUQdC11HXUehXQmdRp0JXUVdRd1HnUQdRh1HXUQ"), _d("yss="))
            elseif _0x17e == _d("4cDLzMDB") then
                _0x17c.Text = _d("dT11FnQldRt1H4V1G3QndR91HnUbdRh1HXUehXUSdRV1GnQldRt0JIs=")
                _0xba(_d("dT11FnQldRt1H4V1G3QndR91FXUSdRV1HoV1F4V0JnUadCV1FXUXdR51EHUYdR11HQ=="), _d("0sTXyw=="))
            elseif _0x17e == _d("9tHK1dXAwQ==") then
                _0xb.active = false
                _0xb.target = nil
                _0x17d.Text = _d("dTJ1NXU6dQV1O3UEdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw")
                _0x17c.Text = _d("dQR1EHUVdRh0JIV0JnUadCV1FXUXdR51EHUYdR10KoV1EnUVdRd1EHQldC10NHUYiw==")
                _0xba(_d("dQZ1GnQldRV1F3UedRB1GHUddRCFdRJ1FXUXdRB0JXQtdRB1GHUb"), _d("zMvDyg=="))
            elseif _0x17e == _d("7MvDyg==") then
                _0x17c.Text = _0x11(data or _d(""))
            end
        end)
    end

    task.spawn(function()
        while _0x35 and _0x35.Parent do
            task.wait(0.08)
            if _0xb.active and _0xa and _0x0:GetFocusedTextBox() == nil then
                local _0xd2 = _0xce()
                local cf = _0x44.CFrame
                local _0x65 = cf.RightVector * _0xd2.X - cf.LookVector * _0xd2.Z
                _0x65 = Vector3.new(_0x65.X, 0, _0x65.Z)
                if _0x65.Magnitude > 1 then _0x65 = _0x65.Unit end
                _0xa:FireServer(_d("7MvV0NE="), _0x65)
            end
        end
    end)

    _0x98.rebuildPlayers = function()
        for _0x57, _0x9 in _0x167:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then
                _0x9:Destroy()
            end
        end
        table.clear(_0x179)

        local _0x85 = Players:GetPlayers()
        table.sort(_0x85, function(_0x17f, _0x60)
            return string.lower(_0x17f.DisplayName) < string.lower(_0x60.DisplayName)
        end)
        _0x39.Text = _d("dT11NnUFdTt1P3U9hYVnEoWF") .. math.max(#_0x85 - 1, 0)

        local _0x180 = 0
        for _0x57, _0x7d in _0x85 do
            local _0x181 = string.lower(_0x7d.DisplayName .. _d("hQ==") .. _0x7d.Name)
            if _0x7d ~= _0x3 and (_0x178 == _d("") or string.find(_0x181, _0x178, 1, true)) then
                _0x180 += 1
                local _0x133 = _0x51(_d("49fEyMA="), {
                    Size = UDim2.new(1, 0, 0, 52),
                    BackgroundColor3 = _0x46.Item,
                    BackgroundTransparency = 0.3,
                    _0xc0 = _0x180,
                    Parent = _0x167,
                }, { _0x58(10) })

                local _0x182 = _0x51(_d("7MjEwsDpxMfAyQ=="), {
                    Position = UDim2.fromOffset(8, 8),
                    Size = UDim2.fromOffset(36, 36),
                    BackgroundColor3 = _0x46.Card,
                    _0x10b = _d(""),
                    Parent = _0x133,
                }, { _0x58(18) })
                _0x10f(_0x7d.UserId, _0x182)

                _0x51(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(54, 9),
                    Size = UDim2.new(1, -214, 0, 18),
                    BackgroundTransparency = 1,
                    _0x4a = _0x7d.DisplayName,
                    TextColor3 = _0x46.Text,
                    _0xb5 = Enum.Font.GothamBold,
                    _0xb6 = 13,
                    _0xb7 = Enum.TextXAlignment.Left,
                    _0xc1 = Enum.TextTruncate.AtEnd,
                    Parent = _0x133,
                })
                _0x179[_0x7d] = _0x51(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(54, 27),
                    Size = UDim2.new(1, -214, 0, 14),
                    BackgroundTransparency = 1,
                    _0x4a = _d("5Q==") .. _0x7d.Name,
                    TextColor3 = _0x46.Sub,
                    _0xb5 = Enum.Font.Gotham,
                    _0xb6 = 11,
                    _0xb7 = Enum.TextXAlignment.Left,
                    _0xc1 = Enum.TextTruncate.AtEnd,
                    Parent = _0x133,
                })

                local _0x183 = _0xc6.target == _0x7d
                _0x154(_0x133, _d("8fU="), 118, 36, _d("ws3K1tE="), function()
                    _0xc5.toPlayer(_0x7d)
                end)
                _0x154(_0x133, _d("dT11OHUBdTs="), 60, 52, _d("ws3K1tE="), function()
                    local _0x41 = pcall(function()
                        GuiService:InspectPlayerFromUserId(_0x7d.UserId)
                    end)
                    if not _0x41 then
                        _0xba(_d("dTt0JHUZdRt0J3QlhXUadCV1G3QhdR11HnQqhXUYdRB1EXUbdCR0J3QmdRp1EHUY"), _d("0sTXyw=="))
                    end
                end)
                _0x154(_0x133, _0x183 and _d("dQR1B3U7dTo=") or _d("dTd1PXUx"), 8, 46, _0x183 and _d("1dfMyMTX3A==") or _d("ws3K1tE="), function()
                    _0xc6.toggle(_0x7d)
                end)
            end
        end

        if _0x180 == 0 then
            _0x51(_d("8cDd0enEx8DJ"), {
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundTransparency = 1,
                _0x4a = #_0x85 <= 1 and _d("dTF0JXQmdRZ1HXQghXUddRZ0JXUbdR91G3UXhXUYdRWFdCR1EHQldRd1EHQldRCFdRh1EHQn") or _d("dTh1HXUfdRt1FnUbhXUYdRCFdRh1FXUcdRF1EHUYdRs="),
                TextColor3 = _0x46.Sub,
                _0xb5 = Enum.Font.Gotham,
                _0xb6 = 13,
                Parent = _0x167,
            })
        end
    end

    
    _0x98.playersRefresh = function()
        local _0xe2 = _0x6b()
        for _0x7d, _0x83 in _0x179 do
            if _0x83.Parent then
                local _0xd5 = _0x7d.Character and _0x7d.Character:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
                local text = _d("5Q==") .. _0x7d.Name
                if _0xd5 and _0xe2 then
                    text ..= _d("hYVnEoWF") .. math.floor((_0xd5.Position - _0xe2.Position).Magnitude) .. _d("hcg=")
                end
                _0x83.Text = text
            end
        end
    end

    _0x17a:GetPropertyChangedSignal(_d("8cDd0Q==")):Connect(function()
        _0x178 = string.lower(_0x17a.Text)
        _0x98.rebuildPlayers()
    end)
    Players.PlayerAdded:Connect(function()
        task.delay(0.2, _0x98.rebuildPlayers)
    end)
    Players.PlayerRemoving:Connect(function()
        task.delay(0.2, _0x98.rebuildPlayers)
    end)
    
    _0x9e(function()
        _0x98.rebuildPlayers()
    end)
end




do
    local _0x11f = _0x11e(_d("08zW0MTJ"))

    local _0x184 = _0x129(_0x11f, _d("4Pb1"))
    _0x12e(_0x184, _d("4Pb1hXUddRZ0JXUbdR91G3UX"), _d("4Pb1"), { desc = _d("dTp1G3URdCR1F3UQdCd1H3UVhXQkdR91F3UbdRJ0KYV0JHQndRB1GHQu") }, function()
        ESP.refresh()
    end)
    _0x12e(_0x184, _d("dT11GXUQdRh1FYV1HYV1EnURdRt0JXUbdRd0KXUQ"), _d("4Pb168TIwNY="), { desc = _d("dTh1HXUfiYV1EXUddCR0J3UVdRh0I3UddCqFdR2F7fU=") }, function(_0x56)
        for _0x57, data in ESP.data do
            data.billboard.Enabled = _0x56
        end
    end)
    _0x12e(_0x184, _d("dT51HXUYdR11HYV1H4V1HXUWdCV1G3UfdRV1GQ=="), _d("8dfExsDX1g=="), { desc = _d("8dfExsDX1oV1G3QnhXUYdR11EnUVhXQodR90JXUVdRh1FQ==") }, function(_0x56)
        for _0x57, data in ESP.data do
            data.line.Visible = _0x56 and _0x86.ESP
        end
    end)
    _0x13c(_0x184, _d("dTF1FXUedCl1GHUbdCR0J3QpheD29Q=="), _d("4Pb14czW0cTLxsA="), 50, 5000)

    local _0x185 = _0x129(_0x11f, _d("dT91NXU5dTB1BXU1"))
    _0x12e(_0x185, _d("dQR1F3UbdRR1G3URdRh1FXQqhXUfdRV1GXUQdCV1FQ=="), _d("49fAwMbEyA=="), { desc = _d("dT51EHQndRV1HIV1H3UVdRl1EHQldRt1HImFdRp1EHQldCR1G3UYdRV1E4V0JHQndRt1HXQn"), bind = _d("49fAwMbEyA==") }, function(_0x56)
        if _0x56 then
            _0xc3.start()
        else
            _0xc3.stop()
        end
        _0xd3()
    end)
    _0x13c(_0x185, _d("dQR1H3UbdCV1G3QkdCd0KYV1H3UVdRl1EHQldC4="), _d("49fAwMbEyPbVwMDB"), 5, 300)
    _0x13c(_0x185, _d("dTp1G3UedRCFdRJ0JXUQdRh1HXQqhY3j6vOM"), _d("4+rz"), 30, 120, function(_0x56)
        _0x44.FieldOfView = _0x56
    end)
    _0x12e(_0x185, _d("dTp0JXUddCN1EHUe"), _d("5tfK1tbNxMzX"), { desc = _d("dQd1G3QidR91FYh1GnQldR10I3UQdR6FdReFdCN1EHUYdCd0JXUQhXQodR90JXUVdRh1FQ==") }, function(_0x56)
        _0xab.Visible = _0x56
    end)

    local _0x186 = _0x129(_0x11f, _d("dTt1P3UFdQZ1M3UwdTh1PXUw"))
    _0x12e(_0x186, _d("49DJycfXzMLN0Q=="), _d("49DJycfXzMLN0Q=="), { desc = _d("dQZ1FHQldRV0J3QphXQndRB1GXUYdRt0J3QmhXUdhXQndRB1GHUd") }, _0xc4.setFullbright)
    _0x12e(_0x186, _d("dQZ1FHQldRV0J3QphXQndCZ1GXUVdRg="), _d("68rjysI="), { desc = _d("dQd0JnUZdRV1GIV1HYV1EXQudRl1H3QmhY3k0cjK1tXNwNfAjA==") }, _0xc4.setNoFog)
    _0x13c(_0x186, _d("dTd0JXUQdRl0KoV0JHQmdCd1G3Uf"), _d("8czIwOrD4cTc"), 0, 24, function(_0x56)
        Lighting.ClockTime = _0x56
    end, 0.1)
end




do
    local _0x11f = _0x11e(_d("zMvRwNfDxMbA"))
    local _0x187 = { snapshot = nil, atmosphere = nil }
    local _0x188 = { _d("68rTxOfJysrI"), _d("68rTxOfJ0Nc="), _d("68rTxObKycrX"), _d("68rTxPbQy/fE3NY=") }

    local function _0x189()
        if _0x187.snapshot then return end
        _0x187.snapshot = {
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
        local atm = Lighting:FindFirstChildOfClass(_d("5NHIytbVzcDXwA=="))
        if atm then _0x187.atmosphere = atm:Clone() end
    end

    local function _0x18a(_0x18b, name)
        local _0x1f = Lighting:FindFirstChild(name)
        if _0x1f and _0x1f.ClassName == _0x18b then return _0x1f end
        if _0x1f then _0x1f:Destroy() end
        _0x1f = Instance.new(_0x18b)
        _0x1f.Name = name
        _0x1f.Parent = Lighting
        return _0x1f
    end

    local function atmosphere()
        local atm = Lighting:FindFirstChild(_d("68rTxOnKxsTJ5NHIytbVzcDXwA=="))
        if atm and atm:IsA(_d("5NHIytbVzcDXwA==")) then return atm end
        atm = Instance.new(_d("5NHIytbVzcDXwA=="))
        atm.Name = _d("68rTxOnKxsTJ5NHIytbVzcDXwA==")
        atm.Parent = Lighting
        return atm
    end

    local function _0x18c(name)
        _0x189()
        local atm = atmosphere()
        if name == _d("4eT37g==") then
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
        elseif name == _d("6+zi7fE=") then
            Lighting.ClockTime = 1
            Lighting.Brightness = 1
            Lighting.ExposureCompensation = -0.25
            Lighting.Ambient = Color3.fromRGB(45, 55, 90)
            Lighting.OutdoorAmbient = Color3.fromRGB(30, 38, 70)
            atm.Color = Color3.fromRGB(115, 135, 190)
            atm.Density, atm.Haze, atm.Glare = 0.18, 0.7, 0
        elseif name == _d("5vzn4Pc=") then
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
        elseif name == _d("9vXk5uA=") then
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
        local _0x18d = _0x18a(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x18d.Enabled = true
        _0x18d.Saturation = 0.2
        _0x18d.Contrast = 0.12
        local _0x18e = _0x18a(_d("58nKysjgw8PAxtE="), _d("68rTxOfJysrI"))
        _0x18e.Enabled = true
        _0x18e.Intensity, _0x18e.Size, _0x18e.Threshold = 0.25, 24, 1.1
    end

    local function _0x18f()
        if _0x187.snapshot then
            for _0xe9, _0x23 in pairs(_0x187.snapshot) do
                pcall(function() Lighting[_0xe9] = _0x23 end)
            end
            _0x187.snapshot = nil
        end
        local _0x190 = Lighting:FindFirstChild(_d("68rTxOnKxsTJ5NHIytbVzcDXwA=="))
        if _0x190 then _0x190:Destroy() end
        if _0x187.atmosphere then
            local _0x34 = Lighting:FindFirstChildOfClass(_d("5NHIytbVzcDXwA=="))
            if _0x34 then _0x34:Destroy() end
            _0x187.atmosphere.Parent = Lighting
            _0x187.atmosphere = nil
        end
        for _0x57, name in _0x188 do
            local _0x1f = Lighting:FindFirstChild(name)
            if _0x1f then _0x1f:Destroy() end
        end
        _0x96.InterfaceBrightness(1.2, true)
        _0x96.InterfaceExposure(-0.2, true)
        _0x96.InterfaceFog(0.25, true)
        _0x96.InterfaceBloom(0.25, true)
        _0x96.InterfaceBlur(0, true)
        _0x96.InterfaceSaturation(0.15, true)
        _0x96.InterfaceContrast(0.1, true)
        _0xba(_d("dT51G3UfdRV1HnQpdRh0LnUQhXQodCF0IXUQdR90J3QuhXQkdRR0JXUbdC11EHUYdC4="), _d("zMvDyg=="))
    end

    _0x12b(_0x129(_0x11f, _d("dT51O3U/dTV1PnUJdTh1DnUwhXU6dQV1MHUEdTB1B3UO")), _d("dQh0J3UdhXUddRJ1GXUQdRh1EHUYdR10KoV1G3QndRh1G3QkdCp0J3QkdCqFdCd1G3UedCl1H3UbhXUfhXQndRd1G3UQdRl0JoV1H3UedR11EHUYdCd0JouFdTt1GHUdhXUYdRCFdRl1EHUYdCp0K3QnhXQkdRB0JXUXdRB0JXUYdC51EIV1GHUVdCR0J3QldRt1HHUfdR2FdR2FdRh1EIV1FnUVdCV1FXUYdCd1HXQldCZ0K3QnhXUbdRF1HXUYdRV1H3UbdRd0LnUchXUXdR11EYV1EXQldCZ1FnUddRmFdR11FnQldRt1H3UVdRmL"))
    local _0x191 = _0x129(_0x11f, _d("dQR1B3U9dT51PYV1O3U/dQV1BnUzdTB1OHU9dQo="))
    _0x152(_0x191, {
        { _d("4eT37g=="), function() _0x18c(_d("4eT37g==")) end, _d("1dfMyMTX3A==") },
        { _d("6+zi7fE="), function() _0x18c(_d("6+zi7fE=")) end, _d("ws3K1tE=") },
    })
    _0x152(_0x191, {
        { _d("5vzn4Pf18Ovu"), function() _0x18c(_d("5vzn4Pc=")) end, _d("ws3K1tE=") },
        { _d("9vXk5uA="), function() _0x18c(_d("9vXk5uA=")) end, _d("ws3K1tE=") },
    })
    _0x151(_0x191, _d("dQR1NHUFdTt1BHU9dQd1CYV1PnU7dT91NXU+dQl1OHUOdTyFdTd1PXUx"), _0x18f, _d("ws3K1tE="))

    local _0x192 = _0x129(_0x11f, _d("dQR1N3UwdQeFdT2FdTh1MHU0dTs="))
    _0x13c(_0x192, _d("dQp0JXUfdRt0JHQndCmFdRt1H3QldCZ1E3UQdRh1HXQq"), _d("7MvRwNfDxMbA59fMws3Ry8DW1g=="), 0, 5, function(_0x56)
        _0x189(); Lighting.Brightness = _0x56
    end, 0.05)
    _0x13c(_0x192, _d("dQh1H3QkdRp1G3USdR10I3UddCo="), _d("7MvRwNfDxMbA4N3VytbQ18A="), -2, 2, function(_0x56)
        _0x189(); Lighting.ExposureCompensation = _0x56
    end, 0.05)
    _0x13c(_0x192, _d("dTp1HnUbdCd1GHUbdCR0J3QphXUVdCd1GXUbdCR0IXUQdCV0Lg=="), _d("7MvRwNfDxMbA48rC"), 0, 1, function(_0x56)
        _0x189(); atmosphere().Density = _0x56
    end, 0.01)

    local _0x193 = _0x129(_0x11f, _d("dTp1O3UEdQd1O3U0dQV1NXU0dTt1B3U/dTU="))
    _0x13c(_0x193, _d("58nKysiFRyUxhXQkdRd1EHQidRB1GHUddRA="), _d("7MvRwNfDxMbA58nKysg="), 0, 3, function(_0x56)
        local _0x1f = _0x18a(_d("58nKysjgw8PAxtE="), _d("68rTxOfJysrI"))
        _0x1f.Enabled = _0x56 > 0; _0x1f.Intensity = _0x56; _0x1f.Size = 24; _0x1f.Threshold = 1
    end, 0.05)
    _0x13c(_0x193, _d("58nQ14VHJTGFdCV1FXUSdRl0LnQndR11EA=="), _d("7MvRwNfDxMbA58nQ1w=="), 0, 56, function(_0x56)
        local _0x1f = _0x18a(_d("58nQ1+DDw8DG0Q=="), _d("68rTxOfJ0Nc="))
        _0x1f.Enabled = _0x56 > 0; _0x1f.Size = _0x56
    end, 1)
    _0x13c(_0x193, _d("dTh1FXQkdC50LHUQdRh1GHUbdCR0J3QphXQjdRd1EHQndRU="), _d("7MvRwNfDxMbA9sTR0NfE0czKyw=="), -1, 1, function(_0x56)
        local _0x1f = _0x18a(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x1f.Enabled = true; _0x1f.Saturation = _0x56
    end, 0.05)
    _0x13c(_0x193, _d("dT91G3UYdCd0JXUVdCR0J3UYdRt0JHQndCk="), _d("7MvRwNfDxMbA5srL0dfE1tE="), -1, 1, function(_0x56)
        local _0x1f = _0x18a(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x1f.Enabled = true; _0x1f.Contrast = _0x56
    end, 0.05)
    _0x12e(_0x193, _d("dT50JnQidR2FdCR1G3UedRh0I3UV"), _d("68rTxPbQy/fE3Nbgy8THycDB"), { desc = _d("dT51G3UfdRV1HnQpdRh0LnUchfbQy/fE3Nbgw8PAxtE=") }, function(_0x56)
        local _0x1f = _0x18a(_d("9tDL98Tc1uDDw8DG0Q=="), _d("68rTxPbQy/fE3NY="))
        _0x1f.Enabled = _0x56; _0x1f.Intensity = 0.08; _0x1f.Spread = 0.8
    end)

    local _0x194 = _0x129(_0x11f, _d("dTd1NXUzdTh1Ow=="))
    _0x12b(_0x194, _d("dTh1FXQkdCd0JXUbdRx1H3UdhXUYdRCFdRp1G3URdRl1EHUYdCp0K3QnhXUddRZ0JXUbdRd0LnUQhXUadCV1FXUXdRWFdR2FdRh1EIV1GnUQdCV1EHUZdRB0LHUVdCt0J4V1EXQldCZ1FnUddCCFdR11FnQldRt1H3UbdReLhXU4dRB1H3UbdCd1G3QldC51EIV0KHQhdCF1EHUfdCd0LoV1EnUVdRd1HXQkdCp0J4V1G3QnhXUWdCV1FXQhdR11H3UdiYV0J3UddRp1FYV1G3QkdRd1EHQsdRB1GHUddCqFdR2FdRt1FnQldRV1GHUddCJ1EHUYdR11HIV1H3UedR11EHUYdCd1FYuFdTp0JXUdhXUXdC50IHUbdRF1EIV1HXUShXUddRZ0JXQuhffKx8nK3YV1F3UbdCR0JHQndRV1GHUbdRd1HXQnhXUddCR0IHUbdRF1GHUbdRCFdRt1H3QldCZ1E3UQdRh1HXUQiw=="))
end




do
    local _0x11f = _0x11e(_d("xsrIx8TR"))
    local _0x195 = _0x129(_0x11f, _d("dTV1N3UHdTt1OXU1dQd1PXUCdTB1BHU/dTt1MIV1PnUwdQJ1MHU4dT11MA=="))
    _0x12b(_0x195, _d("dTp0JXUdhXUadRt0J3UQdCV1EIXt9YV1GnUVdRh1EHUedCmFdRp1G3UadCV1G3UUdCZ1EHQnhXUVdR90J3UddRd1HXQldRt1F3UVdCd0KYV1HnUQdCJ1EHUUdRh0LnUchfHKysmJhXUfdRt0J3UbdCV0LnUchXQmdRN1EIV1GHUVdCB1G3URdR10J3QkdCqFdReFdCd1F3UbdDR1GYXnxMbO1cTGzoV1HXUedR2FdRp1EHQldCR1G3UYdRV1E3UQi4V1MHQkdR51HYV1HXUWdCV1FYV1HnUQdCJ1HXQnhXQndRt1HnQpdR91G4V0InUQdCV1EHUShXQkdRB0JXUXdRB0JXUYdCZ0K4V1HnUbdRZ1HXUfdCaJhXQldRB0LXUQdRh1HXUQhXUbdCR0J3UVdDR0J3QkdCqFdRJ1FYV0JHUQdCV1F3UQdCV1G3UZiw=="))

    local _0x196 = false
    local _0x197 = 0
    local function _0x198()
        local _0x199 = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
        local _0x19a = { _0x69(), _0x199 }
        for _0x57, _0x19b in _0x19a do
            if _0x19b then
                for _0x57, _0x19c in _0x19b:GetChildren() do
                    if _0x19c:IsA(_d("8crKyQ==")) then
                        local _0x77 = string.lower(_0x19c.Name)
                        if string.find(_0x77, _d("zcDEyQ==")) or string.find(_0x77, _d("yMDB")) or string.find(_0x77, _d("x8TLwcTCwA=="))
                            or string.find(_0x77, _d("1crRzMrL")) or string.find(_0x77, _d("hXUVdRp0Jw==")) or string.find(_0x77, _d("dRR1HXUYdCc="))
                            or string.find(_0x77, _d("dR51EHQi")) then
                            return _0x19c
                        end
                    end
                end
            end
        end
        return nil
    end

    local function _0x19d()
        if not _0x86.AutoUseHealing or _0x196 or os.clock() - _0x197 < 1.2 then return end
        local _0xcf = _0x6a()
        if not _0xcf or _0xcf.Health <= 0 or _0xcf.Health >= _0xcf.MaxHealth then return end
        local _0x19e = _0x198()
        if not _0x19e then return end
        _0x197 = os.clock()
        _0x196 = true
        task.spawn(function()
            pcall(function()
                local _0x19f = _0x69()
                local _0x199 = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
                if _0x19f and _0x19e.Parent == _0x199 then
                    local _0x1a0 = _0x19f:FindFirstChildOfClass(_d("7dDIxMvKzME="))
                    if _0x1a0 then _0x1a0:EquipTool(_0x19e) end
                end
                task.wait(0.12)
                if _0x19e.Parent then _0x19e:Activate() end
            end)
            task.wait(0.45)
            _0x196 = false
        end)
    end

    _0x12e(_0x195, _d("dTV1F3QndRt1HXQkdRp1G3UedCl1EnUbdRd1FXUYdR11EIV1FXUadCd1EHQidRB1Hw=="), _d("5NDRyvDWwO3AxMnMy8I="), { desc = _d("dTp0JXUbdRR0JnUQdCeFdR51EHQidR10J3QpdCR0KoV1GnQldR2FdRp1G3UedCZ0InUQdRh1HXUdhXQmdCV1G3UYdRU=") })
    _0x151(_0x195, _d("dT11BHU6dTt1PnUJdTJ1O3U3dTV1B3UJhXU+dTB1AnUwdTR1OHUOdTyFdTp1BXUwdTF1OXUwdQc="), function()
        _0x197 = 0
        _0x19d()
        _0xba(_0x198() and _d("dTp1G3UadC50J3UfdRWFdR10JHUadRt1HnQpdRJ1G3UXdRV0J3QphXUedRB0InUQdRR1GHQudRyFdRp0JXUQdRF1GXUQdCc=") or _d("dT51EHQidRB1FHUYdC51HIXxysrJhXUXhXUddRh1F3UQdRh0J3UVdCV1EIV1GHUQhXUYdRV1HHURdRB1GA=="), _d("zMvDyg=="))
    end, _d("ws3K1tE="))

    local _0x1a1 = _0x129(_0x11f, _d("dT51BnUCdQ11MHUwhXUxdTt1BHUHdQZ1OnU4dTt1MIV1O3UFdQZ1M3U9dTA="))
    _0x12b(_0x1a1, _d("dTV1F3QndRt1F3QudRR1G3QlhXUddCx1EHQnhXUbdCV0JnUTdR11EIV0J3UbdR50KXUfdRuFdCR0JXUQdRF1HYXxysrJiYV0JnUTdRCFdRd0LnURdRV1GHUYdC50IIV0J3UQdRR1EIV1HXUWdCV1G3Uci4V1O3UYhXUYdRCFdRl1G3UTdRB0J4V1F3QudRF1FXQndCmFdRt0JXQmdRN1HXUQhXUddRKFdCR1EHQldRd1EHQldRh1G3UWdRuFdCB0JXUVdRh1HXUedR10LHUVhXUddR51HYV1GnUbdRd0LnQkdR10J3QphXQmdCV1G3UYhXUYdRWFdCR1EHQldRd1EHQldRCL"))

    local function _0x1a2(_0x19e)
        local _0x1a3 = 0
        for _0x57, _0x20 in { _d("4cTIxMLA"), _d("4cTIxMLA9cDX9s3K0Q=="), _d("9crSwNc="), _d("8sDE1crL6cDTwMk="), _d("6cDTwMk=") } do
            local _0x23 = _0x19e:GetAttribute(_0x20)
            if typeof(_0x23) == _d("y9DIx8DX") then _0x1a3 += _0x23 * 100 end
        end
        local _0x77 = string.lower(_0x19e.Name)
        local _0x1a4 = { _d("yNzRzczG"), _d("ycDCwMvBxNfc"), _d("0MnRzMjE0cA="), _d("wsrB"), _d("wczTzMvA"), _d("wNXMxg=="), _d("18TXwA=="), _d("xsrIyMrL") }
        for _0xff, _0x1a5 in _0x1a4 do
            if string.find(_0x77, _0x1a5) then _0x1a3 += (#_0x1a4 - _0xff + 1) * 1000; break end
        end
        local _0x25 = string.match(_0x77, _d("gMGO"))
        if _0x25 then _0x1a3 += _0x1d(_0x25) or 0 end
        return _0x1a3
    end

    local function _0x1a6()
        local _0x199 = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
        local _0x19f = _0x69()
        local _0xcf = _0x6a()
        if not _0xcf then _0xba(_d("dTp1EHQldCR1G3UYdRV1E4V1EHQsdDSFdRh1EIV1FnUbdCd1G3UX"), _d("0sTXyw==")); return false end
        local _0x1a7, _0x1a8 = nil, -math.huge
        for _0x57, _0x19b in { _0x199, _0x19f } do
            if _0x19b then
                for _0x57, _0x19c in _0x19b:GetChildren() do
                    if _0x19c:IsA(_d("8crKyQ==")) then
                        local _0x77 = string.lower(_0x19c.Name)
                        local _0x1a9 = _0x19c:GetAttribute(_d("4cTIxMLA")) ~= nil or _0x19c:GetAttribute(_d("4cTIxMLA9cDX9s3K0Q==")) ~= nil
                            or string.find(_0x77, _d("1tLK18E=")) or string.find(_0x77, _d("wtDL")) or string.find(_0x77, _d("18zDycA="))
                            or string.find(_0x77, _d("x8rS")) or string.find(_0x77, _d("0sDE1crL")) or string.find(_0x77, _d("dRl1EHQi"))
                            or string.find(_0x77, _d("dRp1HXQkdCc=")) or string.find(_0x77, _d("dCV0JnUT"))
                        if _0x1a9 then
                            local _0x1a3 = _0x1a2(_0x19c)
                            if _0x1a3 > _0x1a8 then _0x1a7, _0x1a8 = _0x19c, _0x1a3 end
                        end
                    end
                end
            end
        end
        if not _0x1a7 then _0xba(_d("dTt0JXQmdRN1HXUQhXUXhXUddRh1F3UQdRh0J3UVdCV1EIV1GHUQhXUYdRV1HHURdRB1GHUb"), _d("0sTXyw==")); return false end
        pcall(function() _0xcf:EquipTool(_0x1a7) end)
        _0xba(_d("dQh1H3UddRp1HXQldRt1F3UVdRh1G4V1EXUbdCR0J3QmdRp1GHUbdRCFdRt0JXQmdRN1HXUQn4U=") .. _0x1a7.Name, _d("1tDGxsDW1g=="))
        return true
    end

    _0x12e(_0x1a1, _d("dTV1F3QndRt0KHUfdR11GnUddCV1G3UXdRV0J3QphXUedCZ0InQtdRB1EIV1EXUbdCR0J3QmdRp1GHUbdRA="), _d("5NDRyuDU0MzV58DW0Q=="), { desc = _d("dTp0JXUdhXUadRt0KnUXdR51EHUYdR11HYXxysrJhXUXdC51FHUddCV1FXUQdCeFdR50JnQidC11HXUchXUadRuFdRV0J3QldR11FHQmdCd1FXUZinUYdRV1EnUXdRV1GHUddCs=") })
    _0x151(_0x1a1, _d("dQh1P3U9dTp1PXUFdTt1N3U1dQd1CYV1PnUGdQJ1DXUwdTCFdQR1MHU8dQJ1NXUE"), _0x1a6, _d("1dfMyMTX3A=="))

    local _0x194 = _0x129(_0x11f, _d("dTt1NnUFdTV1OHU9dQJ1MHU4dT11CoV1P3U+dT11MHU4dQd1NQ=="))
    _0x12b(_0x194, _d("dTl1FnUYdRt1F3UQdRh1GHUbhXUXdRt0JHQkdCd1FXUYdRt1F3UddCd0KYXt9YV1HXUedR2FdRp1G3UedCZ0InUddCd0KYV0JHUVdRl1G3UQhXQkdR11HnQpdRh1G3UQhXUbdCV0JnUTdR11EIV1GHUVdRp0JXQqdRl0JnQrhXUddRKF9srJxNfEhXUYdRB1HnQpdRJ0KoV1FnUVdCV1FXUYdCd1HXQldRt1F3UVdRh1GHUbn4V1EnURdRt0JXUbdRd0KXUQiYV0JnQldRt1GIV1HYV1HXUYdRd1EHUYdCd1FXQldCmFdRt1FHQudCJ1GHUbhXUfdRt1GHQndCV1G3UedR10JXQmdRB0J4V0JHUQdCV1F3UQdCWFdR11FnQldC6LhXUIdCd1HYV1GnUQdCV1EHUfdR50K3QidRV0J3UQdR51HYV1HXQkdRp1G3UedCl1EnQmdCt0J4V0J3UbdR50KXUfdRuFdR51EHQidRB1FHUYdC51EIV1GnQldRB1EXUZdRB0J3QuhXUdhXUbdCV0JnUTdR11EImFdR91G3QndRt0JXQudRCFdR11FnQldRWFdCZ1E3UQhXUXdC51EXUVdR51FYV0J3UXdRt1EHUZdCaFdRp1EHQldCR1G3UYdRV1E3Qmiw=="))

    local function _0x1aa(_0x19f)
        local _0xcf = _0x19f:WaitForChild(_d("7dDIxMvKzME="), 8)
        if not _0xcf then return end
        local _0x1ab = _0xcf.Health
        _0xcf.HealthChanged:Connect(function(_0x1ac)
            if _0x1ac < _0x1ab then _0x19d() end
            _0x1ab = _0x1ac
        end)
        if _0x86.AutoEquipBest then task.delay(0.5, _0x1a6) end
    end
    if _0x3.Character then task.spawn(_0x1aa, _0x3.Character) end
    _0x3.CharacterAdded:Connect(_0x1aa)

    _0x3:WaitForChild(_d("58TGztXExs4=")).ChildAdded:Connect(function(_0x9)
        if _0x86.AutoEquipBest and _0x9:IsA(_d("8crKyQ==")) then task.delay(0.2, _0x1a6) end
    end)
end




do
    local _0x11f = _0x11e(_d("xMzI0cDW0Q=="))
    local _0x1ad = _0x129(_0x11f, _d("dTd1DnU0dTt1BYV1PXU2dQV1O3U/dTWFdTF1PnUKhXU4dTV1NHU+dQt1MXUwdTh1PXUK"))
    _0x12b(_0x1ad, _d("dTd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYmFdCJ0J3UbdRR0LoV1GnUbdCR1GXUbdCd0JXUQdCd0KYV1EHUWdRuFdRp1EHQldCR1G3UYdRV1E3UVhXUdhXUddRh0IXUbdCV1GXUVdCN1HXQri4V1P3UVdRl1EHQldRWFdCd1G3UedCl1H3UbhXUadRB0JXUQdR91HnQrdCJ1FXUQdCd0JHQqhXUXhXQldRB1E3UddRmFdRh1FXUUdR50K3URdRB1GHUddCqL"))
    local _0x1ae = _0x12b(_0x1ad, _d("dQN1EHUedCmfhXUYdRCFdRd0LnUUdCV1FXUYdRU="))
    local _0x1af = _0x12b(_0x1ad, _d(""))
    local _0x1b0 = _0x51(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xb3 = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xc0 = _0x68(),
        Parent = _0x1ad,
    }, { _0x51(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })

    local function _0x1b1()
        for _0x57, _0x9 in _0x1b0:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then _0x9:Destroy() end
        end
        local _0x85 = Players:GetPlayers()
        table.sort(_0x85, function(_0x17f, _0x60)
            return string.lower(_0x17f.DisplayName) < string.lower(_0x60.DisplayName)
        end)
        local _0x1b2 = 0
        for _0x57, _0x7d in _0x85 do
            if _0x7d ~= _0x3 then
                _0x1b2 += 1
                local _0x133 = _0x51(_d("49fEyMA="), {
                    Size = UDim2.new(1, 0, 0, 42),
                    BackgroundColor3 = _0x46.Item,
                    BackgroundTransparency = 0.3,
                    _0xc0 = _0x1b2,
                    Parent = _0x1b0,
                }, { _0x58(8) })
                _0x51(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(10, 0),
                    Size = UDim2.new(1, -112, 1, 0),
                    BackgroundTransparency = 1,
                    _0x4a = _0x7d.DisplayName .. _d("hYWN5Q==") .. _0x7d.Name .. _d("jA=="),
                    TextColor3 = _0x46.Text,
                    _0xb5 = Enum.Font.GothamMedium,
                    _0xb6 = 12,
                    _0xb7 = Enum.TextXAlignment.Left,
                    _0xc1 = Enum.TextTruncate.AtEnd,
                    Parent = _0x133,
                })
                _0x154(_0x133, _0xc6.target == _0x7d and _d("dQR1B3U7dTo=") or _d("dQR1OXU7dQd1BXUwdQd1CQ=="), 7, 92, _0xc6.target == _0x7d and _d("1dfMyMTX3A==") or _d("ws3K1tE="), function()
                    _0xc6.toggle(_0x7d)
                    _0x1b1()
                end)
            end
        end
        _0x1af.Text = _0x1b2 == 0 and _d("dTh1FYV0JHUQdCV1F3UQdCV1EIV1GnUbdR91FYV1GHUQdCeFdRF0JXQmdRZ1HXQghXUddRZ0JXUbdR91G3UXiw==") or _d("")
    end
    _0x1b1()
    Players.PlayerAdded:Connect(function() task.defer(_0x1b1) end)
    Players.PlayerRemoving:Connect(function() task.defer(_0x1b1) end)

    local _0x1b3 = _0x129(_0x11f, _d("dTd1PXUydQZ1NXU+dQl1OHUOdTyFdQV1NXUxdT11BnUE"))
    _0x12e(_0x1b3, _d("dTp1G3UfdRV1EnQudRd1FXQndCmFdR90JXQmdRaFdRd1G3UfdCV0JnUWhXUadCV1HXQjdRB1HnUV"), _d("5MzI5szXxsnA"), { desc = _d("dQd1G3UedCl1H3UbhXUWdCV1FXQhdR10InUQdCR1H3UddRyFdR11GHURdR11H3UVdCd1G3Ql") }, function(_0x56)
        _0xb0.Visible = _0x56
    end)
    _0x13c(_0x1b3, _d("dQV1FXURdR10JnQkhXUfdCV0JnUWdRWFjXUadR11H3QkdRB1HnUdjA=="), _d("5MzI98TBzNDW"), 40, 500, function(_0x56)
        _0xb0.Size = UDim2.fromOffset(_0x56 * 2, _0x56 * 2)
    end)
    _0x12b(_0x1b3, _d("dT90JXQmdRaFdRh1EIV1G3QndCR1HnUQdRN1HXUXdRV1EHQnhXUddRZ0JXUbdR91G3UXiYV1GHUQhXUZdRB1GHQqdRB0J4V1GHUVdRp0JXUVdRd1HnUQdRh1HXUQhXUfdRV1GXUQdCV0LoV1HYV1GHUQhXUXdC51GnUbdR51GHQqdRB0J4V1FXUXdCd1G3UZdRV0J3UddCJ1EHQkdR91G3UQhXUYdRV1F3UQdRF1EHUYdR11EIs="))

    RunService.Heartbeat:Connect(function()
        local target = _0xc6.target
        if target and target.Parent == Players then
            local _0x72 = target.Character
            local _0xcf = _0x72 and _0x72:FindFirstChildOfClass(_d("7dDIxMvKzME="))
            local _0xd5 = _0x72 and _0x72:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
            local _0xe2 = _0x6b()
            local dist = (_0xd5 and _0xe2) and math.floor((_0xd5.Position - _0xe2.Position).Magnitude) or nil
            _0x1ae.Text = string.format(_d("dQN1EHUedCmfhYDWhY3lgNaM+ct1MnURdRt0JXUbdRd0KXUQn4WA1vnLdTF1HXQkdCd1FXUYdCN1HXQqn4WA1g=="), target.DisplayName, target.Name, _0xcf and (math.floor(_0xcf.Health) .. _d("hYqF") .. math.floor(_0xcf.MaxHealth)) or _d("dRh1EHQnhXURdRV1GHUYdC50IA=="), dist and (dist .. _d("hXUZ")) or _d("dRh1EHQnhXURdRV1GHUYdC50IA=="))
        else
            _0x1ae.Text = _d("dQN1EHUedCmfhXUYdRCFdRd0LnUUdCV1FXUYdRU=")
        end
    end)
end




do
    local _0x11f = _0x11e(_d("0crKydY="))

    
    local _0x1b4 = _0x129(_0x11f, _d("dT11OHUEdTp1MHU/dQd1O3UFhXU7dTR1D3UwdT91B3U7dTc="))
    _0x12e(_0x1b4, _d("dT11GHQkdRp1EHUfdCd1G3Ql"), _d("7MvW1cDG0crX"), { desc = _d("dT91HnUddR+FdRp1G4V1G3UUdC91EHUfdCd0JoV1F4V1GXUddCV1EA==") }, function(_0x56)
        if not _0x56 then
            _0xc7.select(nil)
        end
    end)
    local _0x1b5 = _0x12b(_0x1b4, _d("dTd1H3UedCt0InUdhXUddRh0JHUadRB1H3QndRt0JYV1HYV1H3UedR11H3UYdR2FdRp1G4V1HnQrdRR1G3UZdCaFdRt1FHQvdRB1H3QndCaL"))
    local _0x57, _0x1b6 = _0x160(_0x1b4, _d("dTp0JnQndCmFdReF4N3VycrXwNeFjebq9fyJhXUSdRV0J3UQdRmF5tHXyY7mjA=="), function()
        local part = _0xc7.part
        return part and part:GetFullName() or _d("")
    end)
    _0x152(_0x1b4, {
        {
            _d("dQd1OoV1P4V1O3U0dQ91MHU/dQd1Bg=="),
            function()
                _0xc7.teleport()
            end,
        },
        {
            _d("dQR1P3UFdQ51B3UJ"),
            function()
                _0xc7.hide()
            end,
        },
        {
            _d("dTd1MHUFdTh1BnUHdQk="),
            function()
                _0xc7.restore()
            end,
        },
    })
    _0x98.inspectInfo = function(part)
        if not part then
            _0x1b5.Text = _d("dTd1H3UedCt0InUdhXUddRh0JHUadRB1H3QndRt0JYV1HYV1H3UedR11H3UYdR2FdRp1G4V1HnQrdRR1G3UZdCaFdRt1FHQvdRB1H3QndCaL")
            _0x1b6()
            return
        end
        local lines = {
            _d("dT11GXQqn4U=") .. part.Name,
            _d("dT91HnUVdCR0JJ+F") .. part.ClassName,
        }
        if part:IsA(_d("58TWwPXE19E=")) then
            table.insert(lines, _d("dQV1FXUSdRl1EHQln4U=") .. _0x73(part.Size))
            table.insert(lines, _d("dTp1G3USdR10I3UddCqfhQ==") .. _0x73(part.Position))
            table.insert(lines, _d("dTl1FXQndRB0JXUddRV1Hp+F") .. part.Material.Name)
            table.insert(lines, _d("5MvGzcrXwMGfhQ==") .. _0x11(part.Anchored) .. _d("hYWF5sTL5srJyczBwJ+F") .. _0x11(part.CanCollide))
            table.insert(lines, _d("dTp0JXUbdRJ0JXUVdCJ1GHUbdCR0J3Qpn4U=") .. string.format(_d("gIuXww=="), part.Transparency))
        end
        _0x1b5.Text = table.concat(lines, _d("+cs="))
        _0x1b6()
    end

    
    local _0x1b7 = _0x129(_0x11f, _d("dQh1P3UFdTV1OIV1PYV1P3U1dTl1MHUFdTU="))
    _0x12e(_0x1b7, _d("7fDh"), _d("7fDh"), { desc = _d("dTp1G3USdR10I3UddCqJhXQkdR91G3QldRt0JHQndCmJheP19omFdRp1HXUYdRY=") }, function(_0x56)
        _0xb2.Visible = _0x56
    end)
    _0x13c(_0x1b7, _d("dTl1FXUfdCSLhXUbdCd1EXUVdR51EHUYdR11EIV1H3UVdRl1EHQldC4="), _d("5sTI6MTd/8rKyA=="), 10, 1000, function(_0x56)
        _0x3.CameraMaxZoomDistance = _0x56
    end)

    
    local _0x1b8 = _0x129(_0x11f, _d("dQR1MHUFdTd1MHUF"))
    local _0x1b9 = _0x163(_0x1b8, _d("dT11FnQldRU="))
    local _0x1ba = _0x163(_0x1b8, _d("9cnExsDswQ=="))
    local _0x1bb = _0x163(_0x1b8, _d("dTd1EHQldCR1HXQqhXUZdRB0JHQndRU="))
    local _0x1bc = _0x163(_0x1b8, _d("dT11FnQldRt1H3UbdRc="))
    local _0x1bd = _0x163(_0x1b8, _d("dQR1EHQldRd1EHQlhXQldRV1FHUbdCd1FXUQdCc="))
    local _0x1be = _0x163(_0x1b8, _d("dTp1HXUYdRY="))
    _0x160(_0x1b8, _d("78rH7MGFjezhhXQkdRB0JXUXdRB0JXUVjA=="), function()
        return game.JobId ~= _d("") and game.JobId or _d("9tHQwczK")
    end)
    _0x152(_0x1b8, {
        { _d("dTp1MHUFdTB1MnU1dTx1B3U9"), _0xc8.rejoin },
        { _d("dTh1O3U3dQ51PIV1BHUwdQV1N3UwdQU="), _0xc8.newServer, _d("wcTLwsDX") },
    })

    _0x1ba.Text = _0x11(game.PlaceId)
    task.spawn(function()
        local _0x41, _0x1bf = pcall(function()
            return MarketplaceService:GetProductInfo(game.PlaceId)
        end)
        _0x1b9.Text = (_0x41 and _0x1bf and _0x1bf.Name) or _d("9tHQwczKhYqFdRh1EIV1G3UadCZ1FHUedR11H3UbdRd1FXUYdRs=")
    end)

    _0x98.serverRefresh = function()
        _0x1bb.Text = _0x11(game.PlaceVersion)
        _0x1bc.Text = #Players:GetPlayers() .. _d("hYqF") .. Players.MaxPlayers
        _0x1bd.Text = _0x74(workspace.DistributedGameTime)
        _0x1be.Text = _0xa7.ping .. _d("hcjW")
    end
    _0x98.serverRefresh()
end




do
    local _0x11f = _0x11e(_d("xsrL1srJwA=="))
    _0xc2.page = _0x11f

    local _0x12a = _0x129(_0x11f, _d("dT91O3U5dTV1OHUxdQ4="))
    _0x12b(_0x12a, _d("dTd1F3UQdRF1HYV1H3UbdRl1FXUYdRF0JoV1HYV1GHUVdRN1GXUdheDL0cDXi4V1BHUadR10JHUbdR+FdRd0JHUQdCCFdR91G3UZdRV1GHURn4XNwMnV"))
    _0x157(_0x12a, _d("dRh1FXUadCV1HXUZdRB0JZ+F1tXAwMGFkJU="), _d("dTd1DnU6dTt1PnU4dT11B3UJ"), function(text)
        if _0xc2.run then
            _0xc2.run(text)
        end
    end, { refocus = true })

    local _0x1c0 = _0x129(_0x11f, _d("dTd1DnU3dTt1MQ=="))
    _0xc2.label = _0x51(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xb3 = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0x4a = _d(""),
        _0x1c1 = true,
        _0x12d = true,
        TextColor3 = _0x46.Sub,
        _0xb5 = Enum.Font.Code,
        _0xb6 = 12,
        _0xb7 = Enum.TextXAlignment.Left,
        _0xb8 = Enum.TextYAlignment.Top,
        _0xc0 = _0x68(),
        Parent = _0x1c0,
    })
end




do
    local _0x11f = _0x11e(_d("1sDR0czLwtY="))

    local _0x1c2 = _0x129(_0x11f, _d("dTt1AXU7dQV1OXU+dTB1OHU9dTA="))
    _0x166(_0x1c2)
    _0x13c(_0x1c2, _d("dTl1FXQkdC10J3UVdRSFdR11GHQndRB0JXQhdRB1HHQkdRU="), _d("8Oz2xsTJwA=="), 0.7, 1.4, function(_0x56)
        _0xf0.Scale = _0x56
        if _0x98.applyLayout then
            _0x98.applyLayout()
        end
    end, 0.05)

    local _0x1c3 = _0x129(_0x11f, _d("dTZ1O3UFdQp1AnU9dTCFdT91PnU1dTd1PXUNdT2FjXUYdRV1E3UZdR2FdRh1FYV0JHQndCV1G3UfdCaM"))
    _0x164(_0x1c3, _d("dTt0J3UfdCV0LnQndCmFioV1EnUVdR90JXQudCd0KYV1GXUQdRh0Kw=="), _d("6MDL0A=="))
    _0x164(_0x1c3, _d("dTp1G3UedDR0Jw=="), _d("48nc"))
    _0x164(_0x1c3, _d("dTh1G3UfdR51HXUa"), _d("68rGyczV"))
    _0x164(_0x1c3, _d("dQR1F3UbdRR1G3URdRh1FXQqhXUfdRV1GXUQdCV1FQ=="), _d("49fAwMbEyA=="))
    _0x12b(
        _0x1c3,
        _d("9tXExsCFioXghYiFdRd1F3UQdCV0IImF5tHXyYWKhfSFiIV1F3UYdR11EomF9s3Mw9GFiIV0JnQkdR91G3QldRB1GHUddRCFdR91FXUZdRB0JXQu+cvm0dfJhY6FdR91HnUddR+FiIV0J3UQdR51EHUadRt0JXQnhY3myczGzoXx9Yz5y3UydRh1FXQidRB1GHUddRCFdRp1G3UedRJ0JnUYdR91FYV1GXUbdRN1GHUbhXUXdRp1HXQkdRV0J3QphXQldCZ1H3UVdRl1HQ==")
    )

    local _0x1c4 = _0x129(_0x11f, _d("dQZ1B3U9dT51PXUHdQ4="))
    _0x12e(_0x1c4, _d("dTV1GHQndR2IdTV1AXU/"), _d("5MvRzOTj7g=="), { desc = _d("dTh1EIV1EXUVdDR0J4V1H3UddR91GHQmdCd0KYV1EnUVhXUUdRB1EnURdRB1HHQkdCd1F3UddRA=") })
    _0x152(_0x1c4, {
        {
            _d("dQR1B3U7dTqFdTh1NXU0dT51C3UxdTB1OHU9dTA="),
            function()
                _0xc6.stop()
                _0xba(_d("dT91FXUZdRB0JXUVhXUXdRt1EnUXdCV1FXQsdRB1GHUV"), _d("zMvDyg=="))
            end,
        },
        {
            _d("dTd1O3UydQV1O3UxdT11B3UJ"),
            function()
                _0xc8.respawn()
            end,
        },
    })
    _0x151(_0x1c4, _d("dQR1P3UFdQ51B3UJhXU3dQR1JIXw7IXr6vPk"), function()
        _0x119()
    end, _d("ws3K1tE="))
    _0x12b(_0x1c4, _d("dQJ0J3UbdRR0LoV1F3UQdCV1GHQmdCd0KYV1HXUYdCd1EHQldCF1EHUcdCSF6+rz5ImFdRh1FXUTdRl1HYX3zMLN0fbNzMPRhY11HXUedR2FdRh1FXUSdRh1FXQidRB1GHUYdCZ0K4V1H3UedRV1F3UddC10JoV1GXUQdRh0K4yL"))
    _0x151(_0x1c4, _d("dQR1NHUFdTt1BHU9dQd1CYV1N3UEdTCFdTh1NXUEdQd1BXU7dTx1P3U9"), _0x16e, _d("1dfMyMTX3A=="))

    local _0x1c5 = _0x129(_0x11f, _d("dTuFdTp1NXU4dTB1PnU9"))
    _0x12b(
        _0x1c5,
        _d("5MHIzMuF9cTLwMmF") .. _0xc.Version .. _d("+ct1N3QkdRCFdCF0JnUYdR90I3UddR2FdCV1FXUUdRt0J3UVdCt0J4V1GHUVhXUfdR51HXUQdRh0J3UQhXUdhXUXdR11EXUYdC6FdCd1G3UedCl1H3UbhXQndRB1FHUQi4V1MXUedCqFdRF1EHUcdCR0J3UXdR11HIV1GHUVdRGFdRF0JXQmdRZ1HXUZdR2FdR11FnQldRt1H3UVdRl1HYWNdR91HXUfiYV1FHUVdRiJhXUXdC51EXUVdCJ1FYV1GnQldRB1EXUZdRB0J3UbdReMhXUYdCZ1E3UQdRiFdCR1EHQldRd1EHQldRh0LnUchXQkdR90JXUddRp0J4V0JIV1GnQldRt1F3UQdCV1H3UbdRyFdRp0JXUVdReL")
    )
end




local _0x1c6 = {}
local _0x1c7 = {}

local function _0x1c8(_0x1c9, usage, desc, _0x9f)
    table.insert(_0x1c7, { usage = usage, desc = desc })
    for _0x57, _0x77 in _0x1c9 do
        _0x1c6[_0x77] = _0x9f
    end
end

local function _0x1ca(line)
    line = string.match(line or _d(""), _d("+4DWj42LiIyA1o+B"))
    if line == _d("") then
        return
    end
    _0xa2(_d("m4U=") .. _0x78(line), _d("zMvDyg=="))
    local _0x1cb = {}
    for _0x1cc in string.gmatch(line, _d("gPaO")) do
        table.insert(_0x1cb, _0x1cc)
    end
    local name = string.lower(table.remove(_0x1cb, 1))
    local _0x9f = _0x1c6[name]
    if not _0x9f then
        _0xa2(_d("dTh1EHUddRJ1F3UQdCR0J3UYdRV0KoV1H3UbdRl1FXUYdRF1FZ+F") .. _0x78(name) .. _d("i4V1OHUVdRp1HXQtdR2FzcDJ1Q=="), _d("wNfX"))
        return
    end
    local _0x41, _0x1cd = pcall(_0x9f, _0x1cb)
    if not _0x41 then
        _0xa2(_d("dTt0LXUddRR1H3UVn4U=") .. _0x78(_0x1cd), _d("wNfX"))
    end
end
_0xc2.run = _0x1ca

local function _0x1ce(_0x20, _0x1cb, _0x39)
    local _0x1cf = _0x1cb[1] and string.lower(_0x1cb[1])
    local _0x56
    if _0x1cf == _d("yss=") or _0x1cf == _d("lA==") then
        _0x56 = true
    elseif _0x1cf == _d("ysPD") or _0x1cf == _d("lQ==") then
        _0x56 = false
    else
        _0x56 = not _0x86[_0x20]
    end
    _0x95[_0x20](_0x56)
    _0xa2(_0x39 .. (_0x56 and _d("n4V1N3U/dT4=") or _d("n4V1N3UOdT91Pg==")), _0x56 and _d("ys4=") or _d("zMvDyg=="))
end

local _0x1d0 = {
    { _d("y8rGyczV"), _d("68rGyczV"), _d("dTh1G3UfdR51HXUa") },
    { _d("w9fAwMbEyA=="), _d("49fAwMbEyA=="), _d("dQR1F3UbdRR1G3URdRh1FXQqhXUfdRV1GXUQdCV1FQ==") },
    { _d("wNbV"), _d("4Pb1"), _d("4Pb1") },
    { _d("0dfExsDX1g=="), _d("8dfExsDX1g=="), _d("dT51HXUYdR11HYV1H4V1HXUWdCV1G3UfdRV1GQ==") },
    { _d("w8c="), _d("49DJycfXzMLN0Q=="), _d("49DJycfXzMLN0Q==") },
    { _d("y8rDysI="), _d("68rjysI="), _d("dTR1EHUShXQndCZ1GXUVdRh1FQ==") },
    { _d("w9fAwN/A"), _d("49fAwN/A"), _d("dTJ1FXUZdRt0JXUbdRJ1H3UV") },
    { _d("zMvDz9DI1Q=="), _d("7MvD79DI1Q=="), _d("dTR1EHQkdR91G3UYdRB0InUYdC51HIV1GnQldC51E3UbdR8=") },
    { _d("xsnMxs7R1Q=="), _d("5snMxs7x9Q=="), _d("5snMxs6F8fU=") },
    { _d("zdDB"), _d("7fDh"), _d("7fDh") },
    { _d("xtfK1tbNxMzX"), _d("5tfK1tbNxMzX"), _d("dTp0JXUddCN1EHUe") },
    { _d("zMvW1cDG0Q=="), _d("7MvW1cDG0crX"), _d("dT11GHQkdRp1EHUfdCd1G3Ql") },
    { _d("xMPO"), _d("5MvRzOTj7g=="), _d("dTV1GHQndR2IdTV1AXU/") },
}
for _0x57, _0x14 in _0x1d0 do
    _0x1c8({ _0x14[1] }, _0x14[1] .. _d("hf7Ky4rKw8P4"), _d("dRp1EHQldRB1H3UedCt0InUddCd0KZ+F") .. _0x14[3], function(_0x1cb)
        _0x1ce(_0x14[2], _0x1cb, _0x14[3])
    end)
end

_0x1c8({ _d("zcDJ1Q=="), _d("mg==") }, _d("zcDJ1Q=="), _d("dCR1GnUddCR1G3UfhXUfdRt1GXUVdRh1EQ=="), function()
    for _0x57, _0x16 in _0x1c7 do
        _0xa2(_0x78(_0x16.usage) .. _d("hYWIhYU=") .. _0x78(_0x16.desc), _d("zMvDyg=="))
    end
end)

_0x1c8({ _d("xsnAxNc="), _d("xsnW") }, _d("xsnAxNc="), _d("dRt0InUddCR0J3UddCd0KYV1F3QudRd1G3UR"), function()
    _0xc2.lines = {}
    if _0xc2.label then
        _0xc2.label.Text = _d("")
    end
end)

_0x1c8({ _d("w8nc") }, _d("w8nchf50JHUfdRt0JXUbdCR0J3Qp+A=="), _d("dRp1G3UedDR0J4V1F3UfdR6KdRd0LnUfdR6FdR11HnUdhXUSdRV1EXUVdCd0KYV0JHUfdRt0JXUbdCR0J3Qp"), function(_0x1cb)
    local _0x77 = _0x1d(_0x1cb[1])
    if _0x77 then
        _0x96.FlySpeed(_0x77)
        if not _0x86.Fly then
            _0x95.Fly(true)
        end
        _0xa2(_d("dTp1G3UedDR0J5+FdCR1H3UbdCV1G3QkdCd0KYU=") .. _0x86.FlySpeed, _d("ys4="))
    else
        _0x1ce(_d("48nc"), _0x1cb, _d("dTp1G3UedDR0Jw=="))
    end
end)

local function _0x1d1(_0x1c9, _0x20, usage, desc, _0x1d2)
    _0x1c8(_0x1c9, usage, desc, function(_0x1cb)
        local _0x77 = _0x1d(_0x1cb[1])
        if not _0x77 then
            _0xa2(_d("dTh0JnUTdRh1G4V0InUddCR1HnUbi4V1OnQldR11GXUQdCWfhQ==") .. _0x78(usage), _d("wNfX"))
            return
        end
        if _0x1d2 then
            _0x1d2()
        end
        _0x96[_0x20](_0x77)
        _0xa2(_0x20 .. _d("hZiF") .. _0x11(_0x86[_0x20]), _d("ys4="))
    end)
end

local function _0x1d3()
    if not _0x86.CustomMove then
        _0x95.CustomMove(true, true)
    end
end
_0x1d1({ _d("1tXAwME="), _d("0tY=") }, _d("8sTJzvbVwMDB"), _d("1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV1FHUQdRZ1FQ=="), _0x1d3)
_0x1d1({ _d("z9DI1Q=="), _d("z9U=") }, _d("79DI1fXK0sDX"), _d("z9DI1YWZdCJ1HXQkdR51G5s="), _d("dCR1HXUedRWFdRp0JXQudRN1H3UV"), _0x1d3)
_0x1d1({ _d("wtfE0w=="), _d("wtfE08zR3A==") }, _d("4tfE08zR3A=="), _d("wtfE04WZdCJ1HXQkdR51G5s="), _d("dRZ0JXUVdRd1HXQndRV0I3UddCo="))
_0x1d1({ _d("w8rT") }, _d("4+rz"), _d("w8rThZl0InUddCR1HnUbmw=="), _d("dRp1G3UedRCFdRJ0JXUQdRh1HXQq"))
_0x1d1({ _d("0czIwA==") }, _d("8czIwOrD4cTc"), _d("0czIwIWZlYiXkZs="), _d("dRd0JXUQdRl0KoV0JHQmdCd1G3Uf"))
_0x1d1({ _d("w8nc1tXAwME="), _d("w9Y=") }, _d("48nc9tXAwME="), _d("w8nc1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV1GnUbdR50NHQndRU="))
_0x1d1({ _d("xsTI1tXAwME=") }, _d("49fAwMbEyPbVwMDB"), _d("xsTI1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV0JHUXdRt1FHUbdRF1GHUbdRyFdR91FXUZdRB0JXQu"))
_0x1d1({ _d("38rKyA==") }, _d("5sTI6MTd/8rKyA=="), _d("38rKyIWZdCJ1HXQkdR51G5s="), _d("dRl1FXUfdCSLhXUbdCd1EXUVdR51EHUYdR11EIV1H3UVdRl1EHQldC4="))

_0x1c8({ _d("0dU="), _d("0co=") }, _d("0dWFmXUddRZ0JXUbdR+b"), _d("dCd1EHUedRB1GnUbdCV0J4V1H4V1HXUWdCV1G3UfdCaFjXUZdRt1E3UYdRuFdCJ1FXQkdCd0KYV1GHUddR91FYw="), function(_0x1cb)
    local _0x7d = _0x7a(_0x1cb[1])
    if not _0x7d then
        _0xa2(_d("dT11FnQldRt1H4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
        return
    end
    if _0xc5.toPlayer(_0x7d) then
        _0xa2(_d("dQd1EHUedRB1GnUbdCV0J4V1H4U=") .. _0x78(_0x7d.DisplayName), _d("ys4="))
    else
        _0xa2(_d("dQaFdR11FnQldRt1H3UVhXUYdRB0J4V1GnUQdCV0JHUbdRh1FXUTdRU="), _d("wNfX"))
    end
end)

_0x1c8({ _d("wsrRyg==") }, _d("wsrRyoXdhdyF3w=="), _d("dCd1EHUedRB1GnUbdCV0J4V1GnUbhXUfdRt1G3QldRF1HXUYdRV0J3UVdRk="), function(_0x1cb)
    local _0x56 = _0x75(table.concat(_0x1cb, _d("hQ==")))
    if not _0x56 then
        _0xa2(_d("dQF1G3QldRl1FXQnn4XCytHKhZWFkJWFlQ=="), _d("wNfX"))
        return
    end
    _0xc5.toPos(_0x56)
    _0xa2(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x73(_0x56), _d("ys4="))
end)

_0x1c8({ _d("x8TGzg==") }, _d("x8TGzg=="), _d("dRd1EHQldRh0JnQndCl0JHQqhXUYdRWFdRp0JXUbdC11HnQmdCuFdRp1G3USdR10I3UddCs="), function()
    if _0xc5.goBack() then
        _0xa2(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
    else
        _0xa2(_d("dTh1EHQnhXQkdRt0IHQldRV1GHQ0dRh1GHUbdRyFdRp1G3USdR10I3UddR0="), _d("wNfX"))
    end
end)

_0x1c8({ _d("1tXE0ss=") }, _d("1tXE0ss="), _d("dCd1EHUedRB1GnUbdCV0J4V1GHUVhXQkdRp1FXUXdRg="), function()
    if _0xc5.toSpawn() then
        _0xa2(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
    else
        _0xa2(_d("9tXE0svpysbE0czKy4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
    end
end)

_0x1c8({ _d("1crW") }, _d("1crW"), _d("dRp1G3UfdRV1EnUVdCd0KYV0JHUXdRt0K4V1GnUbdRJ1HXQjdR10Kw=="), function()
    local _0xd5 = _0x6b()
    if _0xd5 then
        _0xa2(_d("dTp1G3USdR10I3UddCqfhQ==") .. _0x73(_0xd5.Position), _d("ys4="))
    else
        _0xa2(_d("dTh1EHQnhXUadRB0JXQkdRt1GHUVdRN1FQ=="), _d("wNfX"))
    end
end)

_0x1c8({ _d("1sTTwA=="), _d("1sDR1crMy9E=") }, _d("1sTTwIWZdRh1FXUSdRd1FXUYdR11EJs="), _d("dCR1G3QgdCV1FXUYdR10J3QphXQndRB1H3QmdCx0JnQrhXUadRt1EnUddCN1HXQr"), function(_0x1cb)
    local _0x41, name = _0xc5.save(table.concat(_0x1cb, _d("hQ==")))
    if _0x41 then
        _0xa2(_d("dQd1G3QidR91FYV0JHUbdCB0JXUVdRh1EHUYdRWfhQ==") .. _0x78(name), _d("ys4="))
    else
        _0xa2(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV0JHUbdCB0JXUVdRh1HXQndCmFdCd1G3QidR90Jg=="), _d("wNfX"))
    end
end)

_0x1c8({ _d("0tU="), _d("1crMy9E=") }, _d("0tWFmXUYdRV1EnUXdRV1GHUddRCb"), _d("dCd1EHUedRB1GnUbdCV0J4V1H4V0JHUbdCB0JXUVdRh0NHUYdRh1G3UchXQndRt0InUfdRA="), function(_0x1cb)
    local _0x15 = _0xc5.find(table.concat(_0x1cb, _d("hQ==")))
    if not _0x15 then
        _0xa2(_d("dQd1G3QidR91FYV1GHUQhXUYdRV1HHURdRB1GHUVi4V1BHUadR10JHUbdR+fhdXKzMvR1g=="), _d("wNfX"))
        return
    end
    _0xc5.go(_0x15.cf + Vector3.new(0, 2, 0))
    _0xa2(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x78(_0x15.name), _d("ys4="))
end)

_0x1c8({ _d("1crMy9HW"), _d("0tXW") }, _d("1crMy9HW"), _d("dCR1GnUddCR1G3UfhXQkdRt0IHQldRV1GHQ0dRh1GHQudCCFdCd1G3QidRB1Hw=="), function()
    if #_0xc5.points == 0 then
        _0xa2(_d("dQd1G3QidRB1H4V1GHUQdCc="), _d("zMvDyg=="))
        return
    end
    for _0xff, _0x15 in _0xc5.points do
        _0xa2(_0xff .. _d("i4U=") .. _0x78(_0x15.name) .. _d("hYWN") .. _0x73(_0x15.cf.Position) .. _d("jA=="), _d("zMvDyg=="))
    end
end)

_0x1c8({ _d("08zA0g=="), _d("1tXAxtHE0cA=") }, _d("08zA0oWZdR11FnQldRt1H5s="), _d("dRh1FXUUdR50K3URdRV0J3QphXUSdRWFdR11FnQldRt1H3UbdRk="), function(_0x1cb)
    local _0x7d = _0x7a(_0x1cb[1])
    if not _0x7d then
        _0xa2(_d("dT11FnQldRt1H4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
        return
    end
    if _0xc6.target ~= _0x7d then
        _0xc6.toggle(_0x7d)
    end
    _0xa2(_d("dTh1FXUUdR50K3URdRV0K4V1EnUVhQ==") .. _0x78(_0x7d.DisplayName), _d("ys4="))
end)

_0x1c8({ _d("0MvTzMDS") }, _d("0MvTzMDS"), _d("dRd1EHQldRh0JnQndCmFdCR1F3UbdCuFdR91FXUZdRB0JXQm"), function()
    _0xc6.stop()
    _0xa2(_d("dT91FXUZdRB0JXUVhXUXdRt1EnUXdCV1FXQsdRB1GHUV"), _d("ys4="))
end)

_0x1c8({ _d("1cnE3MDX1g=="), _d("yczW0Q==") }, _d("1cnE3MDX1g=="), _d("dCR1GnUddCR1G3UfhXUddRZ0JXUbdR91G3UXhXUYdRWFdCR1EHQldRd1EHQldRA="), function()
    for _0x57, _0x7d in Players:GetPlayers() do
        _0xa2(_0x78(_0x7d.DisplayName) .. _d("hYWN5Q==") .. _0x78(_0x7d.Name) .. _d("jIWFzMGF") .. _0x7d.UserId, _d("zMvDyg=="))
    end
end)

_0x1c8({ _d("18DW1cTSyw=="), _d("18A=") }, _d("18DW1cTSyw=="), _d("dRd1G3USdCV1G3URdR10J3QphXUadRB0JXQkdRt1GHUVdRN1FQ=="), function()
    _0xc8.respawn()
    _0xa2(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
end)

_0x1c8({ _d("18DPyszL"), _d("188=") }, _d("18DPyszL"), _d("dRp1EHQldRB1EnUVdRx0J3UdhXUYdRWFdCh0J3UbdCeFdCR1EHQldRd1EHQl"), function()
    _0xc8.rejoin()
end)

_0x1c8({ _d("18DWwNE=") }, _d("18DWwNE="), _d("dCR1FHQldRt0JHUddCd0KYV1F3QkdRCFdRh1FXQkdCd0JXUbdRx1H3UdhXUadRV1GHUQdR51HQ=="), function()
    _0x16e()
    _0xa2(_d("dTh1FXQkdCd0JXUbdRx1H3UdhXQkdRR0JXUbdC11EHUYdC4="), _d("ys4="))
end)




local function _0x1d4()
    local _0xe5 = _0xa4()
    local _0x79 = _0x86.UIScale
    local _0x1d5 = math.clamp(_0xe5.X / _0x79 - 24, 300, 600)
    local _0x1d6 = math.clamp(_0xe5.Y / _0x79 - 90, 250, 440)
    local _0x1d7 = _0x1d5 < 480
    local _0x1d8 = _0x1d7 and 58 or 156

    _0xef.Size = UDim2.fromOffset(_0x1d5, _0x1d6)
    _0x103.Size = UDim2.new(0, _0x1d8, 1, -_0xee)
    _0x113.Position = UDim2.fromOffset(_0x1d8, _0xee)
    _0x113.Size = UDim2.new(1, -_0x1d8, 1, -_0xee)
    _0xfb.Visible = not _0x1d7

    for _0x57, _0xad in _0x11c do
        _0xad.text.Visible = not _0x1d7
        _0xad.icon.Position = _0x1d7 and UDim2.fromScale(0.5, 0.5) or UDim2.new(0, 22, 0.5, 0)
    end
    _0x10c.Visible = not _0x1d7
    _0x10d.Visible = not _0x1d7
    _0x10a.Position = _0x1d7 and UDim2.fromOffset(5, 7) or UDim2.fromOffset(7, 7)
end
_0x98.applyLayout = _0x1d4
_0x1d4()
_0x35:GetPropertyChangedSignal(_d("5MfWysnQ0cD2zN/A")):Connect(_0x1d4)

_0x120(_d("yMrTwA=="))




_0x0.InputBegan:Connect(function(_0x3b, _0x1d9)
    
    if _0x9a.waiting and _0x3b.UserInputType == Enum.UserInputType.Keyboard then
        local _0x1d5 = _0x9a.waiting
        _0x9a.waiting = nil
        if _0x3b.KeyCode ~= Enum.KeyCode.Escape and _0x3b.KeyCode ~= Enum.KeyCode.Unknown then
            _0xc.Keys[_0x1d5.name] = _0x3b.KeyCode
            _0xba(_d("dT91HnUVdRd1HXQtdRWFdRh1FXUSdRh1FXQidRB1GHUVn4U=") .. _0x7f(_0x3b.KeyCode), _d("yss="))
        end
        _0x84()
        _0xf8()
        return
    end

    if _0x1d9 then
        return
    end

    if _0x3b.UserInputType == Enum.UserInputType.Keyboard then
        local _0x1da = _0x3b.KeyCode
        if _0x1da == _0xc.Keys.Menu then
            if _0x116 then
                _0x11a()
            else
                _0x117(not _0x115)
            end
        elseif _0x1da == _0xc.Keys.Fly then
            _0x95.Fly(not _0x86.Fly)
        elseif _0x1da == _0xc.Keys.Noclip then
            _0x95.Noclip(not _0x86.Noclip)
        elseif _0x1da == _0xc.Keys.Freecam then
            _0x95.Freecam(not _0x86.Freecam)
        end
        return
    end

    if _0x3b.UserInputType == Enum.UserInputType.MouseButton2 then
        if _0x86.Freecam then
            _0xc3.looking = true
            _0x0.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        end
        return
    end

    if _0x6c(_0x3b) then
        if
            _0x86.ClickTP
            and _0x3b.UserInputType == Enum.UserInputType.MouseButton1
            and _0x0:IsKeyDown(Enum.KeyCode.LeftControl)
        then
            local _0x1db = _0x6f(_0x6e(_0x3b))
            if _0x1db then
                _0xc5.go(CFrame.new(_0x1db.Position + Vector3.new(0, 3, 0)))
            end
        elseif _0x86.Inspector then
            local _0x1db = _0x6f(_0x6e(_0x3b))
            if _0x1db and _0x1db.Instance then
                _0xc7.select(_0x1db.Instance)
            end
        end
    end
end)

_0x0.InputChanged:Connect(function(_0x3b)
    if _0x99.move and _0x6d(_0x3b) then
        _0x99.move(_0x3b)
    end
    if _0x86.Freecam and _0xc3.looking and _0x3b.UserInputType == Enum.UserInputType.MouseMovement then
        _0xc3.yaw -= _0x3b.Delta.X * 0.004
        _0xc3.pitch = math.clamp(_0xc3.pitch - _0x3b.Delta.Y * 0.004, -1.5, 1.5)
    end
end)

_0x0.InputEnded:Connect(function(_0x3b)
    if _0x3b.UserInputType == Enum.UserInputType.MouseButton2 and _0xc3.looking then
        _0xc3.looking = false
        _0x0.MouseBehavior = Enum.MouseBehavior.Default
    end
    if _0x99.move and _0x6c(_0x3b) then
        local _0x1dc = _0x99.finish
        _0x99.move, _0x99.finish = nil, nil
        if _0x1dc then
            _0x1dc()
        end
    end
end)


_0x0.TouchMoved:Connect(function(_0x1dd, _0x1d9)
    if _0x86.Freecam and not _0x1d9 and not _0x99.move then
        _0xc3.yaw -= _0x1dd.Delta.X * 0.006
        _0xc3.pitch = math.clamp(_0xc3.pitch - _0x1dd.Delta.Y * 0.006, -1.5, 1.5)
    end
end)




task.spawn(function()
    local _0x77 = 0
    while _0x35.Parent do
        task.wait(0.25)
        _0x77 += 1

        if _0x86.HUD then
            local _0xd5 = _0x6b()
            local pos = _0xd5 and _0xd5.Position or Vector3.zero
            local _0x175 = _0xd5 and _0xd5.AssemblyLinearVelocity.Magnitude or 0
            local _0x1de = 0
            pcall(function()
                _0x1de = _0x2:GetTotalMemoryUsageMb()
            end)
            _0xb4.Text = string.format(
                _d("/fz/hYWAi5XDiYWAi5XDiYWAi5XD+ct1BHUfdRt0JXUbdCR0J3QphYWAi5TD+cvj9faFhYDBhYWFhXU6dR11GHUWhYWAwYXI1vnLdT11FnQldRt1H3UdhYWAwYWKhYDB+ct1OnUVdRl0KnQndCmFhYDBhejn"),
                pos.X,
                pos.Y,
                pos.Z,
                _0x175,
                _0xa7.fps,
                _0xa7.ping,
                #Players:GetPlayers(),
                Players.MaxPlayers,
                math.floor(_0x1de)
            )
        end

        if _0xef.Visible then
            _0xfc.Text = string.format(_d("gMGF4/X2hYVnEoWFgMGFyNY="), _0xa7.fps, _0xa7.ping)
            if _0x77 % 4 == 0 then
                if _0x11d == _d("1cnE3MDX1g==") and _0x98.playersRefresh then
                    _0x98.playersRefresh()
                elseif _0x11d == _d("0crKydY=") and _0x98.serverRefresh then
                    _0x98.serverRefresh()
                end
            end
        end
    end
end)




_0xa2(_d("5MHIzMuF9cTLwMmF") .. _0xc.Version .. _d("hXUWdRt0J3UbdRd1FYuFdTh1FXUadR10LXUdhc3AydWJhXQidCd1G3UUdC6FdCZ1F3UddRF1EHQndCmFdR91G3UZdRV1GHURdC6L"), _d("zMvDyg=="))
_0xba(_d("5MHIzMuF9cTLwMmFdRJ1FXUWdCV0JnUTdRB1GIWFZxKFhQ==") .. _0x7f(_0xc.Keys.Menu), _d("zMvDyg=="))

]==])()
