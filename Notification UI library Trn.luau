--[[ The Red Node

88888888888   88888888888   8899     99
    88        88       88   88 99    99
    88        88       88   88  99   99
    88        8888888888    88   99  99
    88        88   88       88    99 99
    88        88    88      88     9999
    88        88     89     99      999

]]


local trnNotif = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local localPlayer = Players.LocalPlayer

local function setupUI()
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "NotificationScreenGui"
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = game:GetService("CoreGui")

	local notificationBar = Instance.new("Frame")
	notificationBar.Name = "NotificationBar"
	notificationBar.Parent = screenGui
	notificationBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	notificationBar.BackgroundTransparency = 1
	notificationBar.BorderSizePixel = 0
	notificationBar.Size = UDim2.new(0.27446, 0, 0.51656, 0)
	notificationBar.Position = UDim2.new(0.01087, 0, 0.49007, 0)

	local listLayout = Instance.new("UIListLayout")
	listLayout.Parent = notificationBar
	listLayout.Padding = UDim.new(0, 4)

	local template = Instance.new("Frame")
	template.Name = "NotificationTemplate"
	template.Parent = notificationBar
	template.Visible = false
	template.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	template.BorderSizePixel = 0
	template.Size = UDim2.new(0.7, 0, 0.2, 0)
	template.BackgroundTransparency = 1

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = template

	local bgGradient = Instance.new("UIGradient")
	bgGradient.Rotation = 90
	bgGradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0.000, Color3.fromRGB(75, 75, 75)),
		ColorSequenceKeypoint.new(1.000, Color3.fromRGB(49, 49, 49))
	}
	bgGradient.Parent = template

	local stroke = Instance.new("UIStroke")
	stroke.Transparency = 0.7
	stroke.Thickness = 2
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Parent = template

	local strokeGradient = Instance.new("UIGradient")
	strokeGradient.Rotation = 90
	strokeGradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0.000, Color3.fromRGB(75, 75, 75)),
		ColorSequenceKeypoint.new(1.000, Color3.fromRGB(49, 49, 49))
	}
	strokeGradient.Parent = stroke

	local textLabel = Instance.new("TextLabel")
	textLabel.Name = "NotificationText"
	textLabel.Parent = template
	textLabel.TextWrapped = true
	textLabel.TextSize = 16
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.BackgroundTransparency = 1
	textLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.Size = UDim2.new(1, 0, 1, 0)
	textLabel.TextTransparency = 1

	return notificationBar, template
end

local notificationBar, template = setupUI()

local activeNotifications = {}

local function tweenTransparency(obj, targetTransparency, duration, callback)
	local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
	local goal = {BackgroundTransparency = targetTransparency}
	local tween = TweenService:Create(obj, tweenInfo, goal)
	tween:Play()
	if callback then
		tween.Completed:Connect(callback)
	end
end

function trnNotif.SendNotification(message: string, duration: number)
	local notif = template:Clone()
	notif.Visible = true
	notif.Parent = notificationBar
	notif.Name = "Notification_" .. tick()

	local textLabel = notif:FindFirstChild("NotificationText")
	if textLabel then
		textLabel.Text = message
	end

	tweenTransparency(notif, 0, 0.2)
	if textLabel then
		tweenTransparency(textLabel, 0, 0.2)
	end

	table.insert(activeNotifications, notif)

	task.spawn(function()
		task.wait(duration)

		local fadeOutTweenFrame = TweenService:Create(notif, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {BackgroundTransparency = 1})
		local fadeOutTweenText = textLabel and TweenService:Create(textLabel, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {TextTransparency = 1})
		if fadeOutTweenText then fadeOutTweenText:Play() end
		fadeOutTweenFrame:Play()
		fadeOutTweenFrame.Completed:Wait()

		if notif and notif.Parent then
			notif:Destroy()
			for i, n in ipairs(activeNotifications) do
				if n == notif then
					table.remove(activeNotifications, i)
					break
				end
			end
		end
	end)
end

function trnNotif.ClearAll()
	for _, notif in ipairs(activeNotifications) do
		if notif and notif.Parent then
			notif:Destroy()
		end
	end
	activeNotifications = {}
end

return trnNotif
