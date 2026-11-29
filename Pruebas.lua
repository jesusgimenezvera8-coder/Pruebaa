-- ============================================================
--  BARRETT · compra por ArmoryBuyWeapon
--  Delta. Ejecutar con la armería abierta en SR.
-- ============================================================

local Players   = game:GetService("Players")
local UIS       = game:GetService("UserInputService")
local RS        = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	if parent then o.Parent = parent end
	return o
end

local core = gethui and gethui() or game:GetService("CoreGui")
local old = core:FindFirstChild("DR_Barrett")
if old then old:Destroy() end

local gui = new("ScreenGui", {
	Name = "DR_Barrett", ResetOnSpawn = false,
	IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
local okp = pcall(function() gui.Parent = core end)
if not okp then gui.Parent = LP:WaitForChild("PlayerGui") end

local main = new("Frame", {
	Size = UDim2.fromOffset(290, 372),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = Color3.fromRGB(18, 14, 22),
	BorderSizePixel = 0,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0, 14) }, main)
new("UIStroke", { Color = Color3.fromRGB(255, 59, 48), Thickness = 1.5, Transparency = 0.35 }, main)
new("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 12, 20)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(26, 16, 30)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 22, 52)),
	}),
	Rotation = 55,
}, main)

local header = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 }, main)
new("TextLabel", {
	Size = UDim2.new(1, -44, 1, 0), Position = UDim2.new(0, 14, 0, 0),
	BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12.5,
	TextColor3 = Color3.fromRGB(245, 245, 250),
	TextXAlignment = Enum.TextXAlignment.Left,
	Text = "COMPRAR · BARRETT",
}, header)

local accent = new("Frame", {
	Size = UDim2.new(1, -28, 0, 2), Position = UDim2.new(0, 14, 0, 38),
	BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0,
}, main)
new("UIGradient", {
	Color = ColorSequence.new(Color3.fromRGB(255, 59, 48), Color3.fromRGB(46, 107, 255)),
}, accent)

local close = new("TextButton", {
	Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -32, 0, 8),
	BackgroundColor3 = Color3.fromRGB(255, 59, 48), Text = "X",
	Font = Enum.Font.GothamBold, TextSize = 12,
	TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false, BorderSizePixel = 0,
}, header)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, close)

local list = new("ScrollingFrame", {
	Size = UDim2.new(1, -24, 0, 150), Position = UDim2.new(0, 12, 0, 48),
	BackgroundColor3 = Color3.fromRGB(12, 10, 16),
	BackgroundTransparency = 0.35, BorderSizePixel = 0,
	ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollBarImageColor3 = Color3.fromRGB(255, 59, 48),
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, list)
new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, list)
new("UIPadding", {
	PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6),
	PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6),
}, list)

local logBox = new("ScrollingFrame", {
	Size = UDim2.new(1, -24, 0, 96), Position = UDim2.new(0, 12, 0, 204),
	BackgroundColor3 = Color3.fromRGB(8, 8, 12),
	BackgroundTransparency = 0.25, BorderSizePixel = 0,
	ScrollBarThickness = 3, CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollBarImageColor3 = Color3.fromRGB(46, 107, 255),
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, logBox)

local logLabel = new("TextLabel", {
	Size = UDim2.new(1, -12, 0, 0), Position = UDim2.new(0, 6, 0, 4),
	BackgroundTransparency = 1, Font = Enum.Code, TextSize = 11,
	TextColor3 = Color3.fromRGB(170, 200, 170),
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
	AutomaticSize = Enum.AutomaticSize.Y, Text = "",
}, logBox)

local lines = {}
local function log(msg)
	table.insert(lines, tostring(msg))
	while #lines > 80 do table.remove(lines, 1) end
	logLabel.Text = table.concat(lines, "\n")
	task.defer(function() logBox.CanvasPosition = Vector2.new(0, math.huge) end)
end

local idBox = new("TextBox", {
	Size = UDim2.new(0, 90, 0, 26), Position = UDim2.new(0, 12, 0, 306),
	BackgroundColor3 = Color3.fromRGB(10, 10, 14), Text = "137001",
	Font = Enum.Font.GothamMedium, TextSize = 11.5, ClearTextOnFocus = false,
	TextColor3 = Color3.fromRGB(235, 235, 245),
	TextXAlignment = Enum.TextXAlignment.Center, BorderSizePixel = 0,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 7) }, idBox)
new("UIStroke", { Color = Color3.fromRGB(60, 60, 80), Thickness = 1 }, idBox)

local nameBox = new("TextBox", {
	Size = UDim2.new(1, -126, 0, 26), Position = UDim2.new(0, 108, 0, 306),
	BackgroundColor3 = Color3.fromRGB(10, 10, 14), Text = "Barrett Default",
	Font = Enum.Font.GothamMedium, TextSize = 11.5, ClearTextOnFocus = false,
	TextColor3 = Color3.fromRGB(235, 235, 245),
	TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 7) }, nameBox)
new("UIStroke", { Color = Color3.fromRGB(60, 60, 80), Thickness = 1 }, nameBox)
new("UIPadding", { PaddingLeft = UDim.new(0, 8) }, nameBox)

local bar = new("Frame", {
	Size = UDim2.new(1, -24, 0, 26), Position = UDim2.new(0, 12, 0, 338),
	BackgroundTransparency = 1,
}, main)
new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5) }, bar)

local function button(text, width, cb)
	local b = new("TextButton", {
		Size = UDim2.fromOffset(width, 26), BackgroundColor3 = Color3.fromRGB(46, 107, 255),
		Text = text, Font = Enum.Font.GothamBold, TextSize = 11,
		TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = true, BorderSizePixel = 0,
	}, bar)
	new("UICorner", { CornerRadius = UDim.new(0, 7) }, b)
	b.MouseButton1Click:Connect(function() pcall(cb) end)
	return b
end

local rowOrder = 0
local function clearList()
	for _, c in ipairs(list:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
end

local function row(text, cb)
	rowOrder += 1
	local r = new("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1 }, list)
	r.LayoutOrder = rowOrder
	new("TextLabel", {
		Size = UDim2.new(1, -60, 1, 0), BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium, TextSize = 10.5,
		TextColor3 = Color3.fromRGB(225, 225, 235),
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Text = text,
	}, r)
	local b = new("TextButton", {
		Size = UDim2.fromOffset(54, 20), Position = UDim2.new(1, -54, 0.5, -10),
		BackgroundColor3 = Color3.fromRGB(255, 59, 48), Text = "USAR",
		Font = Enum.Font.GothamBold, TextSize = 10,
		TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false, BorderSizePixel = 0,
	}, r)
	new("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
	b.MouseButton1Click:Connect(function() pcall(cb) end)
end

-- ============================================================
--  REMOTOS
-- ============================================================
local function findRemote(frag)
	for _, d in ipairs(RS:GetDescendants()) do
		if d:IsA("RemoteFunction") and string.find(string.lower(d.Name), frag, 1, true) then
			return d
		end
	end
end

local function variants()
	local id = idBox.Text
	local num = tonumber(id) or id
	local nm = nameBox.Text
	return {
		{ num },
		{ tostring(num) },
		{ nm },
		{ nm, "Default" },
		{ num, "Default" },
		{ num, false },
		{ num, 1 },
	}
end

local function buy()
	local r = findRemote("buyweapon")
	if not r then log("No encuentro ArmoryBuyWeapon.") return end
	log("→ " .. r:GetFullName())
	for i, a in ipairs(variants()) do
		local res
		local ok = pcall(function() res = r:InvokeServer(table.unpack(a)) end)
		log(string.format("buy #%d = %s", i, ok and tostring(res) or "err"))
		task.wait(0.3)
	end
	log("Comprueba la armería. Si salió true, ya la tienes.")
end

local function equip()
	local r = findRemote("equipitem")
	if not r then log("No encuentro EquipItem.") return end
	for i, a in ipairs(variants()) do
		local res
		local ok = pcall(function() res = r:InvokeServer(table.unpack(a)) end)
		log(string.format("equip #%d = %s", i, ok and tostring(res) or "err"))
		task.wait(0.25)
	end
end

local function scan()
	clearList()
	local a = LP:FindFirstChildOfClass("PlayerGui")
	a = a and a:FindFirstChild("UIArmory")
	if not a then log("Abre la armería.") return end
	local n = 0
	for _, d in ipairs(a:GetDescendants()) do
		local id = d.Name:match("^ArmoryAction_(%d+)$")
		if id then
			n += 1
			row("Acción id " .. id, function()
				idBox.Text = id
				log("ID fijado: " .. id)
			end)
		end
	end
	log("Acciones encontradas: " .. n)
	log("Selecciona el Barrett en la lista y pulsa USAR en su id.")
end

button("COMPRAR", 92, buy)
button("EQUIPAR", 82, equip)
button("LISTAR", 72, scan)

-- ============================================================
--  ARRASTRE
-- ============================================================
local CIRCLE = 46
local menuCenter, circlePos = nil, nil
local function viewport()
	local v = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
	if v.X <= 0 or v.Y <= 0 then v = Vector2.new(1280, 720) end
	return v
end
local function clampMenu(c)
	local vp = viewport()
	local hx, hy = 145, 186
	local maxX, maxY = math.max(hx, vp.X - hx), math.max(hy, vp.Y - hy)
	return Vector2.new(math.clamp(c.X, math.min(hx, maxX), maxX), math.clamp(c.Y, math.min(hy, maxY), maxY))
end
local function applyMenuPos()
	if not menuCenter then
		local vp = viewport()
		menuCenter = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
	end
	menuCenter = clampMenu(menuCenter)
	main.Position = UDim2.fromOffset(menuCenter.X, menuCenter.Y)
end

local dragging, dragStart, dragFrom, dragInput = false, nil, nil, nil
header.InputBegan:Connect(function(i)
	if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
	if not menuCenter then
		local vp = viewport()
		menuCenter = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
	end
	dragging, dragStart, dragFrom, dragInput = true, i.Position, menuCenter, i
end)
UIS.InputChanged:Connect(function(i)
	if not dragging then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement then
	elseif i.UserInputType == Enum.UserInputType.Touch then
		if i ~= dragInput then return end
	else return end
	menuCenter = clampMenu(dragFrom + (i.Position - dragStart))
	main.Position = UDim2.fromOffset(menuCenter.X, menuCenter.Y)
end)
UIS.InputEnded:Connect(function(i)
	if i == dragInput then dragging, dragInput = false, nil end
end)

local floating = new("TextButton", {
	Size = UDim2.fromOffset(CIRCLE, CIRCLE), Position = UDim2.new(1, -62, 1, -62),
	BackgroundColor3 = Color3.fromRGB(255, 59, 48), Text = "BTT",
	Font = Enum.Font.GothamBold, TextSize = 11,
	TextColor3 = Color3.fromRGB(255, 255, 255), AutoButtonColor = false,
	BorderSizePixel = 0, Visible = false,
}, gui)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, floating)
new("UIStroke", { Color = Color3.fromRGB(46, 107, 255), Thickness = 2 }, floating)
new("UIGradient", {
	Color = ColorSequence.new(Color3.fromRGB(255, 59, 48), Color3.fromRGB(46, 107, 255)),
}, floating)

local fDrag, fMoved, fStart, fFrom, fInput = false, false, nil, nil, nil
floating.InputBegan:Connect(function(i)
	if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
	if not circlePos then
		local vp = viewport()
		circlePos = Vector2.new(vp.X - 62, vp.Y - 62)
	end
	fDrag, fMoved, fStart, fFrom, fInput = true, false, i.Position, circlePos, i
end)
UIS.InputChanged:Connect(function(i)
	if not fDrag then return end
	if i.UserInputType == Enum.UserInputType.MouseMovement then
	elseif i.UserInputType == Enum.UserInputType.Touch then
		if i ~= fInput then return end
	else return end
	local d = i.Position - fStart
	if not fMoved and d.Magnitude < 6 then return end
	fMoved = true
	local vp = viewport()
	circlePos = Vector2.new(
		math.clamp(fFrom.X + d.X, 0, math.max(0, vp.X - CIRCLE)),
		math.clamp(fFrom.Y + d.Y, 0, math.max(0, vp.Y - CIRCLE))
	)
	floating.Position = UDim2.fromOffset(circlePos.X, circlePos.Y)
end)
UIS.InputEnded:Connect(function(i)
	if i == fInput then fDrag, fInput = false, nil end
end)

local function setMenu(open)
	if open then
		applyMenuPos()
		main.Visible = true
	else
		main.Visible = false
	end
	floating.Visible = not open
end

close.MouseButton1Click:Connect(function() setMenu(false) end)
floating.MouseButton1Click:Connect(function()
	if fMoved then fMoved = false return end
	setMenu(true)
end)
UIS.InputBegan:Connect(function(i, gp)
	if gp then return end
	if i.KeyCode == Enum.KeyCode.RightShift then setMenu(not main.Visible) end
end)

task.wait(0.4)
scan()
log("ID por defecto: 137001 (Barrett).")
