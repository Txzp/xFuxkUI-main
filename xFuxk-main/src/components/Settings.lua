local Creator = require("../modules/Creator")
local New = Creator.New
local Tween = Creator.Tween

local cloneref = (cloneref or clonereference or function(instance)
	return instance
end)

local HttpService = cloneref(game:GetService("HttpService"))

local DialogModule = require("./window/Dialog")
local NotificationModule = require("./Notification")

local SettingsModule = {}

local WIDTH = 250
local MIN_ZOOM, MAX_ZOOM, ZOOM_STEP = 50, 150, 10

local function GetPath(Config)
	local Name = tostring(Config.Folder or Config.Title or "UI Library"):gsub("[^%w%-_ ]", "_")
	return "WindUI/" .. Name, "WindUI/" .. Name .. "/.hub-settings.json"
end

local function Load(Config)
	local State = { Custom = false, Zoom = 100, Theme = nil, Sound = false }
	pcall(function()
		local _, Path = GetPath(Config)
		if isfile(Path) then
			local Data = HttpService:JSONDecode(readfile(Path))
			State.Custom = Data.Custom == true
			State.Zoom = math.clamp(tonumber(Data.Zoom) or 100, MIN_ZOOM, MAX_ZOOM)
			State.Theme = (Data.Theme == "Dark" or Data.Theme == "Light") and Data.Theme or nil
			State.Sound = Data.Sound == true
		end
	end)
	return State
end

local function Save(Config, State)
	pcall(function()
		local Folder, Path = GetPath(Config)
		if not isfolder("WindUI") then
			makefolder("WindUI")
		end
		if not isfolder(Folder) then
			makefolder(Folder)
		end
		writefile(Path, HttpService:JSONEncode(State))
	end)
end

-- Theme to use before the window exists (intro, key system).
function SettingsModule.GetTheme(Config)
	if Config.Settings == false then
		return nil
	end
	local State = Load(Config)
	return State.Custom and State.Theme or nil
end

local function Text(Value, Size, Properties)
	local Label = New("TextLabel", {
		Text = Value,
		FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
		TextSize = Size,
		TextXAlignment = "Left",
		BackgroundTransparency = 1,
		ThemeTag = {
			TextColor3 = "Text",
		},
	})
	for Key, Item in next, Properties or {} do
		Label[Key] = Item
	end
	return Label
end

local function Button(Value, Size, Position, OnClick)
	local Object = New("TextButton", {
		Text = Value,
		FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
		TextSize = 14,
		Size = Size,
		Position = Position,
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 0.9,
		ThemeTag = {
			TextColor3 = "Text",
			BackgroundColor3 = "Text",
		},
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(0, 7),
		}),
	})
	Creator.AddSignal(Object.MouseButton1Click, OnClick)
	return Object
end

local function Row(Name, Order)
	return New("Frame", {
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundTransparency = 1,
		LayoutOrder = Order,
	}, {
		Text(Name, 15, { Size = UDim2.new(0.5, 0, 1, 0) }),
	})
end

local function Switch(Parent, Value, OnChange)
	local Knob = New("Frame", {
		Size = UDim2.new(0, 16, 0, 16),
		AnchorPoint = Vector2.new(0, 0.5),
		ThemeTag = {
			BackgroundColor3 = Value and "Background" or "Text",
		},
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(1, 0),
		}),
	})

	local Track = New("TextButton", {
		Text = "",
		Size = UDim2.new(0, 40, 0, 22),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		ThemeTag = {
			BackgroundColor3 = "Text",
		},
		Parent = Parent,
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(1, 0),
		}),
		Knob,
	})

	local function Render(Time)
		Tween(Track, Time, { BackgroundTransparency = Value and 0 or 0.82 }):Play()
		Tween(Knob, Time, { Position = UDim2.new(0, Value and 21 or 3, 0.5, 0) }):Play()
		Creator.SetThemeTag(Knob, { BackgroundColor3 = Value and "Background" or "Text" }, Time)
	end
	Render(0)

	Creator.AddSignal(Track.MouseButton1Click, function()
		Value = not Value
		Render(0.15)
		OnChange(Value)
	end)
end

function SettingsModule.new(Window, WindUI, Config)
	local Settings = {
		State = Load(Config),
		Dialog = nil,
	}

	local State = Settings.State
	local DefaultTheme = Config.Theme or "Dark"

	NotificationModule.SoundId = Config.NotificationSound or NotificationModule.SoundId

	function Settings:Apply()
		local Custom = State.Custom
		WindUI:SetTheme(Custom and State.Theme or DefaultTheme)
		Window:SetZoom(Custom and State.Zoom / 100 or 1)
		NotificationModule.SoundEnabled = Custom and State.Sound
	end

	local function Changed()
		Save(Config, State)
		Settings:Apply()
	end

	function Settings:Close()
		local Dialog = Settings.Dialog
		if Dialog then
			Settings.Dialog = nil
			Dialog:Close()
		end
	end

	function Settings:Open(Anchor)
		local Parent = WindUI.ScreenGui.Popups
		local Dialog = DialogModule.Create(true, "Popup", Window, WindUI, Parent)
		Settings.Dialog = Dialog

		local Container = Dialog.UIElements.MainContainer
		local Main = Dialog.UIElements.Main
		Main.AutomaticSize = "Y"
		Main.Size = UDim2.new(0, WIDTH, 0, 0)

		-- Drop down from the settings button, staying on screen.
		if Anchor then
			local Right = Anchor.AbsolutePosition.X + Anchor.AbsoluteSize.X - Parent.Parent.AbsolutePosition.X
			local Top = Anchor.AbsolutePosition.Y + Anchor.AbsoluteSize.Y + 8 - Parent.Parent.AbsolutePosition.Y
			local Screen = Parent.Parent.AbsoluteSize
			Container.AnchorPoint = Vector2.new(1, 0)
			Container.Position = UDim2.new(
				0,
				math.clamp(Right, WIDTH + 8, math.max(WIDTH + 8, Screen.X - 8)),
				0,
				math.clamp(Top, 8, math.max(8, Screen.Y - 260))
			)
		end

		local Options = New("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = "Y",
			BackgroundTransparency = 1,
			Visible = State.Custom,
			LayoutOrder = 3,
		}, {
			New("UIListLayout", {
				SortOrder = "LayoutOrder",
				Padding = UDim.new(0, 8),
			}),
			New("Frame", { -- divider
				Size = UDim2.new(1, 0, 0, 1),
				BackgroundTransparency = 0.82,
				LayoutOrder = 0,
				ThemeTag = {
					BackgroundColor3 = "Text",
				},
			}),
		})

		-- Zoom: [+] 100% [-]
		local ZoomRow = Row("Zoom", 1)
		local ZoomValue = Text(State.Zoom .. "%", 14, {
			Size = UDim2.new(0, 52, 1, 0),
			Position = UDim2.new(1, -28, 0, 0),
			AnchorPoint = Vector2.new(1, 0),
			TextXAlignment = "Center",
		})
		local function SetZoom(Value)
			State.Zoom = math.clamp(Value, MIN_ZOOM, MAX_ZOOM)
			ZoomValue.Text = State.Zoom .. "%"
			Changed()
		end
		Button("+", UDim2.new(0, 28, 0, 26), UDim2.new(1, -80, 0.5, 0), function()
			SetZoom(State.Zoom + ZOOM_STEP)
		end).Parent = ZoomRow
		ZoomValue.Parent = ZoomRow
		Button("-", UDim2.new(0, 28, 0, 26), UDim2.new(1, 0, 0.5, 0), function()
			SetZoom(State.Zoom - ZOOM_STEP)
		end).Parent = ZoomRow
		ZoomRow.Parent = Options

		-- Theme dropdown
		local ThemeRow = Row("Theme", 2)
		local ThemeList = New("Frame", {
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundTransparency = 1,
			Visible = false,
			LayoutOrder = 3,
		})
		local ThemeButton
		local function CurrentTheme()
			return State.Theme or DefaultTheme
		end
		ThemeButton = Button(CurrentTheme() .. "  v", UDim2.new(0, 108, 0, 26), UDim2.new(1, 0, 0.5, 0), function()
			ThemeList.Visible = not ThemeList.Visible
		end)
		ThemeButton.Parent = ThemeRow

		for Index, Name in next, { "Dark", "Light" } do
			local Option = Button(Name, UDim2.new(0.5, -4, 1, 0), UDim2.new(Index * 0.5, Index == 1 and -4 or 0, 0.5, 0), function()
				State.Theme = Name
				ThemeButton.Text = Name .. "  v"
				ThemeList.Visible = false
				Changed()
			end)
			Option.Parent = ThemeList
		end
		ThemeRow.Parent = Options
		ThemeList.Parent = Options

		local SoundRow = Row("Notification sound", 4)
		SoundRow:FindFirstChildOfClass("TextLabel").Size = UDim2.new(1, -48, 1, 0)
		Switch(SoundRow, State.Sound, function(Value)
			State.Sound = Value
			Changed()
			if Value then
				NotificationModule.PlaySound()
			end
		end)
		SoundRow.Parent = Options

		local CustomRow = Row("Custom settings", 2)
		CustomRow:FindFirstChildOfClass("TextLabel").Size = UDim2.new(1, -48, 1, 0)
		Switch(CustomRow, State.Custom, function(Value)
			State.Custom = Value
			Options.Visible = Value
			Changed()
		end)

		local Header = New("Frame", {
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			LayoutOrder = 1,
		}, {
			Text("Settings", 18, {
				Size = UDim2.new(1, -30, 1, 0),
				FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold),
			}),
		})
		Button("x", UDim2.new(0, 24, 0, 24), UDim2.new(1, 0, 0.5, 0), function()
			Settings:Close()
		end).Parent = Header

		New("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = "Y",
			BackgroundTransparency = 1,
			Parent = Main,
		}, {
			New("UIListLayout", {
				SortOrder = "LayoutOrder",
				Padding = UDim.new(0, 8),
			}),
			New("UIPadding", {
				PaddingTop = UDim.new(0, 14),
				PaddingBottom = UDim.new(0, 14),
				PaddingLeft = UDim.new(0, 14),
				PaddingRight = UDim.new(0, 14),
			}),
			Header,
			CustomRow,
			Options,
		})

		local Scale = New("UIScale", {
			Scale = 0.92,
			Parent = Container,
		})
		Dialog:Open()
		Tween(Scale, 0.3, { Scale = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
	end

	function Settings:Toggle(Anchor)
		if Settings.Dialog then
			Settings:Close()
		else
			Settings:Open(Anchor)
		end
	end

	return Settings
end

return SettingsModule
