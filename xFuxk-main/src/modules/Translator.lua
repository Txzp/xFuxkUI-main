-- Translates every text the hub shows, including the script's own. Texts come from
-- the script's Config.Translations first, then from Google Translate (cached).
-- Player names and anything typed by the user are never sent.
local cloneref = (cloneref or clonereference or function(instance)
	return instance
end)

local HttpService = cloneref(game:GetService("HttpService"))
local Players = cloneref(game:GetService("Players"))

local Strings = require("./Strings")

local Translator = {
	Language = nil, -- nil shows the script's original texts
	Auto = true,
	Custom = {}, -- { es = { ["Original"] = "Traducido" } }
	Skip = {}, -- texts that stay as they are (hub title, author)
}

local Tracked = {} -- [label] = { Original, Shown, Requests }
local Cache = {}
local Queue = {}
local Working = false
local Watching = false

local function CachePath(Language)
	return "WindUI/.translations-" .. Language .. ".json"
end

local function GetCache(Language)
	if not Cache[Language] then
		Cache[Language] = {}
		pcall(function()
			if isfile(CachePath(Language)) then
				Cache[Language] = HttpService:JSONDecode(readfile(CachePath(Language)))
			end
		end)
	end
	return Cache[Language]
end

local function MentionsPlayer(Text)
	for _, Player in next, Players:GetPlayers() do
		if string.find(Text, Player.Name, 1, true) or string.find(Text, Player.DisplayName, 1, true) then
			return true
		end
	end
	return false
end

local function IsKeyName(Text)
	return pcall(function()
		return Enum.KeyCode[Text]
	end)
end

local function IsExcluded(Object)
	while Object do
		if Object:GetAttribute("NoTranslate") then
			return true
		end
		Object = Object.Parent
	end
	return false
end

local function CanSend(Text)
	return #Text > 1
		and #Text < 600
		and string.find(Text, "%a%a") ~= nil
		and string.find(Text, "<", 1, true) == nil -- rich text and code
		and not IsKeyName(Text)
		and not MentionsPlayer(Text)
end

local function Request(Text, Language)
	local Body = game:HttpGet(
		"https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&dt=t&tl="
			.. Language
			.. "&q="
			.. HttpService:UrlEncode(Text)
	)
	local Result = {}
	for _, Part in ipairs(HttpService:JSONDecode(Body)[1]) do
		table.insert(Result, Part[1])
	end
	return table.concat(Result)
end

local function Show(Label, Data, Text)
	Data.Shown = Text
	Label.Text = Text
end

-- One request at a time, so the service is not flooded.
local function Work()
	if Working then
		return
	end
	Working = true
	task.spawn(function()
		local Failures = 0
		while #Queue > 0 and Failures < 3 do
			local Job = table.remove(Queue, 1)
			local Language, Text = Job.Language, Job.Text
			local Known = GetCache(Language)
			if Language == Translator.Language then
				if not Known[Text] then
					local Success, Result = pcall(Request, Text, Language)
					if Success and Result ~= "" then
						Known[Text] = Result
						Failures = 0
					else
						Failures = Failures + 1
					end
					task.wait(0.05)
				end
				local Data = Tracked[Job.Label]
				if Known[Text] and Data and Data.Original == Text and Language == Translator.Language then
					Show(Job.Label, Data, Known[Text])
				end
			end
		end
		table.clear(Queue)
		Working = false
		pcall(function()
			if Translator.Language then
				writefile(CachePath(Translator.Language), HttpService:JSONEncode(GetCache(Translator.Language)))
			end
		end)
	end)
end

local function Apply(Label, Data)
	local Language, Text = Translator.Language, Data.Original
	if not Language or Translator.Skip[Text] or Strings.IsBound(Label) or IsExcluded(Label) then
		return
	end

	local Custom = Translator.Custom[Language]
	local Known = (Custom and Custom[Text]) or GetCache(Language)[Text]
	if Known then
		Show(Label, Data, Known)
	elseif Translator.Auto and Data.Requests < 6 and CanSend(Text) then
		-- Labels that keep changing (counters, timers) stop being sent.
		Data.Requests = Data.Requests + 1
		table.insert(Queue, { Label = Label, Text = Text, Language = Language })
		Work()
	end
end

local function Track(Label)
	if Tracked[Label] or not (Label:IsA("TextLabel") or Label:IsA("TextButton")) then
		return
	end
	local Data = { Original = Label.Text, Shown = Label.Text, Requests = 0 }
	Tracked[Label] = Data

	Label:GetPropertyChangedSignal("Text"):Connect(function()
		if Label.Text ~= Data.Shown then
			Data.Original, Data.Shown = Label.Text, Label.Text
			Apply(Label, Data)
		end
	end)
	Label.Destroying:Connect(function()
		Tracked[Label] = nil
	end)
	Apply(Label, Data)
end

-- Roots are the library's ScreenGuis.
function Translator.Set(Language, Roots)
	if Language == Translator.Language then
		return
	end
	Translator.Language = Language
	table.clear(Queue)

	for Label, Data in next, Tracked do
		if not Strings.IsBound(Label) then
			Show(Label, Data, Data.Original)
			Data.Requests = 0
			Apply(Label, Data)
		end
	end

	if Language and not Watching then
		Watching = true
		for _, Root in next, Roots do
			Root.DescendantAdded:Connect(function(Object)
				task.defer(Track, Object)
			end)
			for _, Object in next, Root:GetDescendants() do
				Track(Object)
			end
		end
	end
end

return Translator
