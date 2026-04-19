local TweenService = game:GetService("TweenService")

local NotificationScreenUI = Instance.new("ScreenGui")
NotificationScreenUI.Name = "NotificationScreenUI"
NotificationScreenUI.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
NotificationScreenUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local Holder = Instance.new("Frame")
Holder.Name = "Holder"
Holder.Parent = NotificationScreenUI
Holder.AnchorPoint = Vector2.new(0.5, 0.5)
Holder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Holder.BackgroundTransparency = 1.000
Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
Holder.BorderSizePixel = 0
Holder.Position = UDim2.new(0.884, 0, 0.532, 0)
Holder.Size = UDim2.new(0.198, 0, 0.412, 0)
Holder.ClipsDescendants = false

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = Holder
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
UIListLayout.Padding = UDim.new(0, 5)

local module = {}

local TWEEN_INFO_ENTER = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TWEEN_INFO_EXIT  = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

function module.Send(Title: string, AccentColor: Color3, Info: string, TimeOut: number)
	local LabelBackground = Instance.new("Frame")
	LabelBackground.Name = "LabelBackground"
	LabelBackground.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	LabelBackground.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LabelBackground.BorderSizePixel = 0
	LabelBackground.Size = UDim2.new(1, 0, 0, 75)
	LabelBackground.LayoutOrder = 1
	LabelBackground.ClipsDescendants = false
	LabelBackground.Position = UDim2.new(1.2, 0, 0, 0)
	LabelBackground.BackgroundTransparency = 1

	local UICorner = Instance.new("UICorner")
	UICorner.CornerRadius = UDim.new(0, 16)
	UICorner.Parent = LabelBackground

	local Heading = Instance.new("TextLabel")
	Heading.Name = "Heading"
	Heading.Parent = LabelBackground
	Heading.BackgroundColor3 = AccentColor
	Heading.BorderColor3 = Color3.fromRGB(0, 0, 0)
	Heading.BorderSizePixel = 0
	Heading.Size = UDim2.new(1, 0, 0.21, 0)
	Heading.Font = Enum.Font.GothamBold
	Heading.Text = Title
	Heading.TextColor3 = Color3.fromRGB(255, 255, 255)
	Heading.TextScaled = true
	Heading.TextSize = 14
	Heading.TextWrapped = true
	Heading.ZIndex = 5

	local HeadingCorner = Instance.new("UICorner")
	HeadingCorner.CornerRadius = UDim.new(0, 16)
	HeadingCorner.Parent = Heading

	local AccentLine = Instance.new("Frame")
	AccentLine.Name = "AccentLine"
	AccentLine.Parent = LabelBackground
	AccentLine.BackgroundColor3 = AccentColor
	AccentLine.BorderColor3 = Color3.fromRGB(0, 0, 0)
	AccentLine.BorderSizePixel = 0
	AccentLine.Position = UDim2.new(0, 0, 0.12, 0)
	AccentLine.Size = UDim2.new(1, 0, 0.09, 0)

	local Labeling = Instance.new("TextLabel")
	Labeling.Name = "Labeling"
	Labeling.Parent = LabelBackground
	Labeling.AnchorPoint = Vector2.new(0.5, 0.5)
	Labeling.BackgroundTransparency = 1.000
	Labeling.BorderSizePixel = 0
	Labeling.Position = UDim2.new(0.5, 0, 0.65, 0)
	Labeling.Size = UDim2.new(0.9, 0, 0.5, 0)
	Labeling.Font = Enum.Font.GothamBold
	Labeling.Text = Info
	Labeling.TextColor3 = Color3.fromRGB(255, 255, 255)
	Labeling.TextScaled = true
	Labeling.TextSize = 14
	Labeling.TextWrapped = true
	Labeling.TextXAlignment = Enum.TextXAlignment.Left

	LabelBackground.Parent = Holder

	local enterTween = TweenService:Create(LabelBackground, TWEEN_INFO_ENTER, {
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundTransparency = 0
	})
	enterTween:Play()

	task.delay(TimeOut, function()
		local exitTween = TweenService:Create(LabelBackground, TWEEN_INFO_EXIT, {
			Position = UDim2.new(1.2, 0, 0, 0),
			BackgroundTransparency = 1
		})
		exitTween:Play()
		exitTween.Completed:Wait()
		LabelBackground:Destroy()
	end)

	return LabelBackground
end

return module
