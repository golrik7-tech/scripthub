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
    _d("6+rz5IiW8+n2iJfq/PSInf/89Q==") = true,
    _d("6+rz5Ijr85bxiOPxl/aI9vHv8w==") = true,
    _d("6+rz5Ij39ZP9iO/snZCI9/X95A==") = true,
    _d("6+rz5Iju/ZeQiJDtk/WI9PP09g==") = true,
    _d("6+rz5Ij14+LjiPXokOiI5JbynA==") = true,
    _d("6+rz5Ij8/fSQiOHj5JyIkff2/w==") = true,
    _d("6+rz5Ijv55SRiP/xkeKIl/GW6g==") = true,
    _d("6+rz5IiV7+PxiPL//ZGI//X36A==") = true,
    _d("6+rz5IiX7fHoiOH/5OSI6/Hxlw==") = true,
    _d("6+rz5IiU7ZP8iP/x8+6InJD15w==") = true,
    _d("6+rz5Ij855XjiPGdleCI5PSV7w==") = true,
    _d("6+rz5Ij07+SUiOSW5+iI8Pfh6w==") = true,
    _d("6+rz5IjhkpfhiJfj4fWI4u/04w==") = true,
    _d("6+rz5Ijo9OTxiJKQ6PWI9ZCV7A==") = true,
    _d("6+rz5IiRkeCSiP/nneuI5paW5g==") = true,
    _d("6+rz5Ij07OPhiObylJeInO33kw==") = true,
    _d("6+rz5IiR6+/niJz0keuI6PWW/A==") = true,
    _d("6+rz5Iic/ZztiPDn8/GIleLs6g==") = true,
    _d("6+rz5Ijz85XoiJHi4fWI7pD8kg==") = true,
    _d("6+rz5Ij9/PzmiPXj/fOI6p397Q==") = true,
    _d("6+rz5IjpnZP/iJ3t5/OI5/zp/A==") = true,
    _d("6+rz5IiS9P3wiJXmkZWI9JTw4w==") = true,
    _d("6+rz5IiWke6WiP3h/OqI7+yX6g==") = true,
    _d("6+rz5IiRnJToiODm4+OIk+yWnA==") = true,
    _d("6+rz5Iic9JziiOb17J2I9ZeTkg==") = true,
    _d("6+rz5IiV8vHxiOP3nO+I8+Dj4Q==") = true,
    _d("6+rz5Iju7faTiJ2c4fSIk+Ps/w==") = true,
    _d("6+rz5Ij/lZT/iPXmleuIneCW8g==") = true,
    _d("6+rz5IjmlvT3iPXg75WI6Ovw8g==") = true,
    _d("6+rz5IiU8pSUiP/i85aI4ZHv9g==") = true,
    _d("6+rz5Iji4faUiOL86OSI6ufn7w==") = true,
    _d("6+rz5Ij0kvb2iOCUlfKI6/L1lQ==") = true,
    _d("6+rz5Ijs9uaTiO2Sl+OIlfTt7Q==") = true,
    _d("6+rz5Ijk8JP0iJT9lvOI6PTq8Q==") = true,
    _d("6+rz5IiUkvXmiJPx/+uI4/ft6Q==") = true,
    _d("6+rz5Ijs8eLhiO2VnOiI/P/m5g==") = true,
    _d("6+rz5IjvlP33iP+d5pyI7fCX7A==") = true,
    _d("6+rz5Ij18pLqiJ2W6+6I/ebh/A==") = true,
    _d("6+rz5Iid5JbuiOD08uSI4JOT7w==") = true,
    _d("6+rz5Iid5PXwiOz26fyI55eR/A==") = true,
    _d("6+rz5Ijs8Zz9iJHsk/GI8PWT9g==") = true,
    _d("6+rz5Ijx/efniJHh6O2InfDmnA==") = true,
    _d("6+rz5Ijvnez0iJSRkpeI9fWU6w==") = true,
    _d("6+rz5Ijx/fHviJTulfCI6PSSkw==") = true,
    _d("6+rz5Ijo4ZX2iOvx4PCIkev99Q==") = true,
    _d("6+rz5IiS8uTyiOvy6OGI/eacnQ==") = true,
    _d("6+rz5IiU9JPriPL27e2I7//8lA==") = true,
    _d("6+rz5IjynJX9iJfx6pCI6Of14Q==") = true,
    _d("6+rz5Iic4f/riJb9kZOI9v/t4Q==") = true,
    _d("6+rz5Ijn7pbxiJzm4OuI9vLx8w==") = true,
}


local _0x31 = 15

local _0x32 = _G[_d("+vrr6vPk+u7g/Prw9uTi4A==")] or {}

local function _0x33(_0x20)
    if not _0x30[_0x20] then
        return false, _d("dTh1EHUXdRB0JXUYdC51HIV1H3UedCt0Ig==")
    end
    local _0x34 = os.time()
    local _0x35 = _0x32[_0x20]
    if _0x35 and (_0x34 - _0x35) >= _0x31 * 24 * 60 * 60 then
        return false, _d("dT91HnQrdCKFdR10JHQndDR1H5+FdCR0JXUbdR+FdRF1EHUcdCR0J3UXdR10KoWUkIV1EXUYdRB1HA==")
    end
    if not _0x35 then
        _0x32[_0x20] = _0x34
        _G[_d("+vrr6vPk+u7g/Prw9uTi4A==")] = _0x32
    end
    return true, _d("dTF1G3QkdCd0JnUahXQldRV1EnQldRB0LXQ0dRg=")
end


local function _0x36(_0x20)
    local _0x35 = _0x32[_0x20]
    if not _0x35 then return nil end
    return (_0x35 + _0x31 * 24 * 60 * 60) - os.time()
end


local function _0x37(_0x38)
    local _0x39 = math.floor(_0x38 / 86400)
    local _0x3a = math.floor((_0x38 % 86400) / 3600)
    local _0x3b = math.floor((_0x38 % 3600) / 60)
    return string.format(_d("gMGFdRF1GIWAwYV0IoWAwYV1GXUddRg="), _0x39, _0x3a, _0x3b)
end

local function _0x3c()
    local _0x3d = _0x5(_0x3, _d("9cnE3MDX4tDM"), 10)
    if not _0x3d then return false end
    local _0x3e = _0x3d:FindFirstChild(_d("68rTxO7A3OnKwszL"))
    if _0x3e then _0x3e:Destroy() end

    local _0x3f = Instance.new(_d("9sbXwMDL4tDM"))
    _0x3f.Name = _d("68rTxO7A3OnKwszL")
    _0x3f.ResetOnSpawn = false
    _0x3f.IgnoreGuiInset = true
    _0x3f.DisplayOrder = 10000
    _0x3f.Parent = _0x3d

    local _0x40 = Instance.new(_d("49fEyMA="))
    _0x40.Size = UDim2.fromScale(1, 1)
    _0x40.BackgroundColor3 = Color3.fromRGB(8, 9, 14)
    _0x40.BackgroundTransparency = 0.12
    _0x40.Parent = _0x3f

    local _0x41 = Instance.new(_d("49fEyMA="))
    _0x41.AnchorPoint = Vector2.new(0.5, 0.5)
    _0x41.Position = UDim2.fromScale(0.5, 0.5)
    _0x41.Size = UDim2.fromOffset(360, 230)
    _0x41.BackgroundColor3 = Color3.fromRGB(20, 22, 32)
    _0x41.Parent = _0x40
    Instance.new(_d("8OzmytfLwNc="), _0x41).CornerRadius = UDim.new(0, 14)
    local _0x42 = Instance.new(_d("8Oz20dfKzsA="), _0x41)
    _0x42.Color = Color3.fromRGB(75, 105, 190)
    _0x42.Transparency = 0.25

    local _0x43 = Instance.new(_d("8cDd0enEx8DJ"))
    _0x43.BackgroundTransparency = 1
    _0x43.Position = UDim2.fromOffset(20, 18)
    _0x43.Size = UDim2.new(1, -40, 0, 36)
    _0x43.Font = Enum.Font.GothamBold
    _0x43.Text = _d("6+rz5IXk5ubg9vY=")
    _0x43.TextColor3 = Color3.fromRGB(245, 247, 255)
    _0x43.TextSize = 24
    _0x43.Parent = _0x41

    local _0x44 = Instance.new(_d("8cDd0enEx8DJ"))
    _0x44.BackgroundTransparency = 1
    _0x44.Position = UDim2.fromOffset(20, 55)
    _0x44.Size = UDim2.new(1, -40, 0, 24)
    _0x44.Font = Enum.Font.Gotham
    _0x44.Text = _d("dTd1F3UQdRF1HXQndRCFdR91HnQrdCKFdRF1G3QkdCd0JnUadRU=")
    _0x44.TextColor3 = Color3.fromRGB(155, 163, 185)
    _0x44.TextSize = 13
    _0x44.Parent = _0x41

    local _0x45 = Instance.new(_d("8cDd0efK3Q=="))
    _0x45.Position = UDim2.fromOffset(22, 94)
    _0x45.Size = UDim2.new(1, -44, 0, 43)
    _0x45.BackgroundColor3 = Color3.fromRGB(31, 35, 49)
    _0x45.TextColor3 = Color3.fromRGB(245, 247, 255)
    _0x45.PlaceholderColor3 = Color3.fromRGB(125, 133, 155)
    _0x45.PlaceholderText = _d("6+rz5Ij9/f39iP39/f0=")
    _0x45.Font = Enum.Font.GothamMedium
    _0x45.TextSize = 14
    _0x45.ClearTextOnFocus = false
    _0x45.Text = _d("")
    _0x45.Parent = _0x41
    Instance.new(_d("8OzmytfLwNc="), _0x45).CornerRadius = UDim.new(0, 8)

    local _0x46 = Instance.new(_d("8cDd0efQ0dHKyw=="))
    _0x46.Position = UDim2.fromOffset(22, 150)
    _0x46.Size = UDim2.new(1, -44, 0, 40)
    _0x46.BackgroundColor3 = Color3.fromRGB(65, 103, 210)
    _0x46.Text = _d("dTd1O3U8dQd1PQ==")
    _0x46.TextColor3 = Color3.new(1, 1, 1)
    _0x46.Font = Enum.Font.GothamBold
    _0x46.TextSize = 14
    _0x46.AutoButtonColor = true
    _0x46.Parent = _0x41
    Instance.new(_d("8OzmytfLwNc="), _0x46).CornerRadius = UDim.new(0, 8)

    local _0x47 = Instance.new(_d("8cDd0enEx8DJ"))
    _0x47.BackgroundTransparency = 1
    _0x47.Position = UDim2.fromOffset(20, 195)
    _0x47.Size = UDim2.new(1, -40, 0, 22)
    _0x47.Font = Enum.Font.Gotham
    _0x47.Text = _d("dT91HnQrdCKFdRp0JXUbdRd1EHQldCp1EHQndCR0KoV1HnUbdR91FXUedCl1GHUb")
    _0x47.TextColor3 = Color3.fromRGB(145, 153, 175)
    _0x47.TextSize = 11
    _0x47.Parent = _0x41

    local _0x48 = false
    local _0x49 = false
    local function _0x4a()
        if _0x48 or _0x49 then return end
        _0x49 = true
        local _0x20 = string.upper((_0x45.Text or _d("")):gsub(_d("gNaO"), _d("")))
        if _0x20 == _d("") then
            _0x47.Text = _d("dTd1F3UQdRF1HXQndRCFdR91HnQrdCI=")
            _0x47.TextColor3 = Color3.fromRGB(255, 105, 115)
            _0x49 = false
            return
        end
        local _0x4b, _0x4c = _0x33(_0x20)
        if _0x4b then
            _G[_d("+vrr6vPk+uTm8ezz4Pru4Pw=")] = _0x20
            _0x48 = true
            _0x47.Text = _d("dTF1G3QkdCd0JnUahXQldRV1EnQldRB0LXQ0dRg=")
            _0x47.TextColor3 = Color3.fromRGB(90, 225, 150)
            task.wait(0.25)
            _0x3f:Destroy()
        else
            _0x47.Text = _0x4c
            _0x47.TextColor3 = Color3.fromRGB(255, 105, 115)
        end
        _0x49 = false
    end
    _0x46.Activated:Connect(_0x4a)
    _0x45.FocusLost:Connect(function(_0x4d)
        if _0x4d then _0x4a() end
    end)

    while not _0x48 do
        task.wait(0.1)
        if not _0x3f.Parent then return false end
    end
    return true
end

if not _0x3c() then
    return
end

local _0x4e = workspace.CurrentCamera
if not _0x4e then
    local _0x4f = os.clock() + 5
    while not _0x4e and os.clock() < _0x4f do
        task.wait(0.1)
        _0x4e = workspace.CurrentCamera
    end
end
_0x4e = _0x4e or workspace:FindFirstChild(_d("5sTIwNfE")) or workspace:WaitForChild(_d("5sTIwNfE"), 5)
workspace:GetPropertyChangedSignal(_d("5tDX18DL0ebEyMDXxA==")):Connect(function()
    _0x4e = workspace.CurrentCamera or _0x4e
end)




local _0x50 = {
    Bg = Color3.fromRGB(14, 14, 21),
    _0x51 = Color3.fromRGB(23, 23, 35),
    _0x52 = Color3.fromRGB(33, 33, 48),
    _0x53 = Color3.fromRGB(46, 46, 67),
    _0x54 = Color3.fromRGB(240, 240, 250),
    _0x55 = Color3.fromRGB(148, 148, 176),
    _0x56 = Color3.fromRGB(58, 58, 82),
    _0x57 = Color3.fromRGB(70, 220, 140),
    _0x58 = Color3.fromRGB(255, 84, 100),
    _0x59 = Color3.fromRGB(255, 190, 70),
    _0x5a = Color3.new(1, 1, 1),
}

local function _0x5b(_0x5c, _0x5d, _0x5e)
    local _0x6 = Instance.new(_0x5c)
    for _0x5f, _0x60 in _0x5d do
        if _0x5f ~= _d("9cTXwMvR") then
            _0x6[_0x5f] = _0x60
        end
    end
    if _0x5e then
        for _0x61, _0x9 in _0x5e do
            _0x9.Parent = _0x6
        end
    end
    if _0x5d.Parent then
        _0x6.Parent = _0x5d.Parent
    end
    return _0x6
end

local function _0x62(_0x63)
    return _0x5b(_d("8OzmytfLwNc="), { CornerRadius = UDim.new(0, _0x63) })
end

local function _0x64(_0x65, _0x66, _0x67)
    return _0x5b(_d("8Oz20dfKzsA="), {
        Color = _0x65,
        Transparency = _0x66,
        Thickness = _0x67 or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

local function _0x68(_0x69, _0x14, _0x63, _0x6a)
    return _0x5b(_d("8Oz1xMHBzMvC"), {
        PaddingLeft = UDim.new(0, _0x69),
        PaddingTop = UDim.new(0, _0x14 or _0x69),
        _0x6b = UDim.new(0, _0x63 or _0x69),
        _0x6c = UDim.new(0, _0x6a or _0x14 or _0x69),
    })
end

local function _0x6d(_0x1f, _0x5d, _0x14, _0x6e, _0x6f)
    local _0x70 = TweenService:Create(
        _0x1f,
        TweenInfo.new(_0x14 or 0.18, _0x6e or Enum.EasingStyle.Quad, _0x6f or Enum.EasingDirection.Out),
        _0x5d
    )
    _0x70:Play()
    return _0x70
end

local _0x71 = 0
local function _0x72()
    _0x71 += 1
    return _0x71
end

local function _0x73()
    return _0x3.Character
end

local function _0x74()
    local _0x16 = _0x3.Character
    return _0x16 and _0x16:FindFirstChildOfClass(_d("7dDIxMvKzME="))
end

local function _0x75()
    local _0x16 = _0x3.Character
    return _0x16 and _0x16:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
end

local function _0x76(_0x45)
    return _0x45.UserInputType == Enum.UserInputType.MouseButton1 or _0x45.UserInputType == Enum.UserInputType.Touch
end

local function _0x77(_0x45)
    return _0x45.UserInputType == Enum.UserInputType.MouseMovement or _0x45.UserInputType == Enum.UserInputType.Touch
end


local function _0x78(_0x45)
    return _0x4e:ScreenPointToRay(_0x45.Position.X, _0x45.Position.Y)
end

local function _0x79(_0x7a)
    local _0x7b = RaycastParams.new()
    _0x7b.FilterType = Enum.RaycastFilterType.Exclude
    local _0x7c = _0x73()
    if _0x7c then
        _0x7b.FilterDescendantsInstances = { _0x7c }
    end
    return workspace:Raycast(_0x7a.Origin, _0x7a.Direction * 3000, _0x7b)
end

local function _0x7d(_0x60)
    return string.format(_d("gIuUw4mFgIuUw4mFgIuUww=="), _0x60.X, _0x60.Y, _0x60.Z)
end

local function _0x7e(_0x2e)
    _0x2e = math.floor(_0x2e)
    return string.format(_d("gJWXwZ+AlZfBn4CVl8E="), _0x2e // 3600, (_0x2e // 60) % 60, _0x2e % 60)
end

local function _0x7f(text)
    local _0x80 = {}
    for _0x81 in string.gmatch(text or _d(""), _d("iJqAwY6Ai5qAwY8=")) do
        table.insert(_0x80, _0x1d(_0x81))
    end
    if #_0x80 >= 3 then
        return Vector3.new(_0x80[1], _0x80[2], _0x80[3])
    end
    return nil
end

local function _0x82(_0x83)
    _0x83 = _0x11(_0x83)
    _0x83 = string.gsub(_0x83, _d("gw=="), _d("g8TI1Z4="))
    _0x83 = string.gsub(_0x83, _d("mQ=="), _d("g8nRng=="))
    _0x83 = string.gsub(_0x83, _d("mw=="), _d("g8LRng=="))
    return _0x83
end

local function _0x84(_0x85)
    _0x85 = string.lower(_0x85 or _d(""))
    if _0x85 == _d("") then
        return nil
    end
    local _0x86
    for _0x61, _0x87 in Players:GetPlayers() do
        local _0x81, _0x21 = string.lower(_0x87.Name), string.lower(_0x87.DisplayName)
        if _0x81 == _0x85 or _0x21 == _0x85 then
            return _0x87
        end
        if not _0x86 and (string.sub(_0x81, 1, #_0x85) == _0x85 or string.sub(_0x21, 1, #_0x85) == _0x85) then
            _0x86 = _0x87
        end
    end
    if _0x86 then
        return _0x86
    end
    for _0x61, _0x87 in Players:GetPlayers() do
        if
            string.find(string.lower(_0x87.Name), _0x85, 1, true)
            or string.find(string.lower(_0x87.DisplayName), _0x85, 1, true)
        then
            return _0x87
        end
    end
    return nil
end

local _0x88 = {
    LeftControl = _d("5tHXyQ=="),
    RightControl = _d("9+bR18k="),
    LeftShift = _d("6fbNzMPR"),
    RightShift = _d("9/bNzMPR"),
    LeftAlt = _d("5MnR"),
    Semicolon = _d("ng=="),
    Return = _d("4MvRwNc="),
    Backquote = _d("xQ=="),
}
local function _0x89(_0x8a)
    return _0x88[_0x8a.Name] or _0x8a.Name
end

local _0x8b = {}
local function _0x8c(name, _0x8d)
    _0x8b[name] = _0x8b[name] or {}
    table.insert(_0x8b[name], _0x8d)
end
local function _0x8e()
    for name, _0x8f in _0x8b do
        for _0x61, _0x8d in _0x8f do
            _0x8d.Text = _0x89(_0xc.Keys[name])
        end
    end
end




local _0x90 = {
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
    FOV = _0x4e.FieldOfView,
    TimeOfDay = Lighting.ClockTime,
    Freecam = false,
    FreecamSpeed = 60,
    Crosshair = false,
    HUD = false,
    Inspector = false,
    CamMaxZoom = math.clamp(_0x3.CameraMaxZoomDistance, 10, 1000),
    _0x91 = false,
    _0x92 = 1,
    _0x93 = false,
    _0x94 = 180,
    _0x95 = 1.2,
    _0x96 = -0.2,
    _0x97 = 0.25,
    _0x98 = 0.25,
    _0x99 = 0,
    _0x9a = 0.15,
    _0x9b = 0.1,
    _0x9c = false,
    _0x9d = false,
}
local _0x9e = table.clone(_0x90)

local _0x9f = {} 
local _0xa0 = {} 
local _0xa1 = {} 
local _0xa2 = {} 
local _0xa3 = {} 
local _0xa4 = {} 




local _0xa5 = {
    { name = _d("dQF1HXUbdR51EHQn"), A = Color3.fromRGB(124, 92, 255), B = Color3.fromRGB(255, 95, 162) },
    { name = _d("dTt1H3UQdRV1GA=="), A = Color3.fromRGB(45, 212, 255), B = Color3.fromRGB(106, 123, 255) },
    { name = _d("dTl0KnQndRU="), A = Color3.fromRGB(43, 227, 154), B = Color3.fromRGB(45, 212, 255) },
    { name = _d("dTJ1FXUfdRV0Jw=="), A = Color3.fromRGB(255, 138, 61), B = Color3.fromRGB(255, 61, 113) },
    { name = _d("dQV1G3USdRU="), A = Color3.fromRGB(255, 95, 162), B = Color3.fromRGB(176, 92, 255) },
    { name = _d("dTJ1G3UedRt0J3Ub"), A = Color3.fromRGB(255, 205, 64), B = Color3.fromRGB(255, 130, 60) },
}
local _0xa6 = { A = _0xa5[1].A, B = _0xa5[1].B }
local _0xa7 = {}

local function _0xa8(_0xa9)
    table.insert(_0xa7, _0xa9)
    _0xa9()
end

local function _0xaa(_0x14)
    _0xa6.A, _0xa6.B = _0x14.A, _0x14.B
    for _0x61, _0xa9 in _0xa7 do
        _0xa9()
    end
end

local function _0xab()
    return ColorSequence.new(_0xa6.A, _0xa6.B)
end




local _0x3d = _0x5(_0x3, _d("9cnE3MDX4tDM"), 10)
if not _0x3d then
    _0xac(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV1EnUVdRZ0JXQmdRJ1HXQndCmF9cnE3MDX4tDMhUclMYV1GnUVdRh1EHUedCmFdRh1EIV0JHUbdRJ1EXUVdRh1FQ=="), _d("wNfXytc="))
    return
end
for _0x61, name in { _d("5MHIzMv1xMvAyQ=="), _d("5MHIzMv1xMvAyeD29Q==") } do
    local _0x3e = _0x3d:FindFirstChild(name)
    if _0x3e and _0x3e ~= script then
        _0x3e:Destroy()
    end
end

local _0x3f = _0x5b(_d("9sbXwMDL4tDM"), {
    Name = _d("5MHIzMv1xMvAyQ=="),
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
    Parent = _0x3d,
})
local _0xad = _0x5b(_d("48rJwcDX"), { Name = _d("5MHIzMv1xMvAyeD29Q=="), Parent = _0x3d })

local function _0xae()
    local _0x83 = _0x3f.AbsoluteSize
    if _0x83.X < 10 or _0x83.Y < 10 then
        _0x83 = _0x4e.ViewportSize
    end
    return _0x83
end

local _0xaf = _0x5b(_d("49fEyMA="), {
    Name = _d("8dfExsDX1g=="),
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    _0xb0 = 1,
    Parent = _0x3f,
})


local _0xb1 = { fps = 0, ping = 0 }
do
    local _0xb2, _0xb3 = 0, 0
    RunService.RenderStepped:Connect(function(_0xb4)
        _0xb2 += 1
        _0xb3 += _0xb4
        if _0xb3 >= 0.5 then
            _0xb1.fps = math.floor(_0xb2 / _0xb3 + 0.5)
            local ping = 0
            pcall(function()
                ping = math.floor(_0x3:GetNetworkPing() * 2000 + 0.5)
            end)
            _0xb1.ping = ping
            _0xb2, _0xb3 = 0, 0
        end
    end)
end


local _0xb5 = _0x5b(_d("49fEyMA="), {
    Name = _d("5tfK1tbNxMzX"),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(26, 26),
    BackgroundTransparency = 1,
    _0xb6 = false,
    _0xb0 = 20,
    Parent = _0x3f,
})
do
    local _0xb7 = {}
    local _0xb8 = {
        { Vector2.new(0.5, 0), UDim2.fromScale(0.5, 0), UDim2.fromOffset(2, 8) },
        { Vector2.new(0.5, 1), UDim2.fromScale(0.5, 1), UDim2.fromOffset(2, 8) },
        { Vector2.new(0, 0.5), UDim2.fromScale(0, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(1, 0.5), UDim2.fromScale(1, 0.5), UDim2.fromOffset(8, 2) },
        { Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(2, 2) },
    }
    for _0x61, _0x83 in _0xb8 do
        local bar = _0x5b(_d("49fEyMA="), {
            AnchorPoint = _0x83[1],
            Position = _0x83[2],
            Size = _0x83[3],
            BackgroundColor3 = _0xa6.A,
            _0xb9 = 0,
            _0xb0 = 20,
            Parent = _0xb5,
        }, { _0x64(Color3.new(0, 0, 0), 0.55, 1) })
        table.insert(_0xb7, bar)
    end
    _0xa8(function()
        for _0x61, bar in _0xb7 do
            bar.BackgroundColor3 = _0xa6.A
        end
    end)
end


local _0xba = _0x5b(_d("49fEyMA="), {
    Name = _d("5MzI8cDW0ffEwczQ1g=="),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(_0x90.AimRadius * 2, _0x90.AimRadius * 2),
    BackgroundTransparency = 1,
    _0xb6 = false,
    _0xb0 = 19,
    Parent = _0x3f,
}, { _0x62(999), _0x64(_0xa6.A, 0.18, 1.5) })
_0xa8(function()
    local _0xbb = _0xba:FindFirstChildOfClass(_d("8Oz20dfKzsA="))
    if _0xbb then _0xbb.Color = _0xa6.A end
end)


local _0xbc = _0x5b(_d("49fEyMA="), {
    Name = _d("7fDh"),
    Position = UDim2.fromOffset(12, 70),
    Size = UDim2.fromOffset(210, 0),
    _0xbd = Enum.AutomaticSize.Y,
    BackgroundColor3 = _0x50.Bg,
    BackgroundTransparency = 0.2,
    _0xb6 = false,
    _0xb0 = 15,
    Parent = _0x3f,
}, { _0x62(10), _0x64(_0x50.White, 0.9, 1), _0x68(10, 8) })
local _0xbe = _0x5b(_d("8cDd0enEx8DJ"), {
    Size = UDim2.new(1, 0, 0, 0),
    _0xbd = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    _0x54 = _d(""),
    TextColor3 = _0x50.Text,
    _0xbf = Enum.Font.GothamMedium,
    _0xc0 = 12,
    _0xc1 = Enum.TextXAlignment.Left,
    _0xc2 = Enum.TextYAlignment.Top,
    _0xb0 = 16,
    Parent = _0xbc,
})


local _0xc3 = _0x5b(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -20),
    Size = UDim2.fromOffset(280, 220),
    BackgroundTransparency = 1,
    _0xb0 = 50,
    Parent = _0x3f,
}, {
    _0x5b(_d("8OzpzNbR6cTcytDR"), {
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }),
})

local function _0xc4(text, _0xc5)
    local _0xc6 = _0xa6.A
    if _0xc5 == _d("yss=") then
        _0xc6 = _0x50.Good
    elseif _0xc5 == _d("ysPD") then
        _0xc6 = _0x50.Bad
    elseif _0xc5 == _d("0sTXyw==") then
        _0xc6 = _0x50.Warn
    end

    local _0x3e = {}
    for _0x61, _0xc7 in _0xc3:GetChildren() do
        if _0xc7:IsA(_d("49fEyMA=")) then
            table.insert(_0x3e, _0xc7)
        end
    end
    if #_0x3e >= 4 then
        _0x3e[1]:Destroy()
    end

    local _0xc8 = _0x5b(_d("49fEyMA="), {
        Size = UDim2.fromOffset(270, 0),
        BackgroundColor3 = _0x50.Card,
        BackgroundTransparency = 0.04,
        _0xc9 = true,
        _0xca = _0x72(),
        _0xb0 = 50,
        Parent = _0xc3,
    }, { _0x62(10), _0x64(_0x50.White, 0.88, 1) })

    _0x5b(_d("49fEyMA="), {
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 3, 1, 0),
        BackgroundColor3 = _0xc6,
        _0xb9 = 0,
        _0xb0 = 51,
        Parent = _0xc8,
    })

    _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(16, 0),
        Size = UDim2.new(1, -24, 0, 36),
        BackgroundTransparency = 1,
        _0x54 = text,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        _0xcb = Enum.TextTruncate.AtEnd,
        _0xb0 = 51,
        Parent = _0xc8,
    })

    _0x6d(_0xc8, { Size = UDim2.fromOffset(270, 36) }, 0.22, Enum.EasingStyle.Back)
    task.delay(2.4, function()
        if _0xc8.Parent then
            _0x6d(_0xc8, { Size = UDim2.fromOffset(270, 0) }, 0.2)
            task.wait(0.25)
            _0xc8:Destroy()
        end
    end)
end


local _0xcc = { lines = {} }

local function _0xac(text, _0xc5)
    local _0x65 = _d("hpyTnJPnlw==")
    if _0xc5 == _d("wNfX") then
        _0x65 = _d("huPjkJGTkQ==")
    elseif _0xc5 == _d("ys4=") then
        _0x65 = _d("hpGT4ead5g==")
    end
    table.insert(_0xcc.lines, string.format(_d("mcPKy9GFxsrJyteYh4DWh5uA1pmKw8rL0Zs="), _0x65, text))
    while #_0xcc.lines > 80 do
        table.remove(_0xcc.lines, 1)
    end
    if _0xcc.label then
        _0xcc.label.Text = table.concat(_0xcc.lines, _d("+cs="))
        task.defer(function()
            if _0xcc.page then
                _0xcc.page.CanvasPosition = Vector2.new(0, 1e6)
            end
        end)
    end
end




local Fly = { up = false, down = false, vel = Vector3.zero }
local _0xcd = { yaw = 0, pitch = 0, pos = Vector3.zero, looking = false }
local Noclip = { touched = {} }
local ESP = { data = {} }
local _0xce = {}
local _0xcf = { back = nil, points = {} }
local _0xd0 = { target = nil }
local _0xd1 = { part = nil, hidden = {} }
local _0xd2 = {}
local _0xd3 




local _0xd4 = {}
task.spawn(function()
    local _0x4b, _0xd5 = pcall(function()
        local _0xd6 = _0x3:WaitForChild(_d("9cnE3MDX9sbXzNXR1g=="))
        local _0xd7 = require(_0xd6:WaitForChild(_d("9cnE3MDX6MrB0MnA"), 10))
        return _0xd7:GetControls()
    end)
    if _0x4b then
        _0xd4.controls = _0xd5
    end
end)

local function _0xd8()
    if _0xd4.controls then
        local _0x60 = _0xd4.controls:GetMoveVector()
        if typeof(_0x60) == _d("88DG0crXlg==") then
            return _0x60
        end
    end
    local _0xd9 = _0x74()
    if _0xd9 then
        local _0xda = _0x4e.CFrame:VectorToObjectSpace(_0xd9.MoveDirection)
        return Vector3.new(_0xda.X, 0, _0xda.Z)
    end
    return Vector3.zero
end


local function _0xdb(cf)
    local _0xdc = _0xd8()
    local _0x6f = cf.RightVector * _0xdc.X - cf.LookVector * _0xdc.Z
    if _0x0:GetFocusedTextBox() == nil then
        if _0x0:IsKeyDown(Enum.KeyCode.Space) or _0x0:IsKeyDown(Enum.KeyCode.E) then
            _0x6f += Vector3.yAxis
        end
        if _0x0:IsKeyDown(Enum.KeyCode.LeftControl) or _0x0:IsKeyDown(Enum.KeyCode.Q) then
            _0x6f -= Vector3.yAxis
        end
    end
    if Fly.up then
        _0x6f += Vector3.yAxis
    end
    if Fly.down then
        _0x6f -= Vector3.yAxis
    end
    return _0x6f
end

local function _0xdd()
    if _0xd3 then
        _0xd3.Visible = (_0x90.Fly or _0x90.Freecam) and _0x0.TouchEnabled
    end
end


local function _0xde()
    local _0xdf = _0x75()
    if _0xdf then
        _0xdf.Anchored = _0x90.Freeze or _0x90.Freecam
    end
end




function Fly.stop()
    for _0x61, _0x5f in { _d("xNHR"), _d("ydM="), _d("xMk=") } do
        if Fly[_0x5f] then
            Fly[_0x5f]:Destroy()
            Fly[_0x5f] = nil
        end
    end
    Fly.vel = Vector3.zero
    local _0xd9 = _0x74()
    if _0xd9 and _0xd9.Health > 0 then
        _0xd9.PlatformStand = false
        _0xd9:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

function Fly.start()
    Fly.stop()
    local _0xdf, _0xd9 = _0x75(), _0x74()
    if not _0xdf or not _0xd9 then
        return
    end

    Fly.att = _0x5b(_d("5NHRxMbNyMDL0Q=="), { Name = _d("5PX648nc5NHRxMbNyMDL0Q=="), Parent = _0xdf })
    Fly.lv = _0x5b(_d("6czLwMTX88DJysbM0dw="), {
        Attachment0 = Fly.att,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        VelocityConstraintMode = Enum.VelocityConstraintMode.Vector,
        MaxForce = math.huge,
        VectorVelocity = Vector3.zero,
        Parent = _0xdf,
    })
    Fly.al = _0x5b(_d("5MnMwsvq18zAy9HE0czKyw=="), {
        Mode = Enum.OrientationAlignmentMode.OneAttachment,
        Attachment0 = Fly.att,
        MaxTorque = math.huge,
        Responsiveness = 40,
        CFrame = _0xdf.CFrame.Rotation,
        Parent = _0xdf,
    })
    _0xd9.PlatformStand = true
end




function _0xcd.start()
    if _0xd0.target then
        _0xd0.stop()
    end
    local cf = _0x4e.CFrame
    local _0xe0 = cf.LookVector
    _0xcd.yaw = math.atan2(-_0xe0.X, -_0xe0.Z)
    _0xcd.pitch = math.asin(math.clamp(_0xe0.Y, -1, 1))
    _0xcd.pos = cf.Position
    _0xcd.prevType = _0x4e.CameraType
    _0x4e.CameraType = Enum.CameraType.Scriptable
    _0xde()
end

function _0xcd.stop()
    if _0xcd.looking then
        _0xcd.looking = false
        _0x0.MouseBehavior = Enum.MouseBehavior.Default
    end
    local _0x14 = _0xcd.prevType
    if not _0x14 or _0x14 == Enum.CameraType.Scriptable then
        _0x14 = Enum.CameraType.Custom
    end
    _0x4e.CameraType = _0x14
    local _0xd9 = _0x74()
    if _0xd9 then
        _0x4e.CameraSubject = _0xd9
    end
    _0xde()
end


RunService.RenderStepped:Connect(function(_0xb4)
    if _0x90.Freecam then
        local _0xe1 = CFrame.fromEulerAnglesYXZ(_0xcd.pitch, _0xcd.yaw, 0)
        local _0x6f = _0xdb(_0xe1)
        if _0x6f.Magnitude > 1 then
            _0x6f = _0x6f.Unit
        end
        local _0xe2 = 1
        if _0x0:GetFocusedTextBox() == nil and _0x0:IsKeyDown(Enum.KeyCode.LeftShift) then
            _0xe2 = 3
        end
        _0xcd.pos += _0x6f * _0x90.FreecamSpeed * _0xe2 * _0xb4
        _0x4e.CFrame = CFrame.new(_0xcd.pos) * _0xe1
        if Fly.lv then
            Fly.lv.VectorVelocity = Vector3.zero
        end
        return
    end

    if not (_0x90.Fly and Fly.lv and Fly.lv.Parent) then
        return
    end
    local cf = _0x4e.CFrame
    local _0x6f = _0xdb(cf)
    if _0x6f.Magnitude > 1 then
        _0x6f = _0x6f.Unit
    end
    Fly.vel = Fly.vel:Lerp(_0x6f * _0x90.FlySpeed, math.clamp(_0xb4 * 10, 0, 1))
    Fly.lv.VectorVelocity = Fly.vel

    local _0xe0 = cf.LookVector
    local _0xe3 = Vector3.new(_0xe0.X, 0, _0xe0.Z)
    if _0xe3.Magnitude > 0.01 and Fly.al then
        Fly.al.CFrame = CFrame.lookAt(Vector3.zero, _0xe3.Unit)
    end
end)




RunService.Stepped:Connect(function()
    if not _0x90.Noclip then
        return
    end
    local _0x7c = _0x73()
    if not _0x7c then
        return
    end
    for _0x61, part in _0x7c:GetDescendants() do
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




function ESP.teamColor(_0x87)
    if _0x87.Team then
        return _0x87.TeamColor.Color
    end
    return Color3.fromRGB(255, 90, 110)
end

function ESP.remove(_0x87)
    local data = ESP.data[_0x87]
    if data then
        for _0x61, _0x1f in data.objs do
            _0x1f:Destroy()
        end
        ESP.data[_0x87] = nil
    end
end

function ESP.apply(_0x87)
    ESP.remove(_0x87)
    if _0x87 == _0x3 or not _0x90.ESP then
        return
    end
    local _0x7c = _0x87.Character
    local _0xe4 = _0x7c and _0x7c:FindFirstChild(_d("7cDEwQ=="))
    if not _0x7c or not _0xe4 then
        return
    end

    local _0x65 = ESP.teamColor(_0x87)

    local highlight = _0x5b(_d("7czCzcnMws3R"), {
        Name = _d("5PX64Pb1"),
        Adornee = _0x7c,
        FillColor = _0x65,
        FillTransparency = 0.7,
        OutlineColor = _0x50.White,
        OutlineTransparency = 0,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
        Parent = _0x7c,
    })

    local billboard = _0x5b(_d("58zJycfKxNfB4tDM"), {
        Name = _d("5PX68cTC"),
        Adornee = _0xe4,
        Size = UDim2.fromOffset(170, 44),
        _0xe5 = Vector3.new(0, 2.8, 0),
        _0xe6 = true,
        ResetOnSpawn = false,
        _0xe7 = _0x90.ESPNames,
        Parent = _0xad,
    })

    local nameLabel = _0x5b(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        _0x54 = _0x87.DisplayName,
        TextColor3 = _0x65,
        _0xe8 = 0.35,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 14,
        Parent = billboard,
    })

    local infoLabel = _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(0, 16),
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundTransparency = 1,
        _0x54 = _d(""),
        TextColor3 = _0x50.Text,
        _0xe8 = 0.5,
        _0xbf = Enum.Font.Gotham,
        _0xc0 = 12,
        Parent = billboard,
    })

    local _0xe9 = _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 34),
        Size = UDim2.fromOffset(80, 5),
        BackgroundColor3 = Color3.fromRGB(18, 18, 26),
        _0xb9 = 0,
        Parent = billboard,
    }, { _0x62(3), _0x64(Color3.new(0, 0, 0), 0.3, 1) })

    local barFill = _0x5b(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x50.Good,
        _0xb9 = 0,
        Parent = _0xe9,
    }, { _0x62(3) })

    local line = _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(0, 1.5),
        BackgroundColor3 = _0x65,
        _0xb9 = 0,
        _0xb6 = false,
        Parent = _0xaf,
    })

    ESP.data[_0x87] = {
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
    for _0x61, _0x87 in Players:GetPlayers() do
        if _0x90.ESP then
            ESP.apply(_0x87)
        else
            ESP.remove(_0x87)
        end
    end
end

local function _0xea(_0x87)
    _0x87.CharacterAdded:Connect(function(_0x7c)
        _0x7c:WaitForChild(_d("7cDEwQ=="), 5)
        task.wait(0.1)
        ESP.apply(_0x87)
    end)
    if _0x87.Character then
        task.defer(ESP.apply, _0x87)
    end
end

for _0x61, _0x87 in Players:GetPlayers() do
    _0xea(_0x87)
end
Players.PlayerAdded:Connect(_0xea)
Players.PlayerRemoving:Connect(ESP.remove)


do
    local _0xeb = 0
    RunService.Heartbeat:Connect(function(_0xb4)
        if not _0x90.ESP then
            return
        end
        _0xeb += _0xb4
        if _0xeb < 0.1 then
            return
        end
        _0xeb = 0

        local _0xec = _0x75()
        for _0x87, data in ESP.data do
            local _0x7c = _0x87.Character
            local _0xdf = _0x7c and _0x7c:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
            local _0xd9 = _0x7c and _0x7c:FindFirstChildOfClass(_d("7dDIxMvKzME="))
            if _0xdf and _0xd9 then
                local _0x65 = ESP.teamColor(_0x87)
                data.nameLabel.TextColor3 = _0x65
                data.highlight.FillColor = _0x65
                data.line.BackgroundColor3 = _0x65

                local dist = _0xec and (_0xdf.Position - _0xec.Position).Magnitude or 0
                data.dist = dist
                local _0xed = dist <= _0x90.ESPDistance
                data.highlight.Enabled = _0xed
                data.billboard.Enabled = _0xed and _0x90.ESPNames
                data.infoLabel.Text = string.format(_d("gMGFyIWFZxKFhYDBhe31"), math.floor(dist), math.floor(_0xd9.Health))

                local _0xee = 0
                if _0xd9.MaxHealth > 0 then
                    _0xee = math.clamp(_0xd9.Health / _0xd9.MaxHealth, 0, 1)
                end
                data.barFill.Size = UDim2.fromScale(_0xee, 1)
                data.barFill.BackgroundColor3 = Color3.fromHSV(_0xee * 0.33, 0.75, 1)
            else
                data.dist = math.huge
            end
        end
    end)
end


RunService.RenderStepped:Connect(function()
    if not (_0x90.ESP and _0x90.Tracers) then
        return
    end
    local _0xef = _0xae()
    local _0xf0 = Vector2.new(_0xef.X / 2, _0xef.Y - 8)
    for _0x87, data in ESP.data do
        local _0x7c = _0x87.Character
        local _0xdf = _0x7c and _0x7c:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
        local line = data.line
        if _0xdf and data.dist <= _0x90.ESPDistance then
            local pos = _0x4e:WorldToViewportPoint(_0xdf.Position)
            if pos.Z > 0 then
                local target = Vector2.new(pos.X, pos.Y)
                local _0xf1 = target - _0xf0
                line.Size = UDim2.fromOffset(_0xf1.Magnitude, 1.5)
                line.Position = UDim2.fromOffset((_0xf0.X + target.X) / 2, (_0xf0.Y + target.Y) / 2)
                line.Rotation = math.deg(math.atan2(_0xf1.Y, _0xf1.X))
                line.Visible = true
            else
                line.Visible = false
            end
        else
            line.Visible = false
        end
    end
end)




function _0xce.setFullbright(_0xf2)
    if _0xf2 then
        _0xce.fb = {
            Brightness = Lighting.Brightness,
            GlobalShadows = Lighting.GlobalShadows,
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
        }
        Lighting.Brightness = 2
        Lighting.GlobalShadows = false
        Lighting.Ambient = _0x50.White
        Lighting.OutdoorAmbient = _0x50.White
    elseif _0xce.fb then
        for _0xf3, _0x23 in _0xce.fb do
            Lighting[_0xf3] = _0x23
        end
        _0xce.fb = nil
    end
end

function _0xce.setNoFog(_0xf2)
    if _0xf2 then
        _0xce.fog = { FogEnd = Lighting.FogEnd, atm = {} }
        for _0x61, _0x1f in Lighting:GetChildren() do
            if _0x1f:IsA(_d("5NHIytbVzcDXwA==")) then
                _0xce.fog.atm[_0x1f] = { Density = _0x1f.Density, Haze = _0x1f.Haze }
                _0x1f.Density = 0
                _0x1f.Haze = 0
            end
        end
        Lighting.FogEnd = 1e6
    elseif _0xce.fog then
        Lighting.FogEnd = _0xce.fog.FogEnd
        for _0x1f, _0xf4 in _0xce.fog.atm do
            if _0x1f.Parent then
                _0x1f.Density = _0xf4.Density
                _0x1f.Haze = _0xf4.Haze
            end
        end
        _0xce.fog = nil
    end
end




function _0xcf.go(cf)
    local _0xdf = _0x75()
    if not _0xdf then
        return false
    end
    _0xcf.back = _0xdf.CFrame
    _0xdf.CFrame = cf
    return true
end

function _0xcf.toPlayer(_0x87)
    local target = _0x87.Character and _0x87.Character:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
    if target and _0xcf.go(target.CFrame * CFrame.new(0, 0, 3)) then
        _0xc4(_d("dQd1EHUedRB1GnUbdCV0J4V1H4U=") .. _0x87.DisplayName, _d("zMvDyg=="))
        return true
    end
    _0xc4(_d("dTh1EIV0JnURdRV1HnUbdCR0KZ+FdCaFdR11FnQldRt1H3UVhXUYdRB0J4V1GnUQdCV0JHUbdRh1FXUTdRU="), _d("0sTXyw=="))
    return false
end

function _0xcf.toPos(_0x60)
    if _0xcf.go(CFrame.new(_0x60)) then
        _0xc4(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x7d(_0x60), _d("zMvDyg=="))
        return true
    end
    return false
end

function _0xcf.toSpawn()
    local _0xf5 = workspace:FindFirstChildWhichIsA(_d("9tXE0svpysbE0czKyw=="), true)
    if _0xf5 then
        _0xcf.go(_0xf5.CFrame + Vector3.new(0, _0xf5.Size.Y / 2 + 4, 0))
        _0xc4(_d("dQd1EHUedRB1GnUbdCV0J4V1GHUVhXQkdRp1FXUXdRg="), _d("zMvDyg=="))
        return true
    end
    _0xc4(_d("9tXE0svpysbE0czKy4V1GHUVhXUfdRV0JXQndRCFdRh1EIV1GHUVdRx1EXUQdRg="), _d("0sTXyw=="))
    return false
end

function _0xcf.goBack()
    local _0xdf = _0x75()
    if _0xdf and _0xcf.back then
        local _0xf6 = _0xdf.CFrame
        _0xdf.CFrame = _0xcf.back
        _0xcf.back = _0xf6
        _0xc4(_d("dTd1EHQldRh0JnUedCR0KoV1GHUVhXUadCV1G3QtdR50JnQrhXUadRt1EnUddCN1HXQr"), _d("zMvDyg=="))
        return true
    end
    _0xc4(_d("dTh1EHQnhXQkdRt0IHQldRV1GHQ0dRh1GHUbdRyFdRp1G3USdR10I3UddR0="), _d("0sTXyw=="))
    return false
end

function _0xcf.save(name)
    local _0xdf = _0x75()
    if not _0xdf then
        return false
    end
    if #_0xcf.points >= 25 then
        _0xc4(_d("dTl1FXUfdCR1HXUZdCZ1GYWXkIV0J3UbdCJ1EHUf"), _d("0sTXyw=="))
        return false
    end
    if not name or name == _d("") then
        name = _d("dQd1G3QidR91FYU=") .. (#_0xcf.points + 1)
    end
    table.insert(_0xcf.points, { name = name, cf = _0xdf.CFrame })
    if _0xa2.rebuildPoints then
        _0xa2.rebuildPoints()
    end
    _0xc4(_d("dQd1G3QidR91FYV0JHUbdCB0JXUVdRh1EHUYdRWfhQ==") .. name, _d("yss="))
    return true, name
end

function _0xcf.find(name)
    name = string.lower(name or _d(""))
    for _0x61, _0x15 in _0xcf.points do
        if string.lower(_0x15.name) == name then
            return _0x15
        end
    end
    for _0x61, _0x15 in _0xcf.points do
        if string.find(string.lower(_0x15.name), name, 1, true) then
            return _0x15
        end
    end
    return nil
end




function _0xd0.stop()
    _0xd0.target = nil
    local _0xd9 = _0x74()
    if _0xd9 then
        _0x4e.CameraSubject = _0xd9
    end
    if _0xa2.rebuildPlayers then
        _0xa2.rebuildPlayers()
    end
end

function _0xd0.toggle(_0x87)
    if _0xd0.target == _0x87 then
        _0xd0.stop()
        _0xc4(_d("dTh1FXUUdR50K3URdRB1GHUddRCFdRd0LnUfdR50K3QidRB1GHUb"), _d("zMvDyg=="))
        return
    end
    local _0xd9 = _0x87.Character and _0x87.Character:FindFirstChildOfClass(_d("7dDIxMvKzME="))
    if _0xd9 then
        if _0x90.Freecam and _0x9f.Freecam then
            _0x9f.Freecam(false, true)
        end
        _0xd0.target = _0x87
        _0x4e.CameraSubject = _0xd9
        _0xc4(_d("dTh1FXUUdR50K3URdRV0K4V1EnUVhQ==") .. _0x87.DisplayName, _d("zMvDyg=="))
        if _0xa2.rebuildPlayers then
            _0xa2.rebuildPlayers()
        end
    end
end


RunService.Heartbeat:Connect(function()
    if _0xd0.target then
        local _0xd9 = _0xd0.target.Character and _0xd0.target.Character:FindFirstChildOfClass(_d("7dDIxMvKzME="))
        if _0xd9 and _0x4e.CameraSubject ~= _0xd9 then
            _0x4e.CameraSubject = _0xd9
        end
    end
end)

Players.PlayerRemoving:Connect(function(_0x87)
    if _0xd0.target == _0x87 then
        _0xd0.stop()
    end
    if _0xb.target == _0x87.Name and _0xa then
        _0xa:FireServer(_d("9tHK1Q=="))
    end
end)




local _0xf7 = _0x5b(_d("9sDJwMbRzMrL58rd"), {
    Name = _d("5PX67MvW1cDG0Q=="),
    LineThickness = 0.04,
    Color3 = _0xa6.A,
    SurfaceColor3 = _0xa6.A,
    SurfaceTransparency = 0.82,
    Parent = _0xad,
})
_0xa8(function()
    _0xf7.Color3 = _0xa6.A
    _0xf7.SurfaceColor3 = _0xa6.A
end)

function _0xd1.select(part)
    _0xd1.part = part
    _0xf7.Adornee = part
    if _0xa2.inspectInfo then
        _0xa2.inspectInfo(part)
    end
end

function _0xd1.teleport()
    local part = _0xd1.part
    if part and part.Parent and part:IsA(_d("58TWwPXE19E=")) then
        _0xcf.go(CFrame.new(part.Position + Vector3.new(0, part.Size.Y / 2 + 4, 0)))
        _0xc4(_d("dQd1EHUedRB1GnUbdCV0J4V1H4V1G3UUdC91EHUfdCd0Jg=="), _d("zMvDyg=="))
    else
        _0xc4(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUbdRR0L3UQdR90Jw=="), _d("0sTXyw=="))
    end
end

function _0xd1.hide()
    local part = _0xd1.part
    if part and part:IsA(_d("58TWwPXE19E=")) then
        _0xd1.hidden[part] = true
        part.LocalTransparencyModifier = 1
        _0xc4(_d("dQR1H3QldC50J3UbhXQndRt1HnQpdR91G4V0JoV0J3UQdRR0Kg=="), _d("zMvDyg=="))
    else
        _0xc4(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUbdRR0L3UQdR90Jw=="), _d("0sTXyw=="))
    end
end

function _0xd1.restore()
    local _0x81 = 0
    for part in _0xd1.hidden do
        if part.Parent then
            part.LocalTransparencyModifier = 0
        end
        _0x81 += 1
    end
    table.clear(_0xd1.hidden)
    _0xc4(_d("dTp1G3UfdRV1EnUVdRh1G4V1G3UUdC91EHUfdCd1G3UXn4U=") .. _0x81, _d("zMvDyg=="))
end




function _0xd2.setCustomMove(_0xf2)
    local _0xd9 = _0x74()
    if _0xf2 then
        if _0xd9 and not _0xd2.prev then
            _0xd2.prev = {
                WalkSpeed = _0xd9.WalkSpeed,
                UseJumpPower = _0xd9.UseJumpPower,
                JumpPower = _0xd9.JumpPower,
                JumpHeight = _0xd9.JumpHeight,
            }
        end
    elseif _0xd9 and _0xd2.prev then
        _0xd9.UseJumpPower = _0xd2.prev.UseJumpPower
        _0xd9.WalkSpeed = _0xd2.prev.WalkSpeed
        _0xd9.JumpPower = _0xd2.prev.JumpPower
        _0xd9.JumpHeight = _0xd2.prev.JumpHeight
        _0xd2.prev = nil
    end
end

function _0xd2.rejoin()
    local _0x4b = pcall(function()
        if game.JobId ~= _d("") then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _0x3)
        else
            TeleportService:Teleport(game.PlaceId, _0x3)
        end
    end)
    if not _0x4b then
        _0xc4(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV1GnUQdCV1EHUSdRV1HHQndR2FjXUXhfbR0MHMyoV1GHUQdRF1G3QkdCd0JnUadRh1G4w="), _d("ysPD"))
    end
end

function _0xd2.newServer()
    local _0x4b = pcall(function()
        TeleportService:Teleport(game.PlaceId, _0x3)
    end)
    if not _0x4b then
        _0xc4(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV0JHUZdRB1GHUddCd0KYV0JHUQdCV1F3UQdCWFjXUXhfbR0MHMyoV1GHUQdRF1G3QkdCd0JnUadRh1G4w="), _d("ysPD"))
    end
end

function _0xd2.respawn()
    local _0xd9 = _0x74()
    if _0xd9 then
        _0xd9.Health = 0
    end
end

RunService.Heartbeat:Connect(function()
    if _0x90.CustomMove then
        local _0xd9 = _0x74()
        if _0xd9 then
            _0xd9.WalkSpeed = _0x90.WalkSpeed
            _0xd9.UseJumpPower = true
            _0xd9.JumpPower = _0x90.JumpPower
        end
    end
end)


_0x0.JumpRequest:Connect(function()
    if _0x90.InfJump then
        local _0xd9 = _0x74()
        if _0xd9 then
            _0xd9:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)


_0x3.Idled:Connect(function()
    if _0x90.AntiAFK then
        _0x1:CaptureController()
        _0x1:ClickButton2(Vector2.zero)
    end
end)


_0x3.CharacterAdded:Connect(function(_0x7c)
    Fly.att, Fly.lv, Fly.al = nil, nil, nil
    Fly.vel = Vector3.zero
    table.clear(Noclip.touched)
    _0xd0.target = nil
    if _0xa2.rebuildPlayers then
        _0xa2.rebuildPlayers()
    end
    _0x7c:WaitForChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="), 5)
    task.wait(0.3)
    if _0x90.Fly then
        Fly.start()
    end
    if _0x90.Freeze or _0x90.Freecam then
        _0xde()
    end
    if _0x90.Freecam then
        _0x4e.CameraType = Enum.CameraType.Scriptable
    end
end)




local _0xf8 = 52

local _0xf9 = _0x5b(_d("49fEyMA="), {
    Name = _d("8szLwcrS"),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(580, 420),
    BackgroundTransparency = 1,
    _0xb0 = 5,
    Parent = _0x3f,
})
local _0xfa = _0x5b(_d("8Oz2xsTJwA=="), { Scale = _0x90.UIScale, Parent = _0xf9 })

local _0xfb = _0x5b(_d("49fEyMA="), {
    Name = _d("6MTMyw=="),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = _0x50.White,
    _0xc9 = true,
    _0xb0 = 5,
    Parent = _0xf9,
}, {
    _0x62(16),
    _0x5b(_d("8Ozi18TBzMDL0Q=="), {
        Rotation = 90,
        Color = ColorSequence.new(Color3.fromRGB(26, 26, 41), Color3.fromRGB(12, 12, 19)),
    }),
})
local _0xfc = _0x5b(_d("8Oz2xsTJwA=="), { Scale = 1, Parent = _0xfb })


local _0xfd = _0x5b(_d("8Oz20dfKzsA="), {
    Color = _0x50.White,
    Thickness = 1.5,
    Transparency = 0.25,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    Parent = _0xfb,
})
local _0xfe = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Parent = _0xfd })
_0xa8(function()
    _0xfe.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, _0xa6.A),
        ColorSequenceKeypoint.new(0.5, _0xa6.B),
        ColorSequenceKeypoint.new(1, _0xa6.A),
    })
end)
RunService.RenderStepped:Connect(function()
    if _0xf9.Visible then
        _0xfe.Rotation = (os.clock() * 50) % 360
    end
end)


local _0xff = _0x5b(_d("49fEyMA="), {
    Name = _d("8crV58TX"),
    Size = UDim2.new(1, 0, 0, _0xf8),
    BackgroundTransparency = 1,
    Parent = _0xfb,
})
_0x5b(_d("49fEyMA="), {
    Position = UDim2.new(0, 0, 1, -1),
    Size = UDim2.new(1, 0, 0, 1),
    BackgroundColor3 = _0x50.White,
    BackgroundTransparency = 0.92,
    _0xb9 = 0,
    Parent = _0xff,
})

local _0x100 = _0x5b(_d("49fEyMA="), {
    Position = UDim2.fromOffset(14, 10),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = _0x50.White,
    Parent = _0xff,
}, { _0x62(10) })
local _0x101 = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Rotation = 45, Parent = _0x100 })
_0xa8(function()
    _0x101.Color = _0xab()
end)
_0x5b(_d("8cDd0enEx8DJ"), {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    _0x54 = _d("5A=="),
    TextColor3 = _0x50.White,
    _0xbf = Enum.Font.GothamBlack,
    _0xc0 = 18,
    Parent = _0x100,
})
_0x5b(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(56, 8),
    Size = UDim2.fromOffset(200, 18),
    BackgroundTransparency = 1,
    _0x54 = _d("5OHo7OuF9eTr4Ok="),
    TextColor3 = _0x50.Text,
    _0xbf = Enum.Font.GothamBlack,
    _0xc0 = 15,
    _0xc1 = Enum.TextXAlignment.Left,
    Parent = _0xff,
})
local _0x44 = _0x5b(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(56, 27),
    Size = UDim2.fromOffset(200, 14),
    BackgroundTransparency = 1,
    _0x54 = _0xc.Version,
    TextColor3 = _0x50.Sub,
    _0xbf = Enum.Font.Gotham,
    _0xc0 = 11,
    _0xc1 = Enum.TextXAlignment.Left,
    Parent = _0xff,
})
local function _0x102()
    _0x44.Text = _0xc.Version .. _d("hYVnEoWF") .. _0x89(_0xc.Keys.Menu) .. _d("hYiFdRl1EHUYdCs=")
end
_0x102()

local _0x103 = _0x5b(_d("8cDd0efQ0dHKyw=="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -12, 0.5, 0),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = _0x50.Item,
    BackgroundTransparency = 0.3,
    _0x54 = _d("ZjI="),
    TextColor3 = _0x50.Sub,
    _0xbf = Enum.Font.GothamBold,
    _0xc0 = 22,
    _0x104 = false,
    Parent = _0xff,
}, { _0x62(9) })
_0x103.MouseEnter:Connect(function()
    _0x6d(_0x103, { BackgroundColor3 = _0x50.Bad, BackgroundTransparency = 0, TextColor3 = _0x50.White })
end)
_0x103.MouseLeave:Connect(function()
    _0x6d(_0x103, { BackgroundColor3 = _0x50.Item, BackgroundTransparency = 0.3, TextColor3 = _0x50.Sub })
end)


local _0x105 = _0x5b(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -52, 0.5, 0),
    Size = UDim2.fromOffset(0, 26),
    _0xbd = Enum.AutomaticSize.X,
    BackgroundColor3 = _0x50.Item,
    BackgroundTransparency = 0.3,
    Parent = _0xff,
}, { _0x62(8), _0x68(10, 0) })
local _0x106 = _0x5b(_d("8cDd0enEx8DJ"), {
    Size = UDim2.fromOffset(0, 26),
    _0xbd = Enum.AutomaticSize.X,
    BackgroundTransparency = 1,
    _0x54 = _d("iIiF4/X2"),
    TextColor3 = _0x50.Sub,
    _0xbf = Enum.Font.GothamMedium,
    _0xc0 = 11,
    Parent = _0x105,
})


local _0x107 = _0x5b(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(56, 44),
    Size = UDim2.fromOffset(240, 14),
    BackgroundTransparency = 1,
    _0x54 = _d("dT91HnQrdCKfhYiI"),
    TextColor3 = _0x50.Sub,
    _0xbf = Enum.Font.GothamMedium,
    _0xc0 = 11,
    _0xc1 = Enum.TextXAlignment.Left,
    Parent = _0xff,
})


local _0x108 = _0x5b(_d("8cDd0enEx8DJ"), {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.fromScale(0.5, 0.07),
    Size = UDim2.fromOffset(420, 22),
    BackgroundTransparency = 1,
    _0x54 = _d(""),
    TextColor3 = _0x50.Bad,
    _0xbf = Enum.Font.GothamBold,
    _0xc0 = 14,
    _0xc1 = Enum.TextXAlignment.Center,
    Parent = _0x3f,
})


_0xff.InputBegan:Connect(function(_0x45)
    if _0x76(_0x45) then
        local _0x109, _0x10a = _0x45.Position, _0xf9.Position
        _0xa3.finish = nil
        _0xa3.move = function(_0x10b)
            local _0xf1 = _0x10b.Position - _0x109
            local _0xef = _0xae()
            local _0x10c = _0xf9.AbsoluteSize
            local _0x10d = math.max((_0xef.X - _0x10c.X) / 2, 0)
            local _0x10e = math.max((_0xef.Y - _0x10c.Y) / 2, 0)
            _0xf9.Position = UDim2.new(
                0.5,
                math.clamp(_0x10a.X.Offset + _0xf1.X, -_0x10d, _0x10d),
                0.5,
                math.clamp(_0x10a.Y.Offset + _0xf1.Y, -_0x10e, _0x10e)
            )
        end
    end
end)


local _0x10f = _0x5b(_d("49fEyMA="), {
    Name = _d("9szBwMfE1w=="),
    Position = UDim2.fromOffset(0, _0xf8),
    Size = UDim2.new(0, 156, 1, -_0xf8),
    BackgroundColor3 = Color3.fromRGB(9, 9, 15),
    BackgroundTransparency = 0.45,
    _0xb9 = 0,
    Parent = _0xfb,
})
_0x5b(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.fromScale(1, 0),
    Size = UDim2.new(0, 1, 1, 0),
    BackgroundColor3 = _0x50.White,
    BackgroundTransparency = 0.93,
    _0xb9 = 0,
    Parent = _0x10f,
})

local _0x110 = _0x5b(_d("9sbXysnJzMvC49fEyMA="), {
    Position = UDim2.fromOffset(8, 10),
    Size = UDim2.new(1, -16, 1, -72),
    BackgroundTransparency = 1,
    _0xb9 = 0,
    _0x111 = 0,
    _0x112 = Enum.ScrollingDirection.Y,
    _0x113 = Enum.AutomaticSize.Y,
    _0x114 = UDim2.new(),
    Parent = _0x10f,
}, {
    _0x5b(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
})


local _0x115 = _0x5b(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 8, 1, -10),
    Size = UDim2.new(1, -16, 0, 46),
    BackgroundColor3 = _0x50.Card,
    Parent = _0x10f,
}, { _0x62(12), _0x64(_0x50.White, 0.93, 1) })

local _0x116 = _0x5b(_d("7MjEwsDpxMfAyQ=="), {
    Position = UDim2.fromOffset(7, 7),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = _0x50.Item,
    _0x117 = _d(""),
    Parent = _0x115,
}, { _0x62(16) })
local _0x118 = _0x5b(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(46, 7),
    Size = UDim2.new(1, -52, 0, 16),
    BackgroundTransparency = 1,
    _0x54 = _0x3.DisplayName,
    TextColor3 = _0x50.Text,
    _0xbf = Enum.Font.GothamBold,
    _0xc0 = 12,
    _0xc1 = Enum.TextXAlignment.Left,
    _0xcb = Enum.TextTruncate.AtEnd,
    Parent = _0x115,
})
local _0x119 = _0x5b(_d("8cDd0enEx8DJ"), {
    Position = UDim2.fromOffset(46, 23),
    Size = UDim2.new(1, -52, 0, 14),
    BackgroundTransparency = 1,
    _0x54 = _d("5Q==") .. _0x3.Name,
    TextColor3 = _0x50.Sub,
    _0xbf = Enum.Font.Gotham,
    _0xc0 = 10,
    _0xc1 = Enum.TextXAlignment.Left,
    _0xcb = Enum.TextTruncate.AtEnd,
    Parent = _0x115,
})

local _0x11a = {}
local function _0x11b(_0x11c, _0x11d)
    if _0x11a[_0x11c] then
        _0x11d.Image = _0x11a[_0x11c]
        return
    end
    task.spawn(function()
        local _0x4b, _0x11e = pcall(function()
            return Players:GetUserThumbnailAsync(_0x11c, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
        end)
        if _0x4b and _0x11e then
            _0x11a[_0x11c] = _0x11e
            if _0x11d.Parent then
                _0x11d.Image = _0x11e
            end
        end
    end)
end
_0x11b(_0x3.UserId, _0x116)


local _0x11f = _0x5b(_d("49fEyMA="), {
    Name = _d("5srL0cDL0Q=="),
    Position = UDim2.fromOffset(156, _0xf8),
    Size = UDim2.new(1, -156, 1, -_0xf8),
    BackgroundTransparency = 1,
    _0xc9 = true,
    Parent = _0xfb,
})


local _0x120 = _0x5b(_d("8cDd0efQ0dHKyw=="), {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 6),
    Size = UDim2.fromOffset(46, 32),
    BackgroundColor3 = _0x50.Card,
    _0x54 = _d(""),
    _0x104 = false,
    _0xb0 = 6,
    Parent = _0x3f,
}, { _0x62(10), _0x64(_0x50.White, 0.85, 1) })
for _0x10b = 1, 3 do
    _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, (_0x10b - 2) * 6),
        Size = UDim2.fromOffset(18, 2),
        BackgroundColor3 = _0x50.Text,
        _0xb9 = 0,
        _0xb0 = 7,
        Parent = _0x120,
    }, { _0x62(1) })
end


local _0x121 = true
local _0x122 = false
local function _0x123(_0x124)
    _0x121 = _0x124
    if _0x124 then
        _0xf9.Visible = true
        _0xfc.Scale = 0.92
        _0x6d(_0xfc, { Scale = 1 }, 0.22, Enum.EasingStyle.Back)
    else
        _0x6d(_0xfc, { Scale = 0.92 }, 0.12)
        task.delay(0.13, function()
            if not _0x121 then
                _0xf9.Visible = false
            end
        end)
    end
end


local function _0x125()
    _0x122 = true
    _0x3f.Enabled = false
end

local function _0x126()
    _0x122 = false
    _0x3f.Enabled = true
    _0x123(true)
end

_0x120.Activated:Connect(function()
    _0x123(not _0x121)
end)
_0x103.Activated:Connect(function()
    _0x123(false)
end)




local _0x127 = {}
local _0x128 = {}
local _0x129

local function _0x12a(name)
    local _0x12b = _0x5b(_d("9sbXysnJzMvC49fEyMA="), {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        _0xb9 = 0,
        _0x111 = 3,
        _0x112 = Enum.ScrollingDirection.Y,
        _0x113 = Enum.AutomaticSize.Y,
        _0x114 = UDim2.new(),
        _0xb6 = false,
        Parent = _0x11f,
    }, {
        _0x5b(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
        _0x5b(_d("8Oz1xMHBzMvC"), {
            PaddingTop = UDim.new(0, 12),
            _0x6c = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 12),
            _0x6b = UDim.new(0, 14),
        }),
    })
    _0xa8(function()
        _0x12b.ScrollBarImageColor3 = _0xa6.A
    end)
    _0x127[name] = _0x12b
    return _0x12b
end

local function _0x12c(name)
    _0x129 = name
    for _0x12d, _0x12b in _0x127 do
        if _0x12d == name then
            if not _0x12b.Visible then
                _0x12b.Position = UDim2.fromOffset(16, 0)
                _0x12b.Visible = true
                _0x6d(_0x12b, { Position = UDim2.fromOffset(0, 0) }, 0.25)
            end
        else
            _0x12b.Visible = false
        end
    end
    for _0x12e, _0xb7 in _0x128 do
        local active = _0x12e == name
        _0x6d(_0xb7.glow, { BackgroundTransparency = active and 0.8 or 1 })
        _0x6d(_0xb7.bar, { BackgroundTransparency = active and 0 or 1 })
        _0x6d(_0xb7.text, { TextColor3 = active and _0x50.Text or _0x50.Sub })
        _0x6d(_0xb7.btn, { BackgroundTransparency = 1 })
    end
end

local function _0x12f(name, icon, _0x130)
    local btn = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        Name = name,
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 1,
        _0x54 = _d(""),
        _0x104 = false,
        _0xca = _0x72(),
        Parent = _0x110,
    }, { _0x62(10) })

    local glow = _0x5b(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x50.White,
        BackgroundTransparency = 1,
        Parent = btn,
    }, { _0x62(10) })
    local _0x131 = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Rotation = 0, Parent = glow })

    local bar = _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.fromOffset(3, 18),
        BackgroundColor3 = _0x50.White,
        BackgroundTransparency = 1,
        _0xb9 = 0,
        Parent = btn,
    }, { _0x62(2) })
    local _0x132 = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Rotation = 90, Parent = bar })

    _0xa8(function()
        _0x131.Color = _0xab()
        _0x132.Color = _0xab()
    end)

    local _0x133 = _0x5b(_d("8cDd0enEx8DJ"), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 22, 0.5, 0),
        Size = UDim2.fromOffset(24, 24),
        BackgroundTransparency = 1,
        _0x54 = icon,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 16,
        Parent = btn,
    })
    local _0x134 = _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(42, 0),
        Size = UDim2.new(1, -46, 1, 0),
        BackgroundTransparency = 1,
        _0x54 = _0x130,
        TextColor3 = _0x50.Sub,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        Parent = btn,
    })

    _0x128[name] = { btn = btn, glow = glow, bar = bar, icon = _0x133, text = _0x134 }

    btn.Activated:Connect(function()
        _0x12c(name)
    end)
    btn.MouseEnter:Connect(function()
        if _0x129 ~= name then
            _0x6d(btn, { BackgroundTransparency = 0.6 })
        end
    end)
    btn.MouseLeave:Connect(function()
        _0x6d(btn, { BackgroundTransparency = 1 })
    end)
end




local function _0x135(_0x12b, _0x43)
    local _0x136 = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xbd = Enum.AutomaticSize.Y,
        BackgroundColor3 = _0x50.Card,
        _0xca = _0x72(),
        Parent = _0x12b,
    }, {
        _0x62(12),
        _0x64(_0x50.White, 0.93, 1),
        _0x5b(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
        _0x68(10),
    })
    local _0x130 = _0x5b(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        _0x54 = _0x43,
        TextColor3 = _0xa6.A,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 11,
        _0xc1 = Enum.TextXAlignment.Left,
        _0xca = _0x72(),
        Parent = _0x136,
    })
    _0xa8(function()
        _0x130.TextColor3 = _0xa6.A
    end)
    return _0x136, _0x130
end

local function _0x137(_0x138, text)
    return _0x5b(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xbd = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0x54 = text,
        TextColor3 = _0x50.Sub,
        _0xbf = Enum.Font.Gotham,
        _0xc0 = 12,
        _0x139 = true,
        _0xc1 = Enum.TextXAlignment.Left,
        _0xc2 = Enum.TextYAlignment.Top,
        _0xca = _0x72(),
        Parent = _0x138,
    })
end

local function _0x13a(_0x138, _0x130, _0x20, _0x13b, _0x13c)
    _0x13b = _0x13b or {}
    local _0x13d = _0x13b.desc ~= nil
    local _0x13e = _0x13b.bind and 120 or 74

    local _0x13f = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, _0x13d and 48 or 40),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 0.3,
        _0x54 = _d(""),
        _0x104 = false,
        _0xca = _0x72(),
        Parent = _0x138,
    }, { _0x62(9) })

    _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, _0x13d and 7 or 0),
        Size = _0x13d and UDim2.new(1, -_0x13e, 0, 18) or UDim2.new(1, -_0x13e, 1, 0),
        BackgroundTransparency = 1,
        _0x54 = _0x130,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        _0xcb = Enum.TextTruncate.AtEnd,
        Parent = _0x13f,
    })
    if _0x13d then
        _0x5b(_d("8cDd0enEx8DJ"), {
            Position = UDim2.fromOffset(12, 25),
            Size = UDim2.new(1, -_0x13e, 0, 14),
            BackgroundTransparency = 1,
            _0x54 = _0x13b.desc,
            TextColor3 = _0x50.Sub,
            _0xbf = Enum.Font.Gotham,
            _0xc0 = 11,
            _0xc1 = Enum.TextXAlignment.Left,
            _0xcb = Enum.TextTruncate.AtEnd,
            Parent = _0x13f,
        })
    end

    if _0x13b.bind then
        local _0x140 = _0x5b(_d("49fEyMA="), {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -64, 0.5, 0),
            Size = UDim2.fromOffset(0, 22),
            _0xbd = Enum.AutomaticSize.X,
            BackgroundColor3 = _0x50.Card,
            Parent = _0x13f,
        }, { _0x62(6), _0x64(_0x50.White, 0.9, 1), _0x68(8, 0) })
        local _0x141 = _0x5b(_d("8cDd0enEx8DJ"), {
            Size = UDim2.fromOffset(0, 22),
            _0xbd = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            _0x54 = _0x89(_0xc.Keys[_0x13b.bind]),
            TextColor3 = _0x50.Sub,
            _0xbf = Enum.Font.GothamBold,
            _0xc0 = 11,
            Parent = _0x140,
        })
        _0x8c(_0x13b.bind, _0x141)
    end

    local _0x142 = _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(44, 24),
        BackgroundColor3 = _0x50.Off,
        Parent = _0x13f,
    }, { _0x62(12) })
    local _0x143 = _0x5b(_d("49fEyMA="), {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = _0x50.White,
        BackgroundTransparency = 1,
        Parent = _0x142,
    }, { _0x62(12) })
    local _0x144 = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Parent = _0x143 })
    _0xa8(function()
        _0x144.Color = _0xab()
    end)
    local _0x145 = _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = _0x50.White,
        Parent = _0x142,
    }, { _0x62(9) })

    local function _0x146(_0x60)
        return _0x60 and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
    end

    _0x9f[_0x20] = function(_0x60, _0x147)
        _0x90[_0x20] = _0x60
        _0x6d(_0x143, { BackgroundTransparency = _0x60 and 0 or 1 }, 0.2)
        _0x6d(_0x145, { Position = _0x146(_0x60) }, 0.22, Enum.EasingStyle.Back)
        if _0x13c then
            _0x13c(_0x60)
        end
        if not _0x147 then
            _0xc4(_0x130 .. (_0x60 and _d("n4V1N3U/dT4=") or _d("n4V1N3UOdT91Pg==")), _0x60 and _d("yss=") or _d("ysPD"))
        end
    end

    _0x13f.Activated:Connect(function()
        _0x9f[_0x20](not _0x90[_0x20])
    end)
    _0x13f.MouseEnter:Connect(function()
        _0x6d(_0x13f, { BackgroundColor3 = _0x50.ItemHover })
    end)
    _0x13f.MouseLeave:Connect(function()
        _0x6d(_0x13f, { BackgroundColor3 = _0x50.Item })
    end)

    _0x143.BackgroundTransparency = _0x90[_0x20] and 0 or 1
    _0x145.Position = _0x146(_0x90[_0x20])
    return _0x13f
end

local function _0x148(_0x138, _0x130, _0x20, _0x2d, _0x149, _0x13c, _0x14a)
    _0x14a = _0x14a or 1
    local _0x13f = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 0.3,
        _0xca = _0x72(),
        Parent = _0x138,
    }, { _0x62(9) })

    _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -90, 0, 18),
        BackgroundTransparency = 1,
        _0x54 = _0x130,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        _0xcb = Enum.TextTruncate.AtEnd,
        Parent = _0x13f,
    })

    
    local _0x14b = _0x5b(_d("8cDd0efK3Q=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 6),
        Size = UDim2.fromOffset(56, 22),
        BackgroundColor3 = _0x50.Card,
        _0x54 = _d(""),
        TextColor3 = _0xa6.A,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 12,
        _0x14c = true,
        Parent = _0x13f,
    }, { _0x62(6), _0x64(_0x50.White, 0.92, 1) })

    local bar = _0x5b(_d("49fEyMA="), {
        Position = UDim2.fromOffset(12, 40),
        Size = UDim2.new(1, -24, 0, 6),
        BackgroundColor3 = _0x50.Off,
        Parent = _0x13f,
    }, { _0x62(3) })
    local _0x14d = _0x5b(_d("49fEyMA="), {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = _0x50.White,
        _0xb9 = 0,
        Parent = bar,
    }, { _0x62(3) })
    local _0x144 = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Parent = _0x14d })
    local _0x145 = _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = _0x50.White,
        Parent = bar,
    }, { _0x62(8) })
    local _0x14e = _0x5b(_d("8Oz20dfKzsA="), { Thickness = 2, Parent = _0x145 })

    _0xa8(function()
        _0x144.Color = _0xab()
        _0x14e.Color = _0xa6.A
        _0x14b.TextColor3 = _0xa6.A
    end)

    local _0x14f = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        Position = UDim2.fromOffset(0, 28),
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundTransparency = 1,
        _0x54 = _d(""),
        Parent = _0x13f,
    })

    local function _0x150(_0x60)
        if _0x14a < 0.1 then
            return string.format(_d("gIuXww=="), _0x60)
        elseif _0x14a < 1 then
            return string.format(_d("gIuUww=="), _0x60)
        end
        return _0x11(math.floor(_0x60 + 0.5))
    end

    local function _0x151(_0x60)
        local _0xda = math.clamp((_0x60 - _0x2d) / (_0x149 - _0x2d), 0, 1)
        _0x14d.Size = UDim2.fromScale(_0xda, 1)
        _0x145.Position = UDim2.fromScale(_0xda, 0.5)
        _0x14b.Text = _0x150(_0x60)
    end

    
    
    local function _0x152(_0x60, _0x153)
        if not _0x153 then
            _0x60 = math.floor(_0x60 / _0x14a + 0.5) * _0x14a
        end
        _0x60 = math.clamp(_0x60, _0x2d, _0x149)
        _0x90[_0x20] = _0x60
        _0x151(_0x60)
        if _0x153 then
            if _0xa1[_0x20] then
                _0xa1[_0x20] = nil
                if _0x13c then
                    _0x13c(_0x60)
                end
            end
        else
            _0xa1[_0x20] = true
            if _0x13c then
                _0x13c(_0x60)
            end
        end
    end
    _0xa0[_0x20] = _0x152

    local _0x154 = _0x138:FindFirstAncestorOfClass(_d("9sbXysnJzMvC49fEyMA="))

    local function _0x155(_0x156)
        local _0xda = math.clamp((_0x156 - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        _0x152(_0x2d + (_0x149 - _0x2d) * _0xda)
    end

    _0x14f.InputBegan:Connect(function(_0x45)
        if _0x76(_0x45) then
            if _0x154 then
                _0x154.ScrollingEnabled = false
            end
            _0x6d(_0x145, { Size = UDim2.fromOffset(20, 20) }, 0.12)
            _0x155(_0x45.Position.X)
            _0xa3.move = function(_0x10b)
                _0x155(_0x10b.Position.X)
            end
            _0xa3.finish = function()
                if _0x154 then
                    _0x154.ScrollingEnabled = true
                end
                _0x6d(_0x145, { Size = UDim2.fromOffset(16, 16) }, 0.12)
            end
        end
    end)

    _0x14b.FocusLost:Connect(function()
        local _0x81 = _0x1d(_0x14b.Text)
        if _0x81 then
            _0x152(_0x81)
        else
            _0x151(_0x90[_0x20])
        end
    end)

    _0x151(_0x90[_0x20])
    return _0x13f
end

local function _0x157(_0x138, text, _0x158, _0x6e, _0x10c, _0x159)
    _0x6e = _0x6e or _d("ws3K1tE=")
    local _0x15a = _0x50.Item
    local _0x15b = _0x50.ItemHover
    if _0x6e == _d("wcTLwsDX") then
        _0x15a = Color3.fromRGB(66, 28, 40)
        _0x15b = Color3.fromRGB(104, 38, 56)
    elseif _0x6e == _d("1dfMyMTX3A==") then
        _0x15a = _0x50.White
    end

    local btn = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        Size = _0x10c or UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x15a,
        BackgroundTransparency = _0x6e == _d("1dfMyMTX3A==") and 0 or 0.3,
        _0x54 = text,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 12,
        _0x104 = false,
        _0xca = _0x159 or _0x72(),
        Parent = _0x138,
    }, { _0x62(9) })

    if _0x6e == _d("1dfMyMTX3A==") then
        local _0x15c = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Parent = btn })
        _0xa8(function()
            _0x15c.Color = _0xab()
        end)
    end

    btn.MouseEnter:Connect(function()
        if _0x6e == _d("1dfMyMTX3A==") then
            _0x6d(btn, { BackgroundTransparency = 0.15 })
        else
            _0x6d(btn, { BackgroundColor3 = _0x15b, BackgroundTransparency = 0.1 })
        end
    end)
    btn.MouseLeave:Connect(function()
        if _0x6e == _d("1dfMyMTX3A==") then
            _0x6d(btn, { BackgroundTransparency = 0 })
        else
            _0x6d(btn, { BackgroundColor3 = _0x15a, BackgroundTransparency = 0.3 })
        end
    end)
    btn.Activated:Connect(_0x158)
    return btn
end

local function _0x15d(_0x138, text, _0x158, _0x6e)
    return _0x157(_0x138, text, _0x158, _0x6e)
end


local function _0x15e(_0x138, _0x15f)
    local _0x13f = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        _0xca = _0x72(),
        Parent = _0x138,
    }, {
        _0x5b(_d("8OzpzNbR6cTcytDR"), {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })
    local _0x81 = #_0x15f
    for _0x10b, _0x21 in _0x15f do
        _0x157(_0x13f, _0x21[1], _0x21[2], _0x21[3], UDim2.new(1 / _0x81, -(6 * (_0x81 - 1)) / _0x81, 1, 0), _0x10b)
    end
    return _0x13f
end


local function _0x160(_0x138, text, _0x161, _0x162, _0x6e, _0x158)
    local _0x6a = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -_0x161, 0.5, 0),
        Size = UDim2.fromOffset(_0x162, 28),
        BackgroundColor3 = _0x6e == _d("1dfMyMTX3A==") and _0x50.White or _0x50.Card,
        _0x54 = text,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 11,
        _0x104 = false,
        Parent = _0x138,
    }, { _0x62(8) })
    if _0x6e == _d("1dfMyMTX3A==") then
        _0x5b(_d("8Ozi18TBzMDL0Q=="), { Color = _0xab(), Parent = _0x6a })
    end
    _0x6a.Activated:Connect(_0x158)
    return _0x6a
end


local function _0x163(_0x138, _0x164, _0x165, _0x166, _0x13b)
    _0x13b = _0x13b or {}
    local _0x13f = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        _0xca = _0x72(),
        Parent = _0x138,
    })
    local _0x167 = 92
    local _0x168 = _0x5b(_d("8cDd0efK3Q=="), {
        Size = UDim2.new(1, -(_0x167 + 6), 1, 0),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 0.3,
        _0x54 = _d(""),
        _0x169 = _0x164,
        _0x16a = _0x50.Sub,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        _0x14c = false,
        Parent = _0x13f,
    }, { _0x62(9), _0x68(12, 0) })
    local btn = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, _0x167, 1, 0),
        BackgroundColor3 = _0x50.White,
        _0x54 = _0x165,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 12,
        _0x104 = false,
        Parent = _0x13f,
    }, { _0x62(9) })
    local _0x15c = _0x5b(_d("8Ozi18TBzMDL0Q=="), { Parent = btn })
    _0xa8(function()
        _0x15c.Color = _0xab()
    end)

    local function _0x16b()
        local text = _0x168.Text
        if not _0x13b.keep then
            _0x168.Text = _d("")
        end
        _0x166(text)
    end
    btn.Activated:Connect(_0x16b)
    _0x168.FocusLost:Connect(function(_0x4d)
        if _0x4d then
            _0x16b()
            if _0x13b.refocus then
                _0x168:CaptureFocus()
            end
        end
    end)
    return _0x168
end


local function _0x16c(_0x138, _0x130, _0x16d)
    local _0x13f = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 0.3,
        _0xca = _0x72(),
        Parent = _0x138,
    }, { _0x62(9) })
    _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 6),
        Size = UDim2.new(1, -24, 0, 14),
        BackgroundTransparency = 1,
        _0x54 = _0x130,
        TextColor3 = _0x50.Sub,
        _0xbf = Enum.Font.Gotham,
        _0xc0 = 11,
        _0xc1 = Enum.TextXAlignment.Left,
        Parent = _0x13f,
    })
    local _0x168 = _0x5b(_d("8cDd0efK3Q=="), {
        Position = UDim2.fromOffset(12, 24),
        Size = UDim2.new(1, -96, 0, 24),
        BackgroundColor3 = _0x50.Card,
        _0x54 = _0x16d(),
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 12,
        _0xc1 = Enum.TextXAlignment.Left,
        _0x14c = false,
        _0xc9 = true,
        Parent = _0x13f,
    }, { _0x62(6), _0x68(8, 0) })
    local btn = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -10, 0, 22),
        Size = UDim2.fromOffset(64, 28),
        BackgroundColor3 = _0x50.Card,
        _0x54 = _d("5ur1/A=="),
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 11,
        _0x104 = false,
        Parent = _0x13f,
    }, { _0x62(8) })
    local function _0x16e()
        _0x168.Text = _0x16d()
    end
    btn.Activated:Connect(function()
        _0x16e()
        _0x168:CaptureFocus()
        _0x168.CursorPosition = #_0x168.Text + 1
        _0x168.SelectionStart = 1
        _0xc4(_d("dQd1EHUfdCR0J4V1F3QudRF1EHUedRB1GIWIhXUYdRV1E3UZdR2F5tHXyY7m"), _d("zMvDyg=="))
    end)
    return _0x168, _0x16e
end


local function _0x16f(_0x138, _0x130)
    local _0x13f = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundTransparency = 1,
        _0xca = _0x72(),
        Parent = _0x138,
    })
    _0x5b(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(0.45, 0, 1, 0),
        BackgroundTransparency = 1,
        _0x54 = _0x130,
        TextColor3 = _0x50.Sub,
        _0xbf = Enum.Font.Gotham,
        _0xc0 = 12,
        _0xc1 = Enum.TextXAlignment.Left,
        Parent = _0x13f,
    })
    return _0x5b(_d("8cDd0enEx8DJ"), {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.55, 0, 1, 0),
        BackgroundTransparency = 1,
        _0x54 = _d("iA=="),
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 12,
        _0xc1 = Enum.TextXAlignment.Right,
        _0xcb = Enum.TextTruncate.AtEnd,
        Parent = _0x13f,
    })
end


local function _0x170(_0x138, _0x130, _0x171)
    local _0x13f = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 0.3,
        _0x54 = _d(""),
        _0x104 = false,
        _0xca = _0x72(),
        Parent = _0x138,
    }, { _0x62(9) })
    _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -90, 1, 0),
        BackgroundTransparency = 1,
        _0x54 = _0x130,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        Parent = _0x13f,
    })
    local _0x140 = _0x5b(_d("49fEyMA="), {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.fromOffset(0, 24),
        _0xbd = Enum.AutomaticSize.X,
        BackgroundColor3 = _0x50.Card,
        Parent = _0x13f,
    }, { _0x62(6), _0x64(_0x50.White, 0.9, 1), _0x68(10, 0) })
    local _0x141 = _0x5b(_d("8cDd0enEx8DJ"), {
        Size = UDim2.fromOffset(0, 24),
        _0xbd = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        _0x54 = _0x89(_0xc.Keys[_0x171]),
        TextColor3 = _0x50.Sub,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 11,
        Parent = _0x140,
    })
    _0x8c(_0x171, _0x141)

    _0x13f.Activated:Connect(function()
        _0x8e()
        _0xa4.waiting = { name = _0x171 }
        _0x141.Text = _d("i4uL")
        _0xc4(_d("dTh1FXUTdRl1HYV1H3UedRV1F3UddC10JoWN4NbGhYiFdRt0J3UZdRB1GHUVjA=="), _d("zMvDyg=="))
    end)
    _0x13f.MouseEnter:Connect(function()
        _0x6d(_0x13f, { BackgroundColor3 = _0x50.ItemHover })
    end)
    _0x13f.MouseLeave:Connect(function()
        _0x6d(_0x13f, { BackgroundColor3 = _0x50.Item })
    end)
end

local function _0x172(_0x138)
    local _0x13f = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 64),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 0.3,
        _0xca = _0x72(),
        Parent = _0x138,
    }, { _0x62(9) })

    _0x5b(_d("8cDd0enEx8DJ"), {
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -24, 0, 18),
        BackgroundTransparency = 1,
        _0x54 = _d("dQN1F3UQdCd1G3UXdRV0KoV0J3UQdRl1FQ=="),
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        Parent = _0x13f,
    })

    local _0x173 = _0x5b(_d("49fEyMA="), {
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 28),
        BackgroundTransparency = 1,
        Parent = _0x13f,
    }, {
        _0x5b(_d("8OzpzNbR6cTcytDR"), {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    })

    local _0x174 = {}
    for _0x10b, _0x14 in _0xa5 do
        local _0x175 = _0x5b(_d("8cDd0efQ0dHKyw=="), {
            Size = UDim2.fromOffset(26, 26),
            BackgroundColor3 = _0x50.White,
            _0x54 = _d(""),
            _0x104 = false,
            _0xca = _0x10b,
            Parent = _0x173,
        }, {
            _0x62(13),
            _0x5b(_d("8Ozi18TBzMDL0Q=="), { Rotation = 45, Color = ColorSequence.new(_0x14.A, _0x14.B) }),
        })
        _0x174[_0x10b] = _0x5b(_d("8Oz20dfKzsA="), {
            Color = _0x50.White,
            Thickness = 2,
            Transparency = _0x10b == 1 and 0 or 1,
            Parent = _0x175,
        })
        _0x175.Activated:Connect(function()
            _0xaa(_0x14)
            for _0x176, _0xbb in _0x174 do
                _0xbb.Transparency = _0x176 == _0x10b and 0 or 1
            end
            _0xc4(_d("dQd1EHUZdRWfhQ==") .. _0x14.name, _d("zMvDyg=="))
        end)
    end
end




_0xd3 = _0x5b(_d("49fEyMA="), {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -16, 0.5, 0),
    Size = UDim2.fromOffset(76, 130),
    BackgroundTransparency = 1,
    _0xb6 = false,
    _0xb0 = 4,
    Parent = _0x3f,
}, {
    _0x5b(_d("8OzpzNbR6cTcytDR"), {
        Padding = UDim.new(0, 10),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }),
})

local function _0x177(text, _0x178)
    local _0x6a = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.fromOffset(72, 54),
        BackgroundColor3 = _0x50.Card,
        BackgroundTransparency = 0.15,
        _0x54 = text,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 13,
        _0x104 = false,
        _0xb0 = 4,
        Parent = _0xd3,
    }, { _0x62(14), _0x64(_0x50.White, 0.85, 1) })
    _0x6a.InputBegan:Connect(function(_0x45)
        if _0x76(_0x45) then
            _0x178(true)
            local _0x179
            _0x179 = _0x45.Changed:Connect(function()
                if _0x45.UserInputState == Enum.UserInputState.End then
                    _0x178(false)
                    _0x179:Disconnect()
                end
            end)
        end
    end)
end
_0x177(_d("dTd1N3UwdQV1AA=="), function(_0x60)
    Fly.up = _0x60
end)
_0x177(_d("dTd1OHU9dTI="), function(_0x60)
    Fly.down = _0x60
end)




_0x12f(_d("yMrTwA=="), _d("VToqJg=="), _d("dTF1F3UddRN1EHUYdR11EA=="))
_0x12f(_d("0dU="), _d("VTo2KA=="), _d("dQd1EHUedRB1GnUbdCV0Jw=="))
_0x12f(_d("1cnE3MDX1g=="), _d("VTo0AA=="), _d("dT11FnQldRt1H3Ud"))
_0x12f(_d("08zW0MTJ"), _d("VTo0JA=="), _d("dTd1HXUSdCZ1FXUe"))
_0x12f(_d("zMvRwNfDxMbA"), _d("VTorDQ=="), _d("dT11GHQndRB0JXQhdRB1HHQk"))
_0x12f(_d("xsrIx8TR"), _d("VTo+BA=="), _d("dTd0LnUTdR11F3UVdRh1HXUQ"))
_0x12f(_d("xMzI0cDW0Q=="), _d("RzIr"), _d("5MzIhfHA1tE="))
_0x12f(_d("0crKydY="), _d("VTo+BQ=="), _d("dT11GHQkdCd0JXQmdRl1EHUYdCd0Lg=="))
_0x12f(_d("xsrL1srJwA=="), _d("RykN"), _d("dT91G3UYdCR1G3UedCk="))
_0x12f(_d("1sDR0czLwtY="), _d("Rz88"), _d("dTh1FXQkdCd0JXUbdRx1H3Ud"))




local function _0x17a()
    local _0x17b = {
        _d("48nc"), _d("68rGyczV"), _d("49fAwN/A"), _d("49fAwMbEyA=="), _d("5tDW0crI6MrTwA=="), _d("7MvD79DI1Q=="), _d("5snMxs7x9Q=="),
        _d("4Pb1"), _d("8dfExsDX1g=="), _d("49DJycfXzMLN0Q=="), _d("68rjysI="), _d("5tfK1tbNxMzX"), _d("7fDh"), _d("7MvW1cDG0crX"), _d("5MvRzOTj7g=="), _d("5MzI5szXxsnA"),
        _d("5NDRyvDWwO3AxMnMy8I="), _d("5NDRyuDU0MzV58DW0Q=="),
    }
    for _0x61, _0x20 in _0x17b do
        if _0x90[_0x20] and _0x9f[_0x20] then
            _0x9f[_0x20](false, true)
        end
    end
    if _0x90.ESPNames ~= _0x9e.ESPNames and _0x9f.ESPNames then
        _0x9f.ESPNames(_0x9e.ESPNames, true)
    end
    local _0x17c = {
        _d("48nc9tXAwME="), _d("8sTJzvbVwMDB"), _d("79DI1fXK0sDX"), _d("4tfE08zR3A=="), _d("4+rz"), _d("8czIwOrD4cTc"),
        _d("4Pb14czW0cTLxsA="), _d("49fAwMbEyPbVwMDB"), _d("5sTI6MTd/8rKyA=="),
    }
    for _0x61, _0x20 in _0x17c do
        local _0x17d = _0xa0[_0x20]
        if _0x17d then
            _0x17d(_0x9e[_0x20], true)
        end
    end
    _0xc4(_d("dTd0JHUQhXUYdRV0JHQndCV1G3UcdR91HYV0JHUUdCV1G3QtdRB1GHQu"), _d("zMvDyg=="))
end




do
    local _0x12b = _0x12a(_d("yMrTwA=="))

    local _0x17e = _0x135(_0x12b, _d("dTp1O3U+dSR1B4V1PYV1P3U7dT51PnU9dTJ1PXU9"))
    _0x13a(_0x17e, _d("dTp1G3UedDR0Jw=="), _d("48nc"), { desc = _d("8uT24YWKhXQkdCd1HXUfhY6F9tXExsCJhebR18k="), bind = _d("48nc") }, function(_0x60)
        if _0x60 then
            Fly.start()
        else
            Fly.stop()
        end
        _0xdd()
    end)
    _0x148(_0x17e, _d("dQR1H3UbdCV1G3QkdCd0KYV1GnUbdR50NHQndRU="), _d("48nc9tXAwME="), 10, 300)
    _0x13a(_0x17e, _d("dTh1G3UfdR51HXUa"), _d("68rGyczV"), { desc = _d("dTp0JXUbdCB1G3URdR10J3QphXQkdR91F3UbdRJ0KYV0JHQndRB1GHQu"), bind = _d("68rGyczV") }, function(_0x60)
        if not _0x60 then
            Noclip.restore()
        end
    end)
    _0x13a(_0x17e, _d("dTJ1FXUZdRt0JXUbdRJ1HXQndCmFdRp1EHQldCR1G3UYdRV1E3UV"), _d("49fAwN/A"), { desc = _d("dTJ1FXUfdCV1EHUadR10J3QphXUYdRWFdRl1EHQkdCd1EIWN5MvGzcrXwMGM") }, function()
        _0xde()
    end)

    local _0x17f = _0x135(_0x12b, _d("dTp1MHUFdQR1O3U4dTV1Mw=="))
    _0x13a(_0x17f, _d("dQR1F3UbdCqFdCR1H3UbdCV1G3QkdCd0KYV1HYV1GnQldC51E3UbdR8="), _d("5tDW0crI6MrTwA=="), { desc = _d("dT10JHUadRt1HnQpdRJ1G3UXdRV0J3QphXUadRt1HnUSdCZ1GHUfdR2FdRh1HXUTdRA=") }, _0xd2.setCustomMove)
    _0x148(_0x17f, _d("dQR1H3UbdCV1G3QkdCd0KYV1FHUQdRZ1FQ=="), _d("8sTJzvbVwMDB"), 8, 250)
    _0x148(_0x17f, _d("dQR1HXUedRWFdRp0JXQudRN1H3UV"), _d("79DI1fXK0sDX"), 20, 400)
    local function _0x180(_0x181)
        return function()
            _0xa0.WalkSpeed(_0x181)
            if not _0x90.CustomMove then
                _0x9f.CustomMove(true, true)
            end
            _0xc4(_d("dQR1H3UbdCV1G3QkdCd0KZ+F") .. _0x181, _d("zMvDyg=="))
        end
    end
    _0x15e(_0x17f, {
        { _d("lJM="), _0x180(16) },
        { _d("kJU="), _0x180(50) },
        { _d("lJWV"), _0x180(100) },
        { _d("l5WV"), _0x180(200) },
    })
    _0x13a(_0x17f, _d("dTR1EHQkdR91G3UYdRB0InUYdC51HIV1GnQldC51E3UbdR8="), _d("7MvD79DI1Q=="), { desc = _d("dTp0JXQudRZ1FXQndCmFdRp0JXQqdRl1G4V1F4V1F3UbdRJ1EXQmdCB1EA==") })
    _0x13a(_0x17f, _d("5snMxs6F8fU="), _d("5snMxs7x9Q=="), { desc = _d("5tHXyYWOhXUfdR51HXUfhXUadRuFdRJ1EHUZdR51EA==") })
    _0x148(_0x17f, _d("dTZ0JXUVdRd1HXQndRV0I3UddCo="), _d("4tfE08zR3A=="), 0, 400, function(_0x60)
        workspace.Gravity = _0x60
    end)
end




do
    local _0x12b = _0x12a(_d("0dU="))

    local _0x136 = _0x135(_0x12b, _d("dQd1MHU+dTB1OnU7dQV1Bw=="))
    _0x15e(_0x136, {
        {
            _d("dTh1NXUydTV1MQ=="),
            function()
                _0xcf.goBack()
            end,
        },
        {
            _d("dTh1NYV1BHU6dTV1N3U4"),
            function()
                _0xcf.toSpawn()
            end,
        },
    })
    _0x163(_0x136, _d("/YmF/ImF/4WFjXUYdRV1GnQldR11GXUQdCWFlYmFkJWJhZWM"), _d("dQd1MHU+dTB1OnU7dQV1Bw=="), function(text)
        local _0x60 = _0x7f(text)
        if _0x60 then
            _0xcf.toPos(_0x60)
        else
            _0xc4(_d("dQF1G3QldRl1FXQnn4X9iYX8iYX/"), _d("0sTXyw=="))
        end
    end, { keep = true })
    _0x16c(_0x136, _d("dTl1G3QqhXUadRt1EnUddCN1HXQqhY3m6vX8iYV1EnUVdCd1EHUZhebR18mO5ow="), function()
        local _0xdf = _0x75()
        return _0xdf and _0x7d(_0xdf.Position) or _d("iA==")
    end)

    local _0x182 = _0x135(_0x12b, _d("dQR1O3UAdQV1NXU4dSR1OHU4dQ51MIV1B3U7dQJ1P3U9"))
    _0x163(_0x182, _d("dTh1FXUSdRd1FXUYdR11EIV0J3UbdCJ1H3Ud"), _d("dQR1O3UAdQV1NXU4dT11B3UJ"), function(text)
        _0xcf.save((string.match(text, _d("+4DWj42LiIyA1o+B"))))
    end)
    local _0x183 = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xbd = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xca = _0x72(),
        Parent = _0x182,
    }, {
        _0x5b(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    _0xa2.rebuildPoints = function()
        for _0x61, _0x9 in _0x183:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then
                _0x9:Destroy()
            end
        end
        if #_0xcf.points == 0 then
            _0x5b(_d("8cDd0enEx8DJ"), {
                Size = UDim2.new(1, 0, 0, 32),
                BackgroundTransparency = 1,
                _0x54 = _d("dQd1G3QidRB1H4V1GnUbdR91FYV1GHUQdCeFiIV0JHUbdCB0JXUVdRh1HYV0J3UQdR90JnQsdCZ0K4V1GnUbdRJ1HXQjdR10Kw=="),
                TextColor3 = _0x50.Sub,
                _0xbf = Enum.Font.Gotham,
                _0xc0 = 12,
                Parent = _0x183,
            })
            return
        end
        for _0x10b, _0x15 in _0xcf.points do
            local _0x13f = _0x5b(_d("49fEyMA="), {
                Size = UDim2.new(1, 0, 0, 46),
                BackgroundColor3 = _0x50.Item,
                BackgroundTransparency = 0.3,
                _0xca = _0x10b,
                Parent = _0x183,
            }, { _0x62(10) })
            _0x5b(_d("8cDd0enEx8DJ"), {
                Position = UDim2.fromOffset(12, 6),
                Size = UDim2.new(1, -110, 0, 18),
                BackgroundTransparency = 1,
                _0x54 = _0x15.name,
                TextColor3 = _0x50.Text,
                _0xbf = Enum.Font.GothamBold,
                _0xc0 = 13,
                _0xc1 = Enum.TextXAlignment.Left,
                _0xcb = Enum.TextTruncate.AtEnd,
                Parent = _0x13f,
            })
            _0x5b(_d("8cDd0enEx8DJ"), {
                Position = UDim2.fromOffset(12, 25),
                Size = UDim2.new(1, -110, 0, 14),
                BackgroundTransparency = 1,
                _0x54 = _0x7d(_0x15.cf.Position),
                TextColor3 = _0x50.Sub,
                _0xbf = Enum.Font.Gotham,
                _0xc0 = 11,
                _0xc1 = Enum.TextXAlignment.Left,
                _0xcb = Enum.TextTruncate.AtEnd,
                Parent = _0x13f,
            })
            _0x160(_0x13f, _d("8fU="), 50, 40, _d("1dfMyMTX3A=="), function()
                if _0xcf.go(_0x15.cf + Vector3.new(0, 2, 0)) then
                    _0xc4(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x15.name, _d("zMvDyg=="))
                end
            end)
            _0x160(_0x13f, _d("ZjI="), 8, 34, _d("ws3K1tE="), function()
                table.remove(_0xcf.points, _0x10b)
                _0xa2.rebuildPoints()
            end)
        end
    end
    _0xa2.rebuildPoints()
end




do
    local _0x12b = _0x12a(_d("1cnE3MDX1g=="))
    local _0x136, _0x43 = _0x135(_0x12b, _d("dT11NnUFdTt1P3U9"))
    local _0x184 = _d("")
    local _0x185 = {}

    local _0x186 = _0x5b(_d("8cDd0efK3Q=="), {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = _0x50.Item,
        BackgroundTransparency = 0.3,
        _0x54 = _d(""),
        _0x169 = _d("dTp1G3UddCR1H4V1GnUbhXUYdR11H3Qmi4uL"),
        _0x16a = _0x50.Sub,
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamMedium,
        _0xc0 = 13,
        _0xc1 = Enum.TextXAlignment.Left,
        _0x14c = false,
        _0xca = _0x72(),
        Parent = _0x136,
    }, { _0x62(9), _0x68(12, 0) })

    local _0x173 = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xbd = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xca = _0x72(),
        Parent = _0x136,
    }, {
        _0x5b(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
    })

    local _0x187 = _0x135(_0x12b, _d("dQZ1OnUFdTV1N3U+dTB1OHU9dTCFdQSFdQR1O3U2dT51NXUEdT11Cg=="))
    local _0x188 = _0x5b(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundTransparency = 1,
        _0x54 = _d("dTd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYV1HYV1F3UfdR50K3QidR2FdRh1FXUUdR50K3URdRB1GHUddRCL"),
        TextColor3 = _0x50.Sub,
        _0xbf = Enum.Font.Gotham,
        _0xc0 = 12,
        _0x139 = true,
        _0xc1 = Enum.TextXAlignment.Left,
        Parent = _0x187,
    })
    local _0x189 = _0x5b(_d("8cDd0efQ0dHKyw=="), {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = _0x50.White,
        _0x54 = _d("dTJ1NXU6dQV1O3UEdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw"),
        TextColor3 = _0x50.Text,
        _0xbf = Enum.Font.GothamBold,
        _0xc0 = 12,
        _0x104 = false,
        Parent = _0x187,
    }, { _0x62(10) })
    _0x5b(_d("8Ozi18TBzMDL0Q=="), { Color = _0xab(), Parent = _0x189 })
    _0x189.Activated:Connect(function()
        if not _0xa then
            _0xc4(_d("dQR1EHQldRd1EHQldRh0LnUchXUZdRt1EXQmdR50KYV1GHUQhXQmdCR0J3UVdRh1G3UXdR51EHUY"), _d("0sTXyw=="))
            return
        end
        if _0xb.active then
            _0xa:FireServer(_d("9tHK1Q=="))
            return
        end
        if not _0xd0.target then
            _0xc4(_d("dQR1GHUVdCJ1FXUedRWFdRd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYV1HYV1GHUVdRN1GXUdhWcOdTd1PXUxZx4="), _d("0sTXyw=="))
            return
        end
        _0xa:FireServer(_d("98DU0MDW0Q=="), _0xd0.target.UserId)
        _0x188.Text = _d("dTJ1FXUadCV1G3QkhXUbdCd1GnQldRV1F3UedRB1GJ+F") .. _0xd0.target.DisplayName .. _d("i4V1M3URdDR1GYV0JHUbdRZ1HnUVdCR1HXQqiw==")
        _0xc4(_d("dTJ1FXUadCV1G3QkhXUbdCd1GnQldRV1F3UedRB1GIV1HXUWdCV1G3UfdCY="), _d("zMvDyg=="))
    end)
    if _0xa then
        _0xa.OnClientEvent:Connect(function(_0x18a, data)
            if _0x18a == _d("4tfEy9HAwQ==") then
                _0xb.active = true
                _0xb.target = data and data.name or _d("dR11FnQldRt1Hw==")
                _0x189.Text = _d("dTJ1NXU3dTB1BXUNdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw")
                _0x188.Text = _d("dQZ1GnQldRV1F3UedRB1GHUddRCFdCV1FXUSdCV1EHQtdRB1GHUbn4U=") .. _0xb.target .. _d("i4Xy5PbhhYqFdCR0J3UddR+FRyUxhXURdRd1HXUTdRB1GHUddRCL")
                _0xc4(_d("dT11FnQldRt1H4V0JXUVdRJ0JXUQdC11HXUehXQmdRp0JXUVdRd1HnUQdRh1HXUQ"), _d("yss="))
            elseif _0x18a == _d("4cDLzMDB") then
                _0x188.Text = _d("dT11FnQldRt1H4V1G3QndR91HnUbdRh1HXUehXUSdRV1GnQldRt0JIs=")
                _0xc4(_d("dT11FnQldRt1H4V1G3QndR91FXUSdRV1HoV1F4V0JnUadCV1FXUXdR51EHUYdR11HQ=="), _d("0sTXyw=="))
            elseif _0x18a == _d("9tHK1dXAwQ==") then
                _0xb.active = false
                _0xb.target = nil
                _0x189.Text = _d("dTJ1NXU6dQV1O3UEdT11B3UJhXUGdTp1BXU1dTd1PnUwdTh1PXUw")
                _0x188.Text = _d("dQR1EHUVdRh0JIV0JnUadCV1FXUXdR51EHUYdR10KoV1EnUVdRd1EHQldC10NHUYiw==")
                _0xc4(_d("dQZ1GnQldRV1F3UedRB1GHUddRCFdRJ1FXUXdRB0JXQtdRB1GHUb"), _d("zMvDyg=="))
            elseif _0x18a == _d("7MvDyg==") then
                _0x188.Text = _0x11(data or _d(""))
            end
        end)
    end

    task.spawn(function()
        while _0x3f and _0x3f.Parent do
            task.wait(0.08)
            if _0xb.active and _0xa and _0x0:GetFocusedTextBox() == nil then
                local _0xdc = _0xd8()
                local cf = _0x4e.CFrame
                local _0x6f = cf.RightVector * _0xdc.X - cf.LookVector * _0xdc.Z
                _0x6f = Vector3.new(_0x6f.X, 0, _0x6f.Z)
                if _0x6f.Magnitude > 1 then _0x6f = _0x6f.Unit end
                _0xa:FireServer(_d("7MvV0NE="), _0x6f)
            end
        end
    end)

    _0xa2.rebuildPlayers = function()
        for _0x61, _0x9 in _0x173:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then
                _0x9:Destroy()
            end
        end
        table.clear(_0x185)

        local _0x8f = Players:GetPlayers()
        table.sort(_0x8f, function(_0x18b, _0x6a)
            return string.lower(_0x18b.DisplayName) < string.lower(_0x6a.DisplayName)
        end)
        _0x43.Text = _d("dT11NnUFdTt1P3U9hYVnEoWF") .. math.max(#_0x8f - 1, 0)

        local _0x18c = 0
        for _0x61, _0x87 in _0x8f do
            local _0x18d = string.lower(_0x87.DisplayName .. _d("hQ==") .. _0x87.Name)
            if _0x87 ~= _0x3 and (_0x184 == _d("") or string.find(_0x18d, _0x184, 1, true)) then
                _0x18c += 1
                local _0x13f = _0x5b(_d("49fEyMA="), {
                    Size = UDim2.new(1, 0, 0, 52),
                    BackgroundColor3 = _0x50.Item,
                    BackgroundTransparency = 0.3,
                    _0xca = _0x18c,
                    Parent = _0x173,
                }, { _0x62(10) })

                local _0x18e = _0x5b(_d("7MjEwsDpxMfAyQ=="), {
                    Position = UDim2.fromOffset(8, 8),
                    Size = UDim2.fromOffset(36, 36),
                    BackgroundColor3 = _0x50.Card,
                    _0x117 = _d(""),
                    Parent = _0x13f,
                }, { _0x62(18) })
                _0x11b(_0x87.UserId, _0x18e)

                _0x5b(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(54, 9),
                    Size = UDim2.new(1, -214, 0, 18),
                    BackgroundTransparency = 1,
                    _0x54 = _0x87.DisplayName,
                    TextColor3 = _0x50.Text,
                    _0xbf = Enum.Font.GothamBold,
                    _0xc0 = 13,
                    _0xc1 = Enum.TextXAlignment.Left,
                    _0xcb = Enum.TextTruncate.AtEnd,
                    Parent = _0x13f,
                })
                _0x185[_0x87] = _0x5b(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(54, 27),
                    Size = UDim2.new(1, -214, 0, 14),
                    BackgroundTransparency = 1,
                    _0x54 = _d("5Q==") .. _0x87.Name,
                    TextColor3 = _0x50.Sub,
                    _0xbf = Enum.Font.Gotham,
                    _0xc0 = 11,
                    _0xc1 = Enum.TextXAlignment.Left,
                    _0xcb = Enum.TextTruncate.AtEnd,
                    Parent = _0x13f,
                })

                local _0x18f = _0xd0.target == _0x87
                _0x160(_0x13f, _d("8fU="), 118, 36, _d("ws3K1tE="), function()
                    _0xcf.toPlayer(_0x87)
                end)
                _0x160(_0x13f, _d("dT11OHUBdTs="), 60, 52, _d("ws3K1tE="), function()
                    local _0x4b = pcall(function()
                        GuiService:InspectPlayerFromUserId(_0x87.UserId)
                    end)
                    if not _0x4b then
                        _0xc4(_d("dTt0JHUZdRt0J3QlhXUadCV1G3QhdR11HnQqhXUYdRB1EXUbdCR0J3QmdRp1EHUY"), _d("0sTXyw=="))
                    end
                end)
                _0x160(_0x13f, _0x18f and _d("dQR1B3U7dTo=") or _d("dTd1PXUx"), 8, 46, _0x18f and _d("1dfMyMTX3A==") or _d("ws3K1tE="), function()
                    _0xd0.toggle(_0x87)
                end)
            end
        end

        if _0x18c == 0 then
            _0x5b(_d("8cDd0enEx8DJ"), {
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundTransparency = 1,
                _0x54 = #_0x8f <= 1 and _d("dTF0JXQmdRZ1HXQghXUddRZ0JXUbdR91G3UXhXUYdRWFdCR1EHQldRd1EHQldRCFdRh1EHQn") or _d("dTh1HXUfdRt1FnUbhXUYdRCFdRh1FXUcdRF1EHUYdRs="),
                TextColor3 = _0x50.Sub,
                _0xbf = Enum.Font.Gotham,
                _0xc0 = 13,
                Parent = _0x173,
            })
        end
    end

    
    _0xa2.playersRefresh = function()
        local _0xec = _0x75()
        for _0x87, _0x8d in _0x185 do
            if _0x8d.Parent then
                local _0xdf = _0x87.Character and _0x87.Character:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
                local text = _d("5Q==") .. _0x87.Name
                if _0xdf and _0xec then
                    text ..= _d("hYVnEoWF") .. math.floor((_0xdf.Position - _0xec.Position).Magnitude) .. _d("hcg=")
                end
                _0x8d.Text = text
            end
        end
    end

    _0x186:GetPropertyChangedSignal(_d("8cDd0Q==")):Connect(function()
        _0x184 = string.lower(_0x186.Text)
        _0xa2.rebuildPlayers()
    end)
    Players.PlayerAdded:Connect(function()
        task.delay(0.2, _0xa2.rebuildPlayers)
    end)
    Players.PlayerRemoving:Connect(function()
        task.delay(0.2, _0xa2.rebuildPlayers)
    end)
    
    _0xa8(function()
        _0xa2.rebuildPlayers()
    end)
end




do
    local _0x12b = _0x12a(_d("08zW0MTJ"))

    local _0x190 = _0x135(_0x12b, _d("4Pb1"))
    _0x13a(_0x190, _d("4Pb1hXUddRZ0JXUbdR91G3UX"), _d("4Pb1"), { desc = _d("dTp1G3URdCR1F3UQdCd1H3UVhXQkdR91F3UbdRJ0KYV0JHQndRB1GHQu") }, function()
        ESP.refresh()
    end)
    _0x13a(_0x190, _d("dT11GXUQdRh1FYV1HYV1EnURdRt0JXUbdRd0KXUQ"), _d("4Pb168TIwNY="), { desc = _d("dTh1HXUfiYV1EXUddCR0J3UVdRh0I3UddCqFdR2F7fU=") }, function(_0x60)
        for _0x61, data in ESP.data do
            data.billboard.Enabled = _0x60
        end
    end)
    _0x13a(_0x190, _d("dT51HXUYdR11HYV1H4V1HXUWdCV1G3UfdRV1GQ=="), _d("8dfExsDX1g=="), { desc = _d("8dfExsDX1oV1G3QnhXUYdR11EnUVhXQodR90JXUVdRh1FQ==") }, function(_0x60)
        for _0x61, data in ESP.data do
            data.line.Visible = _0x60 and _0x90.ESP
        end
    end)
    _0x148(_0x190, _d("dTF1FXUedCl1GHUbdCR0J3QpheD29Q=="), _d("4Pb14czW0cTLxsA="), 50, 5000)

    local _0x191 = _0x135(_0x12b, _d("dT91NXU5dTB1BXU1"))
    _0x13a(_0x191, _d("dQR1F3UbdRR1G3URdRh1FXQqhXUfdRV1GXUQdCV1FQ=="), _d("49fAwMbEyA=="), { desc = _d("dT51EHQndRV1HIV1H3UVdRl1EHQldRt1HImFdRp1EHQldCR1G3UYdRV1E4V0JHQndRt1HXQn"), bind = _d("49fAwMbEyA==") }, function(_0x60)
        if _0x60 then
            _0xcd.start()
        else
            _0xcd.stop()
        end
        _0xdd()
    end)
    _0x148(_0x191, _d("dQR1H3UbdCV1G3QkdCd0KYV1H3UVdRl1EHQldC4="), _d("49fAwMbEyPbVwMDB"), 5, 300)
    _0x148(_0x191, _d("dTp1G3UedRCFdRJ0JXUQdRh1HXQqhY3j6vOM"), _d("4+rz"), 30, 120, function(_0x60)
        _0x4e.FieldOfView = _0x60
    end)
    _0x13a(_0x191, _d("dTp0JXUddCN1EHUe"), _d("5tfK1tbNxMzX"), { desc = _d("dQd1G3QidR91FYh1GnQldR10I3UQdR6FdReFdCN1EHUYdCd0JXUQhXQodR90JXUVdRh1FQ==") }, function(_0x60)
        _0xb5.Visible = _0x60
    end)

    local _0x192 = _0x135(_0x12b, _d("dTt1P3UFdQZ1M3UwdTh1PXUw"))
    _0x13a(_0x192, _d("49DJycfXzMLN0Q=="), _d("49DJycfXzMLN0Q=="), { desc = _d("dQZ1FHQldRV0J3QphXQndRB1GXUYdRt0J3QmhXUdhXQndRB1GHUd") }, _0xce.setFullbright)
    _0x13a(_0x192, _d("dQZ1FHQldRV0J3QphXQndCZ1GXUVdRg="), _d("68rjysI="), { desc = _d("dQd0JnUZdRV1GIV1HYV1EXQudRl1H3QmhY3k0cjK1tXNwNfAjA==") }, _0xce.setNoFog)
    _0x148(_0x192, _d("dTd0JXUQdRl0KoV0JHQmdCd1G3Uf"), _d("8czIwOrD4cTc"), 0, 24, function(_0x60)
        Lighting.ClockTime = _0x60
    end, 0.1)
end




do
    local _0x12b = _0x12a(_d("zMvRwNfDxMbA"))
    local _0x193 = { snapshot = nil, atmosphere = nil }
    local _0x194 = { _d("68rTxOfJysrI"), _d("68rTxOfJ0Nc="), _d("68rTxObKycrX"), _d("68rTxPbQy/fE3NY=") }

    local function _0x195()
        if _0x193.snapshot then return end
        _0x193.snapshot = {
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
        if atm then _0x193.atmosphere = atm:Clone() end
    end

    local function _0x196(_0x197, name)
        local _0x1f = Lighting:FindFirstChild(name)
        if _0x1f and _0x1f.ClassName == _0x197 then return _0x1f end
        if _0x1f then _0x1f:Destroy() end
        _0x1f = Instance.new(_0x197)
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

    local function _0x198(name)
        _0x195()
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
        local _0x199 = _0x196(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x199.Enabled = true
        _0x199.Saturation = 0.2
        _0x199.Contrast = 0.12
        local _0x19a = _0x196(_d("58nKysjgw8PAxtE="), _d("68rTxOfJysrI"))
        _0x19a.Enabled = true
        _0x19a.Intensity, _0x19a.Size, _0x19a.Threshold = 0.25, 24, 1.1
    end

    local function _0x19b()
        if _0x193.snapshot then
            for _0xf3, _0x23 in pairs(_0x193.snapshot) do
                pcall(function() Lighting[_0xf3] = _0x23 end)
            end
            _0x193.snapshot = nil
        end
        local _0x19c = Lighting:FindFirstChild(_d("68rTxOnKxsTJ5NHIytbVzcDXwA=="))
        if _0x19c then _0x19c:Destroy() end
        if _0x193.atmosphere then
            local _0x3e = Lighting:FindFirstChildOfClass(_d("5NHIytbVzcDXwA=="))
            if _0x3e then _0x3e:Destroy() end
            _0x193.atmosphere.Parent = Lighting
            _0x193.atmosphere = nil
        end
        for _0x61, name in _0x194 do
            local _0x1f = Lighting:FindFirstChild(name)
            if _0x1f then _0x1f:Destroy() end
        end
        _0xa0.InterfaceBrightness(1.2, true)
        _0xa0.InterfaceExposure(-0.2, true)
        _0xa0.InterfaceFog(0.25, true)
        _0xa0.InterfaceBloom(0.25, true)
        _0xa0.InterfaceBlur(0, true)
        _0xa0.InterfaceSaturation(0.15, true)
        _0xa0.InterfaceContrast(0.1, true)
        _0xc4(_d("dT51G3UfdRV1HnQpdRh0LnUQhXQodCF0IXUQdR90J3QuhXQkdRR0JXUbdC11EHUYdC4="), _d("zMvDyg=="))
    end

    _0x137(_0x135(_0x12b, _d("dT51O3U/dTV1PnUJdTh1DnUwhXU6dQV1MHUEdTB1B3UO")), _d("dQh0J3UdhXUddRJ1GXUQdRh1EHUYdR10KoV1G3QndRh1G3QkdCp0J3QkdCqFdCd1G3UedCl1H3UbhXUfhXQndRd1G3UQdRl0JoV1H3UedR11EHUYdCd0JouFdTt1GHUdhXUYdRCFdRl1EHUYdCp0K3QnhXQkdRB0JXUXdRB0JXUYdC51EIV1GHUVdCR0J3QldRt1HHUfdR2FdR2FdRh1EIV1FnUVdCV1FXUYdCd1HXQldCZ0K3QnhXUbdRF1HXUYdRV1H3UbdRd0LnUchXUXdR11EYV1EXQldCZ1FnUddRmFdR11FnQldRt1H3UVdRmL"))
    local _0x19d = _0x135(_0x12b, _d("dQR1B3U9dT51PYV1O3U/dQV1BnUzdTB1OHU9dQo="))
    _0x15e(_0x19d, {
        { _d("4eT37g=="), function() _0x198(_d("4eT37g==")) end, _d("1dfMyMTX3A==") },
        { _d("6+zi7fE="), function() _0x198(_d("6+zi7fE=")) end, _d("ws3K1tE=") },
    })
    _0x15e(_0x19d, {
        { _d("5vzn4Pf18Ovu"), function() _0x198(_d("5vzn4Pc=")) end, _d("ws3K1tE=") },
        { _d("9vXk5uA="), function() _0x198(_d("9vXk5uA=")) end, _d("ws3K1tE=") },
    })
    _0x15d(_0x19d, _d("dQR1NHUFdTt1BHU9dQd1CYV1PnU7dT91NXU+dQl1OHUOdTyFdTd1PXUx"), _0x19b, _d("ws3K1tE="))

    local _0x19e = _0x135(_0x12b, _d("dQR1N3UwdQeFdT2FdTh1MHU0dTs="))
    _0x148(_0x19e, _d("dQp0JXUfdRt0JHQndCmFdRt1H3QldCZ1E3UQdRh1HXQq"), _d("7MvRwNfDxMbA59fMws3Ry8DW1g=="), 0, 5, function(_0x60)
        _0x195(); Lighting.Brightness = _0x60
    end, 0.05)
    _0x148(_0x19e, _d("dQh1H3QkdRp1G3USdR10I3UddCo="), _d("7MvRwNfDxMbA4N3VytbQ18A="), -2, 2, function(_0x60)
        _0x195(); Lighting.ExposureCompensation = _0x60
    end, 0.05)
    _0x148(_0x19e, _d("dTp1HnUbdCd1GHUbdCR0J3QphXUVdCd1GXUbdCR0IXUQdCV0Lg=="), _d("7MvRwNfDxMbA48rC"), 0, 1, function(_0x60)
        _0x195(); atmosphere().Density = _0x60
    end, 0.01)

    local _0x19f = _0x135(_0x12b, _d("dTp1O3UEdQd1O3U0dQV1NXU0dTt1B3U/dTU="))
    _0x148(_0x19f, _d("58nKysiFRyUxhXQkdRd1EHQidRB1GHUddRA="), _d("7MvRwNfDxMbA58nKysg="), 0, 3, function(_0x60)
        local _0x1f = _0x196(_d("58nKysjgw8PAxtE="), _d("68rTxOfJysrI"))
        _0x1f.Enabled = _0x60 > 0; _0x1f.Intensity = _0x60; _0x1f.Size = 24; _0x1f.Threshold = 1
    end, 0.05)
    _0x148(_0x19f, _d("58nQ14VHJTGFdCV1FXUSdRl0LnQndR11EA=="), _d("7MvRwNfDxMbA58nQ1w=="), 0, 56, function(_0x60)
        local _0x1f = _0x196(_d("58nQ1+DDw8DG0Q=="), _d("68rTxOfJ0Nc="))
        _0x1f.Enabled = _0x60 > 0; _0x1f.Size = _0x60
    end, 1)
    _0x148(_0x19f, _d("dTh1FXQkdC50LHUQdRh1GHUbdCR0J3QphXQjdRd1EHQndRU="), _d("7MvRwNfDxMbA9sTR0NfE0czKyw=="), -1, 1, function(_0x60)
        local _0x1f = _0x196(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x1f.Enabled = true; _0x1f.Saturation = _0x60
    end, 0.05)
    _0x148(_0x19f, _d("dT91G3UYdCd0JXUVdCR0J3UYdRt0JHQndCk="), _d("7MvRwNfDxMbA5srL0dfE1tE="), -1, 1, function(_0x60)
        local _0x1f = _0x196(_d("5srJytfmytfXwMbRzMrL4MPDwMbR"), _d("68rTxObKycrX"))
        _0x1f.Enabled = true; _0x1f.Contrast = _0x60
    end, 0.05)
    _0x13a(_0x19f, _d("dT50JnQidR2FdCR1G3UedRh0I3UV"), _d("68rTxPbQy/fE3Nbgy8THycDB"), { desc = _d("dT51G3UfdRV1HnQpdRh0LnUchfbQy/fE3Nbgw8PAxtE=") }, function(_0x60)
        local _0x1f = _0x196(_d("9tDL98Tc1uDDw8DG0Q=="), _d("68rTxPbQy/fE3NY="))
        _0x1f.Enabled = _0x60; _0x1f.Intensity = 0.08; _0x1f.Spread = 0.8
    end)

    local _0x1a0 = _0x135(_0x12b, _d("dTd1NXUzdTh1Ow=="))
    _0x137(_0x1a0, _d("dTh1FXQkdCd0JXUbdRx1H3UdhXUYdRCFdRp1G3URdRl1EHUYdCp0K3QnhXUddRZ0JXUbdRd0LnUQhXUadCV1FXUXdRWFdR2FdRh1EIV1GnUQdCV1EHUZdRB0LHUVdCt0J4V1EXQldCZ1FnUddCCFdR11FnQldRt1H3UbdReLhXU4dRB1H3UbdCd1G3QldC51EIV0KHQhdCF1EHUfdCd0LoV1EnUVdRd1HXQkdCp0J4V1G3QnhXUWdCV1FXQhdR11H3UdiYV0J3UddRp1FYV1G3QkdRd1EHQsdRB1GHUddCqFdR2FdRt1FnQldRV1GHUddCJ1EHUYdR11HIV1H3UedR11EHUYdCd1FYuFdTp0JXUdhXUXdC50IHUbdRF1EIV1HXUShXUddRZ0JXQuhffKx8nK3YV1F3UbdCR0JHQndRV1GHUbdRd1HXQnhXUddCR0IHUbdRF1GHUbdRCFdRt1H3QldCZ1E3UQdRh1HXUQiw=="))
end




do
    local _0x12b = _0x12a(_d("xsrIx8TR"))
    local _0x1a1 = _0x135(_0x12b, _d("dTV1N3UHdTt1OXU1dQd1PXUCdTB1BHU/dTt1MIV1PnUwdQJ1MHU4dT11MA=="))
    _0x137(_0x1a1, _d("dTp0JXUdhXUadRt0J3UQdCV1EIXt9YV1GnUVdRh1EHUedCmFdRp1G3UadCV1G3UUdCZ1EHQnhXUVdR90J3UddRd1HXQldRt1F3UVdCd0KYV1HnUQdCJ1EHUUdRh0LnUchfHKysmJhXUfdRt0J3UbdCV0LnUchXQmdRN1EIV1GHUVdCB1G3URdR10J3QkdCqFdReFdCd1F3UbdDR1GYXnxMbO1cTGzoV1HXUedR2FdRp1EHQldCR1G3UYdRV1E3UQi4V1MHQkdR51HYV1HXUWdCV1FYV1HnUQdCJ1HXQnhXQndRt1HnQpdR91G4V0InUQdCV1EHUShXQkdRB0JXUXdRB0JXUYdCZ0K4V1HnUbdRZ1HXUfdCaJhXQldRB0LXUQdRh1HXUQhXUbdCR0J3UVdDR0J3QkdCqFdRJ1FYV0JHUQdCV1F3UQdCV1G3UZiw=="))

    local _0x1a2 = false
    local _0x1a3 = 0
    local function _0x1a4()
        local _0x1a5 = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
        local _0x1a6 = { _0x73(), _0x1a5 }
        for _0x61, _0x1a7 in _0x1a6 do
            if _0x1a7 then
                for _0x61, _0x1a8 in _0x1a7:GetChildren() do
                    if _0x1a8:IsA(_d("8crKyQ==")) then
                        local _0x81 = string.lower(_0x1a8.Name)
                        if string.find(_0x81, _d("zcDEyQ==")) or string.find(_0x81, _d("yMDB")) or string.find(_0x81, _d("x8TLwcTCwA=="))
                            or string.find(_0x81, _d("1crRzMrL")) or string.find(_0x81, _d("hXUVdRp0Jw==")) or string.find(_0x81, _d("dRR1HXUYdCc="))
                            or string.find(_0x81, _d("dR51EHQi")) then
                            return _0x1a8
                        end
                    end
                end
            end
        end
        return nil
    end

    local function _0x1a9()
        if not _0x90.AutoUseHealing or _0x1a2 or os.clock() - _0x1a3 < 1.2 then return end
        local _0xd9 = _0x74()
        if not _0xd9 or _0xd9.Health <= 0 or _0xd9.Health >= _0xd9.MaxHealth then return end
        local _0x1aa = _0x1a4()
        if not _0x1aa then return end
        _0x1a3 = os.clock()
        _0x1a2 = true
        task.spawn(function()
            pcall(function()
                local _0x1ab = _0x73()
                local _0x1a5 = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
                if _0x1ab and _0x1aa.Parent == _0x1a5 then
                    local _0x1ac = _0x1ab:FindFirstChildOfClass(_d("7dDIxMvKzME="))
                    if _0x1ac then _0x1ac:EquipTool(_0x1aa) end
                end
                task.wait(0.12)
                if _0x1aa.Parent then _0x1aa:Activate() end
            end)
            task.wait(0.45)
            _0x1a2 = false
        end)
    end

    _0x13a(_0x1a1, _d("dTV1F3QndRt1HXQkdRp1G3UedCl1EnUbdRd1FXUYdR11EIV1FXUadCd1EHQidRB1Hw=="), _d("5NDRyvDWwO3AxMnMy8I="), { desc = _d("dTp0JXUbdRR0JnUQdCeFdR51EHQidR10J3QpdCR0KoV1GnQldR2FdRp1G3UedCZ0InUQdRh1HXUdhXQmdCV1G3UYdRU=") })
    _0x15d(_0x1a1, _d("dT11BHU6dTt1PnUJdTJ1O3U3dTV1B3UJhXU+dTB1AnUwdTR1OHUOdTyFdTp1BXUwdTF1OXUwdQc="), function()
        _0x1a3 = 0
        _0x1a9()
        _0xc4(_0x1a4() and _d("dTp1G3UadC50J3UfdRWFdR10JHUadRt1HnQpdRJ1G3UXdRV0J3QphXUedRB0InUQdRR1GHQudRyFdRp0JXUQdRF1GXUQdCc=") or _d("dT51EHQidRB1FHUYdC51HIXxysrJhXUXhXUddRh1F3UQdRh0J3UVdCV1EIV1GHUQhXUYdRV1HHURdRB1GA=="), _d("zMvDyg=="))
    end, _d("ws3K1tE="))

    local _0x1ad = _0x135(_0x12b, _d("dT51BnUCdQ11MHUwhXUxdTt1BHUHdQZ1OnU4dTt1MIV1O3UFdQZ1M3U9dTA="))
    _0x137(_0x1ad, _d("dTV1F3QndRt1F3QudRR1G3QlhXUddCx1EHQnhXUbdCV0JnUTdR11EIV0J3UbdR50KXUfdRuFdCR0JXUQdRF1HYXxysrJiYV0JnUTdRCFdRd0LnURdRV1GHUYdC50IIV0J3UQdRR1EIV1HXUWdCV1G3Uci4V1O3UYhXUYdRCFdRl1G3UTdRB0J4V1F3QudRF1FXQndCmFdRt0JXQmdRN1HXUQhXUddRKFdCR1EHQldRd1EHQldRh1G3UWdRuFdCB0JXUVdRh1HXUedR10LHUVhXUddR51HYV1GnUbdRd0LnQkdR10J3QphXQmdCV1G3UYhXUYdRWFdCR1EHQldRd1EHQldRCL"))

    local function _0x1ae(_0x1aa)
        local _0x1af = 0
        for _0x61, _0x20 in { _d("4cTIxMLA"), _d("4cTIxMLA9cDX9s3K0Q=="), _d("9crSwNc="), _d("8sDE1crL6cDTwMk="), _d("6cDTwMk=") } do
            local _0x23 = _0x1aa:GetAttribute(_0x20)
            if typeof(_0x23) == _d("y9DIx8DX") then _0x1af += _0x23 * 100 end
        end
        local _0x81 = string.lower(_0x1aa.Name)
        local _0x1b0 = { _d("yNzRzczG"), _d("ycDCwMvBxNfc"), _d("0MnRzMjE0cA="), _d("wsrB"), _d("wczTzMvA"), _d("wNXMxg=="), _d("18TXwA=="), _d("xsrIyMrL") }
        for _0x10b, _0x1b1 in _0x1b0 do
            if string.find(_0x81, _0x1b1) then _0x1af += (#_0x1b0 - _0x10b + 1) * 1000; break end
        end
        local _0x25 = string.match(_0x81, _d("gMGO"))
        if _0x25 then _0x1af += _0x1d(_0x25) or 0 end
        return _0x1af
    end

    local function _0x1b2()
        local _0x1a5 = _0x3:FindFirstChildOfClass(_d("58TGztXExs4="))
        local _0x1ab = _0x73()
        local _0xd9 = _0x74()
        if not _0xd9 then _0xc4(_d("dTp1EHQldCR1G3UYdRV1E4V1EHQsdDSFdRh1EIV1FnUbdCd1G3UX"), _d("0sTXyw==")); return false end
        local _0x1b3, _0x1b4 = nil, -math.huge
        for _0x61, _0x1a7 in { _0x1a5, _0x1ab } do
            if _0x1a7 then
                for _0x61, _0x1a8 in _0x1a7:GetChildren() do
                    if _0x1a8:IsA(_d("8crKyQ==")) then
                        local _0x81 = string.lower(_0x1a8.Name)
                        local _0x1b5 = _0x1a8:GetAttribute(_d("4cTIxMLA")) ~= nil or _0x1a8:GetAttribute(_d("4cTIxMLA9cDX9s3K0Q==")) ~= nil
                            or string.find(_0x81, _d("1tLK18E=")) or string.find(_0x81, _d("wtDL")) or string.find(_0x81, _d("18zDycA="))
                            or string.find(_0x81, _d("x8rS")) or string.find(_0x81, _d("0sDE1crL")) or string.find(_0x81, _d("dRl1EHQi"))
                            or string.find(_0x81, _d("dRp1HXQkdCc=")) or string.find(_0x81, _d("dCV0JnUT"))
                        if _0x1b5 then
                            local _0x1af = _0x1ae(_0x1a8)
                            if _0x1af > _0x1b4 then _0x1b3, _0x1b4 = _0x1a8, _0x1af end
                        end
                    end
                end
            end
        end
        if not _0x1b3 then _0xc4(_d("dTt0JXQmdRN1HXUQhXUXhXUddRh1F3UQdRh0J3UVdCV1EIV1GHUQhXUYdRV1HHURdRB1GHUb"), _d("0sTXyw==")); return false end
        pcall(function() _0xd9:EquipTool(_0x1b3) end)
        _0xc4(_d("dQh1H3UddRp1HXQldRt1F3UVdRh1G4V1EXUbdCR0J3QmdRp1GHUbdRCFdRt0JXQmdRN1HXUQn4U=") .. _0x1b3.Name, _d("1tDGxsDW1g=="))
        return true
    end

    _0x13a(_0x1ad, _d("dTV1F3QndRt0KHUfdR11GnUddCV1G3UXdRV0J3QphXUedCZ0InQtdRB1EIV1EXUbdCR0J3QmdRp1GHUbdRA="), _d("5NDRyuDU0MzV58DW0Q=="), { desc = _d("dTp0JXUdhXUadRt0KnUXdR51EHUYdR11HYXxysrJhXUXdC51FHUddCV1FXUQdCeFdR50JnQidC11HXUchXUadRuFdRV0J3QldR11FHQmdCd1FXUZinUYdRV1EnUXdRV1GHUddCs=") })
    _0x15d(_0x1ad, _d("dQh1P3U9dTp1PXUFdTt1N3U1dQd1CYV1PnUGdQJ1DXUwdTCFdQR1MHU8dQJ1NXUE"), _0x1b2, _d("1dfMyMTX3A=="))

    local _0x1a0 = _0x135(_0x12b, _d("dTt1NnUFdTV1OHU9dQJ1MHU4dT11CoV1P3U+dT11MHU4dQd1NQ=="))
    _0x137(_0x1a0, _d("dTl1FnUYdRt1F3UQdRh1GHUbhXUXdRt0JHQkdCd1FXUYdRt1F3UddCd0KYXt9YV1HXUedR2FdRp1G3UedCZ0InUddCd0KYV0JHUVdRl1G3UQhXQkdR11HnQpdRh1G3UQhXUbdCV0JnUTdR11EIV1GHUVdRp0JXQqdRl0JnQrhXUddRKF9srJxNfEhXUYdRB1HnQpdRJ0KoV1FnUVdCV1FXUYdCd1HXQldRt1F3UVdRh1GHUbn4V1EnURdRt0JXUbdRd0KXUQiYV0JnQldRt1GIV1HYV1HXUYdRd1EHUYdCd1FXQldCmFdRt1FHQudCJ1GHUbhXUfdRt1GHQndCV1G3UedR10JXQmdRB0J4V0JHUQdCV1F3UQdCWFdR11FnQldC6LhXUIdCd1HYV1GnUQdCV1EHUfdR50K3QidRV0J3UQdR51HYV1HXQkdRp1G3UedCl1EnQmdCt0J4V0J3UbdR50KXUfdRuFdR51EHQidRB1FHUYdC51EIV1GnQldRB1EXUZdRB0J3QuhXUdhXUbdCV0JnUTdR11EImFdR91G3QndRt0JXQudRCFdR11FnQldRWFdCZ1E3UQhXUXdC51EXUVdR51FYV0J3UXdRt1EHUZdCaFdRp1EHQldCR1G3UYdRV1E3Qmiw=="))

    local function _0x1b6(_0x1ab)
        local _0xd9 = _0x1ab:WaitForChild(_d("7dDIxMvKzME="), 8)
        if not _0xd9 then return end
        local _0x1b7 = _0xd9.Health
        _0xd9.HealthChanged:Connect(function(_0x1b8)
            if _0x1b8 < _0x1b7 then _0x1a9() end
            _0x1b7 = _0x1b8
        end)
        if _0x90.AutoEquipBest then task.delay(0.5, _0x1b2) end
    end
    if _0x3.Character then task.spawn(_0x1b6, _0x3.Character) end
    _0x3.CharacterAdded:Connect(_0x1b6)

    _0x3:WaitForChild(_d("58TGztXExs4=")).ChildAdded:Connect(function(_0x9)
        if _0x90.AutoEquipBest and _0x9:IsA(_d("8crKyQ==")) then task.delay(0.2, _0x1b2) end
    end)
end




do
    local _0x12b = _0x12a(_d("xMzI0cDW0Q=="))
    local _0x1b9 = _0x135(_0x12b, _d("dTd1DnU0dTt1BYV1PXU2dQV1O3U/dTWFdTF1PnUKhXU4dTV1NHU+dQt1MXUwdTh1PXUK"))
    _0x137(_0x1b9, _d("dTd0LnUUdRB0JXUdhXUddRZ0JXUbdR91FYmFdCJ0J3UbdRR0LoV1GnUbdCR1GXUbdCd0JXUQdCd0KYV1EHUWdRuFdRp1EHQldCR1G3UYdRV1E3UVhXUdhXUddRh0IXUbdCV1GXUVdCN1HXQri4V1P3UVdRl1EHQldRWFdCd1G3UedCl1H3UbhXUadRB0JXUQdR91HnQrdCJ1FXUQdCd0JHQqhXUXhXQldRB1E3UddRmFdRh1FXUUdR50K3URdRB1GHUddCqL"))
    local _0x1ba = _0x137(_0x1b9, _d("dQN1EHUedCmfhXUYdRCFdRd0LnUUdCV1FXUYdRU="))
    local _0x1bb = _0x137(_0x1b9, _d(""))
    local _0x1bc = _0x5b(_d("49fEyMA="), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xbd = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0xca = _0x72(),
        Parent = _0x1b9,
    }, { _0x5b(_d("8OzpzNbR6cTcytDR"), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })

    local function _0x1bd()
        for _0x61, _0x9 in _0x1bc:GetChildren() do
            if _0x9:IsA(_d("4tDM6sfPwMbR")) then _0x9:Destroy() end
        end
        local _0x8f = Players:GetPlayers()
        table.sort(_0x8f, function(_0x18b, _0x6a)
            return string.lower(_0x18b.DisplayName) < string.lower(_0x6a.DisplayName)
        end)
        local _0x1be = 0
        for _0x61, _0x87 in _0x8f do
            if _0x87 ~= _0x3 then
                _0x1be += 1
                local _0x13f = _0x5b(_d("49fEyMA="), {
                    Size = UDim2.new(1, 0, 0, 42),
                    BackgroundColor3 = _0x50.Item,
                    BackgroundTransparency = 0.3,
                    _0xca = _0x1be,
                    Parent = _0x1bc,
                }, { _0x62(8) })
                _0x5b(_d("8cDd0enEx8DJ"), {
                    Position = UDim2.fromOffset(10, 0),
                    Size = UDim2.new(1, -112, 1, 0),
                    BackgroundTransparency = 1,
                    _0x54 = _0x87.DisplayName .. _d("hYWN5Q==") .. _0x87.Name .. _d("jA=="),
                    TextColor3 = _0x50.Text,
                    _0xbf = Enum.Font.GothamMedium,
                    _0xc0 = 12,
                    _0xc1 = Enum.TextXAlignment.Left,
                    _0xcb = Enum.TextTruncate.AtEnd,
                    Parent = _0x13f,
                })
                _0x160(_0x13f, _0xd0.target == _0x87 and _d("dQR1B3U7dTo=") or _d("dQR1OXU7dQd1BXUwdQd1CQ=="), 7, 92, _0xd0.target == _0x87 and _d("1dfMyMTX3A==") or _d("ws3K1tE="), function()
                    _0xd0.toggle(_0x87)
                    _0x1bd()
                end)
            end
        end
        _0x1bb.Text = _0x1be == 0 and _d("dTh1FYV0JHUQdCV1F3UQdCV1EIV1GnUbdR91FYV1GHUQdCeFdRF0JXQmdRZ1HXQghXUddRZ0JXUbdR91G3UXiw==") or _d("")
    end
    _0x1bd()
    Players.PlayerAdded:Connect(function() task.defer(_0x1bd) end)
    Players.PlayerRemoving:Connect(function() task.defer(_0x1bd) end)

    local _0x1bf = _0x135(_0x12b, _d("dTd1PXUydQZ1NXU+dQl1OHUOdTyFdQV1NXUxdT11BnUE"))
    _0x13a(_0x1bf, _d("dTp1G3UfdRV1EnQudRd1FXQndCmFdR90JXQmdRaFdRd1G3UfdCV0JnUWhXUadCV1HXQjdRB1HnUV"), _d("5MzI5szXxsnA"), { desc = _d("dQd1G3UedCl1H3UbhXUWdCV1FXQhdR10InUQdCR1H3UddRyFdR11GHURdR11H3UVdCd1G3Ql") }, function(_0x60)
        _0xba.Visible = _0x60
    end)
    _0x148(_0x1bf, _d("dQV1FXURdR10JnQkhXUfdCV0JnUWdRWFjXUadR11H3QkdRB1HnUdjA=="), _d("5MzI98TBzNDW"), 40, 500, function(_0x60)
        _0xba.Size = UDim2.fromOffset(_0x60 * 2, _0x60 * 2)
    end)
    _0x137(_0x1bf, _d("dT90JXQmdRaFdRh1EIV1G3QndCR1HnUQdRN1HXUXdRV1EHQnhXUddRZ0JXUbdR91G3UXiYV1GHUQhXUZdRB1GHQqdRB0J4V1GHUVdRp0JXUVdRd1HnUQdRh1HXUQhXUfdRV1GXUQdCV0LoV1HYV1GHUQhXUXdC51GnUbdR51GHQqdRB0J4V1FXUXdCd1G3UZdRV0J3UddCJ1EHQkdR91G3UQhXUYdRV1F3UQdRF1EHUYdR11EIs="))

    RunService.Heartbeat:Connect(function()
        local target = _0xd0.target
        if target and target.Parent == Players then
            local _0x7c = target.Character
            local _0xd9 = _0x7c and _0x7c:FindFirstChildOfClass(_d("7dDIxMvKzME="))
            local _0xdf = _0x7c and _0x7c:FindFirstChild(_d("7dDIxMvKzMH3ysrR9cTX0Q=="))
            local _0xec = _0x75()
            local dist = (_0xdf and _0xec) and math.floor((_0xdf.Position - _0xec.Position).Magnitude) or nil
            _0x1ba.Text = string.format(_d("dQN1EHUedCmfhYDWhY3lgNaM+ct1MnURdRt0JXUbdRd0KXUQn4WA1vnLdTF1HXQkdCd1FXUYdCN1HXQqn4WA1g=="), target.DisplayName, target.Name, _0xd9 and (math.floor(_0xd9.Health) .. _d("hYqF") .. math.floor(_0xd9.MaxHealth)) or _d("dRh1EHQnhXURdRV1GHUYdC50IA=="), dist and (dist .. _d("hXUZ")) or _d("dRh1EHQnhXURdRV1GHUYdC50IA=="))
        else
            _0x1ba.Text = _d("dQN1EHUedCmfhXUYdRCFdRd0LnUUdCV1FXUYdRU=")
        end
    end)
end




do
    local _0x12b = _0x12a(_d("0crKydY="))

    
    local _0x1c0 = _0x135(_0x12b, _d("dT11OHUEdTp1MHU/dQd1O3UFhXU7dTR1D3UwdT91B3U7dTc="))
    _0x13a(_0x1c0, _d("dT11GHQkdRp1EHUfdCd1G3Ql"), _d("7MvW1cDG0crX"), { desc = _d("dT91HnUddR+FdRp1G4V1G3UUdC91EHUfdCd0JoV1F4V1GXUddCV1EA==") }, function(_0x60)
        if not _0x60 then
            _0xd1.select(nil)
        end
    end)
    local _0x1c1 = _0x137(_0x1c0, _d("dTd1H3UedCt0InUdhXUddRh0JHUadRB1H3QndRt0JYV1HYV1H3UedR11H3UYdR2FdRp1G4V1HnQrdRR1G3UZdCaFdRt1FHQvdRB1H3QndCaL"))
    local _0x61, _0x1c2 = _0x16c(_0x1c0, _d("dTp0JnQndCmFdReF4N3VycrXwNeFjebq9fyJhXUSdRV0J3UQdRmF5tHXyY7mjA=="), function()
        local part = _0xd1.part
        return part and part:GetFullName() or _d("")
    end)
    _0x15e(_0x1c0, {
        {
            _d("dQd1OoV1P4V1O3U0dQ91MHU/dQd1Bg=="),
            function()
                _0xd1.teleport()
            end,
        },
        {
            _d("dQR1P3UFdQ51B3UJ"),
            function()
                _0xd1.hide()
            end,
        },
        {
            _d("dTd1MHUFdTh1BnUHdQk="),
            function()
                _0xd1.restore()
            end,
        },
    })
    _0xa2.inspectInfo = function(part)
        if not part then
            _0x1c1.Text = _d("dTd1H3UedCt0InUdhXUddRh0JHUadRB1H3QndRt0JYV1HYV1H3UedR11H3UYdR2FdRp1G4V1HnQrdRR1G3UZdCaFdRt1FHQvdRB1H3QndCaL")
            _0x1c2()
            return
        end
        local lines = {
            _d("dT11GXQqn4U=") .. part.Name,
            _d("dT91HnUVdCR0JJ+F") .. part.ClassName,
        }
        if part:IsA(_d("58TWwPXE19E=")) then
            table.insert(lines, _d("dQV1FXUSdRl1EHQln4U=") .. _0x7d(part.Size))
            table.insert(lines, _d("dTp1G3USdR10I3UddCqfhQ==") .. _0x7d(part.Position))
            table.insert(lines, _d("dTl1FXQndRB0JXUddRV1Hp+F") .. part.Material.Name)
            table.insert(lines, _d("5MvGzcrXwMGfhQ==") .. _0x11(part.Anchored) .. _d("hYWF5sTL5srJyczBwJ+F") .. _0x11(part.CanCollide))
            table.insert(lines, _d("dTp0JXUbdRJ0JXUVdCJ1GHUbdCR0J3Qpn4U=") .. string.format(_d("gIuXww=="), part.Transparency))
        end
        _0x1c1.Text = table.concat(lines, _d("+cs="))
        _0x1c2()
    end

    
    local _0x1c3 = _0x135(_0x12b, _d("dQh1P3UFdTV1OIV1PYV1P3U1dTl1MHUFdTU="))
    _0x13a(_0x1c3, _d("7fDh"), _d("7fDh"), { desc = _d("dTp1G3USdR10I3UddCqJhXQkdR91G3QldRt0JHQndCmJheP19omFdRp1HXUYdRY=") }, function(_0x60)
        _0xbc.Visible = _0x60
    end)
    _0x148(_0x1c3, _d("dTl1FXUfdCSLhXUbdCd1EXUVdR51EHUYdR11EIV1H3UVdRl1EHQldC4="), _d("5sTI6MTd/8rKyA=="), 10, 1000, function(_0x60)
        _0x3.CameraMaxZoomDistance = _0x60
    end)

    
    local _0x1c4 = _0x135(_0x12b, _d("dQR1MHUFdTd1MHUF"))
    local _0x1c5 = _0x16f(_0x1c4, _d("dT11FnQldRU="))
    local _0x1c6 = _0x16f(_0x1c4, _d("9cnExsDswQ=="))
    local _0x1c7 = _0x16f(_0x1c4, _d("dTd1EHQldCR1HXQqhXUZdRB0JHQndRU="))
    local _0x1c8 = _0x16f(_0x1c4, _d("dT11FnQldRt1H3UbdRc="))
    local _0x1c9 = _0x16f(_0x1c4, _d("dQR1EHQldRd1EHQlhXQldRV1FHUbdCd1FXUQdCc="))
    local _0x1ca = _0x16f(_0x1c4, _d("dTp1HXUYdRY="))
    _0x16c(_0x1c4, _d("78rH7MGFjezhhXQkdRB0JXUXdRB0JXUVjA=="), function()
        return game.JobId ~= _d("") and game.JobId or _d("9tHQwczK")
    end)
    _0x15e(_0x1c4, {
        { _d("dTp1MHUFdTB1MnU1dTx1B3U9"), _0xd2.rejoin },
        { _d("dTh1O3U3dQ51PIV1BHUwdQV1N3UwdQU="), _0xd2.newServer, _d("wcTLwsDX") },
    })

    _0x1c6.Text = _0x11(game.PlaceId)
    task.spawn(function()
        local _0x4b, _0x1cb = pcall(function()
            return MarketplaceService:GetProductInfo(game.PlaceId)
        end)
        _0x1c5.Text = (_0x4b and _0x1cb and _0x1cb.Name) or _d("9tHQwczKhYqFdRh1EIV1G3UadCZ1FHUedR11H3UbdRd1FXUYdRs=")
    end)

    _0xa2.serverRefresh = function()
        _0x1c7.Text = _0x11(game.PlaceVersion)
        _0x1c8.Text = #Players:GetPlayers() .. _d("hYqF") .. Players.MaxPlayers
        _0x1c9.Text = _0x7e(workspace.DistributedGameTime)
        _0x1ca.Text = _0xb1.ping .. _d("hcjW")
    end
    _0xa2.serverRefresh()
end




do
    local _0x12b = _0x12a(_d("xsrL1srJwA=="))
    _0xcc.page = _0x12b

    local _0x136 = _0x135(_0x12b, _d("dT91O3U5dTV1OHUxdQ4="))
    _0x137(_0x136, _d("dTd1F3UQdRF1HYV1H3UbdRl1FXUYdRF0JoV1HYV1GHUVdRN1GXUdheDL0cDXi4V1BHUadR10JHUbdR+FdRd0JHUQdCCFdR91G3UZdRV1GHURn4XNwMnV"))
    _0x163(_0x136, _d("dRh1FXUadCV1HXUZdRB0JZ+F1tXAwMGFkJU="), _d("dTd1DnU6dTt1PnU4dT11B3UJ"), function(text)
        if _0xcc.run then
            _0xcc.run(text)
        end
    end, { refocus = true })

    local _0x1cc = _0x135(_0x12b, _d("dTd1DnU3dTt1MQ=="))
    _0xcc.label = _0x5b(_d("8cDd0enEx8DJ"), {
        Size = UDim2.new(1, 0, 0, 0),
        _0xbd = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        _0x54 = _d(""),
        _0x1cd = true,
        _0x139 = true,
        TextColor3 = _0x50.Sub,
        _0xbf = Enum.Font.Code,
        _0xc0 = 12,
        _0xc1 = Enum.TextXAlignment.Left,
        _0xc2 = Enum.TextYAlignment.Top,
        _0xca = _0x72(),
        Parent = _0x1cc,
    })
end




do
    local _0x12b = _0x12a(_d("1sDR0czLwtY="))

    local _0x1ce = _0x135(_0x12b, _d("dTt1AXU7dQV1OXU+dTB1OHU9dTA="))
    _0x172(_0x1ce)
    _0x148(_0x1ce, _d("dTl1FXQkdC10J3UVdRSFdR11GHQndRB0JXQhdRB1HHQkdRU="), _d("8Oz2xsTJwA=="), 0.7, 1.4, function(_0x60)
        _0xfa.Scale = _0x60
        if _0xa2.applyLayout then
            _0xa2.applyLayout()
        end
    end, 0.05)

    local _0x1cf = _0x135(_0x12b, _d("dTZ1O3UFdQp1AnU9dTCFdT91PnU1dTd1PXUNdT2FjXUYdRV1E3UZdR2FdRh1FYV0JHQndCV1G3UfdCaM"))
    _0x170(_0x1cf, _d("dTt0J3UfdCV0LnQndCmFioV1EnUVdR90JXQudCd0KYV1GXUQdRh0Kw=="), _d("6MDL0A=="))
    _0x170(_0x1cf, _d("dTp1G3UedDR0Jw=="), _d("48nc"))
    _0x170(_0x1cf, _d("dTh1G3UfdR51HXUa"), _d("68rGyczV"))
    _0x170(_0x1cf, _d("dQR1F3UbdRR1G3URdRh1FXQqhXUfdRV1GXUQdCV1FQ=="), _d("49fAwMbEyA=="))
    _0x137(
        _0x1cf,
        _d("9tXExsCFioXghYiFdRd1F3UQdCV0IImF5tHXyYWKhfSFiIV1F3UYdR11EomF9s3Mw9GFiIV0JnQkdR91G3QldRB1GHUddRCFdR91FXUZdRB0JXQu+cvm0dfJhY6FdR91HnUddR+FiIV0J3UQdR51EHUadRt0JXQnhY3myczGzoXx9Yz5y3UydRh1FXQidRB1GHUddRCFdRp1G3UedRJ0JnUYdR91FYV1GXUbdRN1GHUbhXUXdRp1HXQkdRV0J3QphXQldCZ1H3UVdRl1HQ==")
    )

    local _0x1d0 = _0x135(_0x12b, _d("dQZ1B3U9dT51PXUHdQ4="))
    _0x13a(_0x1d0, _d("dTV1GHQndR2IdTV1AXU/"), _d("5MvRzOTj7g=="), { desc = _d("dTh1EIV1EXUVdDR0J4V1H3UddR91GHQmdCd0KYV1EnUVhXUUdRB1EnURdRB1HHQkdCd1F3UddRA=") })
    _0x15e(_0x1d0, {
        {
            _d("dQR1B3U7dTqFdTh1NXU0dT51C3UxdTB1OHU9dTA="),
            function()
                _0xd0.stop()
                _0xc4(_d("dT91FXUZdRB0JXUVhXUXdRt1EnUXdCV1FXQsdRB1GHUV"), _d("zMvDyg=="))
            end,
        },
        {
            _d("dTd1O3UydQV1O3UxdT11B3UJ"),
            function()
                _0xd2.respawn()
            end,
        },
    })
    _0x15d(_0x1d0, _d("dQR1P3UFdQ51B3UJhXU3dQR1JIXw7IXr6vPk"), function()
        _0x125()
    end, _d("ws3K1tE="))
    _0x137(_0x1d0, _d("dQJ0J3UbdRR0LoV1F3UQdCV1GHQmdCd0KYV1HXUYdCd1EHQldCF1EHUcdCSF6+rz5ImFdRh1FXUTdRl1HYX3zMLN0fbNzMPRhY11HXUedR2FdRh1FXUSdRh1FXQidRB1GHUYdCZ0K4V1H3UedRV1F3UddC10JoV1GXUQdRh0K4yL"))
    _0x15d(_0x1d0, _d("dQR1NHUFdTt1BHU9dQd1CYV1N3UEdTCFdTh1NXUEdQd1BXU7dTx1P3U9"), _0x17a, _d("1dfMyMTX3A=="))

    local _0x1d1 = _0x135(_0x12b, _d("dTuFdTp1NXU4dTB1PnU9"))
    _0x137(
        _0x1d1,
        _d("5MHIzMuF9cTLwMmF") .. _0xc.Version .. _d("+ct1N3QkdRCFdCF0JnUYdR90I3UddR2FdCV1FXUUdRt0J3UVdCt0J4V1GHUVhXUfdR51HXUQdRh0J3UQhXUdhXUXdR11EXUYdC6FdCd1G3UedCl1H3UbhXQndRB1FHUQi4V1MXUedCqFdRF1EHUcdCR0J3UXdR11HIV1GHUVdRGFdRF0JXQmdRZ1HXUZdR2FdR11FnQldRt1H3UVdRl1HYWNdR91HXUfiYV1FHUVdRiJhXUXdC51EXUVdCJ1FYV1GnQldRB1EXUZdRB0J3UbdReMhXUYdCZ1E3UQdRiFdCR1EHQldRd1EHQldRh0LnUchXQkdR90JXUddRp0J4V0JIV1GnQldRt1F3UQdCV1H3UbdRyFdRp0JXUVdReL")
    )
end




local _0x1d2 = {}
local _0x1d3 = {}

local function _0x1d4(_0x1d5, usage, desc, _0xa9)
    table.insert(_0x1d3, { usage = usage, desc = desc })
    for _0x61, _0x81 in _0x1d5 do
        _0x1d2[_0x81] = _0xa9
    end
end

local function _0x1d6(line)
    line = string.match(line or _d(""), _d("+4DWj42LiIyA1o+B"))
    if line == _d("") then
        return
    end
    _0xac(_d("m4U=") .. _0x82(line), _d("zMvDyg=="))
    local _0x1d7 = {}
    for _0x1d8 in string.gmatch(line, _d("gPaO")) do
        table.insert(_0x1d7, _0x1d8)
    end
    local name = string.lower(table.remove(_0x1d7, 1))
    local _0xa9 = _0x1d2[name]
    if not _0xa9 then
        _0xac(_d("dTh1EHUddRJ1F3UQdCR0J3UYdRV0KoV1H3UbdRl1FXUYdRF1FZ+F") .. _0x82(name) .. _d("i4V1OHUVdRp1HXQtdR2FzcDJ1Q=="), _d("wNfX"))
        return
    end
    local _0x4b, _0x1d9 = pcall(_0xa9, _0x1d7)
    if not _0x4b then
        _0xac(_d("dTt0LXUddRR1H3UVn4U=") .. _0x82(_0x1d9), _d("wNfX"))
    end
end
_0xcc.run = _0x1d6

local function _0x1da(_0x20, _0x1d7, _0x43)
    local _0x1db = _0x1d7[1] and string.lower(_0x1d7[1])
    local _0x60
    if _0x1db == _d("yss=") or _0x1db == _d("lA==") then
        _0x60 = true
    elseif _0x1db == _d("ysPD") or _0x1db == _d("lQ==") then
        _0x60 = false
    else
        _0x60 = not _0x90[_0x20]
    end
    _0x9f[_0x20](_0x60)
    _0xac(_0x43 .. (_0x60 and _d("n4V1N3U/dT4=") or _d("n4V1N3UOdT91Pg==")), _0x60 and _d("ys4=") or _d("zMvDyg=="))
end

local _0x1dc = {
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
for _0x61, _0x14 in _0x1dc do
    _0x1d4({ _0x14[1] }, _0x14[1] .. _d("hf7Ky4rKw8P4"), _d("dRp1EHQldRB1H3UedCt0InUddCd0KZ+F") .. _0x14[3], function(_0x1d7)
        _0x1da(_0x14[2], _0x1d7, _0x14[3])
    end)
end

_0x1d4({ _d("zcDJ1Q=="), _d("mg==") }, _d("zcDJ1Q=="), _d("dCR1GnUddCR1G3UfhXUfdRt1GXUVdRh1EQ=="), function()
    for _0x61, _0x16 in _0x1d3 do
        _0xac(_0x82(_0x16.usage) .. _d("hYWIhYU=") .. _0x82(_0x16.desc), _d("zMvDyg=="))
    end
end)

_0x1d4({ _d("xsnAxNc="), _d("xsnW") }, _d("xsnAxNc="), _d("dRt0InUddCR0J3UddCd0KYV1F3QudRd1G3UR"), function()
    _0xcc.lines = {}
    if _0xcc.label then
        _0xcc.label.Text = _d("")
    end
end)

_0x1d4({ _d("w8nc") }, _d("w8nchf50JHUfdRt0JXUbdCR0J3Qp+A=="), _d("dRp1G3UedDR0J4V1F3UfdR6KdRd0LnUfdR6FdR11HnUdhXUSdRV1EXUVdCd0KYV0JHUfdRt0JXUbdCR0J3Qp"), function(_0x1d7)
    local _0x81 = _0x1d(_0x1d7[1])
    if _0x81 then
        _0xa0.FlySpeed(_0x81)
        if not _0x90.Fly then
            _0x9f.Fly(true)
        end
        _0xac(_d("dTp1G3UedDR0J5+FdCR1H3UbdCV1G3QkdCd0KYU=") .. _0x90.FlySpeed, _d("ys4="))
    else
        _0x1da(_d("48nc"), _0x1d7, _d("dTp1G3UedDR0Jw=="))
    end
end)

local function _0x1dd(_0x1d5, _0x20, usage, desc, _0x1de)
    _0x1d4(_0x1d5, usage, desc, function(_0x1d7)
        local _0x81 = _0x1d(_0x1d7[1])
        if not _0x81 then
            _0xac(_d("dTh0JnUTdRh1G4V0InUddCR1HnUbi4V1OnQldR11GXUQdCWfhQ==") .. _0x82(usage), _d("wNfX"))
            return
        end
        if _0x1de then
            _0x1de()
        end
        _0xa0[_0x20](_0x81)
        _0xac(_0x20 .. _d("hZiF") .. _0x11(_0x90[_0x20]), _d("ys4="))
    end)
end

local function _0x1df()
    if not _0x90.CustomMove then
        _0x9f.CustomMove(true, true)
    end
end
_0x1dd({ _d("1tXAwME="), _d("0tY=") }, _d("8sTJzvbVwMDB"), _d("1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV1FHUQdRZ1FQ=="), _0x1df)
_0x1dd({ _d("z9DI1Q=="), _d("z9U=") }, _d("79DI1fXK0sDX"), _d("z9DI1YWZdCJ1HXQkdR51G5s="), _d("dCR1HXUedRWFdRp0JXQudRN1H3UV"), _0x1df)
_0x1dd({ _d("wtfE0w=="), _d("wtfE08zR3A==") }, _d("4tfE08zR3A=="), _d("wtfE04WZdCJ1HXQkdR51G5s="), _d("dRZ0JXUVdRd1HXQndRV0I3UddCo="))
_0x1dd({ _d("w8rT") }, _d("4+rz"), _d("w8rThZl0InUddCR1HnUbmw=="), _d("dRp1G3UedRCFdRJ0JXUQdRh1HXQq"))
_0x1dd({ _d("0czIwA==") }, _d("8czIwOrD4cTc"), _d("0czIwIWZlYiXkZs="), _d("dRd0JXUQdRl0KoV0JHQmdCd1G3Uf"))
_0x1dd({ _d("w8nc1tXAwME="), _d("w9Y=") }, _d("48nc9tXAwME="), _d("w8nc1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV1GnUbdR50NHQndRU="))
_0x1dd({ _d("xsTI1tXAwME=") }, _d("49fAwMbEyPbVwMDB"), _d("xsTI1tXAwMGFmXQidR10JHUedRub"), _d("dCR1H3UbdCV1G3QkdCd0KYV0JHUXdRt1FHUbdRF1GHUbdRyFdR91FXUZdRB0JXQu"))
_0x1dd({ _d("38rKyA==") }, _d("5sTI6MTd/8rKyA=="), _d("38rKyIWZdCJ1HXQkdR51G5s="), _d("dRl1FXUfdCSLhXUbdCd1EXUVdR51EHUYdR11EIV1H3UVdRl1EHQldC4="))

_0x1d4({ _d("0dU="), _d("0co=") }, _d("0dWFmXUddRZ0JXUbdR+b"), _d("dCd1EHUedRB1GnUbdCV0J4V1H4V1HXUWdCV1G3UfdCaFjXUZdRt1E3UYdRuFdCJ1FXQkdCd0KYV1GHUddR91FYw="), function(_0x1d7)
    local _0x87 = _0x84(_0x1d7[1])
    if not _0x87 then
        _0xac(_d("dT11FnQldRt1H4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
        return
    end
    if _0xcf.toPlayer(_0x87) then
        _0xac(_d("dQd1EHUedRB1GnUbdCV0J4V1H4U=") .. _0x82(_0x87.DisplayName), _d("ys4="))
    else
        _0xac(_d("dQaFdR11FnQldRt1H3UVhXUYdRB0J4V1GnUQdCV0JHUbdRh1FXUTdRU="), _d("wNfX"))
    end
end)

_0x1d4({ _d("wsrRyg==") }, _d("wsrRyoXdhdyF3w=="), _d("dCd1EHUedRB1GnUbdCV0J4V1GnUbhXUfdRt1G3QldRF1HXUYdRV0J3UVdRk="), function(_0x1d7)
    local _0x60 = _0x7f(table.concat(_0x1d7, _d("hQ==")))
    if not _0x60 then
        _0xac(_d("dQF1G3QldRl1FXQnn4XCytHKhZWFkJWFlQ=="), _d("wNfX"))
        return
    end
    _0xcf.toPos(_0x60)
    _0xac(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x7d(_0x60), _d("ys4="))
end)

_0x1d4({ _d("x8TGzg==") }, _d("x8TGzg=="), _d("dRd1EHQldRh0JnQndCl0JHQqhXUYdRWFdRp0JXUbdC11HnQmdCuFdRp1G3USdR10I3UddCs="), function()
    if _0xcf.goBack() then
        _0xac(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
    else
        _0xac(_d("dTh1EHQnhXQkdRt0IHQldRV1GHQ0dRh1GHUbdRyFdRp1G3USdR10I3UddR0="), _d("wNfX"))
    end
end)

_0x1d4({ _d("1tXE0ss=") }, _d("1tXE0ss="), _d("dCd1EHUedRB1GnUbdCV0J4V1GHUVhXQkdRp1FXUXdRg="), function()
    if _0xcf.toSpawn() then
        _0xac(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
    else
        _0xac(_d("9tXE0svpysbE0czKy4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
    end
end)

_0x1d4({ _d("1crW") }, _d("1crW"), _d("dRp1G3UfdRV1EnUVdCd0KYV0JHUXdRt0K4V1GnUbdRJ1HXQjdR10Kw=="), function()
    local _0xdf = _0x75()
    if _0xdf then
        _0xac(_d("dTp1G3USdR10I3UddCqfhQ==") .. _0x7d(_0xdf.Position), _d("ys4="))
    else
        _0xac(_d("dTh1EHQnhXUadRB0JXQkdRt1GHUVdRN1FQ=="), _d("wNfX"))
    end
end)

_0x1d4({ _d("1sTTwA=="), _d("1sDR1crMy9E=") }, _d("1sTTwIWZdRh1FXUSdRd1FXUYdR11EJs="), _d("dCR1G3QgdCV1FXUYdR10J3QphXQndRB1H3QmdCx0JnQrhXUadRt1EnUddCN1HXQr"), function(_0x1d7)
    local _0x4b, name = _0xcf.save(table.concat(_0x1d7, _d("hQ==")))
    if _0x4b then
        _0xac(_d("dQd1G3QidR91FYV0JHUbdCB0JXUVdRh1EHUYdRWfhQ==") .. _0x82(name), _d("ys4="))
    else
        _0xac(_d("dTh1EIV0JnURdRV1HnUbdCR0KYV0JHUbdCB0JXUVdRh1HXQndCmFdCd1G3QidR90Jg=="), _d("wNfX"))
    end
end)

_0x1d4({ _d("0tU="), _d("1crMy9E=") }, _d("0tWFmXUYdRV1EnUXdRV1GHUddRCb"), _d("dCd1EHUedRB1GnUbdCV0J4V1H4V0JHUbdCB0JXUVdRh0NHUYdRh1G3UchXQndRt0InUfdRA="), function(_0x1d7)
    local _0x15 = _0xcf.find(table.concat(_0x1d7, _d("hQ==")))
    if not _0x15 then
        _0xac(_d("dQd1G3QidR91FYV1GHUQhXUYdRV1HHURdRB1GHUVi4V1BHUadR10JHUbdR+fhdXKzMvR1g=="), _d("wNfX"))
        return
    end
    _0xcf.go(_0x15.cf + Vector3.new(0, 2, 0))
    _0xac(_d("dQd1EHUedRB1GnUbdCV0J5+F") .. _0x82(_0x15.name), _d("ys4="))
end)

_0x1d4({ _d("1crMy9HW"), _d("0tXW") }, _d("1crMy9HW"), _d("dCR1GnUddCR1G3UfhXQkdRt0IHQldRV1GHQ0dRh1GHQudCCFdCd1G3QidRB1Hw=="), function()
    if #_0xcf.points == 0 then
        _0xac(_d("dQd1G3QidRB1H4V1GHUQdCc="), _d("zMvDyg=="))
        return
    end
    for _0x10b, _0x15 in _0xcf.points do
        _0xac(_0x10b .. _d("i4U=") .. _0x82(_0x15.name) .. _d("hYWN") .. _0x7d(_0x15.cf.Position) .. _d("jA=="), _d("zMvDyg=="))
    end
end)

_0x1d4({ _d("08zA0g=="), _d("1tXAxtHE0cA=") }, _d("08zA0oWZdR11FnQldRt1H5s="), _d("dRh1FXUUdR50K3URdRV0J3QphXUSdRWFdR11FnQldRt1H3UbdRk="), function(_0x1d7)
    local _0x87 = _0x84(_0x1d7[1])
    if not _0x87 then
        _0xac(_d("dT11FnQldRt1H4V1GHUQhXUYdRV1HHURdRB1GA=="), _d("wNfX"))
        return
    end
    if _0xd0.target ~= _0x87 then
        _0xd0.toggle(_0x87)
    end
    _0xac(_d("dTh1FXUUdR50K3URdRV0K4V1EnUVhQ==") .. _0x82(_0x87.DisplayName), _d("ys4="))
end)

_0x1d4({ _d("0MvTzMDS") }, _d("0MvTzMDS"), _d("dRd1EHQldRh0JnQndCmFdCR1F3UbdCuFdR91FXUZdRB0JXQm"), function()
    _0xd0.stop()
    _0xac(_d("dT91FXUZdRB0JXUVhXUXdRt1EnUXdCV1FXQsdRB1GHUV"), _d("ys4="))
end)

_0x1d4({ _d("1cnE3MDX1g=="), _d("yczW0Q==") }, _d("1cnE3MDX1g=="), _d("dCR1GnUddCR1G3UfhXUddRZ0JXUbdR91G3UXhXUYdRWFdCR1EHQldRd1EHQldRA="), function()
    for _0x61, _0x87 in Players:GetPlayers() do
        _0xac(_0x82(_0x87.DisplayName) .. _d("hYWN5Q==") .. _0x82(_0x87.Name) .. _d("jIWFzMGF") .. _0x87.UserId, _d("zMvDyg=="))
    end
end)

_0x1d4({ _d("18DW1cTSyw=="), _d("18A=") }, _d("18DW1cTSyw=="), _d("dRd1G3USdCV1G3URdR10J3QphXUadRB0JXQkdRt1GHUVdRN1FQ=="), function()
    _0xd2.respawn()
    _0xac(_d("dTZ1G3QndRt1F3Ub"), _d("ys4="))
end)

_0x1d4({ _d("18DPyszL"), _d("188=") }, _d("18DPyszL"), _d("dRp1EHQldRB1EnUVdRx0J3UdhXUYdRWFdCh0J3UbdCeFdCR1EHQldRd1EHQl"), function()
    _0xd2.rejoin()
end)

_0x1d4({ _d("18DWwNE=") }, _d("18DWwNE="), _d("dCR1FHQldRt0JHUddCd0KYV1F3QkdRCFdRh1FXQkdCd0JXUbdRx1H3UdhXUadRV1GHUQdR51HQ=="), function()
    _0x17a()
    _0xac(_d("dTh1FXQkdCd0JXUbdRx1H3UdhXQkdRR0JXUbdC11EHUYdC4="), _d("ys4="))
end)




local function _0x1e0()
    local _0xef = _0xae()
    local _0x83 = _0x90.UIScale
    local _0x1e1 = math.clamp(_0xef.X / _0x83 - 24, 300, 600)
    local _0x1e2 = math.clamp(_0xef.Y / _0x83 - 90, 250, 440)
    local _0x1e3 = _0x1e1 < 480
    local _0x1e4 = _0x1e3 and 58 or 156

    _0xf9.Size = UDim2.fromOffset(_0x1e1, _0x1e2)
    _0x10f.Size = UDim2.new(0, _0x1e4, 1, -_0xf8)
    _0x11f.Position = UDim2.fromOffset(_0x1e4, _0xf8)
    _0x11f.Size = UDim2.new(1, -_0x1e4, 1, -_0xf8)
    _0x105.Visible = not _0x1e3

    for _0x61, _0xb7 in _0x128 do
        _0xb7.text.Visible = not _0x1e3
        _0xb7.icon.Position = _0x1e3 and UDim2.fromScale(0.5, 0.5) or UDim2.new(0, 22, 0.5, 0)
    end
    _0x118.Visible = not _0x1e3
    _0x119.Visible = not _0x1e3
    _0x116.Position = _0x1e3 and UDim2.fromOffset(5, 7) or UDim2.fromOffset(7, 7)
end
_0xa2.applyLayout = _0x1e0
_0x1e0()
_0x3f:GetPropertyChangedSignal(_d("5MfWysnQ0cD2zN/A")):Connect(_0x1e0)

_0x12c(_d("yMrTwA=="))




_0x0.InputBegan:Connect(function(_0x45, _0x1e5)
    
    if _0xa4.waiting and _0x45.UserInputType == Enum.UserInputType.Keyboard then
        local _0x1e1 = _0xa4.waiting
        _0xa4.waiting = nil
        if _0x45.KeyCode ~= Enum.KeyCode.Escape and _0x45.KeyCode ~= Enum.KeyCode.Unknown then
            _0xc.Keys[_0x1e1.name] = _0x45.KeyCode
            _0xc4(_d("dT91HnUVdRd1HXQtdRWFdRh1FXUSdRh1FXQidRB1GHUVn4U=") .. _0x89(_0x45.KeyCode), _d("yss="))
        end
        _0x8e()
        _0x102()
        return
    end

    if _0x1e5 then
        return
    end

    if _0x45.UserInputType == Enum.UserInputType.Keyboard then
        local _0x1e6 = _0x45.KeyCode
        if _0x1e6 == _0xc.Keys.Menu then
            if _0x122 then
                _0x126()
            else
                _0x123(not _0x121)
            end
        elseif _0x1e6 == _0xc.Keys.Fly then
            _0x9f.Fly(not _0x90.Fly)
        elseif _0x1e6 == _0xc.Keys.Noclip then
            _0x9f.Noclip(not _0x90.Noclip)
        elseif _0x1e6 == _0xc.Keys.Freecam then
            _0x9f.Freecam(not _0x90.Freecam)
        end
        return
    end

    if _0x45.UserInputType == Enum.UserInputType.MouseButton2 then
        if _0x90.Freecam then
            _0xcd.looking = true
            _0x0.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        end
        return
    end

    if _0x76(_0x45) then
        if
            _0x90.ClickTP
            and _0x45.UserInputType == Enum.UserInputType.MouseButton1
            and _0x0:IsKeyDown(Enum.KeyCode.LeftControl)
        then
            local _0x1e7 = _0x79(_0x78(_0x45))
            if _0x1e7 then
                _0xcf.go(CFrame.new(_0x1e7.Position + Vector3.new(0, 3, 0)))
            end
        elseif _0x90.Inspector then
            local _0x1e7 = _0x79(_0x78(_0x45))
            if _0x1e7 and _0x1e7.Instance then
                _0xd1.select(_0x1e7.Instance)
            end
        end
    end
end)

_0x0.InputChanged:Connect(function(_0x45)
    if _0xa3.move and _0x77(_0x45) then
        _0xa3.move(_0x45)
    end
    if _0x90.Freecam and _0xcd.looking and _0x45.UserInputType == Enum.UserInputType.MouseMovement then
        _0xcd.yaw -= _0x45.Delta.X * 0.004
        _0xcd.pitch = math.clamp(_0xcd.pitch - _0x45.Delta.Y * 0.004, -1.5, 1.5)
    end
end)

_0x0.InputEnded:Connect(function(_0x45)
    if _0x45.UserInputType == Enum.UserInputType.MouseButton2 and _0xcd.looking then
        _0xcd.looking = false
        _0x0.MouseBehavior = Enum.MouseBehavior.Default
    end
    if _0xa3.move and _0x76(_0x45) then
        local _0x1e8 = _0xa3.finish
        _0xa3.move, _0xa3.finish = nil, nil
        if _0x1e8 then
            _0x1e8()
        end
    end
end)


_0x0.TouchMoved:Connect(function(_0x1e9, _0x1e5)
    if _0x90.Freecam and not _0x1e5 and not _0xa3.move then
        _0xcd.yaw -= _0x1e9.Delta.X * 0.006
        _0xcd.pitch = math.clamp(_0xcd.pitch - _0x1e9.Delta.Y * 0.006, -1.5, 1.5)
    end
end)




task.spawn(function()
    local _0x81 = 0
    while _0x3f.Parent do
        task.wait(0.25)
        _0x81 += 1

        if _0x90.HUD then
            local _0xdf = _0x75()
            local pos = _0xdf and _0xdf.Position or Vector3.zero
            local _0x181 = _0xdf and _0xdf.AssemblyLinearVelocity.Magnitude or 0
            local _0x1ea = 0
            pcall(function()
                _0x1ea = _0x2:GetTotalMemoryUsageMb()
            end)
            _0xbe.Text = string.format(
                _d("/fz/hYWAi5XDiYWAi5XDiYWAi5XD+ct1BHUfdRt0JXUbdCR0J3QphYWAi5TD+cvj9faFhYDBhYWFhXU6dR11GHUWhYWAwYXI1vnLdT11FnQldRt1H3UdhYWAwYWKhYDB+ct1OnUVdRl0KnQndCmFhYDBhejn"),
                pos.X,
                pos.Y,
                pos.Z,
                _0x181,
                _0xb1.fps,
                _0xb1.ping,
                #Players:GetPlayers(),
                Players.MaxPlayers,
                math.floor(_0x1ea)
            )
        end

        if _0xf9.Visible then
            _0x106.Text = string.format(_d("gMGF4/X2hYVnEoWFgMGFyNY="), _0xb1.fps, _0xb1.ping)
            if _0x81 % 4 == 0 then
                if _0x129 == _d("1cnE3MDX1g==") and _0xa2.playersRefresh then
                    _0xa2.playersRefresh()
                elseif _0x129 == _d("0crKydY=") and _0xa2.serverRefresh then
                    _0xa2.serverRefresh()
                end
            end
        end

        
        if _0x107 then
            local _0x1eb = _G[_d("+vrr6vPk+uTm8ezz4Pru4Pw=")]
            if _0x1eb then
                local _0x1ec = _0x36(_0x1eb)
                if _0x1ec and _0x1ec > 0 then
                    _0x107.Text = _d("dT91HnQrdCKfhXUbdCR0J3UVdR51G3QkdCmF") .. _0x37(_0x1ec)
                    _0x107.TextColor3 = _0x50.Good
                else
                    _G[_d("+vrr6vPk+uTm8ezz4Pru4Pw=")] = nil
                    _0x107.Text = _d("dT91HnQrdCKFdR10JHQndDR1Hw==")
                    _0x107.TextColor3 = _0x50.Bad
                    _0xf9.Visible = false
                    if _0x108 then
                        _0x108.Text = _d("dT91HnQrdCKFdR10JHQndDR1H4uFdTp1EHQldRB1EnUVdRp0JnQsdR10J3UQhXQkdR90JXUddRp0J4V1HYV1F3UXdRB1EXUddCd1EIV1GHUbdRd0LnUchXUfdR50K3Qiiw==")
                    end
                end
            elseif _0x108 and _0x108.Text ~= _d("") then
                
            end
        end
    end
end)




_0xac(_d("5MHIzMuF9cTLwMmF") .. _0xc.Version .. _d("hXUWdRt0J3UbdRd1FYuFdTh1FXUadR10LXUdhc3AydWJhXQidCd1G3UUdC6FdCZ1F3UddRF1EHQndCmFdR91G3UZdRV1GHURdC6L"), _d("zMvDyg=="))
_0xc4(_d("5MHIzMuF9cTLwMmFdRJ1FXUWdCV0JnUTdRB1GIWFZxKFhQ==") .. _0x89(_0xc.Keys.Menu), _d("zMvDyg=="))

]==])()
