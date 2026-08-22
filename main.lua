--[[=========================================================================
 NEXUS UI — biblioteca de interface em arquivo único para executores (Luau)
 Seções: 1 Config | 2 Tema | 3 Utils | 4 Root | 5 Input | 6 Boundary
         7 Drag | 8 Notificações | 9 Tooltip | 10 Janela | 11 Abas
         12 Componentes | 13 API pública | 14 Exemplo
 Dependências opcionais (com fallback): gethui, syn.protect_gui, UIStroke
===========================================================================]]

--== 1. CONFIG ==============================================================
local TS  = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RS  = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Spawn = (task and task.spawn) or spawn
local Wait  = (task and task.delay) or delay

local CFG = { }
local Library = { Flags = {}, Windows = {}, Version = "1.0" }

--== 2. TEMA ================================================================
local function F(...) for _,n in ipairs({...}) do local o,f=pcall(function() return Enum.Font[n] end) if o and f then return f end end return Enum.Font.SourceSans end
local Theme = {
	Background=Color3.fromRGB(18,19,25), Secondary=Color3.fromRGB(24,25,32),
	Element=Color3.fromRGB(30,31,39),    Hover=Color3.fromRGB(41,43,54),
	Accent=Color3.fromRGB(99,132,255),   AccentText=Color3.fromRGB(255,255,255),
	Text=Color3.fromRGB(236,238,245),    SubText=Color3.fromRGB(140,144,161),
	Border=Color3.fromRGB(45,47,59),     Info=Color3.fromRGB(88,140,255),
	Success=Color3.fromRGB(72,199,132),  Warning=Color3.fromRGB(240,178,66),
	Error=Color3.fromRGB(238,92,92),     Radius=8,
	Font=F("Gotham","SourceSans"), FontSemi=F("GothamMedium","Gotham","SourceSansSemibold"), FontBold=F("GothamBold","S(.12, Enum.EasingStyle.Quad,  Enum.EasingDirection.Out),
	Norm = TweenInfo.new(.20, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
	Slow = TweenInfo.new(.30, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
}
local function Tween(i, info, goal)
	if not i then return end
	local ok, t = pcall(function() return TS:Create(i, info, goal) end)
	if ok and t then t:Play() return t end
	for k,v in pairs(goal) do pcall(function() i[k]=v end) end
end
local function Call(fn, ...)
	if type(fn) ~= "function" then return end
	local a = table.pack(...)
	Spawn(function()
		local ok, err = pcall(function() fn(table.unpack(a,1,a.n)) end)
		if not ok then warn("[NexusUI] callback: "..tostring(err)) end
	end)
end
local function New(class, props)
	local ok, inst = pcall(Instance.new, class)
	if not ok or not inst then warn("[NexusUI] falha ao criar "..class) return nil end
	local parent, themed = props and props.Parent, props and props.Themed
	for k,v in pairs(props or {}) do
		if k ~= "Parent" and k ~= "Themed" then pcall(function() inst[k]=v end) end
	end
	if themed then
		for prop, key in pairs(themed) do
			pcall(function() inst[prop] = Theme[key] end)
			table.insert(Links, { inst=inst, prop=prop, key=key })
		end
	end
	if parent then inst.Stroke",{Parent=p, Themed={Color=key or "Border"}, Thickness=t or 1}) end
local function Pad(p,t,r,b,l) return New("UIPadding",{Parent=p, PaddingTop=UDim.new(0,t or 0), PaddingRight=UDim.new(0,r or 0), PaddingBottom=UDim.new(0,b or 0), PaddingLeft=UDim.new(0,l or 0)}) end
local function List(p,gap) return New("UIListLayout",{Parent=p, Padding=UDim.new(0,gap or 6), SortOrder=Enum.SortOrder.LayoutOrder}) end
local function AutoCanvas(scroll, layout, extra)
	local ok = pcall(function() scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y end)
	if not ok and layout then
		local function r() scroll.CanvasSize = UDim2.new(0,0,0, layout.AbsoluteContentSize.Y + (extra or 12)) end
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(r) r()
	end
end
local function Snap(v, inc) if not inc or inc<=0 then return v end return math.floor(v/inc+0.5)*inc end
local function Fmt(v, inc)
	local s, d = tostring(inc or 1), 0
	local dot = string.find(s, "%.")
	if dot then d = math.clamp(#s-dot, 0, 3) end
	if d == 0 then return tostring(math.floor(v+0.5)) end
	return string.format("%."..d.."f", v=="Instance" then return h end
	local ok2 = pcall(function() return CoreGui.Name end)
	if ok2 then return CoreGui end
	local p = Players.LocalPlayer
	return p and p:FindFirstChildOfClass("PlayerGui")
end
local Home = GuiHome()
if not Home then error("[NexusUI] nenhum container de GUI disponível") end
pcall(function()
	for _,c in ipairs(Home:GetChildren()) do
		if c:IsA("ScreenGui") and c.Name == CFG.Name then c:Destroy() end
	end
end)
local Root = New("ScreenGui", { Name=CFG.Name, ResetOnSpawn=false, IgnoreGuiInset=true, DisplayOrder=999999, ZIndexBehavior=Enum.ZIndexBehavior.Sibling })
pcall(function() if syn and syn.protect_gui then syn.protect_gui(Root) end end)
pcall(function() if protectgui then protectgui(Root) end end)
Root.Parent = Home

local function VP()
	local s = Root.AbsoluteSize
	if s.X > 10 and s.Y > 10 then return s end
	local c = workspace.CurrentCamera
	return c and c.ViewportSize or Vector2.new(1280,720)
end

--== 5. INPUT ===============================================================
local Input = { Capture=nil, Binds={} }
local function Token(i)
	if i.UserInputType == Enum.UserInputType.Keyboard then
		if i.KeyCode == Enum.KeyCode.Unknown then return nil end
		return i.KeyCode
	elseif i.UserInputType == Enum.UserInputType.MouseButton2string.gsub(t.Name, "^MouseButton", "MB")) end
	return tostring(t)
end
UIS.InputBegan:Connect(function(i, gp)
	local t = Token(i)
	if Input.Capture then
		local h = Input.Capture; Input.Capture = nil
		pcall(h, t) return
	end
	if gp or t == nil or UIS:GetFocusedTextBox() then return end
	if t == CFG.ToggleKey then Library:ToggleUI() end
	for _,b in ipairs(Input.Binds) do
		if b.Key ~= nil and b.Key == t then Call(b.Callback, t) end
	end
end)

--== 6. BOUNDARY ============================================================
local Tracked, Hooks = {}, {}
local function Clamp(frame, x, y)
	if not frame then return end
	local vp, s = VP(), frame.AbsoluteSize
	if s.X < 2 or s.Y < 2 then s = Vector2.new(math.max(frame.Size.X.Offset,1), math.max(frame.Size.Y.Offset,1)) end
	local m = CFG.Margin
	local mx, my = math.max(m, vp.X - s.X - m), math.max(m, vp.Y - s.Y - m)
	frame.Position = UDim2.fromOffset(math.floor(math.clamp(x, m, mx)), math.floor(math.clamp(y, m, my)))
end
local function Track(f) table.insert(Tracked, f) return f end
local function OnResize()
	for _,h in ipairs(Hooks) do pcall(h) end
	for i = #Tracked, 1, -1 do
		local f = Tracked[i]
		local ok = pcall(function()
			if not f.Parent then error("gone") end
			Clamp(f, f.Position
	local c = workspace.CurrentCamera
	if c then c:GetPropertyChangedSignal("ViewportSize"):Connect(OnResize) end
end)

--== 7. DRAG ================================================================
-- target precisa usar Position em offset puro e AnchorPoint (0,0)
local function Draggable(target, handle, onEnd)
	if not target or not handle then return end
	pcall(function() handle.Active = true end)
	local dragging, moved, active = false, false, nil
	local sIn, sPos = Vector2.zero, Vector2.zero
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, moved, active = true, false, i
			sIn  = Vector2.new(i.Position.X, i.Position.Y)
			sPos = Vector2.new(target.Position.X.Offset, target.Position.Y.Offset)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if not dragging then return end
		if i.UserInputType == Enum.UserInputType.MouseMovement or i == active then
			local d = Vector2.new(i.Position.X, i.Position.Y) - sIn
			if math.abs(d.X) > 4 or math.abs(d.Y) > 4 then moved = true end
			Clamp(target, sPos.X + d.X, sPos.Y + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if not dragging then return end
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging,="Notify", Parent=Root, BackgroundTransparency=1, AnchorPoint=Vector2.new(1,1),
	Position=UDim2.new(1,-12,1,-12), Size=UDim2.fromOffset(290,0), AutomaticSize=Enum.AutomaticSize.Y, ZIndex=800 })
New("UIListLayout", { Parent=NHolder, Padding=UDim.new(0,8), SortOrder=Enum.SortOrder.LayoutOrder,
	VerticalAlignment=Enum.VerticalAlignment.Bottom, HorizontalAlignment=Enum.HorizontalAlignment.Right })
table.insert(Hooks, function() NHolder.Size = UDim2.fromOffset(math.min(290, math.max(170, VP().X - 24)), 0) end)

local NOrder = 0
local NKIND = { info={"Info","i"}, success={"Success","✓"}, warning={"Warning","!"}, error={"Error","✕"} }

function Library:Notify(o)
	if type(o) == "string" then o = { Content = o } end
	o = type(o) == "table" and o or {}
	local kind = NKIND[string.lower(tostring(o.Type or "info"))] or NKIND.info
	local dur = tonumber(o.Duration) or 4
	NOrder = NOrder + 1

	local card = New("Frame", { Parent=NHolder, LayoutOrder=NOrder, BackgroundTransparency=1,
		Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, ZIndex=801 })
	local body = New("Frame", { Parent=card, Themed={BackgroundColor3groundTransparency=1, ZIndex=801 })
	Corner(body, 9) local bStroke = Stroke(body, "Border")
	if bStroke then bStroke.Transparency = 1 end
	Pad(body, 9, 10, 9, 10) List(body, 5)

	local head = New("Frame", { Parent=body, BackgroundTransparency=1, Size=UDim2.new(1,0,0,18), LayoutOrder=1, ZIndex=802 })
	local icon = New("TextLabel", { Parent=head, BackgroundTransparency=1, Size=UDim2.fromOffset(16,18),
		Text=kind[2], Themed={TextColor3=kind[1]}, Font=Theme.FontBold, TextSize=14, TextTransparency=1, ZIndex=802 })
	local title = New("TextLabel", { Parent=head, BackgroundTransparency=1, Position=UDim2.fromOffset(21,0),
		Size=UDim2.new(1,-21,1,0), Text=tostring(o.Title or "Notificação"), Themed={TextColor3="Text"},
		Font=Theme.FontSemi, TextSize=14, TextXAlignment=Enum.TextXAlignment.Left,
		TextTruncate=Enum.TextTruncate.AtEnd, TextTransparency=1, ZIndex=802 })
	local msg
	if o.Content or o.Text then
		msg = New("TextLabel", { Parent=body, BackgroundTransparency=1, Size=UDim2.new(1,0,0,0),
			AutomaticSize=Enum.AutomaticSize.Y, Text=tostring(o.Content or o.Text), Themed={Text802 })
	end
	local track = New("Frame", { Parent=body, Themed={BackgroundColor3="Border"}, BorderSizePixel=0,
		Size=UDim2.new(1,0,0,3), LayoutOrder=3, BackgroundTransparency=1, ZIndex=802 })
	Corner(track,2)
	local fill = New("Frame", { Parent=track, Themed={BackgroundColor3=kind[1]}, BorderSizePixel=0,
		Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, ZIndex=803 })
	Corner(fill,2)

	local function fade(a)
		Tween(body, TW.Norm, { BackgroundTransparency=a })
		if bStroke then Tween(bStroke, TW.Norm, { Transparency=a }) end
		Tween(icon, TW.Norm, { TextTransparency=a }) Tween(title, TW.Norm, { TextTransparency=a })
		if msg then Tween(msg, TW.Norm, { TextTransparency=a }) end
		Tween(track, TW.Norm, { BackgroundTransparency=a }) Tween(fill, TW.Norm, { BackgroundTransparency=a })
	end
	Tween(body, TW.Slow, { Position=UDim2.fromOffset(0,0) }) fade(0)

	local done = false
	local function dismiss()
		if done then return end done = true
		Tween(body, TW.Norm, { Position=UDim2.fromOffset(34,0) }) fade(1)
		Wait(0.26, function() pcall(function() card:Destroy() end) end)
	end
	if dur > 0 then
		Tween(fill, TweenInfo.new(dur, Enum.EasingStyle.Linear k,v in pairs(t) do Theme[k] = v end
	for i = #Links, 1, -1 do
		local l = Links[i]
		local ok = pcall(function() if Theme[l.key] ~= nil then l.inst[l.prop] = Theme[l.key] end end)
		if not ok then table.remove(Links, i) end
	end
end

--== 9. TOOLTIP =============================================================
local Tip = New("Frame", { Parent=Root, Themed={BackgroundColor3="Element"}, BorderSizePixel=0, Visible=false,
	AutomaticSize=Enum.AutomaticSize.XY, Size=UDim2.fromOffset(0,0), ZIndex=900 })
Corner(Tip,6) Stroke(Tip,"Border") Pad(Tip,5,8,5,8)
local TipTxt = New("TextLabel", { Parent=Tip, BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.XY,
	Size=UDim2.fromOffset(0,0), Themed={TextColor3="Text"}, Font=Theme.Font, TextSize=12, ZIndex=901 })
local tipConn
local function HideTip() Tip.Visible=false if tipConn then tipConn:Disconnect() tipConn=nil end end
local function BindTip(inst, text)
	if not inst or not text or text == "" then return end
	inst.MouseEnter:Connect(function()
		TipTxt.Text = tostring(text) Tip.Visible = true
		if tipConn then tipConn:Disconnect() end
		tipConn = RS.RenderStepped:Connect(function()
			local ok, m = pcall(function() return UIS:GetMouseLocation() end)
			if not ok then return end
			local vp, s = VP(), Tip.Abso-s.Y-4)))
		end)
	end)
	inst.MouseLeave:Connect(HideTip)
end
function Library:Tooltip(i, t) BindTip(i, t) end

--== 10. JANELA =============================================================
local Window, Tab, Section = {}, {}, {}
Window.__index, Tab.__index, Section.__index = Window, Tab, Section

function Library:CreateWindow(o)
	o = type(o) == "table" and o or {}
	local self = setmetatable({}, Window)
	self.Title, self.Subtitle = tostring(o.Title or o.Name or CFG.Name), tostring(o.Subtitle or o.Description or "")
	self.Tabs, self.State = {}, "open"
	self.Want = Vector2.new(tonumber(o.Width) or 560, tonumber(o.Height) or 400)

	local main = New("Frame", { Name="Window", Parent=Root, Themed={BackgroundColor3="Background"},
		BorderSizePixel=0, AnchorPoint=Vector2.new(0,0), Size=UDim2.fromOffset(560,400),
		Position=UDim2.fromOffset(60,60), ClipsDescendants=true, ZIndex=10 })
	Corner(main, 12) Stroke(main, "Border") Track(main)
	self.Main = main

	local bar = New("Frame", { Parent=main, BackgroundTransparency=1, Size=UDim2.new(1,0,0,CFG.TopBar), ZIndex=11 })
	New("Frame", { Parent=main, Themed={BackgroundColor3="Border"}, BorderSizePixel=0,
		Position=UDim2.fromOffset(0,CFG.TopBar), Size=UD112,0,18), Text=self.Title, Themed={TextColor3="Text"}, Font=Theme.FontBold, TextSize=15,
		TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=12 })
	local sLbl = New("TextLabel", { Parent=bar, BackgroundTransparency=1, Position=UDim2.fromOffset(16,27),
		Size=UDim2.new(1,-112,0,15), Text=self.Subtitle, Themed={TextColor3="SubText"}, Font=Theme.Font, TextSize=12,
		TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd,
		Visible=self.Subtitle ~= "", ZIndex=12 })

	local function TopBtn(slot, sym, hoverKey, tip)
		local b = New("TextButton", { Parent=bar, AnchorPoint=Vector2.new(1,.5),
			Position=UDim2.new(1,-12-(slot-1)*34,.5,0), Size=UDim2.fromOffset(28,28),
			Themed={BackgroundColor3="Element", TextColor3="SubText"}, AutoButtonColor=false,
			Text=sym, Font=Theme.FontBold, TextSize=13, BorderSizePixel=0, ZIndex=12 })
		Corner(b,7) Stroke(b,"Border")
		b.MouseEnter:Connect(function() Tween(b,TW.Fast,{BackgroundColor3=Theme[hoverKey] or Theme.Hover, TextColor3=Theme.Text}) end)
		b.MouseLeave:Connect(function() Tween(b,TW.FopBtn(2, "—", "Hover", "Minimizar")

	local bodyF = New("Frame", { Parent=main, BackgroundTransparency=1, Position=UDim2.fromOffset(0,CFG.TopBar+1),
		Size=UDim2.new(1,0,1,-CFG.TopBar-1), ZIndex=11 })
	local side = New("Frame", { Parent=bodyF, Themed={BackgroundColor3="Secondary"}, BorderSizePixel=0,
		Size=UDim2.new(0,138,1,0), ZIndex=11 })
	New("Frame", { Parent=side, Themed={BackgroundColor3="Border"}, BorderSizePixel=0, AnchorPoint=Vector2.new(1,0),
		Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,1,1,0), ZIndex=12 })
	local tabList = New("ScrollingFrame", { Parent=side, BackgroundTransparency=1, BorderSizePixel=0,
		Size=UDim2.new(1,-1,1,0), CanvasSize=UDim2.new(), ScrollBarThickness=2,
		ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=12 })
	Pad(tabList,10,8,10,8) AutoCanvas(tabList, List(tabList,5), 18)
	local pages = New("Frame", { Parent=bodyF, BackgroundTransparency=1, Position=UDim2.fromOffset(138,0),
		Size=UDim2.new(1,-138,1,0), ClipsDescendants=true, ZIndex=11 })
	self.TabList, self.Pages = tabList, pages

	local function Fit()
		local vp = VP()
		local w = math.clamp(self.Want.Size = UDim2.fromOffset(math.floor(w), math.floor(h))
		local sw = (w < 430) and 92 or 138
		side.Size = UDim2.new(0,sw,1,0)
		pages.Position, pages.Size = UDim2.fromOffset(sw,0), UDim2.new(1,-sw,1,0)
		sLbl.Visible = self.Subtitle ~= "" and h > 250
		Clamp(main, main.Position.X.Offset, main.Position.Y.Offset)
	end
	table.insert(Hooks, Fit) Fit()
	do
		local vp, s = VP(), main.AbsoluteSize
		if s.X < 2 then s = Vector2.new(main.Size.X.Offset, main.Size.Y.Offset) end
		Clamp(main, (vp.X - s.X)/2, (vp.Y - s.Y)/2)
	end
	self.Last = main.Position
	Draggable(main, bar, function() self.Last = main.Position end)

	-- barra flutuante (minimizado)
	local mini = New("Frame", { Parent=Root, Themed={BackgroundColor3="Secondary"}, BorderSizePixel=0,
		Size=UDim2.fromOffset(200,40), Position=UDim2.fromOffset(24,24), Visible=false, ZIndex=500 })
	Corner(mini,10) Stroke(mini,"Border") Track(mini)
	local dot = New("Frame", { Parent=mini, Themed={BackgroundColor3="Accent"}, BorderSizePixel=0,Label", { Parent=mini, BackgroundTransparency=1, Position=UDim2.fromOffset(28,0),
		Size=UDim2.new(1,-68,1,0), Text=self.Title, Themed={TextColor3="Text"}, Font=Theme.FontSemi, TextSize=13,
		TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=501 })
	local mBtn = New("TextButton", { Parent=mini, AnchorPoint=Vector2.new(1,.5), Position=UDim2.new(1,-10,.5,0),
		Size=UDim2.fromOffset(26,26), Themed={BackgroundColor3="Element", TextColor3="Text"}, AutoButtonColor=false,
		Text="▢", Font=Theme.FontBold, TextSize=12, BorderSizePixel=0, ZIndex=502 })
	Corner(mBtn,6) BindTip(mBtn, "Restaurar")

	-- botão flutuante (fechado)
	local reopen = New("TextButton", { Parent=Root, Themed={BackgroundColor3="Accent", TextColor3="AccentText"},
		AutoButtonColor=false, BorderSizePixel=0, Size=UDim2.fromOffset(46,46), Position=UDim2.fromOffset(24,24),
		Text=string.upper(string.sub(self.Title,1,1)), Font=Theme.FontBold, TextSize=18, Visible=false, ZIndex=500 })
	Corner(reopen,23) Stroke(reopen,"Border") Track(reopen) BindTip(reopen, "Abrir "..self.Title)

	local function Show()
		main.Visible = true
		local t = self.Last or main.Position
		main.Position = UDim2. main.Position.Y.Offset) end end)
	end
	local function Hide(after)
		self.Last = main.Position
		Tween(main, TW.Norm, { Position = UDim2.fromOffset(main.Position.X.Offset, main.Position.Y.Offset + 14) })
		Wait(0.20, function() main.Visible=false main.Position=self.Last if after then after() end end)
	end

	function self:Minimize()
		if self.State ~= "open" then return end
		self.State = "minimized"
		Hide(function() mini.Visible=true Clamp(mini, mini.Position.X.Offset, mini.Position.Y.Offset) end)
	end
	function self:Close()
		if self.State == "closed" then return end
		self.State = "closed" mini.Visible = false
		Hide(function() reopen.Visible=true Clamp(reopen, reopen.Position.X.Offset, reopen.Position.Y.Offset) end)
	end
	function self:Open()
		if self.State == "open" then return end
		self.State = "open" mini.Visible=false reopen.Visible=false Fit() Show()
	end
	self.Restore = self.Open
	function self:Toggle() if self.State == "open" then self:Minimize() else self:Open() end end
	function self:SetTitle(t, s)
		if t then self.Title=tostring(t) tLbl.Text=self.Title mLbl.Text=self.Title reopen.Text=string.upper(string.sub(self.Title,1,1)) end
		if s ~= nil then self.Subtitle=tostring(s) sLbl.Text=self.Subtitle sLbl.Visible=self.Subtitle~="" end
	end
	function self:Destroy()
		pcall(function() main:Destroy() end) pcall(function() mini:Destroy() end) pcall(function() reopen:Destroy()Button1Click:Connect(function() self:Minimize() end)
	closeBtn.MouseButton1Click:Connect(function() self:Close() end)
	mBtn.MouseButton1Click:Connect(function() self:Open() end)
	Draggable(mini, mini, function(moved) if not moved then self:Open() end end)
	Draggable(reopen, reopen, function(moved) if not moved then self:Open() end end)

	table.insert(Library.Windows, self)
	return self
end

--== 11. ABAS ===============================================================
function Window:CreateTab(o)
	o = type(o) == "table" and o or { Name = tostring(o or "Tab") }
	local tab = setmetatable({ Window=self, Name=tostring(o.Name or "Tab"), Sections={} }, Tab)

	local btn = New("TextButton", { Parent=self.TabList, BackgroundTransparency=1, Themed={BackgroundColor3="Element"},
		AutoButtonColor=false, BorderSizePixel=0, Size=UDim2.new(1,0,0,32), Text="", LayoutOrder=#self.Tabs+1, ZIndex=13 })
	Corner(btn,7)
	local ind = New("Frame", { Parent=btn, Themed={BackgroundColor3="Accent"}, BorderSizePixel=0,
		AnchorPoint=Vector2.new(0,.5), Position=UDim2.new(0,4,.5,0), Size=UDim2.fromOffset(3,0), ZIndex=14 })
	Corner(ind,2)
	local lbl = New("TextLabel", { Parent=btn, BackgroundTransparency=1, Position=UDim2.fromOffset(14,0),
		Size=UDim2.new(1,-20,1,0), Text=(o.Icon and tostring(o.Icon).."  " or "")..tabncate.AtEnd, ZIndex=14 })

	local page = New("ScrollingFrame", { Parent=self.Pages, BackgroundTransparency=1, BorderSizePixel=0,
		Size=UDim2.new(1,0,1,0), CanvasSize=UDim2.new(), ScrollBarThickness=3,
		ScrollingDirection=Enum.ScrollingDirection.Y, Visible=false, ZIndex=12 })
	Pad(page,12,12,14,12) AutoCanvas(page, List(page,10), 24)

	tab.Button, tab.Page, tab.Label, tab.Ind = btn, page, lbl, ind
	BindTip(btn, o.Tooltip)
	btn.MouseEnter:Connect(function() if self.Active ~= tab then Tween(btn,TW.Fast,{BackgroundTransparency=.5}) end end)
	btn.MouseLeave:Connect(function() if self.Active ~= tab then Tween(btn,TW.Fast,{BackgroundTransparency=1}) end end)
	btn.MouseButton1Click:Connect(function() self:SelectTab(tab) end)

	table.insert(self.Tabs, tab)
	if #self.Tabs == 1 then self:SelectTab(tab) end
	return tab
end

function Window:SelectTab(target)
	if type(target) == "number" then target = self.Tabs[target] end
	if type(target) == "string" then
		for _,t in ipairs(self.Tabs) do if t.Name == target then target = t break end end
	end
	if type(target) ~= "table" then return end
	for _,t in ipairs(self.Tabs) do
		local on = (t == target)
		t.Page.Visible = on
		Tween(t.Button, TW.Fast, { BackgroundTransparency = on and 0 or 1 })
		Tween(t.Active = target
	Call(self.OnTabChanged, target.Name)
	return target
end
function Tab:Select() return self.Window:SelectTab(self) end

--== 12. COMPONENTES ========================================================
function Tab:CreateSection(o)
	o = type(o) == "table" and o or { Name = tostring(o or "Section") }
	local sec = setmetatable({ Tab=self, Window=self.Window, Name=tostring(o.Name or "Section"), Items={}, _n=0 }, Section)
	local box = New("Frame", { Parent=self.Page, Themed={BackgroundColor3="Secondary"}, BorderSizePixel=0,
		Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, LayoutOrder=#self.Sections+1, ZIndex=13 })
	Corner(box,10) Stroke(box,"Border") Pad(box,10,10,12,10) List(box,6)
	New("TextLabel", { Parent=box, BackgroundTransparency=1, Size=UDim2.new(1,0,0,18), Text=sec.Name,
		Themed={TextColor3="Text"}, Font=Theme.FontBold, TextSize=13,
		TextXAlignment=Enum.TextXAlignment.Left, LayoutOrder=0, ZIndex=14 })
	sec.Box = box
	table.insert(self.Sections, sec)
	return sec
end

local function Ord(s) s._n = s._n + 1 return s._n end
local function Row(s, h, hover)
	local r = New("Frame", { Parent=s.Box, Themed={BackgroundColor3="Element"}, BorderSizePixel=0,
		Size=UDim2.new(1,0,0,h or CFG.Row), LayoutOrder=Ord(s), ClipsDescendantsseLeave:Connect(function() Tween(r,TW.Fast,{BackgroundColor3=Theme.Element}) end)
	end
	return r
end
local function RowText(r, text, x, pad, h)
	return New("TextLabel", { Parent=r, BackgroundTransparency=1, Position=UDim2.fromOffset(x or 10,0),
		Size=UDim2.new(1,-((x or 10)+(pad or 10)),0,h or CFG.Row), Text=tostring(text), Themed={TextColor3="Text"},
		Font=Theme.Font, TextSize=13, TextXAlignment=Enum.TextXAlignment.Left,
		TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=15 })
end
local function Hit(r, h)
	return New("TextButton", { Parent=r, BackgroundTransparency=1, Size=UDim2.new(1,0,0,h or CFG.Row),
		Text="", AutoButtonColor=false, ZIndex=16 })
end
local function Reg(s, c, o)
	c.Section = s
	table.insert(s.Items, c)
	if o and o.Flag then c.Flag = tostring(o.Flag) Library.Flags[c.Flag] = c end
	if o and o.Tooltip and c.Instance then BindTip(c.Instance, o.Tooltip) end
	function c:SetVisible(v) if self.Instance then self.Instance.Visible = v and true or false end end
	function c:Destroy() if self.Flag then Library.Flags[self.Flag]=nil end pcall(function() self.Instance:Destroy() end) end
	return c
end
-- arraste horizontal genérico (slider / color picker)
local function BarDrag(bar, h.X,1), 0, 1))
	end
	hit.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			down, act = true, i apply(i)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if down and (i.UserInputType == Enum.UserInputType.MouseMovement or i == act) then apply(i) end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then down, act = false, nil end
	end)
end

-- Label
function Section:CreateLabel(o)
	o = type(o) == "table" and o or { Text = tostring(o or "") }
	local l = New("TextLabel", { Parent=self.Box, BackgroundTransparency=1, Size=UDim2.new(1,0,0,0),
		AutomaticSize=Enum.AutomaticSize.Y, Text=tostring(o.Text or o.Name or ""), Themed={TextColor3="Text"},
		Font=Theme.FontSemi, TextSize=13, TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left,
		LayoutOrder=Ord(self), ZIndex=14 })
	local c = { Instance = l }
	function c:Set(t) l.Text = tostring(t) end
	function c:Get() return l.Text end
	return Reg(self, c, o)
end

-- Paragraph
function Section:CreateParagraph(o)
	o = type(o) == "table" and o or {}
	local b = New("Frame", { Parent=self.Box, Themed={BackgroundColor3="Element"}, BorderSiz(b,8,10,10,10) List(b,3)
	local t = New("TextLabel", { Parent=b, BackgroundTransparency=1, Size=UDim2.new(1,0,0,16),
		Text=tostring(o.Title or "Info"), Themed={TextColor3="Text"}, Font=Theme.FontSemi, TextSize=13,
		TextXAlignment=Enum.TextXAlignment.Left, LayoutOrder=1, ZIndex=15 })
	local d = New("TextLabel", { Parent=b, BackgroundTransparency=1, Size=UDim2.new(1,0,0,0),
		AutomaticSize=Enum.AutomaticSize.Y, Text=tostring(o.Content or o.Text or ""), Themed={TextColor3="SubText"},
		Font=Theme.Font, TextSize=12, TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, LayoutOrder=2, ZIndex=15 })
	local c = { Instance = b }
	function c:Set(title, content) if title then t.Text=tostring(title) end if content then d.Text=tostring(content) end end
	return Reg(self, c, o)
end

-- Divider
function Section:CreateDivider()
	local l = New("Frame", { Parent=self.Box, Themed={BackgroundColor3="Border"}, BorderSizePixel=0,
		Size=UDim2.new(1,0,0,1), LayoutOrder=Ord(self), ZIndex=14 })
	return Reg(self, { Instance = l }, nil)
end

-- Button
function Section:CreateButton(o)
	o = type(o) == "table" and o or {}
	local r = Row(self, CFG.Row, false)
	local lbl = RowText(r, o.Name or o.Text or "Button", 10, 26)
	New("TextLabel", { Parent=r, BackgroundFontBold, TextSize=16, ZIndex=15 })
	local h = Hit(r)
	h.MouseEnter:Connect(function() Tween(r,TW.Fast,{BackgroundColor3=Theme.Hover}) end)
	h.MouseLeave:Connect(function() Tween(r,TW.Fast,{BackgroundColor3=Theme.Element}) end)
	h.MouseButton1Down:Connect(function() Tween(r,TW.Fast,{BackgroundColor3=Theme.Accent}) end)
	h.MouseButton1Up:Connect(function() Tween(r,TW.Fast,{BackgroundColor3=Theme.Hover}) end)
	h.MouseButton1Click:Connect(function() Call(o.Callback) end)
	local c = { Instance = r }
	function c:Fire() Call(o.Callback) end
	function c:Set(t) lbl.Text = tostring(t) end
	return Reg(self, c, o)
end

-- Toggle
function Section:CreateToggle(o)
	o = type(o) == "table" and o or {}
	local r = Row(self, CFG.Row, true)
	RowText(r, o.Name or "Toggle", 10, 58)
	local track = New("Frame", { Parent=r, Themed={BackgroundColor3="Border"}, BorderSizePixel=0,
		AnchorPoint=Vector2.new(1,.5), Position=UDim2.new(1,-10,.5,0), Size=UDim2.fromOffset(38,20), ZIndex=15 })
	Corner(track,10)
	local knob = New("Frame", { Parent=track, BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0,
		AnchorPoint=Vector2.new(0,.5), Position=UDim2.new(0,3,.5,0), Size=UDim2.fromOffset(14,14), ZI and Theme.Accent or Theme.Border })
		Tween(knob,  TW.Norm, { Position = UDim2.new(0, v and 21 or 3, .5, 0) })
		if not silent then Call(o.Callback, v) end
	end
	function c:Get() return self.Value end
	function c:Toggle() self:Set(not self.Value) end
	Hit(r).MouseButton1Click:Connect(function() c:Toggle() end)
	c:Set(o.Default == true, true)
	return Reg(self, c, o)
end

-- Checkbox
function Section:CreateCheckbox(o)
	o = type(o) == "table" and o or {}
	local r = Row(self, CFG.Row, true)
	RowText(r, o.Name or "Checkbox", 38, 10)
	local box = New("Frame", { Parent=r, Themed={BackgroundColor3="Secondary"}, BorderSizePixel=0,
		AnchorPoint=Vector2.new(0,.5), Position=UDim2.new(0,10,.5,0), Size=UDim2.fromOffset(18,18), ZIndex=15 })
	Corner(box,5) Stroke(box,"Border")
	local mark = New("TextLabel", { Parent=box, BackgroundTransparency=1, Size=UDim2.new(1,0,1,0), Text="✓",
		Themed={TextColor3="AccentText"}, Font=Theme.FontBold, TextSize=13, TextTransparency=1, ZIndex=16 })
	local c = { Instance = r, Value = false }
	function c:Set(v, silent)
		v = v and true or false self.Callback, v) end
	end
	function c:Get() return self.Value end
	function c:Toggle() self:Set(not self.Value) end
	Hit(r).MouseButton1Click:Connect(function() c:Toggle() end)
	c:Set(o.Default == true, true)
	return Reg(self, c, o)
end

-- Slider
function Section:CreateSlider(o)
	o = type(o) == "table" and o or {}
	local mn, mx = tonumber(o.Min) or 0, tonumber(o.Max) or 100
	if mx <= mn then mx = mn + 1 end
	local inc, sfx = tonumber(o.Increment) or 1, tostring(o.Suffix or "")
	local r = Row(self, 50, true)
	New("TextLabel", { Parent=r, BackgroundTransparency=1, Position=UDim2.fromOffset(10,5), Size=UDim2.new(1,-88,0,16),
		Text=tostring(o.Name or "Slider"), Themed={TextColor3="Text"}, Font=Theme.Font, TextSize=13,
		TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=15 })
	local vLbl = New("TextLabel", { Parent=r, BackgroundTransparency=1, AnchorPoint=Vector2.new(1,0),
		Position=UDim2.new(1,-10,0,5), Size=UDim2.fromOffset(74,16), Text="", Themed={TextColor3="SubText"},
		Font=Theme.FontSemi, TextSize=12, TextXAlignment=Enum.TextXAlignment.Right, ZIndex=15 })
	local bar = New("Frame", { Parent=r, Themed={BackgroundColor3="Border"}, BorderSizePixel=0,
		Position=UDim2.=0, Size=UDim2.new(0,0,1,0), ZIndex=16 })
	Corner(fill,3)
	local knob = New("Frame", { Parent=bar, BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0,
		AnchorPoint=Vector2.new(.5,.5), Position=UDim2.new(0,0,.5,0), Size=UDim2.fromOffset(13,13), ZIndex=17 })
	Corner(knob,7)
	local hit = New("TextButton", { Parent=r, BackgroundTransparency=1, Position=UDim2.fromOffset(4,24),
		Size=UDim2.new(1,-8,0,22), Text="", AutoButtonColor=false, ZIndex=18 })
	local c = { Instance = r, Value = mn, Min = mn, Max = mx }
	function c:Set(v, silent, instant)
		v = math.clamp(Snap(tonumber(v) or mn, inc), mn, mx) self.Value = v
		local a = (v - mn) / (mx - mn)
		local ti = instant and TW.Fast or TW.Norm
		Tween(fill, ti, { Size = UDim2.new(a,0,1,0) })
		Tween(knob, ti, { Position = UDim2.new(a,0,.5,0) })
		vLbl.Text = Fmt(v, inc) .. sfx
		if not silent then Call(o.Callback, v) end
	end
	function c:Get() return self.Value end
	BarDrag(bar, hit, function(a) c:Set(mn + (mx-mn)*a, false, true) end)
	c:Set(tonumber(o.Default) or mn, true, true)
	return Reg(self, c, o)
end

-- Dropdown (single / multi)
function Section:CreateDropdown(o)
	o = type(o) == "table" and o or {}
	local multiundTransparency=1, Position=UDim2.fromOffset(10,0),
		Size=UDim2.new(.42,0,0,CFG.Row), Text=tostring(o.Name or "Dropdown"), Themed={TextColor3="Text"},
		Font=Theme.Font, TextSize=13, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=15 })
	local vLbl = New("TextLabel", { Parent=r, BackgroundTransparency=1, AnchorPoint=Vector2.new(1,0),
		Position=UDim2.new(1,-26,0,0), Size=UDim2.new(.5,0,0,CFG.Row), Text="...", Themed={TextColor3="SubText"},
		Font=Theme.Font, TextSize=12, TextXAlignment=Enum.TextXAlignment.Right, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=15 })
	local arrow = New("TextLabel", { Parent=r, BackgroundTransparency=1, AnchorPoint=Vector2.new(1,0),
		Position=UDim2.new(1,-10,0,0), Size=UDim2.fromOffset(12,CFG.Row), Text="▾", Themed={TextColor3="SubText"},
		Font=Theme.FontBold, TextSize=12, ZIndex=15 })
	local menu = New("ScrollingFrame", { Parent=r, BackgroundTransparency=1, BorderSizePixel=0,
		Position=UDim2.fromOffset(6,CFG.Row), Size=UDim2.new(1,-12,0,0), CanvasSize=UDim2.new(),
		ScrollBarThickness=2, ScrollingDirection=Enum.ScrollingDirection.Y, ZIndex=16 })
	AutoCan = {}
			for _,it in ipairs(c.Options) do if c.Value[it] then table.insert(t, tostring(it)) end end
			return #t > 0 and table.concat(t, ", ") or "Nenhum"
		end
		return c.Value ~= nil and tostring(c.Value) or "Selecionar"
	end
	local function refresh()
		vLbl.Text = text()
		for it, b in pairs(btns) do
			local on = multi and (c.Value[it] == true) or (c.Value == it)
			Tween(b, TW.Fast, { BackgroundColor3 = on and Theme.Accent or Theme.Secondary, TextColor3 = on and Theme.AccentText or Theme.SubText })
		end
	end
	local function setOpen(v)
		c.Open = v
		local n = math.min(#c.Options, MAX)
		local h = v and (n*(OH+4) + 6) or 0
		Tween(r, TW.Norm, { Size = UDim2.new(1,0,0,CFG.Row + h) })
		Tween(menu, TW.Norm, { Size = UDim2.new(1,-12,0, math.max(h-6,0)) })
		Tween(arrow, TW.Norm, { Rotation = v and 180 or 0 })
	end
	function c:Set(v, silent)
		if multi then
			local m = {}
			if type(v) == "table" then
				for k, val in pairs(v) do
					if type(k) == "number" then m[val] = true elseif val then m[k] = true end
				end
			end
			self.Value = m
		else self.Value = v end
		refresh()
		if not silent then Call(o.Callback, self.Value) end
	end
	function c:Get() return self.Value end
	function c:SetOptions(newList)
		self.Options = Themed={BackgroundColor3="Secondary", TextColor3="SubText"},
				AutoButtonColor=false, BorderSizePixel=0, Size=UDim2.new(1,0,0,OH), Text=tostring(it),
				Font=Theme.Font, TextSize=12, LayoutOrder=i, ZIndex=17 })
			Corner(b,6)
			b.MouseButton1Click:Connect(function()
				if multi then
					self.Value[it] = (not self.Value[it]) or nil
					refresh() Call(o.Callback, self.Value)
				else
					self.Value = it refresh() setOpen(false) Call(o.Callback, it)
				end
			end)
			btns[it] = b
		end
		refresh()
	end
	head.MouseButton1Click:Connect(function() setOpen(not c.Open) end)
	c:SetOptions(list)
	if o.Default ~= nil then c:Set(o.Default, true) end
	return Reg(self, c, o)
end

-- Textbox
function Section:CreateTextbox(o)
	o = type(o) == "table" and o or {}
	local r = Row(self, CFG.Row, true)
	New("TextLabel", { Parent=r, BackgroundTransparency=1, Position=UDim2.fromOffset(10,0), Size=UDim2.new(.38,0,1,0),
		Text=tostring(o.Name or "Input"), Themed={TextColor3="Text"}, Font=Theme.Font, TextSize=13,
		TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=15 })
	local field = New("Frame", { Parent=r, Themed={BackgroundColor3="Secondary"}, BorderSizePixel=0,
		AnchorPoint=Vector2.new(1,.5), Position=UD BackgroundTransparency=1, Position=UDim2.fromOffset(6,0),
		Size=UDim2.new(1,-12,1,0), Text=tostring(o.Default or ""), PlaceholderText=tostring(o.Placeholder or "Digite..."),
		Themed={TextColor3="Text", PlaceholderColor3="SubText"}, Font=Theme.Font, TextSize=12,
		ClearTextOnFocus=o.ClearOnFocus == true, TextXAlignment=Enum.TextXAlignment.Left,
		TextTruncate=Enum.TextTruncate.AtEnd, ZIndex=16 })
	local c = { Instance = r, Value = tb.Text, TextBox = tb }
	function c:Set(t, silent) self.Value = tostring(t or "") tb.Text = self.Value if not silent then Call(o.Callback, self.Value, true) end end
	function c:Get() return self.Value end
	tb.Focused:Connect(function() if fs then Tween(fs, TW.Fast, { Color = Theme.Accent }) end end)
	tb:GetPropertyChangedSignal("Text"):Connect(function()
		c.Value = tb.Text
		Call(o.OnChanged, tb.Text)
	end)
	tb.FocusLost:Connect(function(enter)
		if fs then Tween(fs, TW.Fast, { Color = Theme.Border }) end
		c.Value = tb.Text
		Call(o.Callback, tb.Text, enter)
	end)
	return Reg(self, c, o)
end
Section.CreateInput = Section.CreateTextbox

-- Keybind
function Section:CreateKeybind(o)
	o = type(o) == "table" and o or {}
	local r = Row(self, CFG.Row, true)
	RowText(r, o.Name or "Keybind", 10, 98)
	local b =1,-8,.5,0),
		Size=UDim2.fromOffset(84,24), Text=TName(o.Default), Font=Theme.FontSemi, TextSize=12, ZIndex=16 })
	Corner(b,6) Stroke(b,"Border")
	local entry = { Key = o.Default, Callback = o.Callback }
	table.insert(Input.Binds, entry)
	local c = { Instance = r, Value = o.Default, Listening = false }
	function c:Set(t, silent) self.Value = t entry.Key = t b.Text = TName(t) if not silent then Call(o.OnChanged, t) end end
	function c:Get() return self.Value end
	b.MouseButton1Click:Connect(function()
		if c.Listening then return end
		c.Listening = true b.Text = "..."
		Tween(b, TW.Fast, { BackgroundColor3 = Theme.Accent })
		Input.Capture = function(tok)
			c.Listening = false
			Tween(b, TW.Fast, { BackgroundColor3 = Theme.Secondary })
			if tok == Enum.KeyCode.Escape then c:Set(nil) else c:Set(tok) end
		end
	end)
	return Reg(self, c, o)
end

-- Color Picker (HSV)
function Section:CreateColorPicker(o)
	o = type(o) == "table" and o or {}
	local def = (typeof(o.Default) == "Color3") and o.Default or Color3.fromRGB(99,132,255)
	local h, s, v = def:ToHSV()
	local r = Row(self, CFG.Row, true)
	RowText(r, o.Name or "Color", 10, 62)
	local sw = New("Frame", { Parent=r, BackgroundColor3=def, BorderSizePixel=0, AnchorPoint=Vector2.new(1,0),
		Position=, Position=UDim2.fromOffset(8,CFG.Row),
		Size=UDim2.new(1,-16,0,0), ClipsDescendants=true, ZIndex=15 })
	List(panel,6)
	local c = { Instance = r, Value = def, Open = false }
	local fills = {}
	local function Chan(name, order, init, set)
		local holder = New("Frame", { Parent=panel, BackgroundTransparency=1, Size=UDim2.new(1,0,0,22), LayoutOrder=order, ZIndex=16 })
		New("TextLabel", { Parent=holder, BackgroundTransparency=1, Size=UDim2.fromOffset(14,22), Text=name,
			Themed={TextColor3="SubText"}, Font=Theme.Font, TextSize=11, ZIndex=16 })
		local bar = New("Frame", { Parent=holder, Themed={BackgroundColor3="Border"}, BorderSizePixel=0,
			Position=UDim2.fromOffset(18,8), Size=UDim2.new(1,-18,0,6), ZIndex=16 })
		Corner(bar,3)
		local fill = New("Frame", { Parent=bar, Themed={BackgroundColor3="Accent"}, BorderSizePixel=0,
			Size=UDim2.new(init,0,1,0), ZIndex=17 })
		Corner(fill,3)
		local hit = New("TextButton", { Parent=holder, BackgroundTransparency=1, Position=UDim2.fromOffset(18,0),
			Size=UDim2.new(1,-18,1,0), Text="", AutoButtonColor=false, ZIndex=18 })
		fills[name] = fill
		BarDrag(bar, hit, function(a) set(a) c:Apply(false) end)
	end
	function c:Apply(silent.V.Size = UDim2.new(v,0,1,0)
		if not silent then Call(o.Callback, col) end
	end
	Chan("H",1,h,function(a) h=a end) Chan("S",2,s,function(a) s=a end) Chan("V",3,v,function(a) v=a end)
	function c:Set(col, silent)
		if typeof(col) ~= "Color3" then return end
		h, s, v = col:ToHSV() self:Apply(silent)
	end
	function c:Get() return self.Value end
	Hit(r).MouseButton1Click:Connect(function()
		c.Open = not c.Open
		local hgt = c.Open and 86 or 0
		Tween(r, TW.Norm, { Size = UDim2.new(1,0,0,CFG.Row + hgt) })
		Tween(panel, TW.Norm, { Size = UDim2.new(1,-16,0, math.max(hgt-8,0)) })
	end)
	c:Apply(true)
	return Reg(self, c, o)
end

function Section:CreateNotification(o) return Library:Notify(o) end
function Section:CreateTooltip(i, t) BindTip(i, t) end

--== 13. API PÚBLICA ========================================================
function Library:ToggleUI() Root.Enabled = not Root.Enabled end
function Library:SetVisible(v) Root.Enabled = v and true or false end
function Library:GetFlag(n) local c = self.Flags[n] return c and c.Get and c:Get() or nil end
function Library:SetFlag(n, v) local c = self.Flags[n] if c and c.Set then c:Set(v) return true end return false end
function Library:GetConfig()
	local out = {}
	for n, c in pairs(self.Flags) do
		if c.Get then local ok, val = pcall(function() return c:Get() end) if ok then out[nall(function() self.Windows[i]:Destroy() end) end
	self.Flags = {} pcall(function() Root:Destroy() end)
end

--== 14. EXEMPLO ============================================================
local Win = Library:CreateWindow({ Title="Nexus UI", Subtitle="Demonstração • v"..Library.Version, Width=560, Height=410 })

local T1 = Win:CreateTab({ Name="Principal", Tooltip="Funções gerais" })
local S1 = T1:CreateSection({ Name="Geral" })
S1:CreateParagraph({ Title="Bem-vindo", Content="Arraste a barra do topo, minimize (—) ou feche (✕) para testar os limites de tela." })
S1:CreateButton({ Name="Enviar notificação", Tooltip="Dispara uma notificação",
	Callback=function() Library:Notify({ Title="Sucesso", Content="Botão acionado!", Type="success", Duration=4 }) end })
S1:CreateToggle({ Name="Modo automático", Flag="Auto", Default=false,
	Callback=function(v) Library:Notify({ Title="Toggle", Content="Auto: "..tostring(v), Type = v and "info" or "warning", Duration=3 }) end })
S1:CreateCheckbox({ Name="Confirmar ações", Flag="Confirm", Default=true,
	Callback=function(v) print("[Demo] checkbox:", v) end })
S1:CreateSlider({ Name="Velocid:CreateDropdown({ Name="Alvo", Options={"Mais próximo","Menor vida","Aleatório"}, Default="Mais próximo", Flag="Target",
	Callback=function(op) Library:Notify({ Title="Dropdown", Content="Alvo: "..tostring(op), Type="info" }) end })
S2:CreateDropdown({ Name="Filtros", Multi=true, Options={"Jogadores","NPCs","Itens"}, Flag="Filters",
	Callback=function(map)
		local t = {} for k, on in pairs(map) do if on then table.insert(t, k) end end
		print("[Demo] filtros:", table.concat(t, ", "))
	end })

local T2 = Win:CreateTab({ Name="Config" })
local S3 = T2:CreateSection({ Name="Entradas" })
S3:CreateTextbox({ Name="Nickname", Placeholder="Digite e pressione Enter", Flag="Nick",
	Callback=function(txt, enter) if enter and txt ~= "" then Library:Notify({ Title="Textbox", Content="Salvo: "..txt, Type="success" }) end end })
S3:CreateKeybind({ Name="Atalho", Default=Enum.KeyCode.F,
	Callback=function() Library:Notify({ Title="Keybind", Content="Tecla acionada!", Type="warning", Duration=2 }) end })
S3:CreateColorPicker({ Name="Cor de destaque", Default=Color3.fromRGB(99,132,255), Flag="Color",
	Callback=function(col) print("[Demo] cor:", col) end })
S3:CreateDivider()
S3:CreateButton({ Name Type="info", Duration=5 })
end })

local S4 = T2:CreateSection({ Name="Janela" })
S4:CreateButton({ Name="Minimizar", Callback=function() Win:Minimize() end })
S4:CreateButton({ Name="Fechar (mostra botão flutuante)", Callback=function() Win:Close() end })
S4:CreateLabel({ Text="RightShift esconde/mostra toda a interface." })

Library:Notify({ Title="Nexus UI carregada", Content="Tudo pronto. Boa sorte!", Type="success", Duration=6 })

return Library
