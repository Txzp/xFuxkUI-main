-- Based on Footagesus/Icons (Main-v2.lua). The difference: each icon pack is
-- downloaded only when an icon from it is first needed, and is cached on disk.

local cloneref = (cloneref or clonereference or function(instance)
	return instance
end)

local BASE_URL = "https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/"
local CACHE_FOLDER = "WindUI/Temp/assets"
local CACHE_LIFETIME = 7 * 24 * 60 * 60

local PACKS = {
	lucide = true,
	solar = true,
	craft = true,
	geist = true,
	sfsymbols = true,
	gravity = true,
}

local IconModule = {
	IconsType = "lucide",

	New = nil,
	IconThemeTag = nil,

	-- Filled on demand by LoadPack.
	Icons = {},
}

local function Compile(Source)
	local Pack = loadstring(Source)()
	assert(type(Pack) == "table", "invalid icon pack")
	return Pack
end

local function ReadCache(Path, AllowExpired)
	local Success, Pack = pcall(function()
		if not isfile(Path) then
			return nil
		end
		if not AllowExpired then
			local SavedAt = tonumber(readfile(Path .. ".time"))
			if not SavedAt or os.time() - SavedAt > CACHE_LIFETIME then
				return nil
			end
		end
		return Compile(readfile(Path))
	end)
	return Success and Pack or nil
end

local function WriteCache(Path, Source)
	pcall(function()
		for _, Folder in next, { "WindUI", "WindUI/Temp", CACHE_FOLDER } do
			if not isfolder(Folder) then
				makefolder(Folder)
			end
		end
		writefile(Path, Source)
		writefile(Path .. ".time", tostring(os.time()))
	end)
end

local FailedPacks = {}

local function LoadPack(Name)
	if IconModule.Icons[Name] or not PACKS[Name] or FailedPacks[Name] then
		return IconModule.Icons[Name]
	end

	local Path = CACHE_FOLDER .. "/.IconPack-" .. Name .. ".lua"
	local Pack = ReadCache(Path, false)

	if not Pack then
		local Success, Result = pcall(function()
			local Source = game:HttpGet(BASE_URL .. Name .. "/dist/Icons.lua")
			local Downloaded = Compile(Source)
			WriteCache(Path, Source)
			return Downloaded
		end)

		if Success then
			Pack = Result
		else
			-- An old copy is better than no icons.
			Pack = ReadCache(Path, true)
			if not Pack then
				FailedPacks[Name] = true
				warn("[ WindUI.Icons ] Failed to load the '" .. Name .. "' icon pack: " .. tostring(Result))
			end
		end
	end

	-- Another thread may have finished first; keep its table and any AddIcons data.
	IconModule.Icons[Name] = IconModule.Icons[Name] or Pack
	return IconModule.Icons[Name]
end

local function parseIconString(iconString)
	if type(iconString) == "string" then
		local splitIndex = iconString:find(":")
		if splitIndex then
			local iconType = iconString:sub(1, splitIndex - 1)
			local iconName = iconString:sub(splitIndex + 1)
			return iconType, iconName
		end
	end
	return nil, iconString
end

function IconModule.AddIcons(packName, iconsData)
	if type(packName) ~= "string" or type(iconsData) ~= "table" then
		error("AddIcons: packName must be string, iconsData must be table")
		return
	end

	if not LoadPack(packName) then
		IconModule.Icons[packName] = {
			Icons = {},
			Spritesheets = {},
		}
	end

	for iconName, iconValue in pairs(iconsData) do
		if type(iconValue) == "number" or (type(iconValue) == "string" and iconValue:match("^rbxassetid://")) then
			local imageId = iconValue
			if type(iconValue) == "number" then
				imageId = "rbxassetid://" .. tostring(iconValue)
			end

			IconModule.Icons[packName].Icons[iconName] = {
				Image = imageId,
				ImageRectSize = Vector2.new(0, 0),
				ImageRectPosition = Vector2.new(0, 0),
				Parts = nil,
			}
			IconModule.Icons[packName].Spritesheets[imageId] = imageId
		elseif type(iconValue) == "table" then
			if iconValue.Image and iconValue.ImageRectSize and iconValue.ImageRectPosition then
				local imageId = iconValue.Image
				if type(imageId) == "number" then
					imageId = "rbxassetid://" .. tostring(imageId)
				end

				IconModule.Icons[packName].Icons[iconName] = {
					Image = imageId,
					ImageRectSize = iconValue.ImageRectSize,
					ImageRectPosition = iconValue.ImageRectPosition,
					Parts = iconValue.Parts,
				}

				if not IconModule.Icons[packName].Spritesheets[imageId] then
					IconModule.Icons[packName].Spritesheets[imageId] = imageId
				end
			else
				warn("AddIcons: Invalid spritesheet data format for icon '" .. iconName .. "'")
			end
		else
			warn("AddIcons: Unsupported data type for icon '" .. iconName .. "': " .. type(iconValue))
		end
	end
end

function IconModule.SetIconsType(iconType)
	IconModule.IconsType = iconType
end

function IconModule.Init(New, IconThemeTag)
	IconModule.New = New
	IconModule.IconThemeTag = IconThemeTag

	return IconModule
end

function IconModule.Icon(Icon, Type, DefaultFormat)
	DefaultFormat = DefaultFormat ~= false
	local iconType, iconName = parseIconString(Icon)

	local targetType = iconType or Type or IconModule.IconsType
	local targetName = iconName

	local iconSet = LoadPack(targetType)

	-- If a pack could not be downloaded, show a placeholder instead of erroring.
	if not iconSet and FailedPacks[targetType] then
		local placeholder = "rbxasset://textures/ui/GuiImagePlaceholder.png"
		return DefaultFormat
				and {
					placeholder,
					{ ImageRectSize = Vector2.new(0, 0), ImageRectPosition = Vector2.new(0, 0) },
				}
			or placeholder
	end

	if iconSet and iconSet.Icons and iconSet.Icons[targetName] then
		return {
			iconSet.Spritesheets[tostring(iconSet.Icons[targetName].Image)],
			iconSet.Icons[targetName],
		}
	elseif iconSet and iconSet[targetName] and string.find(iconSet[targetName], "rbxassetid://") then
		return DefaultFormat
				and {
					iconSet[targetName],
					{ ImageRectSize = Vector2.new(0, 0), ImageRectPosition = Vector2.new(0, 0) },
				}
			or iconSet[targetName]
	end
	return nil
end

function IconModule.GetIcon(Icon, Type)
	return IconModule.Icon(Icon, Type, false)
end

function IconModule.Icon2(Icon, Type, DefaultFormat)
	return IconModule.Icon(Icon, Type, true)
end

function IconModule.Image(IconConfig)
	local Icon = {
		Icon = IconConfig.Icon or nil,
		Type = IconConfig.Type,
		Colors = IconConfig.Colors or { (IconModule.IconThemeTag or Color3.new(1, 1, 1)), Color3.new(1, 1, 1) },
		Size = IconConfig.Size or UDim2.new(0, 24, 0, 24),

		IconFrame = nil,
	}

	local Colors = {}

	for _, color in next, Icon.Colors do
		Colors[_] = {
			ThemeTag = typeof(color) == "string" and color,
			Color = typeof(color) == "Color3" and color,
		}
	end

	local IconLabel = IconModule.Icon2(Icon.Icon, Icon.Type)
	local isrbxassetid = typeof(IconLabel) == "string" and string.find(IconLabel, "rbxassetid://")

	if IconModule.New then
		local New = IconModule.New

		local IconFrame = New("ImageLabel", {
			Size = Icon.Size,
			BackgroundTransparency = 1,
			ImageColor3 = Colors[1].Color or nil,
			ThemeTag = Colors[1].ThemeTag and {
				ImageColor3 = Colors[1].ThemeTag,
			},
			Image = isrbxassetid and IconLabel or IconLabel[1],
			ImageRectSize = isrbxassetid and nil or IconLabel[2].ImageRectSize,
			ImageRectOffset = isrbxassetid and nil or IconLabel[2].ImageRectPosition,
		})

		if not isrbxassetid and IconLabel[2].Parts then
			for _, part in next, IconLabel[2].Parts do
				local IconPartLabel = IconModule.Icon(part, Icon.Type)

				local IconPart = New("ImageLabel", {
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					ImageColor3 = Colors[1 + _].Color or nil,
					ThemeTag = Colors[1 + _].ThemeTag and {
						ImageColor3 = Colors[1 + _].ThemeTag,
					},
					Image = IconPartLabel[1],
					ImageRectSize = IconPartLabel[2].ImageRectSize,
					ImageRectOffset = IconPartLabel[2].ImageRectPosition,
					Parent = IconFrame,
				})
			end
		end

		Icon.IconFrame = IconFrame
	else
		local IconFrame = Instance.new("ImageLabel")
		IconFrame.Size = Icon.Size
		IconFrame.BackgroundTransparency = 1
		IconFrame.ImageColor3 = Colors[1].Color
		IconFrame.Image = isrbxassetid and IconLabel or IconLabel[1]
		IconFrame.ImageRectSize = isrbxassetid and nil or IconLabel[2].ImageRectSize
		IconFrame.ImageRectOffset = isrbxassetid and nil or IconLabel[2].ImageRectPosition

		if not isrbxassetid and IconLabel[2].Parts then
			for _, part in next, IconLabel[2].Parts do
				local IconPartLabel = IconModule.Icon(part, Icon.Type)

				local IconPart = Instance.New("ImageLabel")
				IconPart.Size = UDim2.new(1, 0, 1, 0)
				IconPart.BackgroundTransparency = 1
				IconPart.ImageColor3 = Colors[1 + _].Color
				IconPart.Image = IconPartLabel[1]
				IconPart.ImageRectSize = IconPartLabel[2].ImageRectSize
				IconPart.ImageRectOffset = IconPartLabel[2].ImageRectPosition
				IconPart.Parent = IconFrame
			end
		end

		Icon.IconFrame = IconFrame
	end

	return Icon
end

-- The default pack is needed by the interface itself.
assert(LoadPack("lucide"), "default icon pack unavailable")

return IconModule
