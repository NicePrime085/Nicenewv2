-- Thông Báo Bảo Trì 5D - Nice Pixels (Luau Script)
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")

-- Xóa bản cũ nếu đã chạy trước đó
local targetParent = (gethui and gethui()) or CoreGui or Players.LocalPlayer:WaitForChild("PlayerGui")
if targetParent:FindFirstChild("NicePixels_5D_Notice") then
	targetParent.NicePixels_5D_Notice:Destroy()
end

-- Tạo ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NicePixels_5D_Notice"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = targetParent

-- Lớp nền tối làm nổi bật chiều sâu 5D
local Backdrop = Instance.new("Frame")
Backdrop.Name = "Backdrop"
Backdrop.Size = UDim2.new(1, 0, 1, 0)
Backdrop.BackgroundColor3 = Color3.fromRGB(6, 9, 16)
Backdrop.BackgroundTransparency = 0.35
Backdrop.BorderSizePixel = 0
Backdrop.Parent = ScreenGui

-- Lớp bóng đổ tầng sâu phía sau (Tạo hiệu ứng 5D nổi khỏi màn hình)
local ShadowLayer = Instance.new("Frame")
ShadowLayer.Name = "ShadowLayer"
ShadowLayer.AnchorPoint = Vector2.new(0.5, 0.5)
ShadowLayer.Position = UDim2.new(0.5, 0, 0.5, 14)
ShadowLayer.Size = UDim2.new(0, 410, 0, 225)
ShadowLayer.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ShadowLayer.BackgroundTransparency = 0.45
ShadowLayer.BorderSizePixel = 0
ShadowLayer.Parent = Backdrop

local ShadowCorner = Instance.new("UICorner")
ShadowCorner.CornerRadius = UDim.new(0, 24)
ShadowCorner.Parent = ShadowLayer

local ShadowStroke = Instance.new("UIStroke")
ShadowStroke.Color = Color3.fromRGB(239, 68, 68)
ShadowStroke.Thickness = 2
ShadowStroke.Transparency = 0.65
ShadowStroke.Parent = ShadowLayer

-- Khung chính 5D Glassmorphism
local MainCard = Instance.new("Frame")
MainCard.Name = "MainCard"
MainCard.AnchorPoint = Vector2.new(0.5, 0.5)
MainCard.Position = UDim2.new(0.5, 0, 0.5, 0)
MainCard.Size = UDim2.new(0, 400, 0, 215)
MainCard.BackgroundColor3 = Color3.fromRGB(18, 25, 38)
MainCard.BackgroundTransparency = 0.12
MainCard.BorderSizePixel = 0
MainCard.Parent = Backdrop

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 22)
MainCorner.Parent = MainCard

-- Gradient tạo chiều sâu ánh sáng trên bề mặt kính
local MainGradient = Instance.new("UIGradient")
MainGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(36, 49, 74)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(18, 25, 38)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(11, 16, 26))
})
MainGradient.Rotation = 135
MainGradient.Parent = MainCard

-- Viền sáng nổi khối
local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(148, 163, 184)
MainStroke.Thickness = 1.5
MainStroke.Transparency = 0.65
MainStroke.Parent = MainCard

-- Thanh tiêu đề phía trên
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, -36, 0, 38)
Header.Position = UDim2.new(0, 18, 0, 14)
Header.BackgroundTransparency = 1
Header.Parent = MainCard

-- Bóng chữ 3D cho tiêu đề "Thông Báo!"
local TitleShadow = Instance.new("TextLabel")
TitleShadow.Size = UDim2.new(0.65, 0, 1, 0)
TitleShadow.Position = UDim2.new(0, 2, 0, 2)
TitleShadow.BackgroundTransparency = 1
TitleShadow.Font = Enum.Font.GothamBlack
TitleShadow.Text = "Thông Báo!"
TitleShadow.TextColor3 = Color3.fromRGB(127, 29, 29)
TitleShadow.TextSize = 23
TitleShadow.TextXAlignment = Enum.TextXAlignment.Left
TitleShadow.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0.65, 0, 1, 0)
TitleLabel.Position = UDim2.new(0, 0, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.Text = "Thông Báo!"
TitleLabel.TextColor3 = Color3.fromRGB(252, 165, 165)
TitleLabel.TextSize = 23
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

-- Nhãn trạng thái TẠM KHÓA
local StatusBadge = Instance.new("Frame")
StatusBadge.AnchorPoint = Vector2.new(1, 0.5)
StatusBadge.Position = UDim2.new(1, 0, 0.5, 0)
StatusBadge.Size = UDim2.new(0, 96, 0, 26)
StatusBadge.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
StatusBadge.BackgroundTransparency = 0.78
StatusBadge.Parent = Header

local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(1, 0)
BadgeCorner.Parent = StatusBadge

local BadgeStroke = Instance.new("UIStroke")
BadgeStroke.Color = Color3.fromRGB(248, 113, 113)
BadgeStroke.Thickness = 1
BadgeStroke.Transparency = 0.4
BadgeStroke.Parent = StatusBadge

local BadgeText = Instance.new("TextLabel")
BadgeText.Size = UDim2.new(1, 0, 1, 0)
BadgeText.BackgroundTransparency = 1
BadgeText.Font = Enum.Font.GothamBold
BadgeText.Text = "TẠM KHÓA"
BadgeText.TextColor3 = Color3.fromRGB(254, 202, 202)
BadgeText.TextSize = 11
BadgeText.Parent = StatusBadge

-- Khung nội dung nổi tầng thứ 2
local ContentBox = Instance.new("Frame")
ContentBox.Name = "ContentBox"
ContentBox.Position = UDim2.new(0, 18, 0, 60)
ContentBox.Size = UDim2.new(1, -36, 0, 106)
ContentBox.BackgroundColor3 = Color3.fromRGB(11, 16, 26)
ContentBox.BackgroundTransparency = 0.35
ContentBox.Parent = MainCard

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 14)
ContentCorner.Parent = ContentBox

local ContentStroke = Instance.new("UIStroke")
ContentStroke.Color = Color3.fromRGB(255, 255, 255)
ContentStroke.Thickness = 1
ContentStroke.Transparency = 0.88
ContentStroke.Parent = ContentBox

local MessageText = Instance.new("TextLabel")
MessageText.Position = UDim2.new(0, 14, 0, 8)
MessageText.Size = UDim2.new(1, -28, 1, -16)
MessageText.BackgroundTransparency = 1
MessageText.Font = Enum.Font.GothamMedium
MessageText.RichText = true
MessageText.Text = 'xin chào <font color="#7dd3fc"><b>nice Pixels</b></font> lỗi rất nặng nên chúng tôi phải tạm thời khóa để điều chỉnh dự kiến sẽ đến <font color="#fde047"><b>19:30</b></font> xin lỗi vì sự bật tiện này'
MessageText.TextColor3 = Color3.fromRGB(241, 245, 249)
MessageText.TextSize = 15
MessageText.TextWrapped = true
MessageText.TextXAlignment = Enum.TextXAlignment.Left
MessageText.TextYAlignment = Enum.TextYAlignment.Center
MessageText.Parent = ContentBox

-- Chân bảng hiển thị trạng thái & giờ dự kiến
local FooterText = Instance.new("TextLabel")
FooterText.Position = UDim2.new(0, 20, 1, -34)
FooterText.Size = UDim2.new(0.6, 0, 0, 22)
FooterText.BackgroundTransparency = 1
FooterText.Font = Enum.Font.Gotham
FooterText.Text = "● Đang bảo trì hệ thống..."
FooterText.TextColor3 = Color3.fromRGB(248, 113, 113)
FooterText.TextSize = 12
FooterText.TextXAlignment = Enum.TextXAlignment.Left
FooterText.Parent = MainCard

local TimeTag = Instance.new("TextLabel")
TimeTag.AnchorPoint = Vector2.new(1, 0)
TimeTag.Position = UDim2.new(1, -20, 1, -34)
TimeTag.Size = UDim2.new(0.4, 0, 0, 22)
TimeTag.BackgroundTransparency = 1
TimeTag.Font = Enum.Font.GothamBold
TimeTag.Text = "Dự kiến: 19:30"
TimeTag.TextColor3 = Color3.fromRGB(253, 224, 71)
TimeTag.TextSize = 12
TimeTag.TextXAlignment = Enum.TextXAlignment.Right
TimeTag.Parent = MainCard

-- Hiệu ứng xuất hiện mượt mà & lơ lửng 5D
local UIScale = Instance.new("UIScale")
UIScale.Scale = 0.85
UIScale.Parent = MainCard

local ShadowScale = Instance.new("UIScale")
ShadowScale.Scale = 0.85
ShadowScale.Parent = ShadowLayer

TweenService:Create(UIScale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
TweenService:Create(ShadowScale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()

-- Chuyển động lơ lửng đa tầng liên tục (5D Floating)
task.spawn(function()
	while ScreenGui and ScreenGui.Parent do
		local t1 = TweenService:Create(MainCard, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Position = UDim2.new(0.5, 0, 0.5, -6),
			Rotation = 0.8
		})
		local s1 = TweenService:Create(ShadowLayer, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Position = UDim2.new(0.5, 4, 0.5, 18),
			Rotation = -0.6
		})
		t1:Play()
		s1:Play()
		t1.Completed:Wait()

		local t2 = TweenService:Create(MainCard, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Position = UDim2.new(0.5, 0, 0.5, 4),
			Rotation = -0.8
		})
		local s2 = TweenService:Create(ShadowLayer, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			Position = UDim2.new(0.5, -4, 0.5, 12),
			Rotation = 0.6
		})
		t2:Play()
		s2:Play()
		t2.Completed:Wait()
	end
end)
