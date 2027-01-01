local Creator = require("src/modules/Creator")
local New = Creator.New
local Tween = Creator.Tween

local NotificationModule = {
    Size = UDim2.new(0,300,1,-100-56),
    SizeLower = UDim2.new(0,300,1,-56),
    UICorner = 18,
    UIPadding = 14,
    --ButtonPadding = 9,
    Holder = nil,
    NotificationIndex = 0,
    Notifications = {},
    SoundEnabled = false,
    SoundId = nil, -- a script can set its own with Config.NotificationSound
}

local Sound
local ChimeId

-- Roblox ships almost no built-in sounds, so the chime is generated once and
-- loaded as a local asset.
local function GetChime()
    if ChimeId then
        return ChimeId
    end
    ChimeId = "rbxasset://sounds/volume_slider.ogg" -- fallback
    pcall(function()
        local GetAsset = getcustomasset or getsynasset
        local Rate, Length = 22050, 0.42
        local function Number(Value, Bytes)
            local Result = {}
            for Index = 1, Bytes do
                Result[Index] = string.char(Value % 256)
                Value = math.floor(Value / 256)
            end
            return table.concat(Result)
        end

        local Samples = {}
        for Index = 0, math.floor(Rate * Length) - 1 do
            local Time = Index / Rate
            local Value = 0
            -- Two short notes: A5 then E6.
            for _, Note in next, { { 880, 0 }, { 1318.5, 0.09 } } do
                local Since = Time - Note[2]
                if Since >= 0 then
                    local Envelope = math.min(Since / 0.005, 1) * math.exp(-Since * 11)
                    Value = Value + math.sin(2 * math.pi * Note[1] * Since) * Envelope * 0.4
                end
            end
            Samples[#Samples + 1] = Number(math.floor(math.clamp(Value, -1, 1) * 32767) % 65536, 2)
        end
        local Data = table.concat(Samples)

        if not isfolder("WindUI") then
            makefolder("WindUI")
        end
        writefile("WindUI/.notification.wav", "RIFF" .. Number(36 + #Data, 4) .. "WAVEfmt "
            .. Number(16, 4) .. Number(1, 2) .. Number(1, 2) .. Number(Rate, 4) .. Number(Rate * 2, 4)
            .. Number(2, 2) .. Number(16, 2) .. "data" .. Number(#Data, 4) .. Data)
        ChimeId = GetAsset("WindUI/.notification.wav")
    end)
    return ChimeId
end

function NotificationModule.PlaySound()
    pcall(function()
        if not Sound then
            Sound = Instance.new("Sound")
            Sound.Name = "WindUI/Notification"
            Sound.Volume = 1
            Sound.Parent = game:GetService("SoundService")
        end
        Sound.SoundId = NotificationModule.SoundId or GetChime()
        Sound.TimePosition = 0
        Sound:Play()
    end)
end

function NotificationModule.Init(Parent)
    local NotModule = {
        Lower = false
    }
    
    function NotModule.SetLower(val)
        NotModule.Lower = val
        NotModule.Frame.Size = val and NotificationModule.SizeLower or NotificationModule.Size
    end
    
    NotModule.Frame = New("Frame", {
        Position = UDim2.new(1,-116/4,0,56),
        AnchorPoint = Vector2.new(1,0),
        Size = NotificationModule.Size ,
        Parent = Parent,
        BackgroundTransparency = 1,
        --[[ScrollingDirection = "Y",
        ScrollBarThickness = 0,
        CanvasSize = UDim2.new(0,0,0,0),
        AutomaticCanvasSize = "Y",--]]
    }, {
        New("UIListLayout", {
            HorizontalAlignment = "Center",
			SortOrder = "LayoutOrder",
			VerticalAlignment = "Bottom",
			Padding = UDim.new(0, 8),
        }),
        New("UIPadding", {
            PaddingBottom = UDim.new(0,116/4)
        })
    })
    return NotModule
end

function NotificationModule.New(Config)
    local Notification = {
        Title = Config.Title or "Notification",
        Content = Config.Content or nil,
        Icon = Config.Icon or nil,
        IconThemed = Config.IconThemed,
        Background = Config.Background,
        BackgroundImageTransparency = Config.BackgroundImageTransparency,
        Duration = Config.Duration or 5,
        Buttons = Config.Buttons or {},
        CanClose = Config.CanClose ~= false,
        UIElements = {},
        Closed = false,
    }
    --[[if Notification.CanClose == nil then
        Notification.CanClose = true
    end--]]
    if NotificationModule.SoundEnabled then
        NotificationModule.PlaySound()
    end
    NotificationModule.NotificationIndex = NotificationModule.NotificationIndex + 1
    NotificationModule.Notifications[NotificationModule.NotificationIndex] = Notification
    
    -- local UIStroke = New("UIStroke", {
    --     ThemeTag = {
    --         Color = "Text"
    --     },
    --     Transparency = 1, -- - .9
    --     Thickness = .6,
    -- })
    
    local Icon

    if Notification.Icon then
        -- if Creator.Icon(Notification.Icon) and Creator.Icon(Notification.Icon)[2] then
        --     Icon = New("ImageLabel", {
        --         Size = UDim2.new(0,26,0,26),
        --         Position = UDim2.new(0,NotificationModule.UIPadding,0,NotificationModule.UIPadding),
        --         BackgroundTransparency = 1,
        --         Image = Creator.Icon(Notification.Icon)[1],
        --         ImageRectSize = Creator.Icon(Notification.Icon)[2].ImageRectSize,
        --         ImageRectOffset = Creator.Icon(Notification.Icon)[2].ImageRectPosition,
        --         ThemeTag = {
        --             ImageColor3 = "Text"
        --         }
        --     })
        -- elseif string.find(Notification.Icon, "rbxassetid") then
        --     Icon = New("ImageLabel", {
        --         Size = UDim2.new(0,26,0,26),
        --         BackgroundTransparency = 1,
        --         Position = UDim2.new(0,NotificationModule.UIPadding,0,NotificationModule.UIPadding),
        --         Image = Notification.Icon
        --     })
        -- end
        
        Icon = Creator.Image(
            Notification.Icon,
            Notification.Title .. ":" .. Notification.Icon,
            0,
            Config.Window,
            "Notification",
            Notification.IconThemed
        )
        Icon.Size = UDim2.new(0,26,0,26)
        Icon.Position = UDim2.new(0,NotificationModule.UIPadding,0,NotificationModule.UIPadding)
        -- Icon.LayoutOrder = -1
    end
    
    local CloseButton
    if Notification.CanClose then
        CloseButton = New("ImageButton", {
            Image = Creator.Icon("x")[1],
            ImageRectSize = Creator.Icon("x")[2].ImageRectSize,
            ImageRectOffset = Creator.Icon("x")[2].ImageRectPosition,
            BackgroundTransparency = 1,
            Size = UDim2.new(0,16,0,16),
            Position = UDim2.new(1,-NotificationModule.UIPadding,0,NotificationModule.UIPadding),
            AnchorPoint = Vector2.new(1,0),
            ThemeTag = {
                ImageColor3 = "Text"
            },
            ImageTransparency = .4,
        }, {
            New("UIScale", {
                Scale = 1,
            }),
            New("TextButton", {
                Size = UDim2.new(1,8,1,8),
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5,0.5),
                Position = UDim2.new(0.5,0,0.5,0),
                Text = "",
            })
        })
    end
    
    local DurationStroke = New("UIStroke", {
        ThemeTag = {
            Color = "NotificationAccent",
        },
        Transparency = .9,
        Thickness = .75,
    })
    local DurationTrack = New("Frame", {
        Name = "DurationTrack",
        AnchorPoint = Vector2.new(0,1),
        -- Sits on the bottom edge, inset so it clears the rounded corners.
        Position = UDim2.new(0,NotificationModule.UICorner,1,-1),
        Size = UDim2.new(1,-NotificationModule.UICorner*2,0,3),
        ThemeTag = {
            BackgroundColor3 = "NotificationAccent",
        },
        BackgroundTransparency = .9,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, {
        New("UICorner", {
            CornerRadius = UDim.new(1,0),
        }),
        New("Frame", {
            Name = "Bar",
            Size = UDim2.new(1,0,1,0),
            ThemeTag = {
                BackgroundColor3 = "NotificationAccent",
            },
            BackgroundTransparency = .12,
            BorderSizePixel = 0,
        }, {
            New("UICorner", {
                CornerRadius = UDim.new(1,0),
            }),
        }),
        DurationStroke,
    })
    local DurationBar = DurationTrack.Bar
    
    local TextContainer = New("Frame", {
        Size = UDim2.new(1,
            Notification.Icon and -28-NotificationModule.UIPadding or 0,
            1,0),
        Position = UDim2.new(1,0,0,0),
        AnchorPoint = Vector2.new(1,0),
        BackgroundTransparency = 1,
        AutomaticSize = "Y",
    }, {
        New("UIPadding", {
            PaddingTop = UDim.new(0,NotificationModule.UIPadding),
            PaddingLeft = UDim.new(0,NotificationModule.UIPadding),
            PaddingRight = UDim.new(0,NotificationModule.UIPadding),
            PaddingBottom = UDim.new(0,NotificationModule.UIPadding),
        }),
        New("TextLabel", {
            AutomaticSize = "Y",
            Size = UDim2.new(1,-30-NotificationModule.UIPadding,0,0),
            TextWrapped = true,
            TextXAlignment = "Left",
            RichText = true,
            BackgroundTransparency = 1,
            TextSize = 18,
            ThemeTag = {
                TextColor3 = "NotificationTitle",
                TextTransparency = "NotificationTitleTransparency",
            },
            Text = Notification.Title,
            FontFace = Font.new(Creator.Font, Enum.FontWeight.SemiBold)
        }),
        New("UIListLayout", {
            Padding = UDim.new(0,NotificationModule.UIPadding/3)
        })
    })
    
    if Notification.Content then
        New("TextLabel", {
            AutomaticSize = "Y",
            Size = UDim2.new(1,0,0,0),
            TextWrapped = true,
            TextXAlignment = "Left",
            RichText = true,
            BackgroundTransparency = 1,
            --TextTransparency = .4,
            TextSize = 15,
            ThemeTag = {
                TextColor3 = "NotificationContent",
                TextTransparency = "NotificationContentTransparency",
            },
            Text = Notification.Content,
            FontFace = Font.new(Creator.Font, Enum.FontWeight.Medium),
            Parent = TextContainer
        })
    end
    
    
    local Main = Creator.NewRoundFrame(NotificationModule.UICorner, "Squircle", {
        Size = UDim2.new(1,0,0,0),
        Position = UDim2.new(1.08,0,1,0),
        AnchorPoint = Vector2.new(0,1),
        AutomaticSize = "Y",
        ImageTransparency = 1,
        ThemeTag = {
            ImageColor3 = "Notification"
        },
        --ZIndex = 20
    }, {
        Creator.NewRoundFrame(NotificationModule.UICorner, "Glass-1", {
            Size = UDim2.new(1,0,1,0),
            ThemeTag = {
                ImageColor3 = "NotificationBorder",
                ImageTransparency = "NotificationBorderTransparency",
            },
        }),
        New("ImageLabel", {
            Name = "Background",
            Image = Notification.Background,
            BackgroundTransparency = 1,
            Size = UDim2.new(1,0,1,0),
            ScaleType = "Crop",
            ImageTransparency = Notification.BackgroundImageTransparency
            --ZIndex = 19,
        }, {
            New("UICorner", {
                CornerRadius = UDim.new(0,NotificationModule.UICorner),
            })
        }),
        
        TextContainer,
        Icon, CloseButton,
        New("UIScale", {
            Name = "AnimationScale",
            Scale = .94,
        }),
        DurationTrack,
    })
    local MainScale = Main.AnimationScale

    local MainContainer = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1,0,0,0),
        Parent = Config.Holder
    }, {
        Main
    })
    
    function Notification:Close()
        if not Notification.Closed then
            Notification.Closed = true
            Tween(MainContainer, 0.32, {Size = UDim2.new(1,0,0,0)}, Enum.EasingStyle.Quint, Enum.EasingDirection.In):Play()
            Tween(Main, 0.32, {
                Position = UDim2.new(1.08,0,1,0),
                ImageTransparency = 1,
            }, Enum.EasingStyle.Quint, Enum.EasingDirection.In):Play()
            Tween(MainScale, 0.32, {Scale = .92}, Enum.EasingStyle.Back, Enum.EasingDirection.In):Play()
            Tween(DurationTrack, 0.24, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In):Play()
            Tween(DurationBar, 0.24, {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In):Play()
            Tween(DurationStroke, 0.24, {Transparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In):Play()
            task.wait(.34)
            MainContainer:Destroy()
        end
    end
    
    task.spawn(function()
        task.wait()
        Tween(MainContainer, 0.48, {Size = UDim2.new(
            1,
            0,
            0,
            Main.AbsoluteSize.Y
        )}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
        Tween(Main, 0.48, {
            Position = UDim2.new(0,0,1,0),
            ImageTransparency = .05,
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
        Tween(MainScale, 0.55, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
        if Notification.Duration then
            Tween(DurationBar, Notification.Duration, {Size = UDim2.new(0,0,1,0)}, Enum.EasingStyle.Linear,Enum.EasingDirection.InOut):Play()
            task.wait(Notification.Duration)
            Notification:Close()
        end
    end)
    
    if CloseButton then
        local CloseScale = CloseButton.UIScale
        Creator.AddSignal(CloseButton.MouseEnter, function()
            Tween(CloseButton, 0.2, {Rotation = 45}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
            Tween(CloseScale, 0.2, {Scale = 1.15}, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()
            Tween(CloseButton, 0.15, {ImageTransparency = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
        end)
        Creator.AddSignal(CloseButton.MouseLeave, function()
            Tween(CloseButton, 0.2, {Rotation = 0}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
            Tween(CloseScale, 0.2, {Scale = 1}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out):Play()
            Tween(CloseButton, 0.15, {ImageTransparency = .4}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out):Play()
        end)
        Creator.AddSignal(CloseButton.TextButton.MouseButton1Click, function()
            Notification:Close()
        end)
    end
    
    --Tween():Play()
    return Notification
end

return NotificationModule
