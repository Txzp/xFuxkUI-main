local Creator = require("../modules/Creator")
local New = Creator.New
local Tween = Creator.Tween

local IntroModule = {}

local WIDTH = 270
local HEIGHT = 84
local PADDING = 16
local ICON_SIZE = 32
local STROKE_TRANSPARENCY = 0.86

-- Compact loading card. Close() yields until the card is fully gone, so whatever
-- comes next (key system, update dialog, window) never overlaps with it.
function IntroModule.new(Config, Parent)
	local Intro = {
		Title = tostring(Config.Title or "UI Library"),
		Icon = Config.Icon,
		Text = Config.Text or "Loading...",
		MinTime = tonumber(Config.MinTime) or 1,
		StartedAt = os.clock(),
		Closing = false,
		Closed = false,
		UIElements = {},
	}

	local IconFrame
	if type(Intro.Icon) == "string" and Intro.Icon ~= "" then
		-- A broken icon must never stop the script from loading.
		local Success, Result = pcall(
			Creator.Image,
			Intro.Icon,
			Intro.Title .. ":" .. Intro.Icon,
			0,
			nil,
			"Intro",
			true,
			Config.IconThemed
		)
		if Success and Result then
			IconFrame = Result
			IconFrame.Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE)
			IconFrame.Position = UDim2.new(0, PADDING, 0, PADDING)
		end
	end

	local TextOffset = IconFrame and (PADDING + ICON_SIZE + 12) or PADDING

	local Title = New("TextLabel", {
		Text = Intro.Title,
		FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
		TextSize = 16,
		TextXAlignment = "Left",
		TextTruncate = "AtEnd",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -TextOffset - PADDING, 0, 18),
		Position = UDim2.new(0, TextOffset, 0, PADDING - 1),
		ThemeTag = {
			TextColor3 = "Text",
		},
	})

	local Status = New("TextLabel", {
		Text = Intro.Text,
		FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
		TextSize = 13,
		TextTransparency = 0.45,
		TextXAlignment = "Left",
		TextTruncate = "AtEnd",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -TextOffset - PADDING, 0, 15),
		Position = UDim2.new(0, TextOffset, 0, PADDING + 18),
		ThemeTag = {
			TextColor3 = "Text",
		},
	})

	local Fill = New("Frame", {
		Size = UDim2.new(0, 0, 1, 0),
		BorderSizePixel = 0,
		ThemeTag = {
			BackgroundColor3 = "Text",
		},
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(1, 0),
		}),
	})

	local Bar = New("Frame", {
		Size = UDim2.new(1, -PADDING * 2, 0, 4),
		Position = UDim2.new(0, PADDING, 1, -PADDING),
		AnchorPoint = Vector2.new(0, 1),
		ThemeTag = {
			BackgroundColor3 = "Text",
		},
		BackgroundTransparency = 0.88,
		BorderSizePixel = 0,
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(1, 0),
		}),
		Fill,
	})

	local Card = New("CanvasGroup", {
		Size = UDim2.new(1, 0, 1, 0),
		GroupTransparency = 1,
		BorderSizePixel = 0,
		ThemeTag = {
			BackgroundColor3 = "PopupBackground",
		},
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(0, 16),
		}),
		IconFrame or false,
		Title,
		Status,
		Bar,
	})

	local Stroke = New("UIStroke", {
		Color = Color3.new(1, 1, 1),
		Thickness = 1,
		Transparency = 1,
	})

	local Scale = New("UIScale", {
		Scale = 0.94,
	})

	local Main = New("Frame", {
		Name = "Intro",
		Size = UDim2.new(0, WIDTH, 0, HEIGHT),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		ZIndex = 10000,
		Parent = Parent,
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(0, 16),
		}),
		Stroke,
		Scale,
		Card,
	})

	Intro.UIElements.Main = Main

	Tween(Card, 0.2, { GroupTransparency = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
	Tween(Stroke, 0.2, { Transparency = STROKE_TRANSPARENCY }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
	Tween(Scale, 0.35, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()

	-- The bar stops short of the end until Close() confirms loading is done.
	Tween(Fill, math.max(Intro.MinTime, 0.4), {
		Size = UDim2.new(0.8, 0, 1, 0),
	}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()

	function Intro:Close()
		if Intro.Closing then
			while not Intro.Closed do
				task.wait()
			end
			return
		end
		Intro.Closing = true

		local Remaining = Intro.MinTime - (os.clock() - Intro.StartedAt)
		if Remaining > 0 then
			task.wait(Remaining)
		end

		Tween(Fill, 0.2, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
		task.wait(0.25)

		Tween(Card, 0.2, { GroupTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
		Tween(Stroke, 0.2, { Transparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
		Tween(Scale, 0.2, { Scale = 0.96 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
		task.wait(0.22)

		Intro:Destroy()
	end

	function Intro:Destroy()
		Intro.Closing = true
		Intro.Closed = true
		Main:Destroy()
	end

	return Intro
end

return IntroModule
