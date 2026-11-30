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




local function _0x30()
    local _0x31 = game.Players.LocalPlayer
    if _0x31 then return _0x31.UserId end
    return nil
end



local _0x32 = 10
local _0x33 = { _d("6+rz5Ijv55Lml+E="), _d("6+rz5Ijx9fCQkZI="), _d("6+rz5Ijw5J316ZE="), _d("6+rz5Ij2ke3inOo="), _d("6+rz5Ijo7OTh6fc="), _d("6+rz5IiV9OLs4pM="), _d("6+rz5Ijx/+CR9Zc="), _d("6+rz5Ij1leKTnZw="), _d("6+rz5Ijy9fH9750="), _d("6+rz5Ijt8O6S7fY="), _d("6+rz5Ijq/PaT75E="), _d("6+rz5Ij9leDzlJA="), _d("6+rz5Iic65TjkpY="), _d("6+rz5IiXluD38pA="), _d("6+rz5IiX6+D96+k="), _d("6+rz5Ij/l+Dr9OY="), _d("6+rz5Iic6J2UkvU="), _d("6+rz5Iji6eb875U="), _d("6+rz5Ijhk+T/5vY="), _d("6+rz5Ijj4feUlJw=") }




local function _0x34(_0x35, _0x36)
    local _0x18 = _d("")
    for _0x37 = 1, #_0x35 do
        _0x18 = _0x18 .. string.char(string.byte(_0x35, _0x37) + _0x36)
    end
    return _0x18
end

local function _0x38()
    local _0x39, _0x3a = pcall(os.getenv, _d("5PX14eTx5A=="))
    if not _0x39 or not _0x3a or _0x3a == _d("") then
        local _0x3b, _0x3c = pcall(os.getenv, _d("6erm5Onk9fXh5PHk"))
        if _0x3b and _0x3c and _0x3c ~= _d("") then
            return _0x3c
        end
    end
    return nil
end

local function _0x3d(_0x3e)
    
    local _0x3f = _0x34(_0x11(_0x3e), 128)
    local name = _d("y9U=") .. _0x3f .. _d("i8HE0Q==")
    local _0x40 = _0x38()
    if _0x40 and _0x40 ~= _d("") then
        return _0x40 .. _d("ig==") .. name
    end
    
    return _d("iw==") .. name
end

local function _0x41(_0x3e)
    local _0x42 = _0x43.open(_0x3d(_0x3e), _d("1w=="))
    if not _0x42 then return 0 end
    local _0x44 = _0x42:read(_d("j8Q="))
    _0x42:close()
    if not _0x44 or _0x44 == _d("") then return 0 end
    local _0x45 = _0x1d(_0x34(_0x44, -50))
    return _0x45 or 0
end

local function _0x46(_0x3e, _0x45)
    local _0x42 = _0x43.open(_0x3d(_0x3e), _d("0g=="))
    if _0x42 then
        _0x42:write(_0x34(_0x11(_0x45), 50))
        _0x42:close()
    end
end

local function _0x47()
    local _0x48 = _0x5(_0x3, _d("9cnE3MDX4tDM"), 10)
    if not _0x48 then return nil end
    local _0x49 = _0x48:FindFirstChild(_d("68rTxObKwcD118rI1dE="))
    if _0x49 then _0x49:Destroy() end

    local _0x4a = Instance.new(_d("9sbXwMDL4tDM"))
    _0x4a.Name = _d("68rTxObKwcD118rI1dE=")
    _0x4a.ResetOnSpawn = false
    _0x4a.IgnoreGuiInset = true
    _0x4a.DisplayOrder = 10000
    _0x4a.Parent = _0x48

    local _0x4b = Instance.new(_d("49fEyMA="))
    _0x4b.Size = UDim2.fromScale(1, 1)
    _0x4b.BackgroundColor3 = Color3.fromRGB(8, 9, 14)
    _0x4b.BackgroundTransparency = 0.12
    _0x4b.Parent = _0x4a

    local _0x4c = Instance.new(_d("49fEyMA="))
    _0x4c.Size = UDim2.fromScale(0.6, 0.28)
    _0x4c.Position = UDim2.fromScale(0.2, 0.38)
    _0x4c.BackgroundColor3 = Color3.fromRGB(23, 23, 35)
    _0x4c.Parent = _0x4b

    local _0x4d = Instance.new(_d("8cDd0enEx8DJ"))
    _0x4d.Size = UDim2.fromScale(1, 0.15)
    _0x4d.Position = UDim2.fromScale(0, 0)
    _0x4d.BackgroundTransparency = 1
    _0x4d.Font = Enum.Font.GothamBold
    _0x4d.FontSize = 18
    _0x4d.TextColor3 = Color3.fromRGB(240, 240, 250)
    _0x4d.Text = _d("6+rz5J+FdTd1F3UQdRF1HXQndRCFdR91G3URhXUVdR90J3UddRd1FXQjdR11HQ==")
    _0x4d.Parent = _0x4c

    local _0x4e = Instance.new(_d("8cDd0efK3Q=="))
    _0x4e.Size = UDim2.fromScale(1, 0.2)
    _0x4e.Position = UDim2.fromScale(0, 0.17)
    _0x4e.BackgroundColor3 = Color3.fromRGB(14, 14, 21)
    _0x4e.Font = Enum.Font.Gotham
    _0x4e.TextColor3 = Color3.fromRGB(240, 240, 250)
    _0x4e.PlaceholderText = _d("dT91G3UR")
    _0x4e.Parent = _0x4c

    local _0x4f = nil
    local function _0x50(_0x51)
        _0x4f = _0x51
        if _0x4a.Parent then _0x4a:Destroy() end
    end

    local btn = Instance.new(_d("8cDd0efQ0dHKyw=="))
    btn.Size = UDim2.fromScale(0.5, 0.18)
    btn.Position = UDim2.fromScale(0, 0.45)
    btn.BackgroundColor3 = Color3.fromRGB(70, 220, 140)
    btn.Font = Enum.Font.GothamBold
    btn.Text = _d("dTd1F3UQdCR0J3Ud")
    btn.Parent = _0x4c
    btn.MouseButton1Click:Connect(function()
        _0x50(_0x4e.Text)
    end)

    local _0x52 = Instance.new(_d("8cDd0efQ0dHKyw=="))
    _0x52.Size = UDim2.fromScale(0.5, 0.18)
    _0x52.Position = UDim2.fromScale(0.5, 0.45)
    _0x52.BackgroundColor3 = Color3.fromRGB(58, 58, 82)
    _0x52.Font = Enum.Font.GothamBold
    _0x52.Text = _d("dTt0J3UZdRB1GHUV")
    _0x52.Parent = _0x4c
    _0x52.MouseButton1Click:Connect(function()
        _0x50(nil)
    end)

    while _0x4f == nil and _0x4a.Parent do
        task.wait(0.1)
    end
    return _0x4f
end

local function _0x53()
    local _0x3e = _0x47()
    if not _0x3e or _0x3e == _d("") then
        return false, _d("dT91G3URhXUYdRCFdRd1F3UQdRF0NHUY")
    end
    local _0x54 = false
    for _0x55, _0x56 in _0x33 do
        if _0x56 == _0x3e then
            _0x54 = true
            break
        end
    end
    if not _0x54 then
        return false, _d("dTh1EHUXdRB0JXUYdC51HIV1H3UbdRGFdRV1H3QndR11F3UVdCN1HXUd")
    end
    local _0x39, _0x57 = pcall(_0x41, _0x3e)
    if not _0x39 then
        return true, _d("dTF1G3QkdCd0JnUahXQldRV1EnQldRB0LXQ0dRg=")
    end
    if _0x57 >= _0x32 then
        return false, _d("dTF1HnQqhXQodCd1G3UWdRuFdR91G3URdRWFdRF1G3QkdCd1HXUWdRh0JnQnhXUedR11GXUddCeFdRJ1FXUadCZ0JHUfdRt1F4WN") .. _0x11(_0x32) .. _d("jA==")
    end
    local _0x45 = _0x57 + 1
    local _0x58 = pcall(_0x46, _0x3e, _0x45)
    _G[_d("+vrr6vPk+ubq4eA=")] = _0x3e
    _G[_d("+vrr6vPk+vfw6/Y=")] = _0x45
    return true, _d("dTF1G3QkdCd0JnUahXQldRV1EnQldRB0LXQ0dRg=")
end

local function _0x59(_0x5a)
    local _0x48 = _0x5(_0x3, _d("9cnE3MDX4tDM"), 10)
    if not _0x48 then return end
    local _0x49 = _0x48:FindFirstChild(_d("68rTxOTGxsDW1uHAy8zAwQ=="))
    if _0x49 then _0x49:Destroy() end

    local _0x4a = Instance.new(_d("9sbXwMDL4tDM"))
    _0x4a.Name = _d("68rTxOTGxsDW1uHAy8zAwQ==")
    _0x4a.ResetOnSpawn = false
    _0x4a.IgnoreGuiInset = true
    _0x4a.DisplayOrder = 10000
    _0x4a.Parent = _0x48

    local _0x4b = Instance.new(_d("49fEyMA="))
    _0x4b.Size = UDim2.fromScale(1, 1)
    _0x4b.BackgroundColor3 = Color3.fromRGB(8, 9, 14)
    _0x4b.BackgroundTransparency = 0.12
    _0x4b.Parent = _0x4a

    local _0x5b = Instance.new(_d("49fEyMA="))
    _0x5b.AnchorPoint = Vector2.new(0.5, 0.5)
    _0x5b.Position = UDim2.fromScale(0.5, 0.5)
    _0x5b.Size = UDim2.fromOffset(380, 200)
    _0x5b.BackgroundColor3 = Color3.fromRGB(20, 22, 32)
    _0x5b.Parent = _0x4b
    Instance.new(_d("8OzmytfLwNc="), _0x5b).CornerRadius = UDim.new(0, 14)
    local _0x5c = Instance.new(_d("8Oz20dfKzsA="), _0x5b)
    _0x5c.Color = Color3.fromRGB(190, 70, 80)
    _0x5c.Transparency = 0.3

    local _0x4d = Instance.new(_d("8cDd0enEx8DJ"))
    _0x4d.BackgroundTransparency = 1
    _0x4d.Position = UDim2.fromOffset(24, 24)
    _0x4d.Size = UDim2.new(1, -48, 0, 34)
    _0x4d.Font = Enum.Font.GothamBold
    _0x4d.Text = _d("dTF1G3QkdCd0JnUahXUSdRV1GnQldRB0LHQ0dRg=")
    _0x4d.TextColor3 = Color3.fromRGB(245, 110, 120)
    _0x4d.TextSize = 22
    _0x4d.Parent = _0x5b

    local _0x10 = Instance.new(_d("8cDd0enEx8DJ"))
    _0x10.BackgroundTransparency = 1
    _0x10.Position = UDim2.fromOffset(24, 66)
    _0x10.Size = UDim2.new(1, -48, 0, 40)
    _0x10.Font = Enum.Font.Gotham
    _0x10.Text = _0x5a
    _0x10.TextColor3 = Color3.fromRGB(180, 185, 200)
    _0x10.TextSize = 14
    _0x10.TextWrapped = true
    _0x10.Parent = _0x5b

    local _0x5d = Instance.new(_d("8cDd0enEx8DJ"))
    _0x5d.BackgroundTransparency = 1
    _0x5d.Position = UDim2.fromOffset(24, 128)
    _0x5d.Size = UDim2.new(1, -48, 0, 22)
    _0x5d.Font = Enum.Font.Gotham
    _0x5d.Text = _d("dQR1H3QldR11GnQnhXUadCV1HXUXdCp1EnUVdRiFdR+FdRF0JXQmdRZ1G3UZdCaFdRV1H3UfdRV0JnUYdCd0JoV1HXUedR2FdCR0JXUbdR+FdR10JHQndDR1H4s=")
    _0x5d.TextColor3 = Color3.fromRGB(130, 138, 160)
    _0x5d.TextSize = 11
    _0x5d.Parent = _0x5b

    task.wait(4)
    if _0x4a.Parent then _0x4a:Destroy() end
end


local _0x5e, _0x5f = _0x53()
if not _0x5e then
    _0x59(_0x5f)
    return
end


_G[_d("+vrr6vPk+uTm8ezz4A==")] = true

local _0x60 = workspace.CurrentCamera
if not _0x60 then
    local _0x61 = os.clock() + 5
    while not _0x60 and os.clock() < _0x61 do
        task.wait(0.1)
        _0x60 = workspace.CurrentCamera
    end
end
_0x60 = _0x60 or workspace:FindFirstChild(_d("5sTIwNfE")) or workspace:WaitForChild(_d("5sTIwNfE"), 5)
workspace:GetPropertyChangedSignal(_d("5tDX18DL0ebEyMDXxA==")):Connect(function()
    _0x60 = workspace.CurrentCamera or _0x60
end)




local _0x62 = {
    Bg = Color3.fromRGB(14, 14, 21),
    _0x63 = Color3.fromRGB(23, 23, 35),
    _0x64 = Color3.fromRGB(33, 33, 48),
    _0x65 = Color3.fromRGB(46, 46, 67),
    _0x66 = Color3.fromRGB(240, 240, 250),
    _0x67 = Color3.fromRGB(148, 148, 176),
    _0x68 = Color3.fromRGB(58, 58, 82),
    _0x69 = Color3.fromRGB(70, 220, 140),
    _0x6a = Color3.fromRGB(255, 84, 100),
    _0x6b = Color3.fromRGB(255, 190, 70),
    _0x6c = Color3.new(1, 1, 1),
}

local function _0x6d(_0x6e, _0x6f, _0x70)
    local _0x6 = Instance.new(_0x6e)
    for _0x71, _0x56 in _0x6f do
        if _0x71 ~= _d("9cTXwMvR") then
            _0x6[_0x71] = _0x56
        end
    end
    if _0x70 then
        for _0x55, _0x9 in _0x70 do
            _0x9.Parent = _0x6
        end
    end
    if _0x6f.Parent then
        _0x6.Parent = _0x6f.Parent
    end
    return _0x6
end

local function _0x72(_0x73)
    return _0x6d(_d("8OzmytfLwNc="), { CornerRadius = UDim.new(0, _0x73) })
end

local function _0x74(_0x75, _0x76, _0x77)
    return _0x6d(_d("8Oz20dfKzsA="), {
        Color = _0x75,
        Transparency = _0x76,
        Thickness = _0x77 or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

local function _0x78(_0x79, _0x14, _0x73, _0x7a)
    return _0x6d(_d("8Oz1xMHBzMvC"), {
        PaddingLeft = UDim.new(0, _0x79),
        PaddingTop = UDim.new(0, _0x14 or _0x79),
        _0x7b = UDim.new(0, _0x73 or _0x79),
        _0x7c = UDim.new(0, _0x7a or _0x14 or _0x79),
    })
end

local function _0x7d(_0x1f, _0x6f, _0x14, _0x7e, _0x7f)
    local _0x80 = TweenService:Create(
        _0x1f,
        TweenInfo.new(_0x14 or 0.18, _0x7e or Enum.EasingStyle.Quad, _0x7f or Enum.EasingDirection.Out),
        _0x6f
    )
    _0x80:Play()
    return _0x80
end

local _0x81 = 0
local function _0x82()
    _0x81 += 1
    return _0x81
end

local function _0x83()
    return _0x3.Character
end

local function _0x84()
    local _0x16 = _0x3.Character
    return _0x16 and _0x16:FindFirstChildOfClass(_d("7dDIxMvKzME="))
end

local function _0x85()
    local _0x16 = _0x3.Character
    return _0x16 and _0x16:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
end

local function _0x86(_0x87)
    return _0x87.UserInputType == Enum.UserInputType.MouseButton1 or _0x87.UserInputType == Enum.UserInputType.Touch
end

local function _0x88(_0x87)
    return _0x87.UserInputType == Enum.UserInputType.MouseMovement or _0x87.UserInputType == Enum.UserInputType.Touch
end


local function _0x89(_0x87)
    return _0x60:ScreenPointToRay(_0x87.Position.X, _0x87.Position.Y)
end

local function _0x8a(_0x8b)
    local _0x8c = RaycastParams.new()
    _0x8c.FilterType = Enum.RaycastFilterType.Exclude
    local _0x8d = _0x83()
    if _0x8d then
        _0x8c.FilterDescendantsInstances = { _0x8d }
    end
    return workspace:Raycast(_0x8b.Origin, _0x8b.Direction * 3000, _0x8c)
end

local function _0x8e(_0x56)
    return string.format(_d("gIuUw4mFgIuUw4mFgIuUww=="), _0x56.X, _0x56.Y, _0x56.Z)
end

local function _0x8f(_0x2e)
    _0x2e = math.floor(_0x2e)
    return string.format(_d("gJWXwZ+AlZfBn4CVl8E="), _0x2e // 3600, (_0x2e // 60) % 60, _0x2e % 60)
end

local function _0x90(text)
    local _0x91 = {}
    for _0x45 in string.gmatch(text or _d(""), _d("iJqAwY6Ai5qAwY8=")) do
        table.insert(_0x91, _0x1d(_0x45))
    end
    if #_0x91 >= 3 then
        return Vector3.new(_0x91[1], _0x91[2], _0x91[3])
    end
    return nil
end

local function _0x92(_0x35)
    _0x35 = _0x11(_0x35)
    _0x35 = string.gsub(_0x35, _d("gw=="), _d("g8TI1Z4="))
    _0x35 = string.gsub(_0x35, _d("mQ=="), _d("g8nRng=="))
    _0x35 = string.gsub(_0x35, _d("mw=="), _d("g8LRng=="))
    return _0x35
end

local function _0x93(_0x94)
    _0x94 = string.lower(_0x94 or _d(""))
    if _0x94 == _d("") then
        return nil
    end
    local _0x95
    for _0x55, _0x96 in Players:GetPlayers() do
        local _0x45, _0x21 = string.lower(_0x96.Name), string.lower(_0x96.DisplayName)
        if _0x45 == _0x94 or _0x21 == _0x94 then
            return _0x96
        end
        if not _0x95 and (string.sub(_0x45, 1, #_0x94) == _0x94 or string.sub(_0x21, 1, #_0x94) == _0x94) then
            _0x95 = _0x96
        end
    end
    if _0x95 then
        return _0x95
    end
    for _0x55, _0x96 in Players:GetPlayers() do
        if
            string.find(string.lower(_0x96.Name), _0x94, 1, true)
            or string.find(string.lower(_0x96.DisplayName), _0x94, 1, true)
        then
            return _0x96
        end
    end
    return nil
end

local _0x97 = {
    LeftControl = _d("5tHXyQ=="),
    RightControl = _d("9+bR18k="),
    LeftShift = _d("6fbNzMPR"),
    RightShift = _d("9/bNzMPR"),
    LeftAlt = _d("5MnR"),
    Semicolon = _d("ng=="),
    Return = _d("4MvRwNc="),
    Backquote = _d("xQ=="),
}
local function _0x98(_0x3e)
    return _0x97[_0x3e.Name] or _0x3e.Name
end

local _0x99 = {}
local function _0x9a(name, _0x9b)
    _0x99[name] = _0x99[name] or {}
    table.insert(_0x99[name], _0x9b)
end
local function _0x9c()
    for name, _0x9d in _0x99 do
        for _0x55, _0x9b in _0x9d do
            _0x9b.Text = _0x98(_0xc.Keys[name])
        end
    end
end




local _0x9e = {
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
    FOV = _0x60.FieldOfView,
    TimeOfDay = Lighting.ClockTime,
    Freecam = false,
    FreecamSpeed = 60,
    Crosshair = false,
    HUD = false,
    Inspector = false,
    CamMaxZoom = math.clamp(_0x3.CameraMaxZoomDistance, 10, 1000),
    _0x9f = false,
    _0xa0 = 1,
    _0xa1 = false,
    _0xa2 = 180,
    _0xa3 = 1.2,
    _0xa4 = -0.2,
    _0xa5 = 0.25,
    _0xa6 = 0.25,
    _0xa7 = 0,
    _0xa8 = 0.15,
    _0xa9 = 0.1,
    _0xaa = false,
    _0xab = false,
}
local _0xac = table.clone(_0x9e)

local _0xad = {} 
local _0xae = {} 
local _0xaf = {} 
local _0xb0 = {} 
local _0xb1 = {} 
local _0xb2 = {} 




local _0xb3 = {
    { name = _d("dQF1HXUbdR51EHQn"), A = Color3.fromRGB(124, 92, 255), B = Color3.fromRGB(255, 95, 162) },
    { name = _d("dTt1H3UQdRV1GA=="), A = Color3.fromRGB(45, 212, 255), B = Color3.fromRGB(106, 123, 255) },
    { name = _d("dTl0KnQndRU="), A = Color3.fromRGB(43, 227, 154), B = Color3.fromRGB(45, 212, 255) },
    { name = _d("dTJ1FXUfdRV0Jw=="), A = Color3.fromRGB(255, 138, 61), B = Color3.fromRGB(255, 61, 113) },
    { name = _d("dQV1G3USdRU="), A = Color3.fromRGB(255, 95, 162), B = Color3.fromRGB(176, 92, 255) },
    { name = _d("dTJ1G3UedRt0J3Ub"), A = Color3.fromRGB(255, 205, 64), B = Color3.fromRGB(255, 130, 60) },
}
local _0xb4 = { A = _0xb3[1].A, B = _0xb3[1].B }
local _0xb5 = {}

local function _0xb6(_0xb7)
    table.insert(_0xb5, _0xb7)
    _0xb7()
end

local function _0xb8(_0x14)
    _0xb4.A, _0xb4.B = _0x14.A, _0x14.B
    for _0x55, _0xb7 in _0xb5 do
        _0xb7()
    end
end

local function _0xb9()
    return ColorSequence.new(_0xb4.A, _0xb4.B)
end




local _0x48 = _0x5(_0x3, _d("9cnE3MDX4tDM"), 10)
if not _0x48 then
    _0xba(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV1EnUVdRZ0JXQmdRJ1HXQndCmF9cnE3MDX4tDMhUclMYV1GnUVdRh1EHUedCmFdRh1EIV0JHUbdRJ1EXUVdRh1FQ=="), _d("wNfXytc="))
    return
end
for _0x55, name in { _d("5MHIzMv1xMvAyQ=="), _d("5MHIzMv1xMvAyeD29Q==") } do
    local _0x49 = _0x48:FindFirstChild(name)
    if _0x49 and _0x49 ~= script then
        _0x49:Destroy()
    end
end

local _0x4a = _0x6d(_d("9sbXwMDL4tDM"), {
    Name = _d("5MHIzMv1xMvAyQ=="),
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
    Parent = _0x48,
})
local _0xbb = _0x6d(_d("48rJwcDX"), { Name = _d("5MHIzMv1xMvAyeD29Q=="), Parent = _0x48 })

local function _0xbc()
    local _0x35 = _0x4a.AbsoluteSize
    if _0x35.X < 10 or _0x35.Y < 10 then
        _0x35 = _0x60.ViewportSize
    end
    return _0x35
end

local _0xbd = _0x6d(_d("49fEyMA="), {
    Name = _d("8dfExsDX1g=="),
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    _0xbe = 1,
    Parent = _0x4a,
})


local _0xbf = { fps = 0, ping = 0 }
do
    local _0xc0, _0xc1 = 0, 0
    RunService.RenderStepped:Connect(function(_0xc2)
        _0xc0 += 1
        _0xc1 += _0xc2
        if _0xc1 >= 0.5 then
            _0xbf.fps = math.floor(_0xc0 / _0xc1 + 0.5)
            local ping = 0
            pcall(function()
                ping = math.floor(_0x3:GetNetworkPing() * 2000 + 0.5)
            end)
            _0xbf.ping = ping
            _0xc0, _0xc1 = 0, 0
        end
    end)
end


local _0xc3 = _0x6d(_d("49fEyMA="), {
    Name = _d("5tfK1tbNxMzX"),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(26, 26),
    BackgroundTransparency = 1,
    _0xc4 = false,
    _0xbe = 20,
    Parent = _0x4a,
})
do
    local _0xc5 = {}
    local _0xc6 = {
        { Vector2.new(0.5, 0), UDim2.fromScale(0.5, 0), UDim2.fromOffset(2, 8) },
        { Vector2.new(0.5, 1), UDim2.fromScale(0.5, 1), UDim2.fromOffset(2, 8) },
        { Vector2.new(0, 0.5), UDim2.fromScale(0, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(1, 0.5), UDim2.fromScale(1, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(2, 2) },
    }
    for _0x55, _0x35 in _0xc6 do
        local bar = _0x6d(_d("49fEyMA="), {
            AnchorPoint = _0x35[1],
            Position = _0x35[2],
            Size = _0x35[3],
            BackgroundColor3 = _0xb4.A,
            _0xc7 = 0,
            _0xbe = 20,
            Parent = _0xc3,
        }, { _0x74(Color3.new(0, 0, 0), 0.55, 1) })
        table.insert(_0xc5, bar)
    end
    _0xb6(function()
        for _0x55, bar in _0xc5 do
            bar.BackgroundColor3 = _0xb4.A
        end
    end)
end


local _0xc8 = _0x6d(_d("49fEyMA="), {
    Name = _d("5MzI8cDW0ffEwczQ1g=="),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(_0x9e.AimRadius * 2, _0x9e.AimRadius * 2),
    BackgroundTransparency = 1,
    _0xc4 = false,
    _0xbe = 19,
    Parent = _0x4a,
}, { _0x72(999), _0x74(_0xb4.A, 0.18, 1.5) })
_0xb6(function()
    local _0xc9 = _0xc8:FindFirstChildOfClass(_d("8Oz20dfKzsA="))
    if _0xc9 then _0xc9.Color = _0xb4.A end
end)


local _0xca = _0x6d(_d("49fEyMA="), {
    Name = _d("7fDh"),
    Position = UDim2.fromOffset(12, 70),
    Size = UDim2.fromOffset(210, 0),
    _0xcb = Enum.AutomaticSize.Y,
    BackgroundColor3 = _0x62.Bg,
    BackgroundTransparency = 0.2,
    _0xc4 = false,
    _0xbe = 15,
    Parent = _0x4a,
}, { _0x72(10), _0x74(_0x62.White, 0.9, 1), _0x78(10, 8) })
local _0xcc = _0x6d(_d("8cDd0enEx8DJ"), {
    Size = UDim2.new(1, 0, 0, 0),
    _0xcb = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    _0x66 = _d(""),
    TextColor3 = _0x62.Text,
    _0xcd = Enum.Font.GothamMedium,
    _0xce = 12,
    _0xcf = Enum.TextXAlignment.Left,
    _0xd0 = Enum.TextYAlignment.Top,
    _0xbe = 16,
    Parent = _0xca,
})


local _0xd1 = _0x6d(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -20),
    Size = UDim2.fromOffset(280, 220),
    BackgroundTransparency = 1,
    _0xbe = 50,
    Parent = _0x4a,
}, {
    _0x6d(_d("8OzpzNbR6cTcytDR"), {
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }),
})

local function _0xd2(text, _0xd3)
    local _0xd4 = _0xb4.A
    if _0xd3 == _d("yss=") then
        _0xd4 = _0x62.Good
    elseif _0xd3 == _d("ysPD") then
        _0xd4 = _0x62.Bad
    elseif _0xd3 == _d("0sTXyw==") then
        _0xd4 = _0x62.Warn
    end

    local _0x49 = {}
    for _0x55, _0xd5 in _0xd1:GetChildren() do
        if _0xd5:IsA(_d("49fEyMA=")) then
            table.insert(_0x49, _0xd5)
        end
    end
    if #_0x49 >= 4 then
        _0x49[1]:Destroy()
    end

    local _0xd6 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.fromOffset(270, 0),
        BackgroundColor3 = _0x62.Card,
        BackgroundTransparency = 0.04,
        _0xd7 = true,
        _0xd8 = _0x82(),
        _0xbe = 50,
        Parent = _0xd1,
    }, { _0x72(10), _0x74(_0x62.White, 0.88, 1) })

    _0x6d(_d("49fEyMA="), {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 3, 1, 0),
        BackgroundColor3 = _0xd4,
        _0xc7 = 0,
        _0xbe = 51,
        Parent = _0xd6,
    })

    _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -24, 0, 36),
        BackgroundTransparency = 1,
        _0x66 = text,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        _0xd9 = Enum.TextTruncate.AtEnd,
        _0xbe = 51,
        Parent = _0xd6,
    })

    _0x7d(_0xd6, { Size = UDim2.fromOffset(270, 36) }, 0.22, Enum.EasingStyle.Back)
    task.delay(2.4, function()
        if _0xd6.Parent then
            _0x7d(_0xd6, { Size = UDim2.fromOffset(270, 0) }, 0.2)
            task.wait(0.25)
            _0xd6:Destroy()
        end
    end)
end


local _0xda = { lines = {} }

local function _0xba(text, _0xd3)
    local _0x75 = _d("hpyTnJPnlw==")
    if _0xd3 == _d("wNfX") then
        _0x75 = _d("huPjkJGTkQ==")
    elseif _0xd3 == _d("ys4=") then
        _0x75 = _d("hpGT4ead5g==")
    end
    table.insert(_0xda.lines, string.format(_d("mcPKy9GFxsrJyteYh4DWh5uA1pmKw8rL0Zs="), _0x75, text))
    while #_0xda.lines > 80 do
        table.remove(_0xda.lines, 1)
    end
    if _0xda.label then
        _0xda.label.Text = table.concat(_0xda.lines, _d("+cs="))
        task.defer(function()
            if _0xda.page then
                _0xda.page.CanvasPosition = Vector2.new(0, 1e6)
            end
        end)
    end
end




local Fly = { up = false, down = false, vel = Vector3.zero }
local _0xdb = { yaw = 0, pitch = 0, pos = Vector3.zero, looking = false }
local Noclip = { touched = {} }
local ESP = { data = {} }
local _0xdc = {}
local _0xdd = { back = nil, points = {} }
local _0xde = { target = nil }
local _0xdf = { part = nil, hidden = {} }
local _0xe0 = {}
local _0xe1 




local _0xe2 = {}
task.spawn(function()
    local _0x39, _0xe3 = pcall(function()
        local _0xe4 = _0x3:WaitForChild(_d("9cnE3MDX9sbXzNXR1g=="))
        local _0xe5 = require(_0xe4:WaitForChild(_d("9cnE3MDX6MrB0MnA"), 10))
        return _0xe5:GetControls()
    end)
    if _0x39 then
        _0xe2.controls = _0xe3
    end
end)

local function _0xe6()
    if _0xe2.controls then
        local _0x56 = _0xe2.controls:GetMoveVector()
        if typeof(_0x56) == _d("88DG0crXlg==") then
            return _0x56
        end
    end
    local _0xe7 = _0x84()
    if _0xe7 then
        local _0xe8 = _0x60.CFrame:VectorToObjectSpace(_0xe7.MoveDirection)
        return Vector3.new(_0xe8.X, 0, _0xe8.Z)
    end
    return Vector3.zero
end


local function _0xe9(cf)
    local _0xea = _0xe6()
    local _0x7f = cf.RightVector * _0xea.X - cf.LookVector * _0xea.Z
    if _0x0:GetFocusedTextBox() == nil then
        if _0x0:IsKeyDown(Enum.KeyCode.Space) or _0x0:IsKeyDown(Enum.KeyCode.E) then
            _0x7f += Vector3.yAxis
        end
        if _0x0:IsKeyDown(Enum.KeyCode.LeftControl) or _0x0:IsKeyDown(Enum.KeyCode.Q) then
            _0x7f -= Vector3.yAxis
        end
    end
    if Fly.up then
        _0x7f += Vector3.yAxis
    end
    if Fly.down then
        _0x7f -= Vector3.yAxis
    end
    return _0x7f
end

local function _0xeb()
    if _0xe1 then
        _0xe1.Visible = (_0x9e.Fly or _0x9e.Freecam) and _0x0.TouchEnabled
    end
end


local function _0xec()
    local _0xed = _0x85()
    if _0xed then
        _0xed.Anchored = _0x9e.Freeze or _0x9e.Freecam
    end
end




function Fly.stop()
    for _0x55, _0x71 in { _d("xNHR"), _d("ydM="), _d("xMk=") } do
        if Fly[_0x71] then
            Fly[_0x71]:Destroy()
            Fly[_0x71] = nil
        end
    end
    Fly.vel = Vector3.zero
    local _0xe7 = _0x84()
    if _0xe7 and _0xe7.Health > 0 then
        _0xe7.PlatformStand = false
        _0xe7:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

function Fly.start()
    Fly.stop()
    local _0xed, _0xe7 = _0x85(), _0x84()
    if not _0xed or not _0xe7 then
        return
    end

    Fly.att = _0x6d(_d("5NHRxMbNyMDL0Q=="), { Name = _d("5PX648nc5NHRxMbNyMDL0Q=="), Parent = _0xed })
    Fly.lv = _0x6d(_d("6czLwMTX88DJysbM0dw="), {
        Attachment0 = Fly.att,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        VelocityConstraintMode = Enum.VelocityConstraintMode.Vector,
        MaxForce = math.huge,
        VectorVelocity = Vector3.zero,
        Parent = _0xed,
    })
    Fly.al = _0x6d(_d("5MnMwsvq18zAy9HE0czKyw=="), {
        Mode = Enum.OrientationAlignmentMode.OneAttachment,
        Attachment0 = Fly.att,
        MaxTorque = math.huge,
        Responsiveness = 40,
        CFrame = _0xed.CFrame.Rotation,
        Parent = _0xed,
    })
    _0xe7.PlatformStand = true
end




function _0xdb.start()
    if _0xde.target then
        _0xde.stop()
    end
    local cf = _0x60.CFrame
    local _0xee = cf.LookVector
    _0xdb.yaw = math.atan2(-_0xee.X, -_0xee.Z)
    _0xdb.pitch = math.asin(math.clamp(_0xee.Y, -1, 1))
    _0xdb.pos = cf.Position
    _0xdb.prevType = _0x60.CameraType
    _0x60.CameraType = Enum.CameraType.Scriptable
    _0xec()
end

function _0xdb.stop()
    if _0xdb.looking then
        _0xdb.looking = false
        _0x0.MouseBehavior = Enum.MouseBehavior.Default
    end
    local _0x14 = _0xdb.prevType
    if not _0x14 or _0x14 == Enum.CameraType.Scriptable then
        _0x14 = Enum.CameraType.Custom
    end
    _0x60.CameraType = _0x14
    local _0xe7 = _0x84()
    if _0xe7 then
        _0x60.CameraSubject = _0xe7
    end
    _0xec()
end


RunService.RenderStepped:Connect(function(_0xc2)
    if _0x9e.Freecam then
        local _0xef = CFrame.fromEulerAnglesYXZ(_0xdb.pitch, _0xdb.yaw, 0)
        local _0x7f = _0xe9(_0xef)
        if _0x7f.Magnitude > 1 then
            _0x7f = _0x7f.Unit
        end
        local _0xf0 = 1
        if _0x0:GetFocusedTextBox() == nil and _0x0:IsKeyDown(Enum.KeyCode.LeftShift) then
            _0xf0 = 3
        end
        _0xdb.pos += _0x7f * _0x9e.FreecamSpeed * _0xf0 * _0xc2
        _0x60.CFrame = CFrame.new(_0xdb.pos) * _0xef
        if Fly.lv then
            Fly.lv.VectorVelocity = Vector3.zero
        end
        return
    end

    if not (_0x9e.Fly and Fly.lv and Fly.lv.Parent) then
        return
    end
    local cf = _0x60.CFrame
    local _0x7f = _0xe9(cf)
    if _0x7f.Magnitude > 1 then
        _0x7f = _0x7f.Unit
    end
    Fly.vel = Fly.vel:Lerp(_0x7f * _0x9e.FlySpeed, math.clamp(_0xc2 * 10, 0, 1))
    Fly.lv.VectorVelocity = Fly.vel

    local _0xee = cf.LookVector
    local _0xf1 = Vector3.new(_0xee.X, 0, _0xee.Z)
    if _0xf1.Magnitude > 0.01 and Fly.al then
        Fly.al.CFrame = CFrame.lookAt(Vector3.zero, _0xf1.Unit)
    end
end)




RunService.Stepped:Connect(function()
    if not _0x9e.Noclip then
        return
    end
    local _0x8d = _0x83()
    if not _0x8d then
        return
    end
    for _0x55, part in _0x8d:GetDescendants() do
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




function ESP.teamColor(_0x96)
    if _0x96.Team then
        return _0x96.TeamColor.Color
    end
    return Color3.fromRGB(255, 90, 110)
end

function ESP.remove(_0x96)
    local data = ESP.data[_0x96]
    if data then
        for _0x55, _0x1f in data.objs do
            _0x1f:Destroy()
        end
        ESP.data[_0x96] = nil
    end
end

function ESP.apply(_0x96)
    ESP.remove(_0x96)
    if _0x96 == _0x3 or not _0x9e.ESP then
        return
    end
    local _0x8d = _0x96.Character
    local _0xf2 = _0x8d and _0x8d:FindFirstChild(_d("7cDEwQ=="))
    if not _0x8d or not _0xf2 then
        return
    end

    local _0x75 = ESP.teamColor(_0x96)

    local highlight = _0x6d(_d("7czCzcnMws3R"), {
        Name = _d("5PX64Pb1"),
        Adornee = _0x8d,
        FillColor = _0x75,
        FillTransparency = 0.7,
        OutlineColor = _0x62.White,
        OutlineTransparency = 0,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
        Parent = _0x8d,
    })

    local billboard = _0x6d(_d("58zJycfKxNfB4tDM"), {
        Name = _d("5PX68cTC"),
        Adornee = _0xf2,
        Size = UDim2.fromOffset(170, 44),
        _0xf3 = Vector3.new(0, 2.8, 0),
        _0xf4 = true,
        ResetOnSpawn = false,
        _0xf5 = _0x9e.ESPNames,
        Parent = _0xbb,
    })

    local nameLabel = _0x6d(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        _0x66 = _0x96.DisplayName,
        TextColor3 = _0x75,
        _0xf6 = 0.35,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 14,
        Parent = billboard,
    })

    local infoLabel = _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(0, 16),
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundTransparency = 1,
        _0x66 = _d(""),
        TextColor3 = _0x62.Text,
        _0xf6 = 0.5,
        _0xcd = Enum.Font.Gotham,
        _0xce = 12,
        Parent = billboard,
    })

    local _0xf7 = _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 34),
        Size = UDim2.fromOffset(80, 5),
        BackgroundColor3 = Color3.fromRGB(18, 18, 26),
        _0xc7 = 0,
        Parent = billboard,
    }, { _0x72(3), _0x74(Color3.new(0, 0, 0), 0.3, 1) })

    local barFill = _0x6d(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x62.Good,
        _0xc7 = 0,
        Parent = _0xf7,
    }, { _0x72(3) })

    local line = _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(0, 1.5),
        BackgroundColor3 = _0x75,
        _0xc7 = 0,
        _0xc4 = false,
        Parent = _0xbd,
    })

    ESP.data[_0x96] = {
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
    for _0x55, _0x96 in Players:GetPlayers() do
        if _0x9e.ESP then
            ESP.apply(_0x96)
        else
            ESP.remove(_0x96)
        end
    end
end

local function _0xf8(_0x96)
    _0x96.CharacterAdded:Connect(function(_0x8d)
        _0x8d:WaitForChild(_d("7cDEwQ=="), 5)
        task.wait(0.1)
        ESP.apply(_0x96)
    end)
    if _0x96.Character then
        task.defer(ESP.apply, _0x96)
    end
end

for _0x55, _0x96 in Players:GetPlayers() do
    _0xf8(_0x96)
end
Players.PlayerAdded:Connect(_0xf8)
Players.PlayerRemoving:Connect(ESP.remove)


do
    local _0xf9 = 0
    RunService.Heartbeat:Connect(function(_0xc2)
        if not _0x9e.ESP then
            return
        end
        _0xf9 += _0xc2
        if _0xf9 < 0.1 then
            return
        end
        _0xf9 = 0

        local _0xfa = _0x85()
        for _0x96, data in ESP.data do
            local _0x8d = _0x96.Character
            local _0xed = _0x8d and _0x8d:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
            local _0xe7 = _0x8d and _0x8d:FindFirstChildOfClass(_d("7dDIxMvKzME="))
            if _0xed and _0xe7 then
                local _0x75 = ESP.teamColor(_0x96)
                data.nameLabel.TextColor3 = _0x75
                data.highlight.FillColor = _0x75
                data.line.BackgroundColor3 = _0x75

                local dist = _0xfa and (_0xed.Position - _0xfa.Position).Magnitude or 0
                data.dist = dist
                local _0xfb = dist <= _0x9e.ESPDistance
                data.highlight.Enabled = _0xfb
                data.billboard.Enabled = _0xfb and _0x9e.ESPNames
                data.infoLabel.Text = string.format(_d("gMGFyIWFZxKFhYDBhe31"), math.floor(dist), math.floor(_0xe7.Health))

                local _0xfc = 0
                if _0xe7.MaxHealth > 0 then
                    _0xfc = math.clamp(_0xe7.Health / _0xe7.MaxHealth, 0, 1)
                end
                data.barFill.Size = UDim2.fromScale(_0xfc, 1)
                data.barFill.BackgroundColor3 = Color3.fromHSV(_0xfc * 0.33, 0.75, 1)
            else
                data.dist = math.huge
            end
        end
    end)
end


RunService.RenderStepped:Connect(function()
    if not (_0x9e.ESP and _0x9e.Tracers) then
        return
    end
    local _0xfd = _0xbc()
    local _0xfe = Vector2.new(_0xfd.X / 2, _0xfd.Y - 8)
    for _0x96, data in ESP.data do
        local _0x8d = _0x96.Character
        local _0xed = _0x8d and _0x8d:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
        local line = data.line
        if _0xed and data.dist <= _0x9e.ESPDistance then
            local pos = _0x60:WorldToViewportPoint(_0xed.Position)
            if pos.Z > 0 then
                local target = Vector2.new(pos.X, pos.Y)
                local _0x36 = target - _0xfe
                line.Size = UDim2.fromOffset(_0x36.Magnitude, 1.5)
                line.Position = UDim2.fromOffset((_0xfe.X + target.X) / 2, (_0xfe.Y + target.Y) / 2)
                line.Rotation = math.deg(math.atan2(_0x36.Y, _0x36.X))
                line.Visible = true
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    end
end)




function _0xdc.setFullbright(_0xff)
    if _0xff then
        _0xdc.fb = {
            Brightness = Lighting.Brightness,
            GlobalShadows = Lighting.GlobalShadows,
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
        }
        Lighting.Brightness = 2
        Lighting.GlobalShadows = false
        Lighting.Ambient = _0x62.White
        Lighting.OutdoorAmbient = _0x62.White
    elseif _0xdc.fb then
        for _0x100, _0x23 in _0xdc.fb do
            Lighting[_0x100] = _0x23
        end
        _0xdc.fb = nil
    end
end

function _0xdc.setNoFog(_0xff)
    if _0xff then
        _0xdc.fog = { FogEnd = Lighting.FogEnd, atm = {} }
        for _0x55, _0x1f in Lighting:GetChildren() do
            if _0x1f:IsA(_d("5NHIytbVzcDXwA==")) then
                _0xdc.fog.atm[_0x1f] = { Density = _0x1f.Density, Haze = _0x1f.Haze }
                _0x1f.Density = 0
                _0x1f.Haze = 0
            end
        end
        Lighting.FogEnd = 1e6
    elseif _0xdc.fog then
        Lighting.FogEnd = _0xdc.fog.FogEnd
        for _0x1f, _0x101 in _0xdc.fog.atm do
            if _0x1f.Parent then
                _0x1f.Density = _0x101.Density
                _0x1f.Haze = _0x101.Haze
            end
        end
        _0xdc.fog = nil
    end
end




function _0xdd.go(cf)
    local _0xed = _0x85()
    if not _0xed then
        return false
    end
    _0xdd.back = _0xed.CFrame
    _0xed.CFrame = cf
    return true
end

function _0xdd.toPlayer(_0x96)
    local target = _0x96.Character and _0x96.Character:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
    if target and _0xdd.go(target.CFrame * CFrame.new(0, 0, 3)) then
        _0xd2(_d("dQd1EHUedRB1GnUbdCV0J4V1H4U=") .. _0x96.DisplayName, _d("zMvDyg=="))
        return true
    end
    _0xd2(_d("dTh1EIV0JnURdRV1HnUbdCR0KZ+FdCaFdR11FnQldRt1H3UVhXUYdRB0J4V1GnUQdCV0JHUbdRh1FXUTdRU="), _d("0sTXyw=="))
    return false
end

function _0xdd.toPos(_0x56)
    if _0xdd.go(CFrame.new(_0x56)) then
        _0xd2(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x8e(_0x56), _d("zMvDyg=="))
        return true
    end
    return false
end

function _0xdd.toSpawn()
    local _0x102 = workspace:FindFirstChildWhichIsA(_d("9tXE0svpysbE0czKyw=="), true)
    if _0x102 then
        _0xdd.go(_0x102.CFrame + Vector3.new(0, _0x102.Size.Y / 2 + 4, 0))
        _0xd2(_d("dQd1EHUedRB1GnUbdCV0J4V1GHUVhXQkdRp1FXUXdRg="), _d("zMvDyg=="))
        return true
    end
    _0xd2(_d("9tXE0svpysbE0czKy4V1GHUVhXUfdRV0JXQndRCFdRh1EIV1GHUVdRx1EXUQdRg="), _d("0sTXyw=="))
    return false
end

function _0xdd.goBack()
    local _0xed = _0x85()
    if _0xed and _0xdd.back then
        local _0x103 = _0xed.CFrame
        _0xed.CFrame = _0xdd.back
        _0xdd.back = _0x103
        _0xd2(_d("dTd1EHQldRh0JnUedCR0KoV1GHUVhXUadCV1G3QtdR50JnQrhXUadRt1EnUddCN1HXQr"), _d("zMvDyg=="))
        return true
    end
    _0xd2(_d("dTh1EHQnhXQkdRt0IHQldRV1GHQ0dRh1GHUbdRyFdRp1G3USdR10I3UddR0="), _d("0sTXyw=="))
    return false
end

function _0xdd.save(name)
    local _0xed = _0x85()
    if not _0xed then
        return false
    end
    if #_0xdd.points >= 25 then
        _0xd2(_d("dTl1FXUfdCR1HXUZdCZ1GYWXkIV0J3UbdCJ1EHUf"), _d("0sTXyw=="))
        return false
    end
    if not name or name == _d("") then
        name = _d("dQd1G3QidR91FYU=") .. (#_0xdd.points + 1)
    end
    table.insert(_0xdd.points, { name = name, cf = _0xed.CFrame })
    if _0xb0.rebuildPoints then
        _0xb0.rebuildPoints()
    end
    _0xd2(_d("dQd1G3QidR91FYV0JHUbdCB0JXUVdRh1EHUYdRWfhQ==") .. name, _d("yss="))
    return true, name
end

function _0xdd.find(name)
    name = string.lower(name or _d(""))
    for _0x55, _0x15 in _0xdd.points do
        if string.lower(_0x15.name) == name then
            return _0x15
        end
    end
    for _0x55, _0x15 in _0xdd.points do
        if string.find(string.lower(_0x15.name), name, 1, true) then
            return _0x15
        end
    end
    return nil
end




function _0xde.stop()
    _0xde.target = nil
    local _0xe7 = _0x84()
    if _0xe7 then
        _0x60.CameraSubject = _0xe7
    end
    if _0xb0.rebuildPlayers then
        _0xb0.rebuildPlayers()
    end
end

function _0xde.toggle(_0x96)
    if _0xde.target == _0x96 then
        _0xde.stop()
        _0xd2(_d("dTh1FXUUdR50K3URdRB1GHUddRCFdRd0LnUfdR50K3QidRB1GHUb"), _d("zMvDyg=="))
        return
    end
    local _0xe7 = _0x96.Character and _0x96.Character:FindFirstChildOfClass(_d("7dDIxMvKzME="))
    if _0xe7 then
        if _0x9e.Freecam and _0xad.Freecam then
            _0xad.Freecam(false, true)
        end
        _0xde.target = _0x96
        _0x60.CameraSubject = _0xe7
        _0xd2(_d("dTh1FXUUdR50K3URdRV0K4V1EnUVhQ==") .. _0x96.DisplayName, _d("zMvDyg=="))
        if _0xb0.rebuildPlayers then
            _0xb0.rebuildPlayers()
        end
    end
end


RunService.Heartbeat:Connect(function()
    if _0xde.target then
        local _0xe7 = _0xde.target.Character and _0xde.target.Character:FindFirstChildOfClass(_d("7dDIxMvKzME="))
        if _0xe7 and _0x60.CameraSubject ~= _0xe7 then
            _0x60.CameraSubject = _0xe7
        end
    end
end)

Players.PlayerRemoving:Connect(function(_0x96)
    if _0xde.target == _0x96 then
        _0xde.stop()
    end
    if _0xb.target == _0x96.Name and _0xa then
        _0xa:FireServer(_d("9tHK1Q=="))
    end
end)




local _0x104 = _0x6d(_d("9sDJwMbRzMrL58rd"), {
    Name = _d("5PX67MvW1cDG0Q=="),
    LineThickness = 0.04,
    Color3 = _0xb4.A,
    SurfaceColor3 = _0xb4.A,
    SurfaceTransparency = 0.82,
    Parent = _0xbb,
})
_0xb6(function()
    _0x104.Color3 = _0xb4.A
    _0x104.SurfaceColor3 = _0xb4.A
end)

function _0xdf.select(part)
    _0xdf.part = part
    _0x104.Adornee = part
    if _0xb0.inspectInfo then
        _0xb0.inspectInfo(part)
    end
end

function _0xdf.teleport()
    local part = _0xdf.part
    if part and part.Parent and part:IsA(_d("58TWwPXE19E=")) then
        _0xdd.go(CFrame.new(part.Position + Vector3.new(0, part.Size.Y / 2 + 4, 0)))
        _0xd2(_d("dQd1EHUedRB1GnUbdCV0J4V1H4V1G3UUdC91EHUfdCd0Jg=="), _d("zMvDyg=="))
    else
        _0xd2(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUbdRR0L3UQdR90Jw=="), _d("0sTXyw=="))
    end
end

function _0xdf.hide()
    local part = _0xdf.part
    if part and part:IsA(_d("58TWwPXE19E=")) then
        _0xdf.hidden[part] = true
        part.LocalTransparencyModifier = 1
        _0xd2(_d("dQR1H3QldC50J3UbhXQndRt1HnQpdR91G4V0JoV0J3UQdRR0Kg=="), _d("zMvDyg=="))
    else
        _0xd2(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUbdRR0L3UQdR90Jw=="), _d("0sTXyw=="))
    end
end

function _0xdf.restore()
    local _0x45 = 0
    for part in _0xdf.hidden do
        if part.Parent then
            part.LocalTransparencyModifier = 0
        end
        _0x45 += 1
    end
    table.clear(_0xdf.hidden)
    _0xd2(_d("dTp1G3UfdRV1EnUVdRh1G4V1G3UUdC91EHUfdCd1G3UXn4U=") .. _0x45, _d("zMvDyg=="))
end




function _0xe0.setCustomMove(_0xff)
    local _0xe7 = _0x84()
    if _0xff then
        if _0xe7 and not _0xe0.prev then
            _0xe0.prev = {
                WalkSpeed = _0xe7.WalkSpeed,
                UseJumpPower = _0xe7.UseJumpPower,
                JumpPower = _0xe7.JumpPower,
                JumpHeight = _0xe7.JumpHeight,
            }
        end
    elseif _0xe7 and _0xe0.prev then
        _0xe7.UseJumpPower = _0xe0.prev.UseJumpPower
        _0xe7.WalkSpeed = _0xe0.prev.WalkSpeed
        _0xe7.JumpPower = _0xe0.prev.JumpPower
        _0xe7.JumpHeight = _0xe0.prev.JumpHeight
        _0xe0.prev = nil
    end
end

function _0xe0.rejoin()
    local _0x39 = pcall(function()
        if game.JobId ~= _d("") then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _0x3)
        else
            TeleportService:Teleport(game.PlaceId, _0x3)
        end
    end)
    if not _0x39 then
        _0xd2(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV1GnUQdCV1EHUSdRV1HHQndR2FjXUXhfbR0MHMyoV1GHUQdRF1G3QkdCd0JnUadRh1G4w="), _d("ysPD"))
    end
end

function _0xe0.newServer()
    local _0x39 = pcall(function()
        TeleportService:Teleport(game.PlaceId, _0x3)
    end)
    if not _0x39 then
        _0xd2(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV0JHUZdRB1GHUddCd0KYV0JHUQdCV1F3UQdCWFjXUXhfbR0MHMyoV1GHUQdRF1G3QkdCd0JnUadRh1G4w="), _d("ysPD"))
    end
end

function _0xe0.respawn()
    local _0xe7 = _0x84()
    if _0xe7 then
        _0xe7.Health = 0
    end
end

RunService.Heartbeat:Connect(function()
    if _0x9e.CustomMove then
        local _0xe7 = _0x84()
        if _0xe7 then
            _0xe7.WalkSpeed = _0x9e.WalkSpeed
            _0xe7.UseJumpPower = true
            _0xe7.JumpPower = _0x9e.JumpPower
        end
    end
end)


_0x0.JumpRequest:Connect(function()
    if _0x9e.InfJump then
        local _0xe7 = _0x84()
        if _0xe7 then
            _0xe7:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)


_0x3.Idled:Connect(function()
    if _0x9e.AntiAFK then
        _0x1:CaptureController()
        _0x1:ClickButton2(Vector2.zero)
    end
end)


_0x3.CharacterAdded:Connect(function(_0x8d)
    Fly.att, Fly.lv, Fly.al = nil, nil, nil
    Fly.vel = Vector3.zero
    table.clear(Noclip.touched)
    _0xde.target = nil
    if _0xb0.rebuildPlayers then
        _0xb0.rebuildPlayers()
    end
    _0x8d:WaitForChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="), 5)
    task.wait(0.3)
    if _0x9e.Fly then
        Fly.start()
    end
    if _0x9e.Freeze or _0x9e.Freecam then
        _0xec()
    end
    if _0x9e.Freecam then
        _0x60.CameraType = Enum.CameraType.Scriptable
    end
end)




local _0x105 = 52

local _0x106 = _0x6d(_d("49fEyMA="), {
    Name = _d("8szLwcrS"),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(580, 420),
    BackgroundTransparency = 1,
    _0xbe = 5,
    Parent = _0x4a,
})
local _0x107 = _0x6d(_d("8Oz2xsTJwA=="), { Scale = _0x9e.UIScale, Parent = _0x106 })

local _0x108 = _0x6d(_d("49fEyMA="), {
    Name = _d("6MTMyw=="),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = _0x62.White,
    _0xd7 = true,
    _0xbe = 5,
    Parent = _0x106,
}, {
    _0x72(16),
    _0x6d(_d("8Ozi18TBzMDL0Q=="), {
        Rotation = 90,
        Color = ColorSequence.new(Color3.fromRGB(26, 26, 41), Color3.fromRGB(12, 12, 19)),
    }),
})
local _0x109 = _0x6d(_d("8Oz2xsTJwA=="), { Scale = 1, Parent = _0x108 })


local _0x10a = _0x6d(_d("8Oz20dfKzsA="), {
    Color = _0x62.White,
    Thickness = 1.5,
    Transparency = 0.25,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    Parent = _0x108,
})
local _0x10b = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Parent = _0x10a })
_0xb6(function()
    _0x10b.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, _0xb4.A),
        ColorSequenceKeypoint.new(0.5, _0xb4.B),
        ColorSequenceKeypoint.new(1, _0xb4.A),
    })
end)
RunService.RenderStepped:Connect(function()
    if _0x106.Visible then
        _0x10b.Rotation = (os.clock() * 50) % 360
    end
end)


local _0x10c = _0x6d(_d("49fEyMA="), {
    Name = _d("8crV58TX"),
    Size = UDim2.new(1, 0, 0, _0x105),
    BackgroundTransparency = 1,
    Parent = _0x108,
})
_0x6d(_d("49fEyMA="), {
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BackgroundColor3 = _0x62.White,
    BackgroundTransparency = 0.92,
    _0xc7 = 0,
    Parent = _0x10c,
})

local _0x10d = _0x6d(_d("49fEyMA="), {
    Position = UDim2.fromOffset(14, 10),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = _0x62.White,
    Parent = _0x10c,
}, { _0x72(10) })
local _0x10e = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Rotation = 45, Parent = _0x10d })
_0xb6(function()
    _0x10e.Color = _0xb9()
end)
_0x6d(_d("8cDd0enEx8DJ"), {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    _0x66 = _d("5A=="),
    TextColor3 = _0x62.White,
    _0xcd = Enum.Font.GothamBlack,
    _0xce = 18,
    Parent = _0x10d,
})
_0x6d(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(56, 8),
    Size = UDim2.fromOffset(200, 18),
    BackgroundTransparency = 1,
    _0x66 = _d("5OHo7OuF9eTr4Ok="),
    TextColor3 = _0x62.Text,
    _0xcd = Enum.Font.GothamBlack,
    _0xce = 15,
    _0xcf = Enum.TextXAlignment.Left,
    Parent = _0x10c,
})
local _0x10f = _0x6d(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(56, 27),
    Size = UDim2.fromOffset(200, 14),
    BackgroundTransparency = 1,
    _0x66 = _0xc.Version,
    TextColor3 = _0x62.Sub,
    _0xcd = Enum.Font.Gotham,
    _0xce = 11,
    _0xcf = Enum.TextXAlignment.Left,
    Parent = _0x10c,
})
local function _0x110()
    _0x10f.Text = _0xc.Version .. _d("hYVnEoWF") .. _0x98(_0xc.Keys.Menu) .. _d("hYiFdRl1EHUYdCs=")
end
_0x110()

local _0x111 = _0x6d(_d("8cDd0efQ0dHKyw=="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -12, 0.5, 0),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = _0x62.Item,
    BackgroundTransparency = 0.3,
    _0x66 = _d("ZjI="),
    TextColor3 = _0x62.Sub,
    _0xcd = Enum.Font.GothamBold,
    _0xce = 22,
    _0x112 = false,
    Parent = _0x10c,
}, { _0x72(9) })
_0x111.MouseEnter:Connect(function()
    _0x7d(_0x111, { BackgroundColor3 = _0x62.Bad, BackgroundTransparency = 0, TextColor3 = _0x62.White })
end)
_0x111.MouseLeave:Connect(function()
    _0x7d(_0x111, { BackgroundColor3 = _0x62.Item, BackgroundTransparency = 0.3, TextColor3 = _0x62.Sub })
end)


local _0x113 = _0x6d(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -52, 0.5, 0),
    Size = UDim2.fromOffset(0, 26),
    _0xcb = Enum.AutomaticSize.X,
    BackgroundColor3 = _0x62.Item,
    BackgroundTransparency = 0.3,
    Parent = _0x10c,
}, { _0x72(8), _0x78(10, 0) })
local _0x114 = _0x6d(_d("8cDd0enEx8DJ"), {
    Size = UDim2.fromOffset(0, 26),
    _0xcb = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    _0x66 = _d("iIiF4/X2"),
    TextColor3 = _0x62.Sub,
    _0xcd = Enum.Font.GothamMedium,
    _0xce = 11,
    Parent = _0x113,
})


_0x10c.InputBegan:Connect(function(_0x87)
    if _0x86(_0x87) then
        local _0x115, _0x116 = _0x87.Position, _0x106.Position
        _0xb1.finish = nil
        _0xb1.move = function(_0x37)
            local _0x36 = _0x37.Position - _0x115
            local _0xfd = _0xbc()
            local _0x117 = _0x106.AbsoluteSize
            local _0x118 = math.max((_0xfd.X - _0x117.X) / 2, 0)
            local _0x119 = math.max((_0xfd.Y - _0x117.Y) / 2, 0)
            _0x106.Position = UDim2.new(
                0.5,
                math.clamp(_0x116.X.Offset + _0x36.X, -_0x118, _0x118),
                0.5,
                math.clamp(_0x116.Y.Offset + _0x36.Y, -_0x119, _0x119)
            )
        end
    end
end)


local _0x11a = _0x6d(_d("49fEyMA="), {
    Name = _d("9szBwMfE1w=="),
    Position = UDim2.fromOffset(0, _0x105),
    Size = UDim2.new(0, 156, 1, -_0x105),
    BackgroundColor3 = Color3.fromRGB(9, 9, 15),
    BackgroundTransparency = 0.45,
    _0xc7 = 0,
    Parent = _0x108,
})
_0x6d(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.fromScale(1, 0),
    Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = _0x62.White,
    BackgroundTransparency = 0.93,
    _0xc7 = 0,
    Parent = _0x11a,
})

local _0x11b = _0x6d(_d("9sbXysnJzMvC49fEyMA="), {
    Position = UDim2.fromOffset(8, 10),
    Size = UDim2.new(1, -16, 1, -72),
    BackgroundTransparency = 1,
    _0xc7 = 0,
    _0x11c = 0,
    _0x11d = Enum.ScrollingDirection.Y,
    _0x11e = Enum.AutomaticSize.Y,
    _0x11f = UDim2.new(),
    Parent = _0x11a,
}, {
    _0x6d(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
})


local _0x120 = _0x6d(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 8, 1, -10),
    Size = UDim2.new(1, -16, 0, 46),
    BackgroundColor3 = _0x62.Card,
    Parent = _0x11a,
}, { _0x72(12), _0x74(_0x62.White, 0.93, 1) })

local _0x121 = _0x6d(_d("7MjEwsDpxMfAyQ=="), {
    Position = UDim2.fromOffset(7, 7),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = _0x62.Item,
    _0x122 = _d(""),
    Parent = _0x120,
}, { _0x72(16) })
local _0x123 = _0x6d(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(46, 7),
    Size = UDim2.new(1, -52, 0, 16),
    BackgroundTransparency = 1,
    _0x66 = _0x3.DisplayName,
    TextColor3 = _0x62.Text,
    _0xcd = Enum.Font.GothamBold,
    _0xce = 12,
    _0xcf = Enum.TextXAlignment.Left,
    _0xd9 = Enum.TextTruncate.AtEnd,
    Parent = _0x120,
})
local _0x124 = _0x6d(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(46, 23),
    Size = UDim2.new(1, -52, 0, 14),
    BackgroundTransparency = 1,
    _0x66 = _d("5Q==") .. _0x3.Name,
    TextColor3 = _0x62.Sub,
    _0xcd = Enum.Font.Gotham,
    _0xce = 10,
    _0xcf = Enum.TextXAlignment.Left,
    _0xd9 = Enum.TextTruncate.AtEnd,
    Parent = _0x120,
})

local _0x125 = {}
local function _0x126(_0x127, _0x128)
    if _0x125[_0x127] then
        _0x128.Image = _0x125[_0x127]
        return
    end
    task.spawn(function()
        local _0x39, _0x129 = pcall(function()
            return Players:GetUserThumbnailAsync(_0x127, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
        end)
        if _0x39 and _0x129 then
            _0x125[_0x127] = _0x129
            if _0x128.Parent then
                _0x128.Image = _0x129
            end
        end
    end)
end
_0x126(_0x3.UserId, _0x121)


local _0x12a = _0x6d(_d("49fEyMA="), {
    Name = _d("5srL0cDL0Q=="),
    Position = UDim2.fromOffset(156, _0x105),
    Size = UDim2.new(1, -156, 1, -_0x105),
    BackgroundTransparency = 1,
    _0xd7 = true,
    Parent = _0x108,
})


local _0x12b = _0x6d(_d("8cDd0efQ0dHKyw=="), {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 6),
    Size = UDim2.fromOffset(46, 32),
    BackgroundColor3 = _0x62.Card,
    _0x66 = _d(""),
    _0x112 = false,
    _0xbe = 6,
    Parent = _0x4a,
}, { _0x72(10), _0x74(_0x62.White, 0.85, 1) })
for _0x37 = 1, 3 do
    _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, (_0x37 - 2) * 6),
        Size = UDim2.fromOffset(18, 2),
        BackgroundColor3 = _0x62.Text,
        _0xc7 = 0,
        _0xbe = 7,
        Parent = _0x12b,
    }, { _0x72(1) })
end


local _0x12c = true
local _0x12d = false
local function _0x12e(_0x12f)
    _0x12c = _0x12f
    if _0x12f then
        _0x106.Visible = true
        _0x109.Scale = 0.92
        _0x7d(_0x109, { Scale = 1 }, 0.22, Enum.EasingStyle.Back)
    else
        _0x7d(_0x109, { Scale = 0.92 }, 0.12)
        task.delay(0.13, function()
            if not _0x12c then
                _0x106.Visible = false
            end
        end)
    end
end


local function _0x130()
    _0x12d = true
    _0x4a.Enabled = false
end

local function _0x131()
    _0x12d = false
    _0x4a.Enabled = true
    _0x12e(true)
end

_0x12b.Activated:Connect(function()
    _0x12e(not _0x12c)
end)
_0x111.Activated:Connect(function()
    _0x12e(false)
end)




local _0x132 = {}
local _0x133 = {}
local _0x134

local function _0x135(name)
    local _0x136 = _0x6d(_d("9sbXysnJzMvC49fEyMA="), {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        _0xc7 = 0,
        _0x11c = 3,
        _0x11d = Enum.ScrollingDirection.Y,
        _0x11e = Enum.AutomaticSize.Y,
        _0x11f = UDim2.new(),
        _0xc4 = false,
        Parent = _0x12a,
    }, {
        _0x6d(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
        _0x6d(_d("8Oz1xMHBzMvC"), {
            PaddingTop = UDim.new(0, 12),
            _0x7c = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 12),
            _0x7b = UDim.new(0, 14),
        }),
    })
    _0xb6(function()
        _0x136.ScrollBarImageColor3 = _0xb4.A
    end)
    _0x132[name] = _0x136
    return _0x136
end

local function _0x137(name)
    _0x134 = name
    for _0x138, _0x136 in _0x132 do
        if _0x138 == name then
            if not _0x136.Visible then
                _0x136.Position = UDim2.fromOffset(16, 0)
                _0x136.Visible = true
                _0x7d(_0x136, { Position = UDim2.fromOffset(0, 0) }, 0.25)
            end
        else
            _0x136.Visible = false
        end
    end
    for _0x139, _0xc5 in _0x133 do
        local active = _0x139 == name
        _0x7d(_0xc5.glow, { BackgroundTransparency = active and 0.8 or 1 })
        _0x7d(_0xc5.bar, { BackgroundTransparency = active and 0 or 1 })
        _0x7d(_0xc5.text, { TextColor3 = active and _0x62.Text or _0x62.Sub })
        _0x7d(_0xc5.btn, { BackgroundTransparency = 1 })
    end
end

local function _0x13a(name, icon, _0x13b)
    local btn = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        Name = name,
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 1,
        _0x66 = _d(""),
        _0x112 = false,
        _0xd8 = _0x82(),
        Parent = _0x11b,
    }, { _0x72(10) })

    local glow = _0x6d(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x62.White,
        BackgroundTransparency = 1,
        Parent = btn,
    }, { _0x72(10) })
    local _0x13c = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Rotation = 0, Parent = glow })

    local bar = _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(3, 18),
        BackgroundColor3 = _0x62.White,
        BackgroundTransparency = 1,
        _0xc7 = 0,
        Parent = btn,
    }, { _0x72(2) })
    local _0x13d = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Rotation = 90, Parent = bar })

    _0xb6(function()
        _0x13c.Color = _0xb9()
        _0x13d.Color = _0xb9()
    end)

    local _0x13e = _0x6d(_d("8cDd0enEx8DJ"), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 22, 0.5, 0),
        Size = UDim2.fromOffset(24, 24),
        BackgroundTransparency = 1,
        _0x66 = icon,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 16,
        Parent = btn,
    })
    local _0x13f = _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(42, 0),
        Size = UDim2.new(1, -46, 1, 0),
        BackgroundTransparency = 1,
        _0x66 = _0x13b,
        TextColor3 = _0x62.Sub,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        Parent = btn,
    })

    _0x133[name] = { btn = btn, glow = glow, bar = bar, icon = _0x13e, text = _0x13f }

    btn.Activated:Connect(function()
        _0x137(name)
    end)
    btn.MouseEnter:Connect(function()
        if _0x134 ~= name then
            _0x7d(btn, { BackgroundTransparency = 0.6 })
        end
    end)
    btn.MouseLeave:Connect(function()
        _0x7d(btn, { BackgroundTransparency = 1 })
    end)
end




local function _0x140(_0x136, _0x4d)
    local _0x4c = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xcb = Enum.AutomaticSize.Y,
        BackgroundColor3 = _0x62.Card,
        _0xd8 = _0x82(),
        Parent = _0x136,
    }, {
        _0x72(12),
        _0x74(_0x62.White, 0.93, 1),
        _0x6d(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
        _0x78(10),
    })
    local _0x13b = _0x6d(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        _0x66 = _0x4d,
        TextColor3 = _0xb4.A,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 11,
        _0xcf = Enum.TextXAlignment.Left,
        _0xd8 = _0x82(),
        Parent = _0x4c,
    })
    _0xb6(function()
        _0x13b.TextColor3 = _0xb4.A
    end)
    return _0x4c, _0x13b
end

local function _0x141(_0x142, text)
    return _0x6d(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xcb = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0x66 = text,
        TextColor3 = _0x62.Sub,
        _0xcd = Enum.Font.Gotham,
        _0xce = 12,
        _0x143 = true,
        _0xcf = Enum.TextXAlignment.Left,
        _0xd0 = Enum.TextYAlignment.Top,
        _0xd8 = _0x82(),
        Parent = _0x142,
    })
end

local function _0x144(_0x142, _0x13b, _0x20, _0x145, _0x146)
    _0x145 = _0x145 or {}
    local _0x147 = _0x145.desc ~= nil
    local _0x148 = _0x145.bind and 120 or 74

    local _0x149 = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, _0x147 and 48 or 40),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 0.3,
        _0x66 = _d(""),
        _0x112 = false,
        _0xd8 = _0x82(),
        Parent = _0x142,
    }, { _0x72(9) })

    _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, _0x147 and 7 or 0),
        Size = _0x147 and UDim2.new(1, -_0x148, 0, 18) or UDim2.new(1, -_0x148, 1, 0),
        BackgroundTransparency = 1,
        _0x66 = _0x13b,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        _0xd9 = Enum.TextTruncate.AtEnd,
        Parent = _0x149,
    })
    if _0x147 then
        _0x6d(_d("8cDd0enEx8DJ"), {
            Position = UDim2.fromOffset(12, 25),
            Size = UDim2.new(1, -_0x148, 0, 14),
            BackgroundTransparency = 1,
            _0x66 = _0x145.desc,
            TextColor3 = _0x62.Sub,
            _0xcd = Enum.Font.Gotham,
            _0xce = 11,
            _0xcf = Enum.TextXAlignment.Left,
            _0xd9 = Enum.TextTruncate.AtEnd,
            Parent = _0x149,
        })
    end

    if _0x145.bind then
        local _0x14a = _0x6d(_d("49fEyMA="), {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -64, 0.5, 0),
            Size = UDim2.fromOffset(0, 22),
            _0xcb = Enum.AutomaticSize.X,
            BackgroundColor3 = _0x62.Card,
            Parent = _0x149,
        }, { _0x72(6), _0x74(_0x62.White, 0.9, 1), _0x78(8, 0) })
        local _0x14b = _0x6d(_d("8cDd0enEx8DJ"), {
            Size = UDim2.fromOffset(0, 22),
            _0xcb = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            _0x66 = _0x98(_0xc.Keys[_0x145.bind]),
            TextColor3 = _0x62.Sub,
            _0xcd = Enum.Font.GothamBold,
            _0xce = 11,
            Parent = _0x14a,
        })
        _0x9a(_0x145.bind, _0x14b)
    end

    local _0x14c = _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(44, 24),
        BackgroundColor3 = _0x62.Off,
        Parent = _0x149,
    }, { _0x72(12) })
    local _0x14d = _0x6d(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x62.White,
        BackgroundTransparency = 1,
        Parent = _0x14c,
    }, { _0x72(12) })
    local _0x14e = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Parent = _0x14d })
    _0xb6(function()
        _0x14e.Color = _0xb9()
    end)
    local _0x14f = _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = _0x62.White,
        Parent = _0x14c,
    }, { _0x72(9) })

    local function _0x150(_0x56)
        return _0x56 and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
    end

    _0xad[_0x20] = function(_0x56, _0x151)
        _0x9e[_0x20] = _0x56
        _0x7d(_0x14d, { BackgroundTransparency = _0x56 and 0 or 1 }, 0.2)
        _0x7d(_0x14f, { Position = _0x150(_0x56) }, 0.22, Enum.EasingStyle.Back)
        if _0x146 then
            _0x146(_0x56)
        end
        if not _0x151 then
            _0xd2(_0x13b .. (_0x56 and _d("n4V1N3U/dT4=") or _d("n4V1N3UOdT91Pg==")), _0x56 and _d("yss=") or _d("ysPD"))
        end
    end

    _0x149.Activated:Connect(function()
        _0xad[_0x20](not _0x9e[_0x20])
    end)
    _0x149.MouseEnter:Connect(function()
        _0x7d(_0x149, { BackgroundColor3 = _0x62.ItemHover })
    end)
    _0x149.MouseLeave:Connect(function()
        _0x7d(_0x149, { BackgroundColor3 = _0x62.Item })
    end)

    _0x14d.BackgroundTransparency = _0x9e[_0x20] and 0 or 1
    _0x14f.Position = _0x150(_0x9e[_0x20])
    return _0x149
end

local function _0x152(_0x142, _0x13b, _0x20, _0x2d, _0x153, _0x146, _0x154)
    _0x154 = _0x154 or 1
    local _0x149 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 0.3,
        _0xd8 = _0x82(),
        Parent = _0x142,
    }, { _0x72(9) })

    _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -90, 0, 18),
        BackgroundTransparency = 1,
        _0x66 = _0x13b,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        _0xd9 = Enum.TextTruncate.AtEnd,
        Parent = _0x149,
    })

    
    local _0x155 = _0x6d(_d("8cDd0efK3Q=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 6),
        Size = UDim2.fromOffset(56, 22),
        BackgroundColor3 = _0x62.Card,
        _0x66 = _d(""),
        TextColor3 = _0xb4.A,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 12,
        _0x156 = true,
        Parent = _0x149,
    }, { _0x72(6), _0x74(_0x62.White, 0.92, 1) })

    local bar = _0x6d(_d("49fEyMA="), {
        Position = UDim2.fromOffset(12, 40),
        Size = UDim2.new(1, -24, 0, 6),
        BackgroundColor3 = _0x62.Off,
        Parent = _0x149,
    }, { _0x72(3) })
    local _0x157 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = _0x62.White,
        _0xc7 = 0,
        Parent = bar,
    }, { _0x72(3) })
    local _0x14e = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Parent = _0x157 })
    local _0x14f = _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = _0x62.White,
        Parent = bar,
    }, { _0x72(8) })
    local _0x158 = _0x6d(_d("8Oz20dfKzsA="), { Thickness = 2, Parent = _0x14f })

    _0xb6(function()
        _0x14e.Color = _0xb9()
        _0x158.Color = _0xb4.A
        _0x155.TextColor3 = _0xb4.A
    end)

    local _0x159 = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundTransparency = 1,
        _0x66 = _d(""),
        Parent = _0x149,
    })

    local function _0x15a(_0x56)
        if _0x154 < 0.1 then
            return string.format(_d("gIuXww=="), _0x56)
        elseif _0x154 < 1 then
            return string.format(_d("gIuUww=="), _0x56)
        end
        return _0x11(math.floor(_0x56 + 0.5))
    end

    local function _0x15b(_0x56)
        local _0xe8 = math.clamp((_0x56 - _0x2d) / (_0x153 - _0x2d), 0, 1)
        _0x157.Size = UDim2.fromScale(_0xe8, 1)
        _0x14f.Position = UDim2.fromScale(_0xe8, 0.5)
        _0x155.Text = _0x15a(_0x56)
    end

    
    
    local function _0x15c(_0x56, _0x15d)
        if not _0x15d then
            _0x56 = math.floor(_0x56 / _0x154 + 0.5) * _0x154
        end
        _0x56 = math.clamp(_0x56, _0x2d, _0x153)
        _0x9e[_0x20] = _0x56
        _0x15b(_0x56)
        if _0x15d then
            if _0xaf[_0x20] then
                _0xaf[_0x20] = nil
                if _0x146 then
                    _0x146(_0x56)
                end
            end
        else
            _0xaf[_0x20] = true
            if _0x146 then
                _0x146(_0x56)
            end
        end
    end
    _0xae[_0x20] = _0x15c

    local _0x15e = _0x142:FindFirstAncestorOfClass(_d("9sbXysnJzMvC49fEyMA="))

    local function _0x15f(_0x160)
        local _0xe8 = math.clamp((_0x160 - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        _0x15c(_0x2d + (_0x153 - _0x2d) * _0xe8)
    end

    _0x159.InputBegan:Connect(function(_0x87)
        if _0x86(_0x87) then
            if _0x15e then
                _0x15e.ScrollingEnabled = false
            end
            _0x7d(_0x14f, { Size = UDim2.fromOffset(20, 20) }, 0.12)
            _0x15f(_0x87.Position.X)
            _0xb1.move = function(_0x37)
                _0x15f(_0x37.Position.X)
            end
            _0xb1.finish = function()
                if _0x15e then
                    _0x15e.ScrollingEnabled = true
                end
                _0x7d(_0x14f, { Size = UDim2.fromOffset(16, 16) }, 0.12)
            end
        end
    end)

    _0x155.FocusLost:Connect(function()
        local _0x45 = _0x1d(_0x155.Text)
        if _0x45 then
            _0x15c(_0x45)
        else
            _0x15b(_0x9e[_0x20])
        end
    end)

    _0x15b(_0x9e[_0x20])
    return _0x149
end

local function _0x161(_0x142, text, _0x162, _0x7e, _0x117, _0x163)
    _0x7e = _0x7e or _d("ws3K1tE=")
    local _0x164 = _0x62.Item
    local _0x165 = _0x62.ItemHover
    if _0x7e == _d("wcTLwsDX") then
        _0x164 = Color3.fromRGB(66, 28, 40)
        _0x165 = Color3.fromRGB(104, 38, 56)
    elseif _0x7e == _d("1dfMyMTX3A==") then
        _0x164 = _0x62.White
    end

    local btn = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        Size = _0x117 or UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x164,
        BackgroundTransparency = _0x7e == _d("1dfMyMTX3A==") and 0 or 0.3,
        _0x66 = text,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 12,
        _0x112 = false,
        _0xd8 = _0x163 or _0x82(),
        Parent = _0x142,
    }, { _0x72(9) })

    if _0x7e == _d("1dfMyMTX3A==") then
        local _0x166 = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Parent = btn })
        _0xb6(function()
            _0x166.Color = _0xb9()
        end)
    end

    btn.MouseEnter:Connect(function()
        if _0x7e == _d("1dfMyMTX3A==") then
            _0x7d(btn, { BackgroundTransparency = 0.15 })
        else
            _0x7d(btn, { BackgroundColor3 = _0x165, BackgroundTransparency = 0.1 })
        end
    end)
    btn.MouseLeave:Connect(function()
        if _0x7e == _d("1dfMyMTX3A==") then
            _0x7d(btn, { BackgroundTransparency = 0 })
        else
            _0x7d(btn, { BackgroundColor3 = _0x164, BackgroundTransparency = 0.3 })
        end
    end)
    btn.Activated:Connect(_0x162)
    return btn
end

local function _0x167(_0x142, text, _0x162, _0x7e)
    return _0x161(_0x142, text, _0x162, _0x7e)
end


local function _0x168(_0x142, _0x169)
    local _0x149 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        _0xd8 = _0x82(),
        Parent = _0x142,
    }, {
        _0x6d(_d("8OzpzNbR6cTcytDR"), {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    local _0x45 = #_0x169
    for _0x37, _0x21 in _0x169 do
        _0x161(_0x149, _0x21[1], _0x21[2], _0x21[3], UDim2.new(1 / _0x45, -(6 * (_0x45 - 1)) / _0x45, 1, 0), _0x37)
    end
    return _0x149
end


local function _0x16a(_0x142, text, _0x16b, _0x16c, _0x7e, _0x162)
    local _0x7a = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -_0x16b, 0.5, 0),
        Size = UDim2.fromOffset(_0x16c, 28),
        BackgroundColor3 = _0x7e == _d("1dfMyMTX3A==") and _0x62.White or _0x62.Card,
        _0x66 = text,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 11,
        _0x112 = false,
        Parent = _0x142,
    }, { _0x72(8) })
    if _0x7e == _d("1dfMyMTX3A==") then
        _0x6d(_d("8Ozi18TBzMDL0Q=="), { Color = _0xb9(), Parent = _0x7a })
    end
    _0x7a.Activated:Connect(_0x162)
    return _0x7a
end


local function _0x16d(_0x142, _0x16e, _0x16f, _0x170, _0x145)
    _0x145 = _0x145 or {}
    local _0x149 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        _0xd8 = _0x82(),
        Parent = _0x142,
    })
    local _0x171 = 92
    local _0x4e = _0x6d(_d("8cDd0efK3Q=="), {
        Size = UDim2.new(1, -(_0x171 + 6), 1, 0),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 0.3,
        _0x66 = _d(""),
        _0x172 = _0x16e,
        _0x173 = _0x62.Sub,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        _0x156 = false,
        Parent = _0x149,
    }, { _0x72(9), _0x78(12, 0) })
    local btn = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, _0x171, 1, 0),
        BackgroundColor3 = _0x62.White,
        _0x66 = _0x16f,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 12,
        _0x112 = false,
        Parent = _0x149,
    }, { _0x72(9) })
    local _0x166 = _0x6d(_d("8Ozi18TBzMDL0Q=="), { Parent = btn })
    _0xb6(function()
        _0x166.Color = _0xb9()
    end)

    local function _0x174()
        local text = _0x4e.Text
        if not _0x145.keep then
            _0x4e.Text = _d("")
        end
        _0x170(text)
    end
    btn.Activated:Connect(_0x174)
    _0x4e.FocusLost:Connect(function(_0x175)
        if _0x175 then
            _0x174()
            if _0x145.refocus then
                _0x4e:CaptureFocus()
            end
        end
    end)
    return _0x4e
end


local function _0x176(_0x142, _0x13b, _0x177)
    local _0x149 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 0.3,
        _0xd8 = _0x82(),
        Parent = _0x142,
    }, { _0x72(9) })
    _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 6),
        Size = UDim2.new(1, -24, 0, 14),
        BackgroundTransparency = 1,
        _0x66 = _0x13b,
        TextColor3 = _0x62.Sub,
        _0xcd = Enum.Font.Gotham,
        _0xce = 11,
        _0xcf = Enum.TextXAlignment.Left,
        Parent = _0x149,
    })
    local _0x4e = _0x6d(_d("8cDd0efK3Q=="), {
        Position = UDim2.fromOffset(12, 24),
        Size = UDim2.new(1, -96, 0, 24),
        BackgroundColor3 = _0x62.Card,
        _0x66 = _0x177(),
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 12,
        _0xcf = Enum.TextXAlignment.Left,
        _0x156 = false,
        _0xd7 = true,
        Parent = _0x149,
    }, { _0x72(6), _0x78(8, 0) })
    local btn = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 22),
        Size = UDim2.fromOffset(64, 28),
        BackgroundColor3 = _0x62.Card,
        _0x66 = _d("5ur1/A=="),
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 11,
        _0x112 = false,
        Parent = _0x149,
    }, { _0x72(8) })
    local function _0x178()
        _0x4e.Text = _0x177()
    end
    btn.Activated:Connect(function()
        _0x178()
        _0x4e:CaptureFocus()
        _0x4e.CursorPosition = #_0x4e.Text + 1
        _0x4e.SelectionStart = 1
        _0xd2(_d("dQd1EHUfdCR0J4V1F3QudRF1EHUedRB1GIWIhXUYdRV1E3UZdR2F5tHXyY7m"), _d("zMvDyg=="))
    end)
    return _0x4e, _0x178
end


local function _0x179(_0x142, _0x13b)
    local _0x149 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundTransparency = 1,
        _0xd8 = _0x82(),
        Parent = _0x142,
    })
    _0x6d(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(0.45, 0, 1, 0),
        BackgroundTransparency = 1,
        _0x66 = _0x13b,
        TextColor3 = _0x62.Sub,
        _0xcd = Enum.Font.Gotham,
        _0xce = 12,
        _0xcf = Enum.TextXAlignment.Left,
        Parent = _0x149,
    })
    return _0x6d(_d("8cDd0enEx8DJ"), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.55, 0, 1, 0),
        BackgroundTransparency = 1,
        _0x66 = _d("iA=="),
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 12,
        _0xcf = Enum.TextXAlignment.Right,
        _0xd9 = Enum.TextTruncate.AtEnd,
        Parent = _0x149,
    })
end


local function _0x17a(_0x142, _0x13b, _0x17b)
    local _0x149 = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 0.3,
        _0x66 = _d(""),
        _0x112 = false,
        _0xd8 = _0x82(),
        Parent = _0x142,
    }, { _0x72(9) })
    _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -90, 1, 0),
        BackgroundTransparency = 1,
        _0x66 = _0x13b,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        Parent = _0x149,
    })
    local _0x14a = _0x6d(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(0, 24),
        _0xcb = Enum.AutomaticSize.X,
        BackgroundColor3 = _0x62.Card,
        Parent = _0x149,
    }, { _0x72(6), _0x74(_0x62.White, 0.9, 1), _0x78(10, 0) })
    local _0x14b = _0x6d(_d("8cDd0enEx8DJ"), {
        Size = UDim2.fromOffset(0, 24),
        _0xcb = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        _0x66 = _0x98(_0xc.Keys[_0x17b]),
        TextColor3 = _0x62.Sub,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 11,
        Parent = _0x14a,
    })
    _0x9a(_0x17b, _0x14b)

    _0x149.Activated:Connect(function()
        _0x9c()
        _0xb2.waiting = { name = _0x17b }
        _0x14b.Text = _d("i4uL")
        _0xd2(_d("dTh1FXUTdRl1HYV1H3UedRV1F3UddC10JoWN4NbGhYiFdRt0J3UZdRB1GHUVjA=="), _d("zMvDyg=="))
    end)
    _0x149.MouseEnter:Connect(function()
        _0x7d(_0x149, { BackgroundColor3 = _0x62.ItemHover })
    end)
    _0x149.MouseLeave:Connect(function()
        _0x7d(_0x149, { BackgroundColor3 = _0x62.Item })
    end)
end

local function _0x17c(_0x142)
    local _0x149 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 64),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 0.3,
        _0xd8 = _0x82(),
        Parent = _0x142,
    }, { _0x72(9) })

    _0x6d(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -24, 0, 18),
        BackgroundTransparency = 1,
        _0x66 = _d("dQN1F3UQdCd1G3UXdRV0KoV0J3UQdRl1FQ=="),
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        Parent = _0x149,
    })

    local _0x17d = _0x6d(_d("49fEyMA="), {
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 28),
        BackgroundTransparency = 1,
        Parent = _0x149,
    }, {
        _0x6d(_d("8OzpzNbR6cTcytDR"), {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })

    local _0x17e = {}
    for _0x37, _0x14 in _0xb3 do
        local _0x17f = _0x6d(_d("8cDd0efQ0dHKyw=="), {
            Size = UDim2.fromOffset(26, 26),
            BackgroundColor3 = _0x62.White,
            _0x66 = _d(""),
            _0x112 = false,
            _0xd8 = _0x37,
            Parent = _0x17d,
        }, {
            _0x72(13),
            _0x6d(_d("8Ozi18TBzMDL0Q=="), { Rotation = 45, Color = ColorSequence.new(_0x14.A, _0x14.B) }),
        })
        _0x17e[_0x37] = _0x6d(_d("8Oz20dfKzsA="), {
            Color = _0x62.White,
            Thickness = 2,
            Transparency = _0x37 == 1 and 0 or 1,
            Parent = _0x17f,
        })
        _0x17f.Activated:Connect(function()
            _0xb8(_0x14)
            for _0x180, _0xc9 in _0x17e do
                _0xc9.Transparency = _0x180 == _0x37 and 0 or 1
            end
            _0xd2(_d("dQd1EHUZdRWfhQ==") .. _0x14.name, _d("zMvDyg=="))
        end)
    end
end




_0xe1 = _0x6d(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -16, 0.5, 0),
    Size = UDim2.fromOffset(76, 130),
    BackgroundTransparency = 1,
    _0xc4 = false,
    _0xbe = 4,
    Parent = _0x4a,
}, {
    _0x6d(_d("8OzpzNbR6cTcytDR"), {
        Padding = UDim.new(0, 10),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }),
})

local function _0x181(text, _0x182)
    local _0x7a = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.fromOffset(72, 54),
        BackgroundColor3 = _0x62.Card,
        BackgroundTransparency = 0.15,
        _0x66 = text,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 13,
        _0x112 = false,
        _0xbe = 4,
        Parent = _0xe1,
    }, { _0x72(14), _0x74(_0x62.White, 0.85, 1) })
    _0x7a.InputBegan:Connect(function(_0x87)
        if _0x86(_0x87) then
            _0x182(true)
            local _0x183
            _0x183 = _0x87.Changed:Connect(function()
                if _0x87.UserInputState == Enum.UserInputState.End then
                    _0x182(false)
                    _0x183:Disconnect()
                end
            end)
        end
    end)
end
_0x181(_d("dTd1N3UwdQV1AA=="), function(_0x56)
    Fly.up = _0x56
end)
_0x181(_d("dTd1OHU9dTI="), function(_0x56)
    Fly.down = _0x56
end)




_0x13a(_d("yMrTwA=="), _d("VToqJg=="), _d("dTF1F3UddRN1EHUYdR11EA=="))
_0x13a(_d("0dU="), _d("VTo2KA=="), _d("dQd1EHUedRB1GnUbdCV0Jw=="))
_0x13a(_d("1cnE3MDX1g=="), _d("VTo0AA=="), _d("dT11FnQldRt1H3Ud"))
_0x13a(_d("08zW0MTJ"), _d("VTo0JA=="), _d("dTd1HXUSdCZ1FXUe"))
_0x13a(_d("zMvRwNfDxMbA"), _d("VTorDQ=="), _d("dT11GHQndRB0JXQhdRB1HHQk"))
_0x13a(_d("xsrIx8TR"), _d("VTo+BA=="), _d("dTd0LnUTdR11F3UVdRh1HXUQ"))
_0x13a(_d("xMzI0cDW0Q=="), _d("RzIr"), _d("5MzIhfHA1tE="))
_0x13a(_d("0crKydY="), _d("VTo+BQ=="), _d("dT11GHQkdCd0JXQmdRl1EHUYdCd0Lg=="))
_0x13a(_d("xsrL1srJwA=="), _d("RykN"), _d("dT91G3UYdCR1G3UedCk="))
_0x13a(_d("1sDR0czLwtY="), _d("Rz88"), _d("dTh1FXQkdCd0JXUbdRx1H3Ud"))




local function _0x184()
    local _0x185 = {
        _d("48nc"), _d("68rGyczV"), _d("49fAwN/A"), _d("49fAwMbEyA=="), _d("5tDW0crI6MrTwA=="), _d("7MvD79DI1Q=="), _d("5snMxs7x9Q=="),
        _d("4Pb1"), _d("8dfExsDX1g=="), _d("49DJycfXzMLN0Q=="), _d("68rjysI="), _d("5tfK1tbNxMzX"), _d("7fDh"), _d("7MvW1cDG0crX"), _d("5MvRzOTj7g=="), _d("5MzI5szXxsnA"),
        _d("5NDRyvDWwO3AxMnMy8I="), _d("5NDRyuDU0MzV58DW0Q=="),
    }
    for _0x55, _0x20 in _0x185 do
        if _0x9e[_0x20] and _0xad[_0x20] then
            _0xad[_0x20](false, true)
        end
    end
    if _0x9e.ESPNames ~= _0xac.ESPNames and _0xad.ESPNames then
        _0xad.ESPNames(_0xac.ESPNames, true)
    end
    local _0x186 = {
        _d("48nc9tXAwME="), _d("8sTJzvbVwMDB"), _d("79DI1fXK0sDX"), _d("4tfE08zR3A=="), _d("4+rz"), _d("8czIwOrD4cTc"),
        _d("4Pb14czW0cTLxsA="), _d("49fAwMbEyPbVwMDB"), _d("5sTI6MTd/8rKyA=="),
    }
    for _0x55, _0x20 in _0x186 do
        local _0x187 = _0xae[_0x20]
        if _0x187 then
            _0x187(_0xac[_0x20], true)
        end
    end
    _0xd2(_d("dTd0JHUQhXUYdRV0JHQndCV1G3UcdR91HYV0JHUUdCV1G3QtdRB1GHQu"), _d("zMvDyg=="))
end




do
    local _0x136 = _0x135(_d("yMrTwA=="))

    local _0x188 = _0x140(_0x136, _d("dTp1O3U+dSR1B4V1PYV1P3U7dT51PnU9dTJ1PXU9"))
    _0x144(_0x188, _d("dTp1G3UedDR0Jw=="), _d("48nc"), { desc = _d("8uT24YWKhXQkdCd1HXUfhY6F9tXExsCJhebR18k="), bind = _d("48nc") }, function(_0x56)
        if _0x56 then
            Fly.start()
        else
            Fly.stop()
        end
        _0xeb()
    end)
    _0x152(_0x188, _d("dQR1H3UbdCV1G3QkdCd0KYV1GnUbdR50NHQndRU="), _d("48nc9tXAwME="), 10, 300)
    _0x144(_0x188, _d("dTh1G3UfdR51HXUa"), _d("68rGyczV"), { desc = _d("dTp0JXUbdCB1G3URdR10J3QphXQkdR91F3UbdRJ0KYV0JHQndRB1GHQu"), bind = _d("68rGyczV") }, function(_0x56)
        if not _0x56 then
            Noclip.restore()
        end
    end)
    _0x144(_0x188, _d("dTJ1FXUZdRt0JXUbdRJ1HXQndCmFdRp1EHQldCR1G3UYdRV1E3UV"), _d("49fAwN/A"), { desc = _d("dTJ1FXUfdCV1EHUadR10J3QphXUYdRWFdRl1EHQkdCd1EIWN5MvGzcrXwMGM") }, function()
        _0xec()
    end)

    local _0x189 = _0x140(_0x136, _d("dTp1MHUFdQR1O3U4dTV1Mw=="))
    _0x144(_0x189, _d("dQR1F3UbdCqFdCR1H3UbdCV1G3QkdCd0KYV1HYV1GnQldC51E3UbdR8="), _d("5tDW0crI6MrTwA=="), { desc = _d("dT10JHUadRt1HnQpdRJ1G3UXdRV0J3QphXUadRt1HnUSdCZ1GHUfdR2FdRh1HXUTdRA=") }, _0xe0.setCustomMove)
    _0x152(_0x189, _d("dQR1H3UbdCV1G3QkdCd0KYV1FHUQdRZ1FQ=="), _d("8sTJzvbVwMDB"), 8, 250)
    _0x152(_0x189, _d("dQR1HXUedRWFdRp0JXQudRN1H3UV"), _d("79DI1fXK0sDX"), 20, 400)
    local function _0x18a(_0x18b)
        return function()
            _0xae.WalkSpeed(_0x18b)
            if not _0x9e.CustomMove then
                _0xad.CustomMove(true, true)
            end
            _0xd2(_d("dQR1H3UbdCV1G3QkdCd0KZ+F") .. _0x18b, _d("zMvDyg=="))
        end
    end
    _0x168(_0x189, {
        { _d("lJM="), _0x18a(16) },
        { _d("kJU="), _0x18a(50) },
        { _d("lJWV"), _0x18a(100) },
        { _d("l5WV"), _0x18a(200) },
    })
    _0x144(_0x189, _d("dTR1EHQkdR91G3UYdRB0InUYdC51HIV1GnQldC51E3UbdR8="), _d("7MvD79DI1Q=="), { desc = _d("dTp0JXQudRZ1FXQndCmFdRp0JXQqdRl1G4V1F4V1F3UbdRJ1EXQmdCB1EA==") })
    _0x144(_0x189, _d("5snMxs6F8fU="), _d("5snMxs7x9Q=="), { desc = _d("5tHXyYWOhXUfdR51HXUfhXUadRuFdRJ1EHUZdR51EA==") })
    _0x152(_0x189, _d("dTZ0JXUVdRd1HXQndRV0I3UddCo="), _d("4tfE08zR3A=="), 0, 400, function(_0x56)
        workspace.Gravity = _0x56
    end)
end




do
    local _0x136 = _0x135(_d("0dU="))

    local _0x4c = _0x140(_0x136, _d("dQd1MHU+dTB1OnU7dQV1Bw=="))
    _0x168(_0x4c, {
        {
            _d("dTh1NXUydTV1MQ=="),
            function()
                _0xdd.goBack()
            end,
        },
        {
            _d("dTh1NYV1BHU6dTV1N3U4"),
            function()
                _0xdd.toSpawn()
            end,
        },
    })
    _0x16d(_0x4c, _d("/YmF/ImF/4WFjXUYdRV1GnQldR11GXUQdCWFlYmFkJWJhZWM"), _d("dQd1MHU+dTB1OnU7dQV1Bw=="), function(text)
        local _0x56 = _0x90(text)
        if _0x56 then
            _0xdd.toPos(_0x56)
        else
            _0xd2(_d("dQF1G3QldRl1FXQnn4X9iYX8iYX/"), _d("0sTXyw=="))
        end
    end, { keep = true })
    _0x176(_0x4c, _d("dTl1G3QqhXUadRt1EnUddCN1HXQqhY3m6vX8iYV1EnUVdCd1EHUZhebR18mO5ow="), function()
        local _0xed = _0x85()
        return _0xed and _0x8e(_0xed.Position) or _d("iA==")
    end)

    local _0x18c = _0x140(_0x136, _d("dQR1O3UAdQV1NXU4dSR1OHU4dQ51MIV1B3U7dQJ1P3U9"))
    _0x16d(_0x18c, _d("dTh1FXUSdRd1FXUYdR11EIV0J3UbdCJ1H3Ud"), _d("dQR1O3UAdQV1NXU4dT11B3UJ"), function(text)
        _0xdd.save((string.match(text, _d("+4DWj42LiIyA1o+B"))))
    end)
    local _0x18d = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xcb = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xd8 = _0x82(),
        Parent = _0x18c,
    }, {
        _0x6d(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    _0xb0.rebuildPoints = function()
        for _0x55, _0x9 in _0x18d:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then
                _0x9:Destroy()
            end
        end
        if #_0xdd.points == 0 then
            _0x6d(_d("8cDd0enEx8DJ"), {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                _0x66 = _d("dQd1G3QidRB1H4V1GnUbdR91FYV1GHUQdCeFiIV0JHUbdCB0JXUVdRh1HYV0J3UQdR90JnQsdCZ0K4V1GnUbdRJ1HXQjdR10Kw=="),
                TextColor3 = _0x62.Sub,
                _0xcd = Enum.Font.Gotham,
                _0xce = 12,
                Parent = _0x18d,
            })
            return
        end
        for _0x37, _0x15 in _0xdd.points do
            local _0x149 = _0x6d(_d("49fEyMA="), {
                Size = UDim2.new(1, 0, 0, 46),
                BackgroundColor3 = _0x62.Item,
                BackgroundTransparency = 0.3,
                _0xd8 = _0x37,
                Parent = _0x18d,
            }, { _0x72(10) })
            _0x6d(_d("8cDd0enEx8DJ"), {
                Position = UDim2.fromOffset(12, 6),
                Size = UDim2.new(1, -110, 0, 18),
                BackgroundTransparency = 1,
                _0x66 = _0x15.name,
                TextColor3 = _0x62.Text,
                _0xcd = Enum.Font.GothamBold,
                _0xce = 13,
                _0xcf = Enum.TextXAlignment.Left,
                _0xd9 = Enum.TextTruncate.AtEnd,
                Parent = _0x149,
            })
            _0x6d(_d("8cDd0enEx8DJ"), {
                Position = UDim2.fromOffset(12, 25),
                Size = UDim2.new(1, -110, 0, 14),
                BackgroundTransparency = 1,
                _0x66 = _0x8e(_0x15.cf.Position),
                TextColor3 = _0x62.Sub,
                _0xcd = Enum.Font.Gotham,
                _0xce = 11,
                _0xcf = Enum.TextXAlignment.Left,
                _0xd9 = Enum.TextTruncate.AtEnd,
                Parent = _0x149,
            })
            _0x16a(_0x149, _d("8fU="), 50, 40, _d("1dfMyMTX3A=="), function()
                if _0xdd.go(_0x15.cf + Vector3.new(0, 2, 0)) then
                    _0xd2(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x15.name, _d("zMvDyg=="))
                end
            end)
            _0x16a(_0x149, _d("ZjI="), 8, 34, _d("ws3K1tE="), function()
                table.remove(_0xdd.points, _0x37)
                _0xb0.rebuildPoints()
            end)
        end
    end
    _0xb0.rebuildPoints()
end




do
    local _0x136 = _0x135(_d("1cnE3MDX1g=="))
    local _0x4c, _0x4d = _0x140(_0x136, _d("dT11NnUFdTt1P3U9"))
    local _0x18e = _d("")
    local _0x18f = {}

    local _0x190 = _0x6d(_d("8cDd0efK3Q=="), {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = _0x62.Item,
        BackgroundTransparency = 0.3,
        _0x66 = _d(""),
        _0x172 = _d("dTp1G3UddCR1H4V1GnUbhXUYdR11H3Qmi4uL"),
        _0x173 = _0x62.Sub,
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamMedium,
        _0xce = 13,
        _0xcf = Enum.TextXAlignment.Left,
        _0x156 = false,
        _0xd8 = _0x82(),
        Parent = _0x4c,
    }, { _0x72(9), _0x78(12, 0) })

    local _0x17d = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xcb = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xd8 = _0x82(),
        Parent = _0x4c,
    }, {
        _0x6d(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    local _0x191 = _0x140(_0x136, _d("dQZ1OnUFdTV1N3U+dTB1OHU9dTCFdQSFdQR1O3U2dT51NXUEdT11Cg=="))
    local _0x192 = _0x6d(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundTransparency = 1,
        _0x66 = _d("dTd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYV1HYV1F3UfdR50K3QidR2FdRh1FXUUdR50K3URdRB1GHUddRCL"),
        TextColor3 = _0x62.Sub,
        _0xcd = Enum.Font.Gotham,
        _0xce = 12,
        _0x143 = true,
        _0xcf = Enum.TextXAlignment.Left,
        Parent = _0x191,
    })
    local _0x193 = _0x6d(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x62.White,
        _0x66 = _d("dTJ1NXU6dQV1O3UEdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw"),
        TextColor3 = _0x62.Text,
        _0xcd = Enum.Font.GothamBold,
        _0xce = 12,
        _0x112 = false,
        Parent = _0x191,
    }, { _0x72(10) })
    _0x6d(_d("8Ozi18TBzMDL0Q=="), { Color = _0xb9(), Parent = _0x193 })
    _0x193.Activated:Connect(function()
        if not _0xa then
            _0xd2(_d("dQR1EHQldRd1EHQldRh0LnUchXUZdRt1EXQmdR50KYV1GHUQhXQmdCR0J3UVdRh1G3UXdR51EHUY"), _d("0sTXyw=="))
            return
        end
        if _0xb.active then
            _0xa:FireServer(_d("9tHK1Q=="))
            return
        end
        if not _0xde.target then
            _0xd2(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYV1HYV1GHUVdRN1GXUdhWcOdTd1PXUxZx4="), _d("0sTXyw=="))
            return
        end
        _0xa:FireServer(_d("98DU0MDW0Q=="), _0xde.target.UserId)
        _0x192.Text = _d("dTJ1FXUadCV1G3QkhXUbdCd1GnQldRV1F3UedRB1GJ+F") .. _0xde.target.DisplayName .. _d("i4V1M3URdDR1GYV0JHUbdRZ1HnUVdCR1HXQqiw==")
        _0xd2(_d("dTJ1FXUadCV1G3QkhXUbdCd1GnQldRV1F3UedRB1GIV1HXUWdCV1G3UfdCY="), _d("zMvDyg=="))
    end)
    if _0xa then
        _0xa.OnClientEvent:Connect(function(_0x194, data)
            if _0x194 == _d("4tfEy9HAwQ==") then
                _0xb.active = true
                _0xb.target = data and data.name or _d("dR11FnQldRt1Hw==")
                _0x193.Text = _d("dTJ1NXU3dTB1BXUNdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw")
                _0x192.Text = _d("dQZ1GnQldRV1F3UedRB1GHUddRCFdCV1FXUSdCV1EHQtdRB1GHUbn4U=") .. _0xb.target .. _d("i4Xy5PbhhYqFdCR0J3UddR+FRyUxhXURdRd1HXUTdRB1GHUddRCL")
                _0xd2(_d("dT11FnQldRt1H4V0JXUVdRJ0JXUQdC11HXUehXQmdRp0JXUVdRd1HnUQdRh1HXUQ"), _d("yss="))
            elseif _0x194 == _d("4cDLzMDB") then
                _0x192.Text = _d("dT11FnQldRt1H4V1G3QndR91HnUbdRh1HXUehXUSdRV1GnQldRt0JIs=")
                _0xd2(_d("dT11FnQldRt1H4V1G3QndR91FXUSdRV1HoV1F4V0JnUadCV1FXUXdR51EHUYdR11HQ=="), _d("0sTXyw=="))
            elseif _0x194 == _d("9tHK1dXAwQ==") then
                _0xb.active = false
                _0xb.target = nil
                _0x193.Text = _d("dTJ1NXU6dQV1O3UEdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw")
                _0x192.Text = _d("dQR1EHUVdRh0JIV0JnUadCV1FXUXdR51EHUYdR10KoV1EnUVdRd1EHQldC10NHUYiw==")
                _0xd2(_d("dQZ1GnQldRV1F3UedRB1GHUddRCFdRJ1FXUXdRB0JXQtdRB1GHUb"), _d("zMvDyg=="))
            elseif _0x194 == _d("7MvDyg==") then
                _0x192.Text = _0x11(data or _d(""))
            end
        end)
    end

    task.spawn(function()
        while _0x4a and _0x4a.Parent do
            task.wait(0.08)
            if _0xb.active and _0xa and _0x0:GetFocusedTextBox() == nil then
                local _0xea = _0xe6()
                local cf = _0x60.CFrame
                local _0x7f = cf.RightVector * _0xea.X - cf.LookVector * _0xea.Z
                _0x7f = Vector3.new(_0x7f.X, 0, _0x7f.Z)
                if _0x7f.Magnitude > 1 then _0x7f = _0x7f.Unit end
                _0xa:FireServer(_d("7MvV0NE="), _0x7f)
            end
        end
    end)

    _0xb0.rebuildPlayers = function()
        for _0x55, _0x9 in _0x17d:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then
                _0x9:Destroy()
            end
        end
        table.clear(_0x18f)

        local _0x9d = Players:GetPlayers()
        table.sort(_0x9d, function(_0x195, _0x7a)
            return string.lower(_0x195.DisplayName) < string.lower(_0x7a.DisplayName)
        end)
        _0x4d.Text = _d("dT11NnUFdTt1P3U9hYVnEoWF") .. math.max(#_0x9d - 1, 0)

        local _0x196 = 0
        for _0x55, _0x96 in _0x9d do
            local _0x197 = string.lower(_0x96.DisplayName .. _d("hQ==") .. _0x96.Name)
            if _0x96 ~= _0x3 and (_0x18e == _d("") or string.find(_0x197, _0x18e, 1, true)) then
                _0x196 += 1
                local _0x149 = _0x6d(_d("49fEyMA="), {
                    Size = UDim2.new(1, 0, 0, 52),
                    BackgroundColor3 = _0x62.Item,
                    BackgroundTransparency = 0.3,
                    _0xd8 = _0x196,
                    Parent = _0x17d,
                }, { _0x72(10) })

                local _0x198 = _0x6d(_d("7MjEwsDpxMfAyQ=="), {
                    Position = UDim2.fromOffset(8, 8),
                    Size = UDim2.fromOffset(36, 36),
                    BackgroundColor3 = _0x62.Card,
                    _0x122 = _d(""),
                    Parent = _0x149,
                }, { _0x72(18) })
                _0x126(_0x96.UserId, _0x198)

                _0x6d(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(54, 9),
                    Size = UDim2.new(1, -214, 0, 18),
                    BackgroundTransparency = 1,
                    _0x66 = _0x96.DisplayName,
                    TextColor3 = _0x62.Text,
                    _0xcd = Enum.Font.GothamBold,
                    _0xce = 13,
                    _0xcf = Enum.TextXAlignment.Left,
                    _0xd9 = Enum.TextTruncate.AtEnd,
                    Parent = _0x149,
                })
                _0x18f[_0x96] = _0x6d(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(54, 27),
                    Size = UDim2.new(1, -214, 0, 14),
                    BackgroundTransparency = 1,
                    _0x66 = _d("5Q==") .. _0x96.Name,
                    TextColor3 = _0x62.Sub,
                    _0xcd = Enum.Font.Gotham,
                    _0xce = 11,
                    _0xcf = Enum.TextXAlignment.Left,
                    _0xd9 = Enum.TextTruncate.AtEnd,
                    Parent = _0x149,
                })

                local _0x199 = _0xde.target == _0x96
                _0x16a(_0x149, _d("8fU="), 118, 36, _d("ws3K1tE="), function()
                    _0xdd.toPlayer(_0x96)
                end)
                _0x16a(_0x149, _d("dT11OHUBdTs="), 60, 52, _d("ws3K1tE="), function()
                    local _0x39 = pcall(function()
                        GuiService:InspectPlayerFromUserId(_0x96.UserId)
                    end)
                    if not _0x39 then
                        _0xd2(_d("dTt0JHUZdRt0J3QlhXUadCV1G3QhdR11HnQqhXUYdRB1EXUbdCR0J3QmdRp1EHUY"), _d("0sTXyw=="))
                    end
                end)
                _0x16a(_0x149, _0x199 and _d("dQR1B3U7dTo=") or _d("dTd1PXUx"), 8, 46, _0x199 and _d("1dfMyMTX3A==") or _d("ws3K1tE="), function()
                    _0xde.toggle(_0x96)
                end)
            end
        end

        if _0x196 == 0 then
            _0x6d(_d("8cDd0enEx8DJ"), {
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundTransparency = 1,
                _0x66 = #_0x9d <= 1 and _d("dTF0JXQmdRZ1HXQghXUddRZ0JXUbdR91G3UXhXUYdRWFdCR1EHQldRd1EHQldRCFdRh1EHQn") or _d("dTh1HXUfdRt1FnUbhXUYdRCFdRh1FXUcdRF1EHUYdRs="),
                TextColor3 = _0x62.Sub,
                _0xcd = Enum.Font.Gotham,
                _0xce = 13,
                Parent = _0x17d,
            })
        end
    end

    
    _0xb0.playersRefresh = function()
        local _0xfa = _0x85()
        for _0x96, _0x9b in _0x18f do
            if _0x9b.Parent then
                local _0xed = _0x96.Character and _0x96.Character:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
                local text = _d("5Q==") .. _0x96.Name
                if _0xed and _0xfa then
                    text ..= _d("hYVnEoWF") .. math.floor((_0xed.Position - _0xfa.Position).Magnitude) .. _d("hcg=")
                end
                _0x9b.Text = text
            end
        end
    end

    _0x190:GetPropertyChangedSignal(_d("8cDd0Q==")):Connect(function()
        _0x18e = string.lower(_0x190.Text)
        _0xb0.rebuildPlayers()
    end)
    Players.PlayerAdded:Connect(function()
        task.delay(0.2, _0xb0.rebuildPlayers)
    end)
    Players.PlayerRemoving:Connect(function()
        task.delay(0.2, _0xb0.rebuildPlayers)
    end)
    
    _0xb6(function()
        _0xb0.rebuildPlayers()
    end)
end




do
    local _0x136 = _0x135(_d("08zW0MTJ"))

    local _0x19a = _0x140(_0x136, _d("4Pb1"))
    _0x144(_0x19a, _d("4Pb1hXUddRZ0JXUbdR91G3UX"), _d("4Pb1"), { desc = _d("dTp1G3URdCR1F3UQdCd1H3UVhXQkdR91F3UbdRJ0KYV0JHQndRB1GHQu") }, function()
        ESP.refresh()
    end)
    _0x144(_0x19a, _d("dT11GXUQdRh1FYV1HYV1EnURdRt0JXUbdRd0KXUQ"), _d("4Pb168TIwNY="), { desc = _d("dTh1HXUfiYV1EXUddCR0J3UVdRh0I3UddCqFdR2F7fU=") }, function(_0x56)
        for _0x55, data in ESP.data do
            data.billboard.Enabled = _0x56
        end
    end)
    _0x144(_0x19a, _d("dT51HXUYdR11HYV1H4V1HXUWdCV1G3UfdRV1GQ=="), _d("8dfExsDX1g=="), { desc = _d("8dfExsDX1oV1G3QnhXUYdR11EnUVhXQodR90JXUVdRh1FQ==") }, function(_0x56)
        for _0x55, data in ESP.data do
            data.line.Visible = _0x56 and _0x9e.ESP
        end
    end)
    _0x152(_0x19a, _d("dTF1FXUedCl1GHUbdCR0J3QpheD29Q=="), _d("4Pb14czW0cTLxsA="), 50, 5000)

    local _0x19b = _0x140(_0x136, _d("dT91NXU5dTB1BXU1"))
    _0x144(_0x19b, _d("dQR1F3UbdRR1G3URdRh1FXQqhXUfdRV1GXUQdCV1FQ=="), _d("49fAwMbEyA=="), { desc = _d("dT51EHQndRV1HIV1H3UVdRl1EHQldRt1HImFdRp1EHQldCR1G3UYdRV1E4V0JHQndRt1HXQn"), bind = _d("49fAwMbEyA==") }, function(_0x56)
        if _0x56 then
            _0xdb.start()
        else
            _0xdb.stop()
        end
        _0xeb()
    end)
    _0x152(_0x19b, _d("dQR1H3UbdCV1G3QkdCd0KYV1H3UVdRl1EHQldC4="), _d("49fAwMbEyPbVwMDB"), 5, 300)
    _0x152(_0x19b, _d("dTp1G3UedRCFdRJ0JXUQdRh1HXQqhY3j6vOM"), _d("4+rz"), 30, 120, function(_0x56)
        _0x60.FieldOfView = _0x56
    end)
    _0x144(_0x19b, _d("dTp0JXUddCN1EHUe"), _d("5tfK1tbNxMzX"), { desc = _d("dQd1G3QidR91FYh1GnQldR10I3UQdR6FdReFdCN1EHUYdCd0JXUQhXQodR90JXUVdRh1FQ==") }, function(_0x56)
        _0xc3.Visible = _0x56
    end)

    local _0x19c = _0x140(_0x136, _d("dTt1P3UFdQZ1M3UwdTh1PXUw"))
    _0x144(_0x19c, _d("49DJycfXzMLN0Q=="), _d("49DJycfXzMLN0Q=="), { desc = _d("dQZ1FHQldRV0J3QphXQndRB1GXUYdRt0J3QmhXUdhXQndRB1GHUd") }, _0xdc.setFullbright)
    _0x144(_0x19c, _d("dQZ1FHQldRV0J3QphXQndCZ1GXUVdRg="), _d("68rjysI="), { desc = _d("dQd0JnUZdRV1GIV1HYV1EXQudRl1H3QmhY3k0cjK1tXNwNfAjA==") }, _0xdc.setNoFog)
    _0x152(_0x19c, _d("dTd0JXUQdRl0KoV0JHQmdCd1G3Uf"), _d("8czIwOrD4cTc"), 0, 24, function(_0x56)
        Lighting.ClockTime = _0x56
    end, 0.1)
end




do
    local _0x136 = _0x135(_d("zMvRwNfDxMbA"))
    local _0x19d = { snapshot = nil, atmosphere = nil }
    local _0x19e = { _d("68rTxOfJysrI"), _d("68rTxOfJ0Nc="), _d("68rTxObKycrX"), _d("68rTxPbQy/fE3NY=") }

    local function _0x19f()
        if _0x19d.snapshot then return end
        _0x19d.snapshot = {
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
        if atm then _0x19d.atmosphere = atm:Clone() end
    end

    local function _0x1a0(_0x1a1, name)
        local _0x1f = Lighting:FindFirstChild(name)
        if _0x1f and _0x1f.ClassName == _0x1a1 then return _0x1f end
        if _0x1f then _0x1f:Destroy() end
        _0x1f = Instance.new(_0x1a1)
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

    local function _0x1a2(name)
        _0x19f()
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
        local _0x1a3 = _0x1a0(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x1a3.Enabled = true
        _0x1a3.Saturation = 0.2
        _0x1a3.Contrast = 0.12
        local _0x1a4 = _0x1a0(_d("58nKysjgw8PAxtE="), _d("68rTxOfJysrI"))
        _0x1a4.Enabled = true
        _0x1a4.Intensity, _0x1a4.Size, _0x1a4.Threshold = 0.25, 24, 1.1
    end

    local function _0x1a5()
        if _0x19d.snapshot then
            for _0x100, _0x23 in pairs(_0x19d.snapshot) do
                pcall(function() Lighting[_0x100] = _0x23 end)
            end
            _0x19d.snapshot = nil
        end
        local _0x1a6 = Lighting:FindFirstChild(_d("68rTxOnKxsTJ5NHIytbVzcDXwA=="))
        if _0x1a6 then _0x1a6:Destroy() end
        if _0x19d.atmosphere then
            local _0x49 = Lighting:FindFirstChildOfClass(_d("5NHIytbVzcDXwA=="))
            if _0x49 then _0x49:Destroy() end
            _0x19d.atmosphere.Parent = Lighting
            _0x19d.atmosphere = nil
        end
        for _0x55, name in _0x19e do
            local _0x1f = Lighting:FindFirstChild(name)
            if _0x1f then _0x1f:Destroy() end
        end
        _0xae.InterfaceBrightness(1.2, true)
        _0xae.InterfaceExposure(-0.2, true)
        _0xae.InterfaceFog(0.25, true)
        _0xae.InterfaceBloom(0.25, true)
        _0xae.InterfaceBlur(0, true)
        _0xae.InterfaceSaturation(0.15, true)
        _0xae.InterfaceContrast(0.1, true)
        _0xd2(_d("dT51G3UfdRV1HnQpdRh0LnUQhXQodCF0IXUQdR90J3QuhXQkdRR0JXUbdC11EHUYdC4="), _d("zMvDyg=="))
    end

    _0x141(_0x140(_0x136, _d("dT51O3U/dTV1PnUJdTh1DnUwhXU6dQV1MHUEdTB1B3UO")), _d("dQh0J3UdhXUddRJ1GXUQdRh1EHUYdR10KoV1G3QndRh1G3QkdCp0J3QkdCqFdCd1G3UedCl1H3UbhXUfhXQndRd1G3UQdRl0JoV1H3UedR11EHUYdCd0JouFdTt1GHUdhXUYdRCFdRl1EHUYdCp0K3QnhXQkdRB0JXUXdRB0JXUYdC51EIV1GHUVdCR0J3QldRt1HHUfdR2FdR2FdRh1EIV1FnUVdCV1FXUYdCd1HXQldCZ0K3QnhXUbdRF1HXUYdRV1H3UbdRd0LnUchXUXdR11EYV1EXQldCZ1FnUddRmFdR11FnQldRt1H3UVdRmL"))
    local _0x1a7 = _0x140(_0x136, _d("dQR1B3U9dT51PYV1O3U/dQV1BnUzdTB1OHU9dQo="))
    _0x168(_0x1a7, {
        { _d("4eT37g=="), function() _0x1a2(_d("4eT37g==")) end, _d("1dfMyMTX3A==") },
        { _d("6+zi7fE="), function() _0x1a2(_d("6+zi7fE=")) end, _d("ws3K1tE=") },
    })
    _0x168(_0x1a7, {
        { _d("5vzn4Pf18Ovu"), function() _0x1a2(_d("5vzn4Pc=")) end, _d("ws3K1tE=") },
        { _d("9vXk5uA="), function() _0x1a2(_d("9vXk5uA=")) end, _d("ws3K1tE=") },
    })
    _0x167(_0x1a7, _d("dQR1NHUFdTt1BHU9dQd1CYV1PnU7dT91NXU+dQl1OHUOdTyFdTd1PXUx"), _0x1a5, _d("ws3K1tE="))

    local _0x1a8 = _0x140(_0x136, _d("dQR1N3UwdQeFdT2FdTh1MHU0dTs="))
    _0x152(_0x1a8, _d("dQp0JXUfdRt0JHQndCmFdRt1H3QldCZ1E3UQdRh1HXQq"), _d("7MvRwNfDxMbA59fMws3Ry8DW1g=="), 0, 5, function(_0x56)
        _0x19f(); Lighting.Brightness = _0x56
    end, 0.05)
    _0x152(_0x1a8, _d("dQh1H3QkdRp1G3USdR10I3UddCo="), _d("7MvRwNfDxMbA4N3VytbQ18A="), -2, 2, function(_0x56)
        _0x19f(); Lighting.ExposureCompensation = _0x56
    end, 0.05)
    _0x152(_0x1a8, _d("dTp1HnUbdCd1GHUbdCR0J3QphXUVdCd1GXUbdCR0IXUQdCV0Lg=="), _d("7MvRwNfDxMbA48rC"), 0, 1, function(_0x56)
        _0x19f(); atmosphere().Density = _0x56
    end, 0.01)

    local _0x1a9 = _0x140(_0x136, _d("dTp1O3UEdQd1O3U0dQV1NXU0dTt1B3U/dTU="))
    _0x152(_0x1a9, _d("58nKysiFRyUxhXQkdRd1EHQidRB1GHUddRA="), _d("7MvRwNfDxMbA58nKysg="), 0, 3, function(_0x56)
        local _0x1f = _0x1a0(_d("58nKysjgw8PAxtE="), _d("68rTxOfJysrI"))
        _0x1f.Enabled = _0x56 > 0; _0x1f.Intensity = _0x56; _0x1f.Size = 24; _0x1f.Threshold = 1
    end, 0.05)
    _0x152(_0x1a9, _d("58nQ14VHJTGFdCV1FXUSdRl0LnQndR11EA=="), _d("7MvRwNfDxMbA58nQ1w=="), 0, 56, function(_0x56)
        local _0x1f = _0x1a0(_d("58nQ1+DDw8DG0Q=="), _d("68rTxOfJ0Nc="))
        _0x1f.Enabled = _0x56 > 0; _0x1f.Size = _0x56
    end, 1)
    _0x152(_0x1a9, _d("dTh1FXQkdC50LHUQdRh1GHUbdCR0J3QphXQjdRd1EHQndRU="), _d("7MvRwNfDxMbA9sTR0NfE0czKyw=="), -1, 1, function(_0x56)
        local _0x1f = _0x1a0(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x1f.Enabled = true; _0x1f.Saturation = _0x56
    end, 0.05)
    _0x152(_0x1a9, _d("dT91G3UYdCd0JXUVdCR0J3UYdRt0JHQndCk="), _d("7MvRwNfDxMbA5srL0dfE1tE="), -1, 1, function(_0x56)
        local _0x1f = _0x1a0(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x1f.Enabled = true; _0x1f.Contrast = _0x56
    end, 0.05)
    _0x144(_0x1a9, _d("dT50JnQidR2FdCR1G3UedRh0I3UV"), _d("68rTxPbQy/fE3Nbgy8THycDB"), { desc = _d("dT51G3UfdRV1HnQpdRh0LnUchfbQy/fE3Nbgw8PAxtE=") }, function(_0x56)
        local _0x1f = _0x1a0(_d("9tDL98Tc1uDDw8DG0Q=="), _d("68rTxPbQy/fE3NY="))
        _0x1f.Enabled = _0x56; _0x1f.Intensity = 0.08; _0x1f.Spread = 0.8
    end)

    local _0x1aa = _0x140(_0x136, _d("dTd1NXUzdTh1Ow=="))
    _0x141(_0x1aa, _d("dTh1FXQkdCd0JXUbdRx1H3UdhXUYdRCFdRp1G3URdRl1EHUYdCp0K3QnhXUddRZ0JXUbdRd0LnUQhXUadCV1FXUXdRWFdR2FdRh1EIV1GnUQdCV1EHUZdRB0LHUVdCt0J4V1EXQldCZ1FnUddCCFdR11FnQldRt1H3UbdReLhXU4dRB1H3UbdCd1G3QldC51EIV0KHQhdCF1EHUfdCd0LoV1EnUVdRd1HXQkdCp0J4V1G3QnhXUWdCV1FXQhdR11H3UdiYV0J3UddRp1FYV1G3QkdRd1EHQsdRB1GHUddCqFdR2FdRt1FnQldRV1GHUddCJ1EHUYdR11HIV1H3UedR11EHUYdCd1FYuFdTp0JXUdhXUXdC50IHUbdRF1EIV1HXUShXUddRZ0JXQuhffKx8nK3YV1F3UbdCR0JHQndRV1GHUbdRd1HXQnhXUddCR0IHUbdRF1GHUbdRCFdRt1H3QldCZ1E3UQdRh1HXUQiw=="))
end




do
    local _0x136 = _0x135(_d("xsrIx8TR"))
    local _0x1ab = _0x140(_0x136, _d("dTV1N3UHdTt1OXU1dQd1PXUCdTB1BHU/dTt1MIV1PnUwdQJ1MHU4dT11MA=="))
    _0x141(_0x1ab, _d("dTp0JXUdhXUadRt0J3UQdCV1EIXt9YV1GnUVdRh1EHUedCmFdRp1G3UadCV1G3UUdCZ1EHQnhXUVdR90J3UddRd1HXQldRt1F3UVdCd0KYV1HnUQdCJ1EHUUdRh0LnUchfHKysmJhXUfdRt0J3UbdCV0LnUchXQmdRN1EIV1GHUVdCB1G3URdR10J3QkdCqFdReFdCd1F3UbdDR1GYXnxMbO1cTGzoV1HXUedR2FdRp1EHQldCR1G3UYdRV1E3UQi4V1MHQkdR51HYV1HXUWdCV1FYV1HnUQdCJ1HXQnhXQndRt1HnQpdR91G4V0InUQdCV1EHUShXQkdRB0JXUXdRB0JXUYdCZ0K4V1HnUbdRZ1HXUfdCaJhXQldRB0LXUQdRh1HXUQhXUbdCR0J3UVdDR0J3QkdCqFdRJ1FYV0JHUQdCV1F3UQdCV1G3UZiw=="))

    local _0x1ac = false
    local _0x1ad = 0
    local function _0x1ae()
        local _0x1af = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
        local _0x1b0 = { _0x83(), _0x1af }
        for _0x55, _0x1b1 in _0x1b0 do
            if _0x1b1 then
                for _0x55, _0x1b2 in _0x1b1:GetChildren() do
                    if _0x1b2:IsA(_d("8crKyQ==")) then
                        local _0x45 = string.lower(_0x1b2.Name)
                        if string.find(_0x45, _d("zcDEyQ==")) or string.find(_0x45, _d("yMDB")) or string.find(_0x45, _d("x8TLwcTCwA=="))
                            or string.find(_0x45, _d("1crRzMrL")) or string.find(_0x45, _d("hXUVdRp0Jw==")) or string.find(_0x45, _d("dRR1HXUYdCc="))
                            or string.find(_0x45, _d("dR51EHQi")) then
                            return _0x1b2
                        end
                    end
                end
            end
        end
        return nil
    end

    local function _0x1b3()
        if not _0x9e.AutoUseHealing or _0x1ac or os.clock() - _0x1ad < 1.2 then return end
        local _0xe7 = _0x84()
        if not _0xe7 or _0xe7.Health <= 0 or _0xe7.Health >= _0xe7.MaxHealth then return end
        local _0x1b4 = _0x1ae()
        if not _0x1b4 then return end
        _0x1ad = os.clock()
        _0x1ac = true
        task.spawn(function()
            pcall(function()
                local _0x1b5 = _0x83()
                local _0x1af = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
                if _0x1b5 and _0x1b4.Parent == _0x1af then
                    local _0x1b6 = _0x1b5:FindFirstChildOfClass(_d("7dDIxMvKzME="))
                    if _0x1b6 then _0x1b6:EquipTool(_0x1b4) end
                end
                task.wait(0.12)
                if _0x1b4.Parent then _0x1b4:Activate() end
            end)
            task.wait(0.45)
            _0x1ac = false
        end)
    end

    _0x144(_0x1ab, _d("dTV1F3QndRt1HXQkdRp1G3UedCl1EnUbdRd1FXUYdR11EIV1FXUadCd1EHQidRB1Hw=="), _d("5NDRyvDWwO3AxMnMy8I="), { desc = _d("dTp0JXUbdRR0JnUQdCeFdR51EHQidR10J3QpdCR0KoV1GnQldR2FdRp1G3UedCZ0InUQdRh1HXUdhXQmdCV1G3UYdRU=") })
    _0x167(_0x1ab, _d("dT11BHU6dTt1PnUJdTJ1O3U3dTV1B3UJhXU+dTB1AnUwdTR1OHUOdTyFdTp1BXUwdTF1OXUwdQc="), function()
        _0x1ad = 0
        _0x1b3()
        _0xd2(_0x1ae() and _d("dTp1G3UadC50J3UfdRWFdR10JHUadRt1HnQpdRJ1G3UXdRV0J3QphXUedRB0InUQdRR1GHQudRyFdRp0JXUQdRF1GXUQdCc=") or _d("dT51EHQidRB1FHUYdC51HIXxysrJhXUXhXUddRh1F3UQdRh0J3UVdCV1EIV1GHUQhXUYdRV1HHURdRB1GA=="), _d("zMvDyg=="))
    end, _d("ws3K1tE="))

    local _0x1b7 = _0x140(_0x136, _d("dT51BnUCdQ11MHUwhXUxdTt1BHUHdQZ1OnU4dTt1MIV1O3UFdQZ1M3U9dTA="))
    _0x141(_0x1b7, _d("dTV1F3QndRt1F3QudRR1G3QlhXUddCx1EHQnhXUbdCV0JnUTdR11EIV0J3UbdR50KXUfdRuFdCR0JXUQdRF1HYXxysrJiYV0JnUTdRCFdRd0LnURdRV1GHUYdC50IIV0J3UQdRR1EIV1HXUWdCV1G3Uci4V1O3UYhXUYdRCFdRl1G3UTdRB0J4V1F3QudRF1FXQndCmFdRt0JXQmdRN1HXUQhXUddRKFdCR1EHQldRd1EHQldRh1G3UWdRuFdCB0JXUVdRh1HXUedR10LHUVhXUddR51HYV1GnUbdRd0LnQkdR10J3QphXQmdCV1G3UYhXUYdRWFdCR1EHQldRd1EHQldRCL"))

    local function _0x1b8(_0x1b4)
        local _0x1b9 = 0
        for _0x55, _0x20 in { _d("4cTIxMLA"), _d("4cTIxMLA9cDX9s3K0Q=="), _d("9crSwNc="), _d("8sDE1crL6cDTwMk="), _d("6cDTwMk=") } do
            local _0x23 = _0x1b4:GetAttribute(_0x20)
            if typeof(_0x23) == _d("y9DIx8DX") then _0x1b9 += _0x23 * 100 end
        end
        local _0x45 = string.lower(_0x1b4.Name)
        local _0x1ba = { _d("yNzRzczG"), _d("ycDCwMvBxNfc"), _d("0MnRzMjE0cA="), _d("wsrB"), _d("wczTzMvA"), _d("wNXMxg=="), _d("18TXwA=="), _d("xsrIyMrL") }
        for _0x37, _0x1bb in _0x1ba do
            if string.find(_0x45, _0x1bb) then _0x1b9 += (#_0x1ba - _0x37 + 1) * 1000; break end
        end
        local _0x25 = string.match(_0x45, _d("gMGO"))
        if _0x25 then _0x1b9 += _0x1d(_0x25) or 0 end
        return _0x1b9
    end

    local function _0x1bc()
        local _0x1af = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
        local _0x1b5 = _0x83()
        local _0xe7 = _0x84()
        if not _0xe7 then _0xd2(_d("dTp1EHQldCR1G3UYdRV1E4V1EHQsdDSFdRh1EIV1FnUbdCd1G3UX"), _d("0sTXyw==")); return false end
        local _0x1bd, _0x1be = nil, -math.huge
        for _0x55, _0x1b1 in { _0x1af, _0x1b5 } do
            if _0x1b1 then
                for _0x55, _0x1b2 in _0x1b1:GetChildren() do
                    if _0x1b2:IsA(_d("8crKyQ==")) then
                        local _0x45 = string.lower(_0x1b2.Name)
                        local _0x1bf = _0x1b2:GetAttribute(_d("4cTIxMLA")) ~= nil or _0x1b2:GetAttribute(_d("4cTIxMLA9cDX9s3K0Q==")) ~= nil
                            or string.find(_0x45, _d("1tLK18E=")) or string.find(_0x45, _d("wtDL")) or string.find(_0x45, _d("18zDycA="))
                            or string.find(_0x45, _d("x8rS")) or string.find(_0x45, _d("0sDE1crL")) or string.find(_0x45, _d("dRl1EHQi"))
                            or string.find(_0x45, _d("dRp1HXQkdCc=")) or string.find(_0x45, _d("dCV0JnUT"))
                        if _0x1bf then
                            local _0x1b9 = _0x1b8(_0x1b2)
                            if _0x1b9 > _0x1be then _0x1bd, _0x1be = _0x1b2, _0x1b9 end
                        end
                    end
                end
            end
        end
        if not _0x1bd then _0xd2(_d("dTt0JXQmdRN1HXUQhXUXhXUddRh1F3UQdRh0J3UVdCV1EIV1GHUQhXUYdRV1HHURdRB1GHUb"), _d("0sTXyw==")); return false end
        pcall(function() _0xe7:EquipTool(_0x1bd) end)
        _0xd2(_d("dQh1H3UddRp1HXQldRt1F3UVdRh1G4V1EXUbdCR0J3QmdRp1GHUbdRCFdRt0JXQmdRN1HXUQn4U=") .. _0x1bd.Name, _d("1tDGxsDW1g=="))
        return true
    end

    _0x144(_0x1b7, _d("dTV1F3QndRt0KHUfdR11GnUddCV1G3UXdRV0J3QphXUedCZ0InQtdRB1EIV1EXUbdCR0J3QmdRp1GHUbdRA="), _d("5NDRyuDU0MzV58DW0Q=="), { desc = _d("dTp0JXUdhXUadRt0KnUXdR51EHUYdR11HYXxysrJhXUXdC51FHUddCV1FXUQdCeFdR50JnQidC11HXUchXUadRuFdRV0J3QldR11FHQmdCd1FXUZinUYdRV1EnUXdRV1GHUddCs=") })
    _0x167(_0x1b7, _d("dQh1P3U9dTp1PXUFdTt1N3U1dQd1CYV1PnUGdQJ1DXUwdTCFdQR1MHU8dQJ1NXUE"), _0x1bc, _d("1dfMyMTX3A=="))

    local _0x1aa = _0x140(_0x136, _d("dTt1NnUFdTV1OHU9dQJ1MHU4dT11CoV1P3U+dT11MHU4dQd1NQ=="))
    _0x141(_0x1aa, _d("dTl1FnUYdRt1F3UQdRh1GHUbhXUXdRt0JHQkdCd1FXUYdRt1F3UddCd0KYXt9YV1HXUedR2FdRp1G3UedCZ0InUddCd0KYV0JHUVdRl1G3UQhXQkdR11HnQpdRh1G3UQhXUbdCV0JnUTdR11EIV1GHUVdRp0JXQqdRl0JnQrhXUddRKF9srJxNfEhXUYdRB1HnQpdRJ0KoV1FnUVdCV1FXUYdCd1HXQldRt1F3UVdRh1GHUbn4V1EnURdRt0JXUbdRd0KXUQiYV0JnQldRt1GIV1HYV1HXUYdRd1EHUYdCd1FXQldCmFdRt1FHQudCJ1GHUbhXUfdRt1GHQndCV1G3UedR10JXQmdRB0J4V0JHUQdCV1F3UQdCWFdR11FnQldC6LhXUIdCd1HYV1GnUQdCV1EHUfdR50K3QidRV0J3UQdR51HYV1HXQkdRp1G3UedCl1EnQmdCt0J4V0J3UbdR50KXUfdRuFdR51EHQidRB1FHUYdC51EIV1GnQldRB1EXUZdRB0J3QuhXUdhXUbdCV0JnUTdR11EImFdR91G3QndRt0JXQudRCFdR11FnQldRWFdCZ1E3UQhXUXdC51EXUVdR51FYV0J3UXdRt1EHUZdCaFdRp1EHQldCR1G3UYdRV1E3Qmiw=="))

    local function _0x1c0(_0x1b5)
        local _0xe7 = _0x1b5:WaitForChild(_d("7dDIxMvKzME="), 8)
        if not _0xe7 then return end
        local _0x1c1 = _0xe7.Health
        _0xe7.HealthChanged:Connect(function(_0x1c2)
            if _0x1c2 < _0x1c1 then _0x1b3() end
            _0x1c1 = _0x1c2
        end)
        if _0x9e.AutoEquipBest then task.delay(0.5, _0x1bc) end
    end
    if _0x3.Character then task.spawn(_0x1c0, _0x3.Character) end
    _0x3.CharacterAdded:Connect(_0x1c0)

    _0x3:WaitForChild(_d("58TGztXExs4=")).ChildAdded:Connect(function(_0x9)
        if _0x9e.AutoEquipBest and _0x9:IsA(_d("8crKyQ==")) then task.delay(0.2, _0x1bc) end
    end)
end




do
    local _0x136 = _0x135(_d("xMzI0cDW0Q=="))
    local _0x1c3 = _0x140(_0x136, _d("dTd1DnU0dTt1BYV1PXU2dQV1O3U/dTWFdTF1PnUKhXU4dTV1NHU+dQt1MXUwdTh1PXUK"))
    _0x141(_0x1c3, _d("dTd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYmFdCJ0J3UbdRR0LoV1GnUbdCR1GXUbdCd0JXUQdCd0KYV1EHUWdRuFdRp1EHQldCR1G3UYdRV1E3UVhXUdhXUddRh0IXUbdCV1GXUVdCN1HXQri4V1P3UVdRl1EHQldRWFdCd1G3UedCl1H3UbhXUadRB0JXUQdR91HnQrdCJ1FXUQdCd0JHQqhXUXhXQldRB1E3UddRmFdRh1FXUUdR50K3URdRB1GHUddCqL"))
    local _0x1c4 = _0x141(_0x1c3, _d("dQN1EHUedCmfhXUYdRCFdRd0LnUUdCV1FXUYdRU="))
    local _0x1c5 = _0x141(_0x1c3, _d(""))
    local _0x1c6 = _0x6d(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xcb = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xd8 = _0x82(),
        Parent = _0x1c3,
    }, { _0x6d(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })

    local function _0x1c7()
        for _0x55, _0x9 in _0x1c6:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then _0x9:Destroy() end
        end
        local _0x9d = Players:GetPlayers()
        table.sort(_0x9d, function(_0x195, _0x7a)
            return string.lower(_0x195.DisplayName) < string.lower(_0x7a.DisplayName)
        end)
        local _0x1c8 = 0
        for _0x55, _0x96 in _0x9d do
            if _0x96 ~= _0x3 then
                _0x1c8 += 1
                local _0x149 = _0x6d(_d("49fEyMA="), {
                    Size = UDim2.new(1, 0, 0, 42),
                    BackgroundColor3 = _0x62.Item,
                    BackgroundTransparency = 0.3,
                    _0xd8 = _0x1c8,
                    Parent = _0x1c6,
                }, { _0x72(8) })
                _0x6d(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(10, 0),
                    Size = UDim2.new(1, -112, 1, 0),
                    BackgroundTransparency = 1,
                    _0x66 = _0x96.DisplayName .. _d("hYWN5Q==") .. _0x96.Name .. _d("jA=="),
                    TextColor3 = _0x62.Text,
                    _0xcd = Enum.Font.GothamMedium,
                    _0xce = 12,
                    _0xcf = Enum.TextXAlignment.Left,
                    _0xd9 = Enum.TextTruncate.AtEnd,
                    Parent = _0x149,
                })
                _0x16a(_0x149, _0xde.target == _0x96 and _d("dQR1B3U7dTo=") or _d("dQR1OXU7dQd1BXUwdQd1CQ=="), 7, 92, _0xde.target == _0x96 and _d("1dfMyMTX3A==") or _d("ws3K1tE="), function()
                    _0xde.toggle(_0x96)
                    _0x1c7()
                end)
            end
        end
        _0x1c5.Text = _0x1c8 == 0 and _d("dTh1FYV0JHUQdCV1F3UQdCV1EIV1GnUbdR91FYV1GHUQdCeFdRF0JXQmdRZ1HXQghXUddRZ0JXUbdR91G3UXiw==") or _d("")
    end
    _0x1c7()
    Players.PlayerAdded:Connect(function() task.defer(_0x1c7) end)
    Players.PlayerRemoving:Connect(function() task.defer(_0x1c7) end)

    local _0x1c9 = _0x140(_0x136, _d("dTd1PXUydQZ1NXU+dQl1OHUOdTyFdQV1NXUxdT11BnUE"))
    _0x144(_0x1c9, _d("dTp1G3UfdRV1EnQudRd1FXQndCmFdR90JXQmdRaFdRd1G3UfdCV0JnUWhXUadCV1HXQjdRB1HnUV"), _d("5MzI5szXxsnA"), { desc = _d("dQd1G3UedCl1H3UbhXUWdCV1FXQhdR10InUQdCR1H3UddRyFdR11GHURdR11H3UVdCd1G3Ql") }, function(_0x56)
        _0xc8.Visible = _0x56
    end)
    _0x152(_0x1c9, _d("dQV1FXURdR10JnQkhXUfdCV0JnUWdRWFjXUadR11H3QkdRB1HnUdjA=="), _d("5MzI98TBzNDW"), 40, 500, function(_0x56)
        _0xc8.Size = UDim2.fromOffset(_0x56 * 2, _0x56 * 2)
    end)
    _0x141(_0x1c9, _d("dT90JXQmdRaFdRh1EIV1G3QndCR1HnUQdRN1HXUXdRV1EHQnhXUddRZ0JXUbdR91G3UXiYV1GHUQhXUZdRB1GHQqdRB0J4V1GHUVdRp0JXUVdRd1HnUQdRh1HXUQhXUfdRV1GXUQdCV0LoV1HYV1GHUQhXUXdC51GnUbdR51GHQqdRB0J4V1FXUXdCd1G3UZdRV0J3UddCJ1EHQkdR91G3UQhXUYdRV1F3UQdRF1EHUYdR11EIs="))

    RunService.Heartbeat:Connect(function()
        local target = _0xde.target
        if target and target.Parent == Players then
            local _0x8d = target.Character
            local _0xe7 = _0x8d and _0x8d:FindFirstChildOfClass(_d("7dDIxMvKzME="))
            local _0xed = _0x8d and _0x8d:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
            local _0xfa = _0x85()
            local dist = (_0xed and _0xfa) and math.floor((_0xed.Position - _0xfa.Position).Magnitude) or nil
            _0x1c4.Text = string.format(_d("dQN1EHUedCmfhYDWhY3lgNaM+ct1MnURdRt0JXUbdRd0KXUQn4WA1vnLdTF1HXQkdCd1FXUYdCN1HXQqn4WA1g=="), target.DisplayName, target.Name, _0xe7 and (math.floor(_0xe7.Health) .. _d("hYqF") .. math.floor(_0xe7.MaxHealth)) or _d("dRh1EHQnhXURdRV1GHUYdC50IA=="), dist and (dist .. _d("hXUZ")) or _d("dRh1EHQnhXURdRV1GHUYdC50IA=="))
        else
            _0x1c4.Text = _d("dQN1EHUedCmfhXUYdRCFdRd0LnUUdCV1FXUYdRU=")
        end
    end)
end




do
    local _0x136 = _0x135(_d("0crKydY="))

    
    local _0x1ca = _0x140(_0x136, _d("dT11OHUEdTp1MHU/dQd1O3UFhXU7dTR1D3UwdT91B3U7dTc="))
    _0x144(_0x1ca, _d("dT11GHQkdRp1EHUfdCd1G3Ql"), _d("7MvW1cDG0crX"), { desc = _d("dT91HnUddR+FdRp1G4V1G3UUdC91EHUfdCd0JoV1F4V1GXUddCV1EA==") }, function(_0x56)
        if not _0x56 then
            _0xdf.select(nil)
        end
    end)
    local _0x1cb = _0x141(_0x1ca, _d("dTd1H3UedCt0InUdhXUddRh0JHUadRB1H3QndRt0JYV1HYV1H3UedR11H3UYdR2FdRp1G4V1HnQrdRR1G3UZdCaFdRt1FHQvdRB1H3QndCaL"))
    local _0x55, _0x1cc = _0x176(_0x1ca, _d("dTp0JnQndCmFdReF4N3VycrXwNeFjebq9fyJhXUSdRV0J3UQdRmF5tHXyY7mjA=="), function()
        local part = _0xdf.part
        return part and part:GetFullName() or _d("")
    end)
    _0x168(_0x1ca, {
        {
            _d("dQd1OoV1P4V1O3U0dQ91MHU/dQd1Bg=="),
            function()
                _0xdf.teleport()
            end,
        },
        {
            _d("dQR1P3UFdQ51B3UJ"),
            function()
                _0xdf.hide()
            end,
        },
        {
            _d("dTd1MHUFdTh1BnUHdQk="),
            function()
                _0xdf.restore()
            end,
        },
    })
    _0xb0.inspectInfo = function(part)
        if not part then
            _0x1cb.Text = _d("dTd1H3UedCt0InUdhXUddRh0JHUadRB1H3QndRt0JYV1HYV1H3UedR11H3UYdR2FdRp1G4V1HnQrdRR1G3UZdCaFdRt1FHQvdRB1H3QndCaL")
            _0x1cc()
            return
        end
        local lines = {
            _d("dT11GXQqn4U=") .. part.Name,
            _d("dT91HnUVdCR0JJ+F") .. part.ClassName,
        }
        if part:IsA(_d("58TWwPXE19E=")) then
            table.insert(lines, _d("dQV1FXUSdRl1EHQln4U=") .. _0x8e(part.Size))
            table.insert(lines, _d("dTp1G3USdR10I3UddCqfhQ==") .. _0x8e(part.Position))
            table.insert(lines, _d("dTl1FXQndRB0JXUddRV1Hp+F") .. part.Material.Name)
            table.insert(lines, _d("5MvGzcrXwMGfhQ==") .. _0x11(part.Anchored) .. _d("hYWF5sTL5srJyczBwJ+F") .. _0x11(part.CanCollide))
            table.insert(lines, _d("dTp0JXUbdRJ0JXUVdCJ1GHUbdCR0J3Qpn4U=") .. string.format(_d("gIuXww=="), part.Transparency))
        end
        _0x1cb.Text = table.concat(lines, _d("+cs="))
        _0x1cc()
    end

    
    local _0x1cd = _0x140(_0x136, _d("dQh1P3UFdTV1OIV1PYV1P3U1dTl1MHUFdTU="))
    _0x144(_0x1cd, _d("7fDh"), _d("7fDh"), { desc = _d("dTp1G3USdR10I3UddCqJhXQkdR91G3QldRt0JHQndCmJheP19omFdRp1HXUYdRY=") }, function(_0x56)
        _0xca.Visible = _0x56
    end)
    _0x152(_0x1cd, _d("dTl1FXUfdCSLhXUbdCd1EXUVdR51EHUYdR11EIV1H3UVdRl1EHQldC4="), _d("5sTI6MTd/8rKyA=="), 10, 1000, function(_0x56)
        _0x3.CameraMaxZoomDistance = _0x56
    end)

    
    local _0x1ce = _0x140(_0x136, _d("dQR1MHUFdTd1MHUF"))
    local _0x1cf = _0x179(_0x1ce, _d("dT11FnQldRU="))
    local _0x1d0 = _0x179(_0x1ce, _d("9cnExsDswQ=="))
    local _0x1d1 = _0x179(_0x1ce, _d("dTd1EHQldCR1HXQqhXUZdRB0JHQndRU="))
    local _0x1d2 = _0x179(_0x1ce, _d("dT11FnQldRt1H3UbdRc="))
    local _0x1d3 = _0x179(_0x1ce, _d("dQR1EHQldRd1EHQlhXQldRV1FHUbdCd1FXUQdCc="))
    local _0x1d4 = _0x179(_0x1ce, _d("dTp1HXUYdRY="))
    _0x176(_0x1ce, _d("78rH7MGFjezhhXQkdRB0JXUXdRB0JXUVjA=="), function()
        return game.JobId ~= _d("") and game.JobId or _d("9tHQwczK")
    end)
    _0x168(_0x1ce, {
        { _d("dTp1MHUFdTB1MnU1dTx1B3U9"), _0xe0.rejoin },
        { _d("dTh1O3U3dQ51PIV1BHUwdQV1N3UwdQU="), _0xe0.newServer, _d("wcTLwsDX") },
    })

    _0x1d0.Text = _0x11(game.PlaceId)
    task.spawn(function()
        local _0x39, _0x1d5 = pcall(function()
            return MarketplaceService:GetProductInfo(game.PlaceId)
        end)
        _0x1cf.Text = (_0x39 and _0x1d5 and _0x1d5.Name) or _d("9tHQwczKhYqFdRh1EIV1G3UadCZ1FHUedR11H3UbdRd1FXUYdRs=")
    end)

    _0xb0.serverRefresh = function()
        _0x1d1.Text = _0x11(game.PlaceVersion)
        _0x1d2.Text = #Players:GetPlayers() .. _d("hYqF") .. Players.MaxPlayers
        _0x1d3.Text = _0x8f(workspace.DistributedGameTime)
        _0x1d4.Text = _0xbf.ping .. _d("hcjW")
    end
    _0xb0.serverRefresh()
end




do
    local _0x136 = _0x135(_d("xsrL1srJwA=="))
    _0xda.page = _0x136

    local _0x4c = _0x140(_0x136, _d("dT91O3U5dTV1OHUxdQ4="))
    _0x141(_0x4c, _d("dTd1F3UQdRF1HYV1H3UbdRl1FXUYdRF0JoV1HYV1GHUVdRN1GXUdheDL0cDXi4V1BHUadR10JHUbdR+FdRd0JHUQdCCFdR91G3UZdRV1GHURn4XNwMnV"))
    _0x16d(_0x4c, _d("dRh1FXUadCV1HXUZdRB0JZ+F1tXAwMGFkJU="), _d("dTd1DnU6dTt1PnU4dT11B3UJ"), function(text)
        if _0xda.run then
            _0xda.run(text)
        end
    end, { refocus = true })

    local _0x1d6 = _0x140(_0x136, _d("dTd1DnU3dTt1MQ=="))
    _0xda.label = _0x6d(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xcb = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0x66 = _d(""),
        _0x1d7 = true,
        _0x143 = true,
        TextColor3 = _0x62.Sub,
        _0xcd = Enum.Font.Code,
        _0xce = 12,
        _0xcf = Enum.TextXAlignment.Left,
        _0xd0 = Enum.TextYAlignment.Top,
        _0xd8 = _0x82(),
        Parent = _0x1d6,
    })
end




do
    local _0x136 = _0x135(_d("1sDR0czLwtY="))

    local _0x1d8 = _0x140(_0x136, _d("dTt1AXU7dQV1OXU+dTB1OHU9dTA="))
    _0x17c(_0x1d8)
    _0x152(_0x1d8, _d("dTl1FXQkdC10J3UVdRSFdR11GHQndRB0JXQhdRB1HHQkdRU="), _d("8Oz2xsTJwA=="), 0.7, 1.4, function(_0x56)
        _0x107.Scale = _0x56
        if _0xb0.applyLayout then
            _0xb0.applyLayout()
        end
    end, 0.05)

    local _0x1d9 = _0x140(_0x136, _d("dTZ1O3UFdQp1AnU9dTCFdT91PnU1dTd1PXUNdT2FjXUYdRV1E3UZdR2FdRh1FYV0JHQndCV1G3UfdCaM"))
    _0x17a(_0x1d9, _d("dTt0J3UfdCV0LnQndCmFioV1EnUVdR90JXQudCd0KYV1GXUQdRh0Kw=="), _d("6MDL0A=="))
    _0x17a(_0x1d9, _d("dTp1G3UedDR0Jw=="), _d("48nc"))
    _0x17a(_0x1d9, _d("dTh1G3UfdR51HXUa"), _d("68rGyczV"))
    _0x17a(_0x1d9, _d("dQR1F3UbdRR1G3URdRh1FXQqhXUfdRV1GXUQdCV1FQ=="), _d("49fAwMbEyA=="))
    _0x141(
        _0x1d9,
        _d("9tXExsCFioXghYiFdRd1F3UQdCV0IImF5tHXyYWKhfSFiIV1F3UYdR11EomF9s3Mw9GFiIV0JnQkdR91G3QldRB1GHUddRCFdR91FXUZdRB0JXQu+cvm0dfJhY6FdR91HnUddR+FiIV0J3UQdR51EHUadRt0JXQnhY3myczGzoXx9Yz5y3UydRh1FXQidRB1GHUddRCFdRp1G3UedRJ0JnUYdR91FYV1GXUbdRN1GHUbhXUXdRp1HXQkdRV0J3QphXQldCZ1H3UVdRl1HQ==")
    )

    local _0x1da = _0x140(_0x136, _d("dQZ1B3U9dT51PXUHdQ4="))
    _0x144(_0x1da, _d("dTV1GHQndR2IdTV1AXU/"), _d("5MvRzOTj7g=="), { desc = _d("dTh1EIV1EXUVdDR0J4V1H3UddR91GHQmdCd0KYV1EnUVhXUUdRB1EnURdRB1HHQkdCd1F3UddRA=") })
    _0x168(_0x1da, {
        {
            _d("dQR1B3U7dTqFdTh1NXU0dT51C3UxdTB1OHU9dTA="),
            function()
                _0xde.stop()
                _0xd2(_d("dT91FXUZdRB0JXUVhXUXdRt1EnUXdCV1FXQsdRB1GHUV"), _d("zMvDyg=="))
            end,
        },
        {
            _d("dTd1O3UydQV1O3UxdT11B3UJ"),
            function()
                _0xe0.respawn()
            end,
        },
    })
    _0x167(_0x1da, _d("dQR1P3UFdQ51B3UJhXU3dQR1JIXw7IXr6vPk"), function()
        _0x130()
    end, _d("ws3K1tE="))
    _0x141(_0x1da, _d("dQJ0J3UbdRR0LoV1F3UQdCV1GHQmdCd0KYV1HXUYdCd1EHQldCF1EHUcdCSF6+rz5ImFdRh1FXUTdRl1HYX3zMLN0fbNzMPRhY11HXUedR2FdRh1FXUSdRh1FXQidRB1GHUYdCZ0K4V1H3UedRV1F3UddC10JoV1GXUQdRh0K4yL"))
    _0x167(_0x1da, _d("dQR1NHUFdTt1BHU9dQd1CYV1N3UEdTCFdTh1NXUEdQd1BXU7dTx1P3U9"), _0x184, _d("1dfMyMTX3A=="))

    local _0x1db = _0x140(_0x136, _d("dTuFdTp1NXU4dTB1PnU9"))
    _0x141(
        _0x1db,
        _d("5MHIzMuF9cTLwMmF") .. _0xc.Version .. _d("+ct1N3QkdRCFdCF0JnUYdR90I3UddR2FdCV1FXUUdRt0J3UVdCt0J4V1GHUVhXUfdR51HXUQdRh0J3UQhXUdhXUXdR11EXUYdC6FdCd1G3UedCl1H3UbhXQndRB1FHUQi4V1MXUedCqFdRF1EHUcdCR0J3UXdR11HIV1GHUVdRGFdRF0JXQmdRZ1HXUZdR2FdR11FnQldRt1H3UVdRl1HYWNdR91HXUfiYV1FHUVdRiJhXUXdC51EXUVdCJ1FYV1GnQldRB1EXUZdRB0J3UbdReMhXUYdCZ1E3UQdRiFdCR1EHQldRd1EHQldRh0LnUchXQkdR90JXUddRp0J4V0JIV1GnQldRt1F3UQdCV1H3UbdRyFdRp0JXUVdReL")
    )
end




local _0x1dc = {}
local _0x1dd = {}

local function _0x1de(_0x1df, usage, desc, _0xb7)
    table.insert(_0x1dd, { usage = usage, desc = desc })
    for _0x55, _0x45 in _0x1df do
        _0x1dc[_0x45] = _0xb7
    end
end

local function _0x1e0(line)
    line = string.match(line or _d(""), _d("+4DWj42LiIyA1o+B"))
    if line == _d("") then
        return
    end
    _0xba(_d("m4U=") .. _0x92(line), _d("zMvDyg=="))
    local _0x1e1 = {}
    for _0x1e2 in string.gmatch(line, _d("gPaO")) do
        table.insert(_0x1e1, _0x1e2)
    end
    local name = string.lower(table.remove(_0x1e1, 1))
    local _0xb7 = _0x1dc[name]
    if not _0xb7 then
        _0xba(_d("dTh1EHUddRJ1F3UQdCR0J3UYdRV0KoV1H3UbdRl1FXUYdRF1FZ+F") .. _0x92(name) .. _d("i4V1OHUVdRp1HXQtdR2FzcDJ1Q=="), _d("wNfX"))
        return
    end
    local _0x39, _0x1e3 = pcall(_0xb7, _0x1e1)
    if not _0x39 then
        _0xba(_d("dTt0LXUddRR1H3UVn4U=") .. _0x92(_0x1e3), _d("wNfX"))
    end
end
_0xda.run = _0x1e0

local function _0x1e4(_0x20, _0x1e1, _0x4d)
    local _0x1e5 = _0x1e1[1] and string.lower(_0x1e1[1])
    local _0x56
    if _0x1e5 == _d("yss=") or _0x1e5 == _d("lA==") then
        _0x56 = true
    elseif _0x1e5 == _d("ysPD") or _0x1e5 == _d("lQ==") then
        _0x56 = false
    else
        _0x56 = not _0x9e[_0x20]
    end
    _0xad[_0x20](_0x56)
    _0xba(_0x4d .. (_0x56 and _d("n4V1N3U/dT4=") or _d("n4V1N3UOdT91Pg==")), _0x56 and _d("ys4=") or _d("zMvDyg=="))
end

local _0x1e6 = {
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
for _0x55, _0x14 in _0x1e6 do
    _0x1de({ _0x14[1] }, _0x14[1] .. _d("hf7Ky4rKw8P4"), _d("dRp1EHQldRB1H3UedCt0InUddCd0KZ+F") .. _0x14[3], function(_0x1e1)
        _0x1e4(_0x14[2], _0x1e1, _0x14[3])
    end)
end

_0x1de({ _d("zcDJ1Q=="), _d("mg==") }, _d("zcDJ1Q=="), _d("dCR1GnUddCR1G3UfhXUfdRt1GXUVdRh1EQ=="), function()
    for _0x55, _0x16 in _0x1dd do
        _0xba(_0x92(_0x16.usage) .. _d("hYWIhYU=") .. _0x92(_0x16.desc), _d("zMvDyg=="))
    end
end)

_0x1de({ _d("xsnAxNc="), _d("xsnW") }, _d("xsnAxNc="), _d("dRt0InUddCR0J3UddCd0KYV1F3QudRd1G3UR"), function()
    _0xda.lines = {}
    if _0xda.label then
        _0xda.label.Text = _d("")
    end
end)

_0x1de({ _d("w8nc") }, _d("w8nchf50JHUfdRt0JXUbdCR0J3Qp+A=="), _d("dRp1G3UedDR0J4V1F3UfdR6KdRd0LnUfdR6FdR11HnUdhXUSdRV1EXUVdCd0KYV0JHUfdRt0JXUbdCR0J3Qp"), function(_0x1e1)
    local _0x45 = _0x1d(_0x1e1[1])
    if _0x45 then
        _0xae.FlySpeed(_0x45)
        if not _0x9e.Fly then
            _0xad.Fly(true)
        end
        _0xba(_d("dTp1G3UedDR0J5+FdCR1H3UbdCV1G3QkdCd0KYU=") .. _0x9e.FlySpeed, _d("ys4="))
    else
        _0x1e4(_d("48nc"), _0x1e1, _d("dTp1G3UedDR0Jw=="))
    end
end)

local function _0x1e7(_0x1df, _0x20, usage, desc, _0x1e8)
    _0x1de(_0x1df, usage, desc, function(_0x1e1)
        local _0x45 = _0x1d(_0x1e1[1])
        if not _0x45 then
            _0xba(_d("dTh0JnUTdRh1G4V0InUddCR1HnUbi4V1OnQldR11GXUQdCWfhQ==") .. _0x92(usage), _d("wNfX"))
            return
        end
        if _0x1e8 then
            _0x1e8()
        end
        _0xae[_0x20](_0x45)
        _0xba(_0x20 .. _d("hZiF") .. _0x11(_0x9e[_0x20]), _d("ys4="))
    end)
end

local function _0x1e9()
    if not _0x9e.CustomMove then
        _0xad.CustomMove(true, true)
    end
end
_0x1e7({ _d("1tXAwME="), _d("0tY=") }, _d("8sTJzvbVwMDB"), _d("1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV1FHUQdRZ1FQ=="), _0x1e9)
_0x1e7({ _d("z9DI1Q=="), _d("z9U=") }, _d("79DI1fXK0sDX"), _d("z9DI1YWZdCJ1HXQkdR51G5s="), _d("dCR1HXUedRWFdRp0JXQudRN1H3UV"), _0x1e9)
_0x1e7({ _d("wtfE0w=="), _d("wtfE08zR3A==") }, _d("4tfE08zR3A=="), _d("wtfE04WZdCJ1HXQkdR51G5s="), _d("dRZ0JXUVdRd1HXQndRV0I3UddCo="))
_0x1e7({ _d("w8rT") }, _d("4+rz"), _d("w8rThZl0InUddCR1HnUbmw=="), _d("dRp1G3UedRCFdRJ0JXUQdRh1HXQq"))
_0x1e7({ _d("0czIwA==") }, _d("8czIwOrD4cTc"), _d("0czIwIWZlYiXkZs="), _d("dRd0JXUQdRl0KoV0JHQmdCd1G3Uf"))
_0x1e7({ _d("w8nc1tXAwME="), _d("w9Y=") }, _d("48nc9tXAwME="), _d("w8nc1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV1GnUbdR50NHQndRU="))
_0x1e7({ _d("xsTI1tXAwME=") }, _d("49fAwMbEyPbVwMDB"), _d("xsTI1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV0JHUXdRt1FHUbdRF1GHUbdRyFdR91FXUZdRB0JXQu"))
_0x1e7({ _d("38rKyA==") }, _d("5sTI6MTd/8rKyA=="), _d("38rKyIWZdCJ1HXQkdR51G5s="), _d("dRl1FXUfdCSLhXUbdCd1EXUVdR51EHUYdR11EIV1H3UVdRl1EHQldC4="))

_0x1de({ _d("0dU="), _d("0co=") }, _d("0dWFmXUddRZ0JXUbdR+b"), _d("dCd1EHUedRB1GnUbdCV0J4V1H4V1HXUWdCV1G3UfdCaFjXUZdRt1E3UYdRuFdCJ1FXQkdCd0KYV1GHUddR91FYw="), function(_0x1e1)
    local _0x96 = _0x93(_0x1e1[1])
    if not _0x96 then
        _0xba(_d("dT11FnQldRt1H4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
        return
    end
    if _0xdd.toPlayer(_0x96) then
        _0xba(_d("dQd1EHUedRB1GnUbdCV0J4V1H4U=") .. _0x92(_0x96.DisplayName), _d("ys4="))
    else
        _0xba(_d("dQaFdR11FnQldRt1H3UVhXUYdRB0J4V1GnUQdCV0JHUbdRh1FXUTdRU="), _d("wNfX"))
    end
end)

_0x1de({ _d("wsrRyg==") }, _d("wsrRyoXdhdyF3w=="), _d("dCd1EHUedRB1GnUbdCV0J4V1GnUbhXUfdRt1G3QldRF1HXUYdRV0J3UVdRk="), function(_0x1e1)
    local _0x56 = _0x90(table.concat(_0x1e1, _d("hQ==")))
    if not _0x56 then
        _0xba(_d("dQF1G3QldRl1FXQnn4XCytHKhZWFkJWFlQ=="), _d("wNfX"))
        return
    end
    _0xdd.toPos(_0x56)
    _0xba(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x8e(_0x56), _d("ys4="))
end)

_0x1de({ _d("x8TGzg==") }, _d("x8TGzg=="), _d("dRd1EHQldRh0JnQndCl0JHQqhXUYdRWFdRp0JXUbdC11HnQmdCuFdRp1G3USdR10I3UddCs="), function()
    if _0xdd.goBack() then
        _0xba(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
    else
        _0xba(_d("dTh1EHQnhXQkdRt0IHQldRV1GHQ0dRh1GHUbdRyFdRp1G3USdR10I3UddR0="), _d("wNfX"))
    end
end)

_0x1de({ _d("1tXE0ss=") }, _d("1tXE0ss="), _d("dCd1EHUedRB1GnUbdCV0J4V1GHUVhXQkdRp1FXUXdRg="), function()
    if _0xdd.toSpawn() then
        _0xba(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
    else
        _0xba(_d("9tXE0svpysbE0czKy4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
    end
end)

_0x1de({ _d("1crW") }, _d("1crW"), _d("dRp1G3UfdRV1EnUVdCd0KYV0JHUXdRt0K4V1GnUbdRJ1HXQjdR10Kw=="), function()
    local _0xed = _0x85()
    if _0xed then
        _0xba(_d("dTp1G3USdR10I3UddCqfhQ==") .. _0x8e(_0xed.Position), _d("ys4="))
    else
        _0xba(_d("dTh1EHQnhXUadRB0JXQkdRt1GHUVdRN1FQ=="), _d("wNfX"))
    end
end)

_0x1de({ _d("1sTTwA=="), _d("1sDR1crMy9E=") }, _d("1sTTwIWZdRh1FXUSdRd1FXUYdR11EJs="), _d("dCR1G3QgdCV1FXUYdR10J3QphXQndRB1H3QmdCx0JnQrhXUadRt1EnUddCN1HXQr"), function(_0x1e1)
    local _0x39, name = _0xdd.save(table.concat(_0x1e1, _d("hQ==")))
    if _0x39 then
        _0xba(_d("dQd1G3QidR91FYV0JHUbdCB0JXUVdRh1EHUYdRWfhQ==") .. _0x92(name), _d("ys4="))
    else
        _0xba(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV0JHUbdCB0JXUVdRh1HXQndCmFdCd1G3QidR90Jg=="), _d("wNfX"))
    end
end)

_0x1de({ _d("0tU="), _d("1crMy9E=") }, _d("0tWFmXUYdRV1EnUXdRV1GHUddRCb"), _d("dCd1EHUedRB1GnUbdCV0J4V1H4V0JHUbdCB0JXUVdRh0NHUYdRh1G3UchXQndRt0InUfdRA="), function(_0x1e1)
    local _0x15 = _0xdd.find(table.concat(_0x1e1, _d("hQ==")))
    if not _0x15 then
        _0xba(_d("dQd1G3QidR91FYV1GHUQhXUYdRV1HHURdRB1GHUVi4V1BHUadR10JHUbdR+fhdXKzMvR1g=="), _d("wNfX"))
        return
    end
    _0xdd.go(_0x15.cf + Vector3.new(0, 2, 0))
    _0xba(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x92(_0x15.name), _d("ys4="))
end)

_0x1de({ _d("1crMy9HW"), _d("0tXW") }, _d("1crMy9HW"), _d("dCR1GnUddCR1G3UfhXQkdRt0IHQldRV1GHQ0dRh1GHQudCCFdCd1G3QidRB1Hw=="), function()
    if #_0xdd.points == 0 then
        _0xba(_d("dQd1G3QidRB1H4V1GHUQdCc="), _d("zMvDyg=="))
        return
    end
    for _0x37, _0x15 in _0xdd.points do
        _0xba(_0x37 .. _d("i4U=") .. _0x92(_0x15.name) .. _d("hYWN") .. _0x8e(_0x15.cf.Position) .. _d("jA=="), _d("zMvDyg=="))
    end
end)

_0x1de({ _d("08zA0g=="), _d("1tXAxtHE0cA=") }, _d("08zA0oWZdR11FnQldRt1H5s="), _d("dRh1FXUUdR50K3URdRV0J3QphXUSdRWFdR11FnQldRt1H3UbdRk="), function(_0x1e1)
    local _0x96 = _0x93(_0x1e1[1])
    if not _0x96 then
        _0xba(_d("dT11FnQldRt1H4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
        return
    end
    if _0xde.target ~= _0x96 then
        _0xde.toggle(_0x96)
    end
    _0xba(_d("dTh1FXUUdR50K3URdRV0K4V1EnUVhQ==") .. _0x92(_0x96.DisplayName), _d("ys4="))
end)

_0x1de({ _d("0MvTzMDS") }, _d("0MvTzMDS"), _d("dRd1EHQldRh0JnQndCmFdCR1F3UbdCuFdR91FXUZdRB0JXQm"), function()
    _0xde.stop()
    _0xba(_d("dT91FXUZdRB0JXUVhXUXdRt1EnUXdCV1FXQsdRB1GHUV"), _d("ys4="))
end)

_0x1de({ _d("1cnE3MDX1g=="), _d("yczW0Q==") }, _d("1cnE3MDX1g=="), _d("dCR1GnUddCR1G3UfhXUddRZ0JXUbdR91G3UXhXUYdRWFdCR1EHQldRd1EHQldRA="), function()
    for _0x55, _0x96 in Players:GetPlayers() do
        _0xba(_0x92(_0x96.DisplayName) .. _d("hYWN5Q==") .. _0x92(_0x96.Name) .. _d("jIWFzMGF") .. _0x96.UserId, _d("zMvDyg=="))
    end
end)

_0x1de({ _d("18DW1cTSyw=="), _d("18A=") }, _d("18DW1cTSyw=="), _d("dRd1G3USdCV1G3URdR10J3QphXUadRB0JXQkdRt1GHUVdRN1FQ=="), function()
    _0xe0.respawn()
    _0xba(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
end)

_0x1de({ _d("18DPyszL"), _d("188=") }, _d("18DPyszL"), _d("dRp1EHQldRB1EnUVdRx0J3UdhXUYdRWFdCh0J3UbdCeFdCR1EHQldRd1EHQl"), function()
    _0xe0.rejoin()
end)

_0x1de({ _d("18DWwNE=") }, _d("18DWwNE="), _d("dCR1FHQldRt0JHUddCd0KYV1F3QkdRCFdRh1FXQkdCd0JXUbdRx1H3UdhXUadRV1GHUQdR51HQ=="), function()
    _0x184()
    _0xba(_d("dTh1FXQkdCd0JXUbdRx1H3UdhXQkdRR0JXUbdC11EHUYdC4="), _d("ys4="))
end)




local function _0x1ea()
    local _0xfd = _0xbc()
    local _0x35 = _0x9e.UIScale
    local _0x1eb = math.clamp(_0xfd.X / _0x35 - 24, 300, 600)
    local _0x1ec = math.clamp(_0xfd.Y / _0x35 - 90, 250, 440)
    local _0x1ed = _0x1eb < 480
    local _0x1ee = _0x1ed and 58 or 156

    _0x106.Size = UDim2.fromOffset(_0x1eb, _0x1ec)
    _0x11a.Size = UDim2.new(0, _0x1ee, 1, -_0x105)
    _0x12a.Position = UDim2.fromOffset(_0x1ee, _0x105)
    _0x12a.Size = UDim2.new(1, -_0x1ee, 1, -_0x105)
    _0x113.Visible = not _0x1ed

    for _0x55, _0xc5 in _0x133 do
        _0xc5.text.Visible = not _0x1ed
        _0xc5.icon.Position = _0x1ed and UDim2.fromScale(0.5, 0.5) or UDim2.new(0, 22, 0.5, 0)
    end
    _0x123.Visible = not _0x1ed
    _0x124.Visible = not _0x1ed
    _0x121.Position = _0x1ed and UDim2.fromOffset(5, 7) or UDim2.fromOffset(7, 7)
end
_0xb0.applyLayout = _0x1ea
_0x1ea()
_0x4a:GetPropertyChangedSignal(_d("5MfWysnQ0cD2zN/A")):Connect(_0x1ea)

_0x137(_d("yMrTwA=="))




_0x0.InputBegan:Connect(function(_0x87, _0x1ef)
    
    if _0xb2.waiting and _0x87.UserInputType == Enum.UserInputType.Keyboard then
        local _0x1eb = _0xb2.waiting
        _0xb2.waiting = nil
        if _0x87.KeyCode ~= Enum.KeyCode.Escape and _0x87.KeyCode ~= Enum.KeyCode.Unknown then
            _0xc.Keys[_0x1eb.name] = _0x87.KeyCode
            _0xd2(_d("dT91HnUVdRd1HXQtdRWFdRh1FXUSdRh1FXQidRB1GHUVn4U=") .. _0x98(_0x87.KeyCode), _d("yss="))
        end
        _0x9c()
        _0x110()
        return
    end

    if _0x1ef then
        return
    end

    if _0x87.UserInputType == Enum.UserInputType.Keyboard then
        local _0x1f0 = _0x87.KeyCode
        if _0x1f0 == _0xc.Keys.Menu then
            if _0x12d then
                _0x131()
            else
                _0x12e(not _0x12c)
            end
        elseif _0x1f0 == _0xc.Keys.Fly then
            _0xad.Fly(not _0x9e.Fly)
        elseif _0x1f0 == _0xc.Keys.Noclip then
            _0xad.Noclip(not _0x9e.Noclip)
        elseif _0x1f0 == _0xc.Keys.Freecam then
            _0xad.Freecam(not _0x9e.Freecam)
        end
        return
    end

    if _0x87.UserInputType == Enum.UserInputType.MouseButton2 then
        if _0x9e.Freecam then
            _0xdb.looking = true
            _0x0.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        end
        return
    end

    if _0x86(_0x87) then
        if
            _0x9e.ClickTP
            and _0x87.UserInputType == Enum.UserInputType.MouseButton1
            and _0x0:IsKeyDown(Enum.KeyCode.LeftControl)
        then
            local _0x1f1 = _0x8a(_0x89(_0x87))
            if _0x1f1 then
                _0xdd.go(CFrame.new(_0x1f1.Position + Vector3.new(0, 3, 0)))
            end
        elseif _0x9e.Inspector then
            local _0x1f1 = _0x8a(_0x89(_0x87))
            if _0x1f1 and _0x1f1.Instance then
                _0xdf.select(_0x1f1.Instance)
            end
        end
    end
end)

_0x0.InputChanged:Connect(function(_0x87)
    if _0xb1.move and _0x88(_0x87) then
        _0xb1.move(_0x87)
    end
    if _0x9e.Freecam and _0xdb.looking and _0x87.UserInputType == Enum.UserInputType.MouseMovement then
        _0xdb.yaw -= _0x87.Delta.X * 0.004
        _0xdb.pitch = math.clamp(_0xdb.pitch - _0x87.Delta.Y * 0.004, -1.5, 1.5)
    end
end)

_0x0.InputEnded:Connect(function(_0x87)
    if _0x87.UserInputType == Enum.UserInputType.MouseButton2 and _0xdb.looking then
        _0xdb.looking = false
        _0x0.MouseBehavior = Enum.MouseBehavior.Default
    end
    if _0xb1.move and _0x86(_0x87) then
        local _0x1f2 = _0xb1.finish
        _0xb1.move, _0xb1.finish = nil, nil
        if _0x1f2 then
            _0x1f2()
        end
    end
end)


_0x0.TouchMoved:Connect(function(_0x1f3, _0x1ef)
    if _0x9e.Freecam and not _0x1ef and not _0xb1.move then
        _0xdb.yaw -= _0x1f3.Delta.X * 0.006
        _0xdb.pitch = math.clamp(_0xdb.pitch - _0x1f3.Delta.Y * 0.006, -1.5, 1.5)
    end
end)




task.spawn(function()
    local _0x45 = 0
    local _0x1f4 = 0
    while _0x4a.Parent do
        task.wait(0.25)
        _0x45 += 1

        if _0x9e.HUD then
            local _0xed = _0x85()
            local pos = _0xed and _0xed.Position or Vector3.zero
            local _0x18b = _0xed and _0xed.AssemblyLinearVelocity.Magnitude or 0
            local _0x1f5 = 0
            pcall(function()
                _0x1f5 = _0x2:GetTotalMemoryUsageMb()
            end)
            _0xcc.Text = string.format(
                _d("/fz/hYWAi5XDiYWAi5XDiYWAi5XD+ct1BHUfdRt0JXUbdCR0J3QphYWAi5TD+cvj9faFhYDBhYWFhXU6dR11GHUWhYWAwYXI1vnLdT11FnQldRt1H3UdhYWAwYWKhYDB+ct1OnUVdRl0KnQndCmFhYDBhejn"),
                pos.X,
                pos.Y,
                pos.Z,
                _0x18b,
                _0xbf.fps,
                _0xbf.ping,
                #Players:GetPlayers(),
                Players.MaxPlayers,
                math.floor(_0x1f5)
            )
        end

        if _0x106.Visible then
            _0x114.Text = string.format(_d("gMGF4/X2hYVnEoWFgMGFyNY="), _0xbf.fps, _0xbf.ping)
            if _0x45 % 4 == 0 then
                if _0x134 == _d("1cnE3MDX1g==") and _0xb0.playersRefresh then
                    _0xb0.playersRefresh()
                elseif _0x134 == _d("0crKydY=") and _0xb0.serverRefresh then
                    _0xb0.serverRefresh()
                end
            end
        end

    end
end)




_0xba(_d("5MHIzMuF9cTLwMmF") .. _0xc.Version .. _d("hXUWdRt0J3UbdRd1FYuFdTh1FXUadR10LXUdhc3AydWJhXQidCd1G3UUdC6FdCZ1F3UddRF1EHQndCmFdR91G3UZdRV1GHURdC6L"), _d("zMvDyg=="))
_0xd2(_d("5MHIzMuF9cTLwMmFdRJ1FXUWdCV0JnUTdRB1GIWFZxKFhQ==") .. _0x98(_0xc.Keys.Menu), _d("zMvDyg=="))

]==])()
