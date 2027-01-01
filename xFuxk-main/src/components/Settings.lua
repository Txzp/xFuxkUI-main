local Creator = require("../modules/Creator")
local New = Creator.New
local Tween = Creator.Tween

local cloneref = (cloneref or clonereference or function(instance)
	return instance
end)

local HttpService = cloneref(game:GetService("HttpService"))

local UserInputService = cloneref(game:GetService("UserInputService"))

local Strings = require("../modules/Strings")
local Translator = require("../modules/Translator")
local DialogModule = require("./window/Dialog")
local NotificationModule = require("./Notification")

local SettingsModule = {}

local WIDTH = 250
local MIN_ZOOM, MAX_ZOOM, ZOOM_STEP = 50, 150, 10
local MIN_OPACITY, MAX_OPACITY, OPACITY_STEP = 50, 100, 10

local function GetPath(Config)
	local Name = tostring(Config.Folder or Config.Title or "UI Library"):gsub("[^%w%-_ ]", "_")
	return "WindUI/" .. Name, "WindUI/" .. Name .. "/.hub-settings.json"
end

local function Load(Config)
	local State = { Custom = false, Zoom = 100, Opacity = 100, Theme = nil, Language = nil, Sound = false }
	pcall(function()
		local _, Path = GetPath(Config)
		if isfile(Path) then
			local Data = HttpService:JSONDecode(readfile(Path))
			State.Custom = Data.Custom == true
			State.Zoom = math.clamp(tonumber(Data.Zoom) or 100, MIN_ZOOM, MAX_ZOOM)
			State.Theme = (Data.Theme == "Dark" or Data.Theme == "Light") and Data.Theme or nil
			State.Sound = Data.Sound == true
			State.Opacity = math.clamp(tonumber(Data.Opacity) or 100, MIN_OPACITY, MAX_OPACITY)
			for _, Language in next, Strings.Languages do
				if Data.Language == Language.Code then
					State.Language = Language.Code
				end
			end
			State.X, State.Y = tonumber(Data.X), tonumber(Data.Y) -- panel position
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

-- Also sets the library language early, so the intro is already translated.
function SettingsModule.GetLoadingText(Config)
	if Config.Settings ~= false then
		local State = Load(Config)
		Strings.Language = State.Custom and State.Language or "en"
	end
	return Strings.Get("Loading...")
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

local function TranslatedRow(Key, Order)
	local Frame = Row(Key, Order)
	Strings.Bind(Frame:FindFirstChildOfClass("TextLabel"), Key)
	return Frame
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

	local ScriptLanguage = Creator.Language
	local AppliedLanguage

	Translator.Custom = Config.Translations or {}
	Translator.Auto = Config.AutoTranslate ~= false
	Translator.Skip = {}
	for _, Value in next, { Config.Title, Config.Author } do
		Translator.Skip[Value] = true
	end

	-- Separate from Apply: a newly picked language waits for Restart or the next run.
	function Settings:ApplyLanguage()
		local Language = State.Custom and State.Language or nil
		if Language == AppliedLanguage then
			return
		end
		AppliedLanguage = Language
		Strings.Set(Language or "en")
		WindUI:SetLanguage(Language or ScriptLanguage)
		Creator.Language = Language or ScriptLanguage
		Translator.Set(Language, { WindUI.ScreenGui, WindUI.NotificationGui, WindUI.DropdownGui, WindUI.TooltipGui })
	end

	local function AskRestart()
		Settings:Close()
		Window:Dialog({
			Title = Strings.Get("Change language"),
			Content = Strings.Get("LanguageContent"),
			Buttons = {
				{ Title = Strings.Get("Later"), Variant = "Secondary" },
				{
					Title = Strings.Get("Restart"),
					Variant = "Primary",
					Callback = function()
						-- A script that can rebuild itself passes Config.OnRestart.
						if Config.OnRestart then
							Window:Destroy()
							Config.OnRestart()
						else
							Settings:ApplyLanguage()
						end
					end,
				},
			},
		})
	end

	function Settings:Apply()
		local Custom = State.Custom
		WindUI:SetTheme(Custom and State.Theme or DefaultTheme)
		Window:SetZoom(Custom and State.Zoom / 100 or 1)
		Window:SetOpacity(Custom and State.Opacity / 100 or 1)
		NotificationModule.SoundEnabled = Custom and State.Sound
	end

	local function Changed()
		Save(Config, State)
		Settings:Apply()
	end

	local DragSignals = {}
	local function StopDrag()
		for _, Signal in next, DragSignals do
			Signal:Disconnect()
		end
		table.clear(DragSignals)
	end

	-- Drag the panel by its header; it reopens where it was left.
	local function MakeDraggable(Container, Handle, Screen)
		local Start, Origin
		table.insert(DragSignals, Handle.InputBegan:Connect(function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				Start, Origin = Input.Position, Container.Position
			end
		end))
		table.insert(DragSignals, UserInputService.InputChanged:Connect(function(Input)
			if
				Start
				and (
					Input.UserInputType == Enum.UserInputType.MouseMovement
					or Input.UserInputType == Enum.UserInputType.Touch
				)
			then
				local Delta = Input.Position - Start
				local Size = Screen.AbsoluteSize
				State.X = math.clamp(Origin.X.Offset + Delta.X, WIDTH, math.max(WIDTH, Size.X))
				State.Y = math.clamp(Origin.Y.Offset + Delta.Y, 0, math.max(0, Size.Y - 60))
				Container.Position = UDim2.new(0, State.X, 0, State.Y)
			end
		end))
		table.insert(DragSignals, UserInputService.InputEnded:Connect(function(Input)
			if
				Start
				and (
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				)
			then
				Start = nil
				Save(Config, State)
			end
		end))
	end

	function Settings:Close()
		StopDrag()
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
		if State.X and State.Y then
			local Screen = Parent.Parent.AbsoluteSize
			Container.AnchorPoint = Vector2.new(1, 0)
			Container.Position = UDim2.new(
				0,
				math.clamp(State.X, WIDTH, math.max(WIDTH, Screen.X)),
				0,
				math.clamp(State.Y, 0, math.max(0, Screen.Y - 60))
			)
		elseif Anchor then
			local Right = Anchor.AbsolutePosition.X + Anchor.AbsoluteSize.X - Parent.Parent.AbsolutePosition.X
			local Top = Anchor.AbsolutePosition.Y + Anchor.AbsoluteSize.Y + 8 - Parent.Parent.AbsolutePosition.Y
			local Screen = Parent.Parent.AbsoluteSize
			Container.AnchorPoint = Vector2.new(1, 0)
			Container.Position = UDim2.new(
				0,
				math.clamp(Right, WIDTH + 8, math.max(WIDTH + 8, Screen.X - 8)),
				0,
				math.clamp(Top, 8, math.max(8, Screen.Y - 380))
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

		-- Steppers: [+] 100% [-]
		local function Stepper(Key, Order, Field, Min, Max, Step)
			local Frame = TranslatedRow(Key, Order)
			local Value = Text(State[Field] .. "%", 14, {
				Size = UDim2.new(0, 52, 1, 0),
				Position = UDim2.new(1, -28, 0, 0),
				AnchorPoint = Vector2.new(1, 0),
				TextXAlignment = "Center",
			})
			local function Set(New)
				State[Field] = math.clamp(New, Min, Max)
				Value.Text = State[Field] .. "%"
				Changed()
			end
			Button("+", UDim2.new(0, 28, 0, 26), UDim2.new(1, -80, 0.5, 0), function()
				Set(State[Field] + Step)
			end).Parent = Frame
			Value.Parent = Frame
			Button("-", UDim2.new(0, 28, 0, 26), UDim2.new(1, 0, 0.5, 0), function()
				Set(State[Field] - Step)
			end).Parent = Frame
			Frame.Parent = Options
		end
		Stepper("Zoom", 1, "Zoom", MIN_ZOOM, MAX_ZOOM, ZOOM_STEP)
		Stepper("Transparency", 2, "Opacity", MIN_OPACITY, MAX_OPACITY, OPACITY_STEP)

		-- Dropdowns: a button that unfolds its choices below the row.
		local Lists = {}
		local function Choices(Key, Order, Items, Field, Default, OnPick)
			local Frame = TranslatedRow(Key, Order)
			local List = New("Frame", {
				Size = UDim2.new(1, 0, 0, #Items * 30 - 4),
				BackgroundTransparency = 1,
				Visible = false,
				LayoutOrder = Order + 1,
			}, {
				New("UIListLayout", {
					SortOrder = "LayoutOrder",
					Padding = UDim.new(0, 4),
				}),
			})
			table.insert(Lists, List)

			local Selected
			Selected = Button("", UDim2.new(0, 108, 0, 26), UDim2.new(1, 0, 0.5, 0), function()
				local Show = not List.Visible
				for _, Other in next, Lists do
					Other.Visible = false
				end
				List.Visible = Show
			end)
			Selected.Parent = Frame

			local function Show(Value)
				for _, Item in next, Items do
					if Item[1] == Value then
						Strings.Bind(Selected, Item[2], "  v")
					end
				end
			end
			Selected.Text = tostring(State[Field] or Default) .. "  v" -- themes added by the script
			Show(State[Field] or Default)

			for Index, Item in next, Items do
				local Option = Button("", UDim2.new(1, 0, 0, 26), UDim2.new(1, 0, 0, 13), function()
					State[Field] = Item[1]
					Show(Item[1])
					List.Visible = false
					Changed()
					if OnPick then
						OnPick(Item[1])
					end
				end)
				Strings.Bind(Option, Item[2])
				Option.LayoutOrder = Index
				Option.Parent = List
			end
			Frame.Parent = Options
			List.Parent = Options
		end

		Choices("Theme", 3, { { "Dark", "Dark" }, { "Light", "Light" } }, "Theme", DefaultTheme)
		local Languages = {}
		for _, Language in next, Strings.Languages do
			table.insert(Languages, { Language.Code, Language.Name })
		end
		Choices("Language", 5, Languages, "Language", "en", function(Code)
			if Code ~= (AppliedLanguage or "en") then
				AskRestart()
			end
		end)

		local SoundRow = TranslatedRow("Notification sound", 7)
		SoundRow:FindFirstChildOfClass("TextLabel").Size = UDim2.new(1, -48, 1, 0)
		Switch(SoundRow, State.Sound, function(Value)
			State.Sound = Value
			Changed()
			if Value then
				NotificationModule.PlaySound()
			end
		end)
		SoundRow.Parent = Options

		local CustomRow = TranslatedRow("Custom settings", 2)
		CustomRow:FindFirstChildOfClass("TextLabel").Size = UDim2.new(1, -48, 1, 0)
		Switch(CustomRow, State.Custom, function(Value)
			State.Custom = Value
			Options.Visible = Value
			Changed()
			Settings:ApplyLanguage()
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
		local Title = Header:FindFirstChildOfClass("TextLabel")
		Strings.Bind(Title, "Settings")
		Title.Active = true
		MakeDraggable(Container, Title, Parent.Parent)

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
