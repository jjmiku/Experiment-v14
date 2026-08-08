-- [[ 🌙 LUN4R GUI - ULTIMATE MIDNIGHT EDITION (CORE FRAMEWORK) ]]
local Success, Err = pcall(function()
	local Players = game:GetService("Players")
	local CoreGui = game:GetService("CoreGui")
	local TweenService = game:GetService("TweenService")
	local UserInputService = game:GetService("UserInputService")

	local LocalPlayer = Players.LocalPlayer
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

	-- Clean up existing menu instances
	if PlayerGui:FindFirstChild("Lun4rMenu") then
		PlayerGui.Lun4rMenu:Destroy()
	end
	if CoreGui:FindFirstChild("Lun4rMenu") then
		CoreGui.Lun4rMenu:Destroy()
	end

	-- ScreenGui Setup (CoreGui primary, PlayerGui fallback)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "Lun4rMenu"
	ScreenGui.ResetOnSpawn = false

	local parentSuccess = pcall(function()
		ScreenGui.Parent = CoreGui
	end)
	if not parentSuccess then
		ScreenGui.Parent = PlayerGui
	end

	-- Framework Configuration State
	local UIConfig = {
		AimbotKey = Enum.UserInputType.MouseButton2,
		ESP = {
			Boxes = false,
			Health = false,
			Distance = false,
			Name = false,
			Skeleton = false,
		}
	}

	-- ==========================================
	-- BOOT SEQUENCE / LOADING SCREEN
	-- ==========================================
	local LoaderFrame = Instance.new("Frame")
	LoaderFrame.Size = UDim2.new(0, 350, 0, 120)
	LoaderFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	LoaderFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	LoaderFrame.BackgroundColor3 = Color3.fromRGB(8, 12, 18)
	LoaderFrame.BorderSizePixel = 0
	LoaderFrame.ClipsDescendants = true
	LoaderFrame.Parent = ScreenGui

	local LoaderCorner = Instance.new("UICorner")
	LoaderCorner.CornerRadius = UDim.new(0, 8)
	LoaderCorner.Parent = LoaderFrame

	local LoaderStroke = Instance.new("UIStroke")
	LoaderStroke.Color = Color3.fromRGB(0, 150, 255)
	LoaderStroke.Thickness = 1.5
	LoaderStroke.Transparency = 0.5
	LoaderStroke.Parent = LoaderFrame

	local LoaderTitle = Instance.new("TextLabel")
	LoaderTitle.Size = UDim2.new(1, 0, 0, 30)
	LoaderTitle.Position = UDim2.new(0, 0, 0, 15)
	LoaderTitle.Text = "LUN4R INITIALIZING"
	LoaderTitle.TextColor3 = Color3.fromRGB(240, 245, 255)
	LoaderTitle.TextSize = 16
	LoaderTitle.Font = Enum.Font.GothamBold
	LoaderTitle.BackgroundTransparency = 1
	LoaderTitle.Parent = LoaderFrame

	local LoaderStatus = Instance.new("TextLabel")
	LoaderStatus.Size = UDim2.new(1, -40, 0, 20)
	LoaderStatus.Position = UDim2.new(0, 20, 0, 50)
	LoaderStatus.Text = "Starting framework..."
	LoaderStatus.TextColor3 = Color3.fromRGB(150, 180, 210)
	LoaderStatus.TextSize = 12
	LoaderStatus.Font = Enum.Font.Gotham
	LoaderStatus.TextXAlignment = Enum.TextXAlignment.Left
	LoaderStatus.BackgroundTransparency = 1
	LoaderStatus.Parent = LoaderFrame

	local LoaderPercent = Instance.new("TextLabel")
	LoaderPercent.Size = UDim2.new(1, -40, 0, 20)
	LoaderPercent.Position = UDim2.new(0, 20, 0, 50)
	LoaderPercent.Text = "0%"
	LoaderPercent.TextColor3 = Color3.fromRGB(0, 220, 255)
	LoaderPercent.TextSize = 12
	LoaderPercent.Font = Enum.Font.GothamBold
	LoaderPercent.TextXAlignment = Enum.TextXAlignment.Right
	LoaderPercent.BackgroundTransparency = 1
	LoaderPercent.Parent = LoaderFrame

	local BarBg = Instance.new("Frame")
	BarBg.Size = UDim2.new(1, -40, 0, 6)
	BarBg.Position = UDim2.new(0, 20, 0, 80)
	BarBg.BackgroundColor3 = Color3.fromRGB(4, 6, 10)
	BarBg.BorderSizePixel = 0
	BarBg.Parent = LoaderFrame

	local BarBgCorner = Instance.new("UICorner")
	BarBgCorner.CornerRadius = UDim.new(1, 0)
	BarBgCorner.Parent = BarBg

	local BarFill = Instance.new("Frame")
	BarFill.Size = UDim2.new(0, 0, 1, 0)
	BarFill.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
	BarFill.BorderSizePixel = 0
	BarFill.Parent = BarBg

	local BarFillCorner = Instance.new("UICorner")
	BarFillCorner.CornerRadius = UDim.new(1, 0)
	BarFillCorner.Parent = BarFill

	-- ==========================================
	-- MAIN CONTAINER
	-- ==========================================
	local GlowFrame = Instance.new("Frame")
	GlowFrame.Size = UDim2.new(0, 0, 0, 0)
	GlowFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	GlowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	GlowFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	GlowFrame.BackgroundTransparency = 1
	GlowFrame.Visible = false
	GlowFrame.Parent = ScreenGui

	local GlowCorner = Instance.new("UICorner")
	GlowCorner.CornerRadius = UDim.new(0, 10)
	GlowCorner.Parent = GlowFrame

	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "MainFrame"
	MainFrame.Size = UDim2.new(1, 0, 1, 0)
	MainFrame.BackgroundColor3 = Color3.fromRGB(4, 6, 12)
	MainFrame.BorderSizePixel = 0
	MainFrame.Active = true
	MainFrame.Draggable = true
	MainFrame.ClipsDescendants = true
	MainFrame.Parent = GlowFrame

	local MainCorner = Instance.new("UICorner")
	MainCorner.CornerRadius = UDim.new(0, 10)
	MainCorner.Parent = MainFrame

	local MainOutline = Instance.new("UIStroke")
	MainOutline.Thickness = 2
	MainOutline.Color = Color3.fromRGB(255, 255, 255)
	MainOutline.Parent = MainFrame

	local OutlineGradient = Instance.new("UIGradient")
	OutlineGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(15, 30, 60)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 150, 255))
	})
	OutlineGradient.Rotation = 45
	OutlineGradient.Parent = MainOutline

	-- ==========================================
	-- PAPER DISSOLVE CLOSE ANIMATION
	-- ==========================================
	local function PlayDissolveEffect(onComplete)
		local dissolveOverlay = Instance.new("Frame")
		dissolveOverlay.Size = UDim2.new(0, 0, 1, 0)
		dissolveOverlay.BackgroundColor3 = Color3.fromRGB(12, 16, 24)
		dissolveOverlay.BorderSizePixel = 0
		dissolveOverlay.ZIndex = 50
		dissolveOverlay.Parent = MainFrame

		local dissolveOverlayCorner = Instance.new("UICorner")
		dissolveOverlayCorner.CornerRadius = UDim.new(0, 10)
		dissolveOverlayCorner.Parent = dissolveOverlay

		local burnInfo = TweenInfo.new(1.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut)

		TweenService:Create(dissolveOverlay, burnInfo, {Size = UDim2.new(1, 0, 1, 0)}):Play()
		TweenService:Create(MainFrame, burnInfo, {BackgroundTransparency = 0.5}):Play()
		TweenService:Create(GlowFrame, burnInfo, {Size = UDim2.new(0, 0, 0, 0)}):Play()

		task.wait(1.8)
		if onComplete then onComplete() end
	end

	-- ==========================================
	-- FLOATING MINIMIZED WIDGET
	-- ==========================================
	local FloatingL = Instance.new("TextButton")
	FloatingL.Size = UDim2.new(0, 0, 0, 0)
	FloatingL.Position = UDim2.new(0, 30, 0, 30)
	FloatingL.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
	FloatingL.Text = "L"
	FloatingL.TextColor3 = Color3.fromRGB(0, 220, 255)
	FloatingL.Font = Enum.Font.GothamBold
	FloatingL.TextSize = 28
	FloatingL.AutoButtonColor = false
	FloatingL.Draggable = true
	FloatingL.Visible = false
	FloatingL.Parent = ScreenGui

	local FloatCorner = Instance.new("UICorner")
	FloatCorner.CornerRadius = UDim.new(1, 0)
	FloatCorner.Parent = FloatingL

	local FloatGlow = Instance.new("UIStroke")
	FloatGlow.Color = Color3.fromRGB(0, 220, 255)
	FloatGlow.Thickness = 2
	FloatGlow.Transparency = 0.2
	FloatGlow.Parent = FloatingL

	-- ==========================================
	-- HEADER WINDOW CONTROLS
	-- ==========================================
	local TopControls = Instance.new("Frame")
	TopControls.Size = UDim2.new(0, 100, 0, 24)
	TopControls.Position = UDim2.new(1, -110, 0, 12)
	TopControls.BackgroundTransparency = 1
	TopControls.ZIndex = 5
	TopControls.Parent = MainFrame

	local function CreateTopBtn(name, text, posOffset, hoverColor)
		local btn = Instance.new("TextButton")
		btn.Name = name
		btn.Size = UDim2.new(0, 24, 0, 24)
		btn.Position = UDim2.new(0, posOffset, 0, 0)
		btn.BackgroundColor3 = Color3.fromRGB(15, 25, 35)
		btn.BackgroundTransparency = 0.5
		btn.Text = text
		btn.TextColor3 = Color3.fromRGB(180, 200, 220)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 14
		btn.AutoButtonColor = false
		btn.ZIndex = 5
		btn.Parent = TopControls

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = btn

		local strk = Instance.new("UIStroke")
		strk.Color = Color3.fromRGB(255, 255, 255)
		strk.Transparency = 0.9
		strk.Parent = btn

		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor, TextColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0}):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(15, 25, 35), TextColor3 = Color3.fromRGB(180, 200, 220), BackgroundTransparency = 0.5}):Play()
		end)
		return btn
	end

	local MinBtn = CreateTopBtn("MinBtn", "-", 0, Color3.fromRGB(0, 150, 255))
	local MaxBtn = CreateTopBtn("MaxBtn", "□", 34, Color3.fromRGB(0, 220, 255))
	local CloseBtn = CreateTopBtn("CloseBtn", "X", 68, Color3.fromRGB(255, 50, 50))

	-- ==========================================
	-- CLOSE WARNING PROMPT
	-- ==========================================
	local WarningOverlay = Instance.new("Frame")
	WarningOverlay.Size = UDim2.new(1, 0, 1, 0)
	WarningOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	WarningOverlay.BackgroundTransparency = 1
	WarningOverlay.ZIndex = 10
	WarningOverlay.Visible = false
	WarningOverlay.Parent = MainFrame

	local WarningBox = Instance.new("Frame")
	WarningBox.Size = UDim2.new(0, 0, 0, 0)
	WarningBox.Position = UDim2.new(0.5, 0, 0.5, 0)
	WarningBox.AnchorPoint = Vector2.new(0.5, 0.5)
	WarningBox.BackgroundColor3 = Color3.fromRGB(10, 14, 22)
	WarningBox.ZIndex = 11
	WarningBox.Parent = WarningOverlay

	local WarnCorner = Instance.new("UICorner")
	WarnCorner.CornerRadius = UDim.new(0, 8)
	WarnCorner.Parent = WarningBox

	local WarnStroke = Instance.new("UIStroke")
	WarnStroke.Color = Color3.fromRGB(255, 60, 60)
	WarnStroke.Thickness = 2
	WarnStroke.Parent = WarningBox

	local WarnTitle = Instance.new("TextLabel")
	WarnTitle.Size = UDim2.new(1, 0, 0, 40)
	WarnTitle.Position = UDim2.new(0, 0, 0, 10)
	WarnTitle.Text = "WARNING"
	WarnTitle.TextColor3 = Color3.fromRGB(255, 60, 60)
	WarnTitle.Font = Enum.Font.GothamBold
	WarnTitle.TextSize = 22
	WarnTitle.BackgroundTransparency = 1
	WarnTitle.ZIndex = 12
	WarnTitle.Parent = WarningBox

	local WarnText = Instance.new("TextLabel")
	WarnText.Size = UDim2.new(1, -40, 0, 40)
	WarnText.Position = UDim2.new(0, 20, 0, 50)
	WarnText.Text = "Are you sure you want to exit LUN4R? Unsaved settings will reset."
	WarnText.TextColor3 = Color3.fromRGB(200, 210, 220)
	WarnText.Font = Enum.Font.GothamMedium
	WarnText.TextSize = 13
	WarnText.TextWrapped = true
	WarnText.BackgroundTransparency = 1
	WarnText.ZIndex = 12
	WarnText.Parent = WarningBox

	local CancelBtn = Instance.new("TextButton")
	CancelBtn.Size = UDim2.new(0, 110, 0, 35)
	CancelBtn.Position = UDim2.new(0, 30, 0, 105)
	CancelBtn.BackgroundColor3 = Color3.fromRGB(20, 30, 45)
	CancelBtn.Text = "Cancel"
	CancelBtn.TextColor3 = Color3.fromRGB(180, 200, 220)
	CancelBtn.Font = Enum.Font.GothamBold
	CancelBtn.TextSize = 14
	CancelBtn.ZIndex = 12
	CancelBtn.AutoButtonColor = false
	CancelBtn.Parent = WarningBox

	local CancelCorner = Instance.new("UICorner")
	CancelCorner.CornerRadius = UDim.new(0, 6)
	CancelCorner.Parent = CancelBtn

	local ConfirmCloseBtn = Instance.new("TextButton")
	ConfirmCloseBtn.Size = UDim2.new(0, 110, 0, 35)
	ConfirmCloseBtn.Position = UDim2.new(1, -140, 0, 105)
	ConfirmCloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
	ConfirmCloseBtn.Text = "CLOSE"
	ConfirmCloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	ConfirmCloseBtn.Font = Enum.Font.GothamBlack
	ConfirmCloseBtn.TextSize = 14
	ConfirmCloseBtn.ZIndex = 12
	ConfirmCloseBtn.AutoButtonColor = false
	ConfirmCloseBtn.Parent = WarningBox

	local ConfirmCorner = Instance.new("UICorner")
	ConfirmCorner.CornerRadius = UDim.new(0, 6)
	ConfirmCorner.Parent = ConfirmCloseBtn

	local ConfirmStroke = Instance.new("UIStroke")
	ConfirmStroke.Color = Color3.fromRGB(255, 150, 150)
	ConfirmStroke.Thickness = 1.5
	ConfirmStroke.Parent = ConfirmCloseBtn

	CancelBtn.MouseButton1Click:Connect(function()
		TweenService:Create(WarningOverlay, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
		local tw = TweenService:Create(WarningBox, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
		tw:Play()
		tw.Completed:Connect(function() WarningOverlay.Visible = false end)
	end)

	ConfirmCloseBtn.MouseButton1Click:Connect(function()
		TweenService:Create(WarningOverlay, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
		TweenService:Create(WarningBox, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.15)
		PlayDissolveEffect(function() ScreenGui:Destroy() end)
	end)

	-- ==========================================
	-- SIDEBAR & NAVIGATION
	-- ==========================================
	local Sidebar = Instance.new("Frame")
	Sidebar.Size = UDim2.new(0, 210, 1, 0)
	Sidebar.BackgroundColor3 = Color3.fromRGB(4, 6, 10)
	Sidebar.BackgroundTransparency = 0.4
	Sidebar.BorderSizePixel = 0
	Sidebar.Parent = MainFrame

	local SideCorner = Instance.new("UICorner")
	SideCorner.CornerRadius = UDim.new(0, 10)
	SideCorner.Parent = Sidebar

	local BrandContainer = Instance.new("Frame")
	BrandContainer.Size = UDim2.new(1, 0, 0, 80)
	BrandContainer.Position = UDim2.new(0, 0, 0, 15)
	BrandContainer.BackgroundTransparency = 1
	BrandContainer.Parent = Sidebar

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.Size = UDim2.new(1, 0, 1, 0)
	TitleLabel.Text = "LUN4R"
	TitleLabel.TextColor3 = Color3.fromRGB(240, 245, 255)
	TitleLabel.TextSize = 22
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.ZIndex = 2
	TitleLabel.Parent = BrandContainer

	local TitleStroke = Instance.new("UIStroke")
	TitleStroke.Color = Color3.fromRGB(0, 220, 255)
	TitleStroke.Thickness = 1
	TitleStroke.Transparency = 0.5
	TitleStroke.Parent = TitleLabel

	local NavList = Instance.new("ScrollingFrame")
	NavList.Size = UDim2.new(1, 0, 1, -110)
	NavList.Position = UDim2.new(0, 0, 0, 110)
	NavList.BackgroundTransparency = 1
	NavList.BorderSizePixel = 0
	NavList.CanvasSize = UDim2.new(0, 0, 0, 0)
	NavList.ScrollBarThickness = 3
	NavList.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)
	NavList.Parent = Sidebar

	local NavLayout = Instance.new("UIListLayout")
	NavLayout.SortOrder = Enum.SortOrder.LayoutOrder
	NavLayout.Padding = UDim.new(0, 6)
	NavLayout.Parent = NavList

	NavLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		NavList.CanvasSize = UDim2.new(0, 0, 0, NavLayout.AbsoluteContentSize.Y + 10)
	end)

	-- ==========================================
	-- CONTENT AREA & PAGES
	-- ==========================================
	local ContentArea = Instance.new("Frame")
	ContentArea.Size = UDim2.new(1, -220, 1, -20)
	ContentArea.Position = UDim2.new(0, 215, 0, 10)
	ContentArea.BackgroundTransparency = 1
	ContentArea.ClipsDescendants = true
	ContentArea.Parent = MainFrame

	local PageTitle = Instance.new("TextLabel")
	PageTitle.Size = UDim2.new(1, 0, 0, 35)
	PageTitle.Text = "Controls & Keybinds"
	PageTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	PageTitle.TextSize = 24
	PageTitle.Font = Enum.Font.GothamBold
	PageTitle.TextXAlignment = Enum.TextXAlignment.Left
	PageTitle.BackgroundTransparency = 1
	PageTitle.Parent = ContentArea

	local Pages = {}
	local function CreatePageContainer()
		local container = Instance.new("ScrollingFrame")
		container.Size = UDim2.new(1, 0, 1, -55)
		container.Position = UDim2.new(0, 0, 0, 55)
		container.BackgroundTransparency = 1
		container.Visible = false
		container.CanvasSize = UDim2.new(0, 0, 0, 0)
		container.ScrollBarThickness = 4
		container.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)
		container.Parent = ContentArea

		local layout = Instance.new("UIListLayout")
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 12)
		layout.Parent = container

		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			container.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
		end)
		return container
	end

	Pages["Controls & Keybinds"] = CreatePageContainer()
	Pages["ESP Visual Options"] = CreatePageContainer()
	Pages["Controls & Keybinds"].Visible = true

	local activeNavItem = nil
	local navItemsTable = {}

	local function SwitchPage(pageName)
		PageTitle.Text = pageName
		for name, page in pairs(Pages) do
			page.Visible = (name == pageName)
		end
	end

	local function CreateNavItem(name, subtext, order, isActive)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -16, 0, 50)
		btn.Position = UDim2.new(0, 8, 0, 0)
		btn.BackgroundColor3 = Color3.fromRGB(15, 30, 50)
		btn.BackgroundTransparency = isActive and 0.4 or 1
		btn.Text = ""
		btn.LayoutOrder = order
		btn.AutoButtonColor = false
		btn.Parent = NavList

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = btn

		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -20, 0, 18)
		title.Position = UDim2.new(0, 15, 0, 10)
		title.Text = name
		title.TextColor3 = isActive and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(160, 180, 200)
		title.TextSize = 14
		title.Font = Enum.Font.GothamMedium
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.BackgroundTransparency = 1
		title.Parent = btn

		local desc = Instance.new("TextLabel")
		desc.Size = UDim2.new(1, -20, 0, 14)
		desc.Position = UDim2.new(0, 15, 0, 28)
		desc.Text = subtext
		desc.TextColor3 = isActive and Color3.fromRGB(150, 200, 240) or Color3.fromRGB(100, 130, 160)
		desc.TextSize = 11
		desc.Font = Enum.Font.Gotham
		desc.TextXAlignment = Enum.TextXAlignment.Left
		desc.BackgroundTransparency = 1
		desc.Parent = btn

		local itemData = {Button = btn, Title = title, Desc = desc, PageName = name}
		table.insert(navItemsTable, itemData)
		if isActive then activeNavItem = itemData end

		btn.MouseButton1Click:Connect(function()
			if activeNavItem == itemData then return end
			if activeNavItem then
				activeNavItem.Button.BackgroundTransparency = 1
				activeNavItem.Title.TextColor3 = Color3.fromRGB(160, 180, 200)
				activeNavItem.Desc.TextColor3 = Color3.fromRGB(100, 130, 160)
			end
			activeNavItem = itemData
			btn.BackgroundTransparency = 0.4
			title.TextColor3 = Color3.fromRGB(255, 255, 255)
			desc.TextColor3 = Color3.fromRGB(150, 200, 240)
			SwitchPage(name)
		end)
	end

	CreateNavItem("Controls & Keybinds", "Set triggering keys", 1, true)
	CreateNavItem("ESP Visual Options", "Toggle display features", 2, false)

	-- ==========================================
	-- INTERACTIVE KEYBIND SELECTOR COMPONENT
	-- ==========================================
	local function CreateKeybindControl(parentPage, featureName, defaultKey, onKeyChanged)
		local card = Instance.new("Frame")
		card.Size = UDim2.new(1, -10, 0, 50)
		card.BackgroundColor3 = Color3.fromRGB(10, 16, 26)
		card.BorderSizePixel = 0
		card.Parent = parentPage

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = card

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(20, 35, 55)
		stroke.Thickness = 1
		stroke.Parent = card

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(0.6, 0, 1, 0)
		label.Position = UDim2.new(0, 15, 0, 0)
		label.Text = featureName .. " Keybind"
		label.TextColor3 = Color3.fromRGB(220, 230, 245)
		label.TextSize = 14
		label.Font = Enum.Font.GothamMedium
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.BackgroundTransparency = 1
		label.Parent = card

		local bindBtn = Instance.new("TextButton")
		bindBtn.Size = UDim2.new(0, 110, 0, 30)
		bindBtn.Position = UDim2.new(1, -120, 0.5, -15)
		bindBtn.BackgroundColor3 = Color3.fromRGB(18, 28, 42)
		bindBtn.Text = defaultKey.Name or "RMB"
		bindBtn.TextColor3 = Color3.fromRGB(0, 220, 255)
		bindBtn.Font = Enum.Font.GothamBold
		bindBtn.TextSize = 12
		bindBtn.AutoButtonColor = false
		bindBtn.Parent = card

		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 4)
		btnCorner.Parent = bindBtn

		local btnStroke = Instance.new("UIStroke")
		btnStroke.Color = Color3.fromRGB(0, 180, 230)
		btnStroke.Thickness = 1
		btnStroke.Transparency = 0.5
		btnStroke.Parent = bindBtn

		local listening = false
		bindBtn.MouseButton1Click:Connect(function()
			if listening then return end
			listening = true
			bindBtn.Text = "Press Key..."
			bindBtn.TextColor3 = Color3.fromRGB(255, 200, 50)

			local connection
			connection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if gameProcessed then return end
				if input.UserInputType == Enum.UserInputType.Keyboard then
					bindBtn.Text = input.KeyCode.Name
					listening = false
					connection:Disconnect()
					if onKeyChanged then onKeyChanged(input.KeyCode) end
				elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
					bindBtn.Text = "RMB"
					listening = false
					connection:Disconnect()
					if onKeyChanged then onKeyChanged(input.UserInputType) end
				elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
					bindBtn.Text = "LMB"
					listening = false
					connection:Disconnect()
					if onKeyChanged then onKeyChanged(input.UserInputType) end
				end
				bindBtn.TextColor3 = Color3.fromRGB(0, 220, 255)
			end)
		end)
	end

	-- ==========================================
	-- INTERACTIVE OPTION TOGGLE COMPONENT
	-- ==========================================
	local function CreateToggleControl(parentPage, optionName, defaultState, onToggle)
		local card = Instance.new("Frame")
		card.Size = UDim2.new(1, -10, 0, 50)
		card.BackgroundColor3 = Color3.fromRGB(10, 16, 26)
		card.BorderSizePixel = 0
		card.Parent = parentPage

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = card

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(20, 35, 55)
		stroke.Thickness = 1
		stroke.Parent = card

		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(0.6, 0, 1, 0)
		label.Position = UDim2.new(0, 15, 0, 0)
		label.Text = optionName
		label.TextColor3 = Color3.fromRGB(220, 230, 245)
		label.TextSize = 14
		label.Font = Enum.Font.GothamMedium
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.BackgroundTransparency = 1
		label.Parent = card

		local toggleBg = Instance.new("TextButton")
		toggleBg.Size = UDim2.new(0, 50, 0, 26)
		toggleBg.Position = UDim2.new(1, -65, 0.5, -13)
		toggleBg.BackgroundColor3 = defaultState and Color3.fromRGB(0, 180, 230) or Color3.fromRGB(25, 35, 50)
		toggleBg.Text = ""
		toggleBg.AutoButtonColor = false
		toggleBg.Parent = card

		local toggleCorner = Instance.new("UICorner")
		toggleCorner.CornerRadius = UDim.new(1, 0)
		toggleCorner.Parent = toggleBg

		local toggleCircle = Instance.new("Frame")
		toggleCircle.Size = UDim2.new(0, 20, 0, 20)
		toggleCircle.Position = defaultState and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)
		toggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		toggleCircle.BorderSizePixel = 0
		toggleCircle.Parent = toggleBg

		local circleCorner = Instance.new("UICorner")
		circleCorner.CornerRadius = UDim.new(1, 0)
		circleCorner.Parent = toggleCircle

		local state = defaultState
		toggleBg.MouseButton1Click:Connect(function()
			state = not state
			local targetPos = state and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)
			local targetColor = state and Color3.fromRGB(0, 180, 230) or Color3.fromRGB(25, 35, 50)

			TweenService:Create(toggleCircle, TweenInfo.new(0.2), {Position = targetPos}):Play()
			TweenService:Create(toggleBg, TweenInfo.new(0.2), {BackgroundColor3 = targetColor}):Play()

			if onToggle then onToggle(state) end
		end)
	end

	-- Populate Keybind Controls Page (Default: Right Mouse Button)
	CreateKeybindControl(Pages["Controls & Keybinds"], "Aimbot Target Lock", Enum.UserInputType.MouseButton2, function(newKey)
		UIConfig.AimbotKey = newKey
	end)

	-- Populate ESP Visual Options Page
	local espOptions = {"Skeleton", "Boxes", "Health", "Distance", "Name"}
	for _, opt in ipairs(espOptions) do
		CreateToggleControl(Pages["ESP Visual Options"], "Show ESP " .. opt, UIConfig.ESP[opt] or false, function(val)
			UIConfig.ESP[opt] = val
		end)
	end

	-- ==========================================
	-- WINDOW CONTROL HANDLERS
	-- ==========================================
	local isMaximized = false
	local normalSize = UDim2.new(0, 680, 0, 440)
	local maxSize = UDim2.new(0.95, 0, 0.95, 0)

	MaxBtn.MouseButton1Click:Connect(function()
		isMaximized = not isMaximized
		TweenService:Create(GlowFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = isMaximized and maxSize or normalSize}):Play()
	end)

	MinBtn.MouseButton1Click:Connect(function()
		TweenService:Create(GlowFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.2)
		GlowFrame.Visible = false
		FloatingL.Visible = true
		TweenService:Create(FloatingL, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 50, 0, 50)}):Play()
	end)

	FloatingL.MouseButton1Click:Connect(function()
		TweenService:Create(FloatingL, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.15)
		FloatingL.Visible = false
		GlowFrame.Visible = true
		TweenService:Create(GlowFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = isMaximized and maxSize or normalSize}):Play()
	end)

	CloseBtn.MouseButton1Click:Connect(function()
		WarningOverlay.Visible = true
		TweenService:Create(WarningOverlay, TweenInfo.new(0.25), {BackgroundTransparency = 0.6}):Play()
		TweenService:Create(WarningBox, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 320, 0, 160)}):Play()
	end)

	-- ==========================================
	-- EXECUTE BOOT ANIMATION
	-- ==========================================
	task.spawn(function()
		local loadPhases = {
			{target = 50, text = "Loading Lun4r UI components...", time = 0.6},
			{target = 100, text = "Framework ready.", time = 0.4}
		}

		for _, phase in ipairs(loadPhases) do
			LoaderStatus.Text = phase.text
			TweenService:Create(BarFill, TweenInfo.new(phase.time, Enum.EasingStyle.Quad), {Size = UDim2.new(phase.target / 100, 0, 1, 0)}):Play()
			task.wait(phase.time)
			LoaderPercent.Text = phase.target .. "%"
		end

		task.wait(0.2)
		TweenService:Create(LoaderFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.4)
		LoaderFrame:Destroy()

		GlowFrame.Visible = true
		TweenService:Create(GlowFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = normalSize}):Play()
	end)
end)

if not Success then
	warn("Lun4r GUI Error: " .. tostring(Err))
end
