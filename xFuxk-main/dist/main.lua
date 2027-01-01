--[[
PEAKX MODDED LIBRARY
]]
local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}do function a.a()local b=(cloneref or clonereference or function(b)return b end)

local d=b(game:GetService"ReplicatedStorage":WaitForChild("GetIcons",99999):InvokeServer())

local function parseIconString(e)
if type(e)=="string"then
local f=e:find":"
if f then
local g=e:sub(1,f-1)
local h=e:sub(f+1)
return g,h
end
end
return nil,e
end

function d.AddIcons(e,f)
if type(e)~="string"or type(f)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not d.Icons[e]then
d.Icons[e]={
Icons={},
Spritesheets={}
}
end

for g,h in pairs(f)do
if type(h)=="number"or(type(h)=="string"and h:match"^rbxassetid://")then
local i=h
if type(h)=="number"then
i="rbxassetid://"..tostring(h)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil
}
d.Icons[e].Spritesheets[i]=i

elseif type(h)=="table"then
if h.Image and h.ImageRectSize and h.ImageRectPosition then
local i=h.Image
if type(i)=="number"then
i="rbxassetid://"..tostring(i)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=h.ImageRectSize,
ImageRectPosition=h.ImageRectPosition,
Parts=h.Parts
}

if not d.Icons[e].Spritesheets[i]then
d.Icons[e].Spritesheets[i]=i
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..g.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..g.."': "..type(h))
end
end
end

function d.SetIconsType(e)
d.IconsType=e
end

local e
function d.Init(f,g)
d.New=f
d.IconThemeTag=g

e=f
return d
end

function d.Icon(f,g,h)
h=h~=false
local i,j=parseIconString(f)

local l=i or g or d.IconsType
local m=j

local p=d.Icons[l]

if p and p.Icons and p.Icons[m]then
return{
p.Spritesheets[tostring(p.Icons[m].Image)],
p.Icons[m],
}
elseif p and p[m]and string.find(p[m],"rbxassetid://")then
return h and{
p[m],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)}
}or p[m]
end
return nil
end

function d.GetIcon(f,g)
return d.Icon(f,g,false)
end


function d.Icon2(f,g,h)
return d.Icon(f,g,true)
end

function d.Image(f)
local g={
Icon=f.Icon or nil,
Type=f.Type,
Colors=f.Colors or{(d.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Transparency=f.Transparency or{0,0},
Size=f.Size or UDim2.new(0,24,0,24),

IconFrame=nil,
}

local h={}
local i={}

for j,l in next,g.Colors do
h[j]={
ThemeTag=typeof(l)=="string"and l,
Color=typeof(l)=="Color3"and l,
}
end

for j,l in next,g.Transparency do
i[j]={
ThemeTag=typeof(l)=="string"and l,
Value=typeof(l)=="number"and l,
}
end


local j=d.Icon2(g.Icon,g.Type)
local l=typeof(j)=="string"and string.find(j,'rbxassetid://')

if d.New then
local m=e or d.New



local p=m("ImageLabel",{
Size=g.Size,
BackgroundTransparency=1,
ImageColor3=h[1].Color or nil,
ImageTransparency=i[1].Value or nil,
ThemeTag=h[1].ThemeTag and{
ImageColor3=h[1].ThemeTag,
ImageTransparency=i[1].ThemeTag,
},
Image=l and j or j[1],
ImageRectSize=l and nil or j[2].ImageRectSize,
ImageRectOffset=l and nil or j[2].ImageRectPosition,
})


if not l and j[2].Parts then
for r,u in next,j[2].Parts do
local v=d.Icon(u,g.Type)

m("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=h[1+r].Color or nil,
ImageTransparency=i[1+r].Value or nil,
ThemeTag=h[1+r].ThemeTag and{
ImageColor3=h[1+r].ThemeTag,
ImageTransparency=i[1+r].ThemeTag,
},
Image=v[1],
ImageRectSize=v[2].ImageRectSize,
ImageRectOffset=v[2].ImageRectPosition,
Parent=p,
})
end
end

g.IconFrame=p
else
local m=Instance.new"ImageLabel"
m.Size=g.Size
m.BackgroundTransparency=1
m.ImageColor3=h[1].Color
m.ImageTransparency=i[1].Value or nil
m.Image=l and j or j[1]
m.ImageRectSize=l and nil or j[2].ImageRectSize
m.ImageRectOffset=l and nil or j[2].ImageRectPosition


if not l and j[2].Parts then
for p,r in next,j[2].Parts do
local u=d.Icon(r,g.Type)

local v=Instance.New"ImageLabel"
v.Size=UDim2.new(1,0,1,0)
v.BackgroundTransparency=1
v.ImageColor3=h[1+p].Color
v.ImageTransparency=i[1+p].Value or nil
v.Image=u[1]
v.ImageRectSize=u[2].ImageRectSize
v.ImageRectOffset=u[2].ImageRectPosition
v.Parent=m
end
end

g.IconFrame=m
end


return g
end

return d end function a.b()







local b="https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/"
local d="WindUI/Temp/assets"
local e=6048E2

local f={
lucide=true,
solar=true,
craft=true,
geist=true,
sfsymbols=true,
gravity=true,
}

local g={
IconsType="lucide",

New=nil,
IconThemeTag=nil,


Icons={},
}

local function Compile(h)
local i=loadstring(h)()
assert(type(i)=="table","invalid icon pack")
return i
end

local function ReadCache(h,i)
local j,l=pcall(function()
if not isfile(h)then
return nil
end
if not i then
local j=tonumber(readfile(h..".time"))
if not j or os.time()-j>e then
return nil
end
end
return Compile(readfile(h))
end)
return j and l or nil
end

local function WriteCache(h,i)
pcall(function()
for j,l in next,{"WindUI","WindUI/Temp",d}do
if not isfolder(l)then
makefolder(l)
end
end
writefile(h,i)
writefile(h..".time",tostring(os.time()))
end)
end

local h={}

local function LoadPack(i)
if g.Icons[i]or not f[i]or h[i]then
return g.Icons[i]
end

local j=d.."/.IconPack-"..i..".lua"
local l=ReadCache(j,false)

if not l then
local m,p=pcall(function()
local m=game:HttpGet(b..i.."/dist/Icons.lua")
local p=Compile(m)
WriteCache(j,m)
return p
end)

if m then
l=p
else

l=ReadCache(j,true)
if not l then
h[i]=true
warn("[ WindUI.Icons ] Failed to load the '"..i.."' icon pack: "..tostring(p))
end
end
end


g.Icons[i]=g.Icons[i]or l
return g.Icons[i]
end

local function parseIconString(i)
if type(i)=="string"then
local j=i:find":"
if j then
local l=i:sub(1,j-1)
local m=i:sub(j+1)
return l,m
end
end
return nil,i
end

function g.AddIcons(i,j)
if type(i)~="string"or type(j)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not LoadPack(i)then
g.Icons[i]={
Icons={},
Spritesheets={},
}
end

for l,m in pairs(j)do
if type(m)=="number"or(type(m)=="string"and m:match"^rbxassetid://")then
local p=m
if type(m)=="number"then
p="rbxassetid://"..tostring(m)
end

g.Icons[i].Icons[l]={
Image=p,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil,
}
g.Icons[i].Spritesheets[p]=p
elseif type(m)=="table"then
if m.Image and m.ImageRectSize and m.ImageRectPosition then
local p=m.Image
if type(p)=="number"then
p="rbxassetid://"..tostring(p)
end

g.Icons[i].Icons[l]={
Image=p,
ImageRectSize=m.ImageRectSize,
ImageRectPosition=m.ImageRectPosition,
Parts=m.Parts,
}

if not g.Icons[i].Spritesheets[p]then
g.Icons[i].Spritesheets[p]=p
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..l.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..l.."': "..type(m))
end
end
end

function g.SetIconsType(i)
g.IconsType=i
end

function g.Init(i,j)
g.New=i
g.IconThemeTag=j

return g
end

function g.Icon(i,j,l)
l=l~=false
local m,p=parseIconString(i)

local r=m or j or g.IconsType
local u=p

local v=LoadPack(r)


if not v and h[r]then
local x="rbxasset://textures/ui/GuiImagePlaceholder.png"
return l
and{
x,
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)},
}
or x
end

if v and v.Icons and v.Icons[u]then
return{
v.Spritesheets[tostring(v.Icons[u].Image)],
v.Icons[u],
}
elseif v and v[u]and string.find(v[u],"rbxassetid://")then
return l
and{
v[u],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)},
}
or v[u]
end
return nil
end

function g.GetIcon(i,j)
return g.Icon(i,j,false)
end

function g.Icon2(i,j,l)
return g.Icon(i,j,true)
end

function g.Image(i)
local j={
Icon=i.Icon or nil,
Type=i.Type,
Colors=i.Colors or{(g.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Size=i.Size or UDim2.new(0,24,0,24),

IconFrame=nil,
}

local l={}

for m,p in next,j.Colors do
l[m]={
ThemeTag=typeof(p)=="string"and p,
Color=typeof(p)=="Color3"and p,
}
end

local m=g.Icon2(j.Icon,j.Type)
local p=typeof(m)=="string"and string.find(m,"rbxassetid://")

if g.New then
local r=g.New

local u=r("ImageLabel",{
Size=j.Size,
BackgroundTransparency=1,
ImageColor3=l[1].Color or nil,
ThemeTag=l[1].ThemeTag and{
ImageColor3=l[1].ThemeTag,
},
Image=p and m or m[1],
ImageRectSize=p and nil or m[2].ImageRectSize,
ImageRectOffset=p and nil or m[2].ImageRectPosition,
})

if not p and m[2].Parts then
for v,x in next,m[2].Parts do
local z=g.Icon(x,j.Type)

r("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=l[1+v].Color or nil,
ThemeTag=l[1+v].ThemeTag and{
ImageColor3=l[1+v].ThemeTag,
},
Image=z[1],
ImageRectSize=z[2].ImageRectSize,
ImageRectOffset=z[2].ImageRectPosition,
Parent=u,
})
end
end

j.IconFrame=u
else
local r=Instance.new"ImageLabel"
r.Size=j.Size
r.BackgroundTransparency=1
r.ImageColor3=l[1].Color
r.Image=p and m or m[1]
r.ImageRectSize=p and nil or m[2].ImageRectSize
r.ImageRectOffset=p and nil or m[2].ImageRectPosition

if not p and m[2].Parts then
for u,v in next,m[2].Parts do
local x=g.Icon(v,j.Type)

local z=Instance.New"ImageLabel"
z.Size=UDim2.new(1,0,1,0)
z.BackgroundTransparency=1
z.ImageColor3=l[1+u].Color
z.Image=x[1]
z.ImageRectSize=x[2].ImageRectSize
z.ImageRectOffset=x[2].ImageRectPosition
z.Parent=r
end
end

j.IconFrame=r
end

return j
end


assert(LoadPack"lucide","default icon pack unavailable")

return g end function a.c()

return function(b)
return{


Primary="Icon",

White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),

Dialog="Accent",

Background="Accent",
BackgroundTransparency=0,
Hover="Text",

PanelBackground="White",
PanelBackgroundTransparency=.95,

WindowBackground="Background",

WindowShadow="Black",


WindowTopbarTitle="Text",
WindowTopbarAuthor="Text",
WindowTopbarIcon="Icon",
WindowTopbarButtonIcon="Icon",

WindowSearchBarBackground="Background",

TabBackground="Hover",
TabBackgroundHover="Hover",
TabBackgroundHoverTransparency=.97,
TabBackgroundActive="Hover",
TabBackgroundActiveTransparency=0.93,
TabText="Text",
TabTextTransparency=0.3,
TabTextTransparencyActive=0,
TabTitle="Text",
TabIcon="Icon",
TabIconTransparency=0.4,
TabIconTransparencyActive=0.1,
TabBorderTransparency=1,
TabBorderTransparencyActive=0.75,
TabBorder="White",


ElementBackground="Text",
ElementBackgroundTransparency=.93,
ElementBackgroundHover=b:AddColor("ElementBackground","#ffffff",0.1),
ElementTitle="Text",
ElementDesc="Text",
ElementIcon="Icon",

PopupBackground="Background",
PopupBackgroundTransparency="BackgroundTransparency",
PopupTitle="Text",
PopupContent="Text",
PopupIcon="Icon",

DialogBackground="Background",
DialogBackgroundTransparency="BackgroundTransparency",
DialogTitle="Text",
DialogContent="Text",
DialogIcon="Icon",

Toggle="Button",
ToggleBar="White",

Checkbox="Primary",
CheckboxIcon="White",
CheckboxBorder="White",
CheckboxBorderTransparency=.75,

SliderIcon="Icon",
SliderFill=Color3.fromRGB(248,249,252),
SliderKnob=Color3.fromRGB(255,255,255),
SliderBox=Color3.fromRGB(28,28,28),
NotificationAccent=Color3.fromRGB(248,249,252),
BorderTrace=Color3.fromRGB(190,194,202),

Slider="Primary",
SliderThumb="White",
SliderIconFrom="SliderIcon",
SliderIconTo="SliderIcon",

Tooltip=Color3.fromHex"4C4C4C",
TooltipText="White",
TooltipSecondary="Primary",
TooltipSecondaryText="White",

TabSectionIcon="Icon",

SectionIcon="Icon",

SectionExpandIcon="White",
SectionExpandIconTransparency=.4,
SectionBox="White",
SectionBoxTransparency=.95,
SectionBoxBorder="White",
SectionBoxBorderTransparency=.75,
SectionBoxBackground="White",
SectionBoxBackgroundTransparency=.95,

SearchBarBorder="White",
SearchBarBorderTransparency=.75,

Notification="Background",
NotificationTitle="Text",
NotificationTitleTransparency=0,
NotificationContent="Text",
NotificationContentTransparency=.4,
NotificationDuration="White",
NotificationDurationTransparency=.95,
NotificationBorder="White",
NotificationBorderTransparency=.75,

DropdownTabBorder="White",

LabelBackground="White",
LabelBackgroundTransparency=.95,
}

end end function a.d()
local b=(cloneref or clonereference or function(b)
return b
end)

local d=b(game:GetService"RunService")
local e=b(game:GetService"UserInputService")
local f=b(game:GetService"TweenService")
local g=b(game:GetService"LocalizationService")
local h=b(game:GetService"HttpService")
local i=b(game:GetService"ReplicatedStorage")local j=

d.Heartbeat

local function CreateFallbackIcons()
local l={}
local m="rbxasset://textures/ui/GuiImagePlaceholder.png"

function l.SetIconsType()end
function l.AddIcons()end
function l.Init(p)
l.New=p
return l
end
function l.Icon2(p)
if type(p)=="string"and(p:match"^https?://"or p:match"^rbxasset")then
return nil
end
return{
m,
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)},
}
end
l.Icon=l.Icon2
function l.Image(p)
local r=Instance.new"ImageLabel"
r.BackgroundTransparency=1
r.Size=p.Size or UDim2.new(0,24,0,24)
r.Image=m
return{IconFrame=r}
end

return l
end

local l
local m=i:FindFirstChild"GetIcons"
if m then
l=a.load'a'
elseif d:IsStudio()or not writefile then
l=CreateFallbackIcons()
else
local p,r=pcall(function()
return a.load'b'
end)
if p and r then
l=r
else
warn("[ WindUI.Creator ] Failed to load remote icons; using fallback icons: "..tostring(r))
l=CreateFallbackIcons()
end
end

l.SetIconsType"lucide"

local p

local r
r={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=l,
Signals={},
Objects={},
LocalizationObjects={},
FontObjects={},
Language=string.match(g.SystemLocaleId,"^[a-z]+"),
Request=http_request or(syn and syn.request)or request,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
ThemeFallbacks=nil,
Shapes={Square=
"rbxassetid://82909646051652",
["Square-Outline"]="rbxassetid://72946211851948",Squircle=

"rbxassetid://80999662900595",SquircleOutline=
"rbxassetid://117788349049947",
["Squircle-Outline"]="rbxassetid://117817408534198",SquircleOutline2=

"rbxassetid://117817408534198",

["Shadow-sm"]="rbxassetid://84825982946844",

["Squircle-TL-TR"]="rbxassetid://73569156276236",
["Squircle-BL-BR"]="rbxassetid://93853842912264",
["Squircle-TL-TR-Outline"]="rbxassetid://136702870075563",
["Squircle-BL-BR-Outline"]="rbxassetid://75035847706564",

["Glass-0.7"]="rbxassetid://79047752995006",
["Glass-1"]="rbxassetid://97324581055162",
["Glass-1.4"]="rbxassetid://95071123641270",
},
ThemeChangeCallbacks={},
}

function r.Init(u)
p=u

r.ThemeFallbacks=a.load'c'(r)
end

function r.AddSignal(u,v)
local x=u:Connect(v)
table.insert(r.Signals,x)
return x
end

function r.DisconnectAll()
for u,v in next,r.Signals do
local x=table.remove(r.Signals,u)
x:Disconnect()
end
end

function r.SafeCallback(u,...)
if not u then
return
end

local v,x=pcall(u,...)
if not v then
if p and p.Window and p.Window.Debug then local
z, A=x:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..x)

return p:Notify{
Title="DEBUG Mode: Error",
Content=not A and x or x:sub(A+1),
Duration=8,
}
end
end
end

function r.Gradient(u,v)
if p and p.Gradient then
return p:Gradient(u,v)
end

local x={}
local z={}

for A,B in next,u do
local C=tonumber(A)
if C then
C=math.clamp(C/100,0,1)
table.insert(x,ColorSequenceKeypoint.new(C,B.Color))
table.insert(z,NumberSequenceKeypoint.new(C,B.Transparency or 0))
end
end

table.sort(x,function(A,B)
return A.Time<B.Time
end)
table.sort(z,function(A,B)
return A.Time<B.Time
end)

if#x<2 then
error"ColorSequence requires at least 2 keypoints"
end

local A={
Color=ColorSequence.new(x),
Transparency=NumberSequence.new(z),
}

if v then
for B,C in pairs(v)do
A[B]=C
end
end

return A
end

function r.SetTheme(u)
local v=r.Theme
r.Theme=u
r.UpdateTheme(nil,false)

for x,z in next,r.ThemeChangeCallbacks do
r.SafeCallback(z,u,v)
end
end

function r.AddFontObject(u)
table.insert(r.FontObjects,u)
r.UpdateFont(r.Font)
end

function r.UpdateFont(u)
r.Font=u
for v,x in next,r.FontObjects do
x.FontFace=Font.new(u,x.FontFace.Weight,x.FontFace.Style)
end
end

function r.GetThemeProperty(u,v)
local function getValue(x,z)
local A=z[x]

if A==nil then
return nil
end

if typeof(A)=="string"and string.sub(A,1,1)=="#"then
return Color3.fromHex(A)
end

if typeof(A)=="Color3"then
return A
end

if typeof(A)=="number"then
return A
end

if typeof(A)=="table"and A.Color and A.Transparency then
return A
end

if typeof(A)=="function"then
return A(z)
end

return A
end

local x=getValue(u,v)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local z=r.GetThemeProperty(x,v)
if z~=nil then
return z
end
else
return x
end
end

local z=r.ThemeFallbacks[u]
if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,v)
else
return getValue(u,{[u]=z})
end
end

x=getValue(u,r.Themes.Dark)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local A=r.GetThemeProperty(x,r.Themes.Dark)
if A~=nil then
return A
end
else
return x
end
end

if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,r.Themes.Dark)
else
return getValue(u,{[u]=z})
end
end

return nil
end

function r.AddThemeObject(u,v,x)
if r.Objects[u]then
for z,A in pairs(v)do
r.Objects[u].Properties[z]=A
end
else
r.Objects[u]={Object=u,Properties=v}
end

if not x then
r.UpdateTheme(u,false)
end
return u
end

function r.AddLangObject(u)
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object

r.SetLangForObject(u)

return x
end

function r.UpdateTheme(u,v,x,z,A,B)
local function ApplyTheme(C)
for F,G in pairs(C.Properties or{})do
local H=r.GetThemeProperty(G,r.Theme)
if H~=nil then
if typeof(H)=="Color3"then
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end

if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
elseif typeof(H)=="table"and H.Color and H.Transparency then
C.Object[F]=Color3.new(1,1,1)

local J=C.Object:FindFirstChild"LibraryGradient"
if not J then
J=Instance.new"UIGradient"
J.Name="LibraryGradient"
J.Parent=C.Object
end

J.Color=H.Color
J.Transparency=H.Transparency

for L,M in pairs(H)do
if L~="Color"and L~="Transparency"and J[L]~=nil then
J[L]=M
end
end
elseif typeof(H)=="number"then
if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
end
else
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end
end
end
end

if u then
local C=r.Objects[u]
if C then
ApplyTheme(C)
end
else
for C,F in pairs(r.Objects)do
ApplyTheme(F)
end
end
end

function r.SetThemeTag(u,v,x,z,A)
r.AddThemeObject(u,v)
r.UpdateTheme(u,false,true,x,z,A)
end

function r.SetLangForObject(u)
if r.Localization and r.Localization.Enabled then
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object
local z=v.TranslationId

local A=r.Localization.Translations[r.Language]
if A and A[z]then
x.Text=A[z]
else
local B=r.Localization
and r.Localization.Translations
and r.Localization.Translations.en
or nil
if B and B[z]then
x.Text=B[z]
else
x.Text="["..z.."]"
end
end
end
end

function r.ChangeTranslationKey(u,v,x)
if r.Localization and r.Localization.Enabled then
local z=string.match(x,"^"..r.Localization.Prefix.."(.+)")
if z then
for A,B in ipairs(r.LocalizationObjects)do
if B.Object==v then
B.TranslationId=z
r.SetLangForObject(A)
return
end
end

table.insert(r.LocalizationObjects,{
TranslationId=z,
Object=v,
})
r.SetLangForObject(#r.LocalizationObjects)
end
end
end

function r.UpdateLang(u)
if u then
r.Language=u
end

for v=1,#r.LocalizationObjects do
local x=r.LocalizationObjects[v]
if x.Object and x.Object.Parent~=nil then
r.SetLangForObject(v)
else
r.LocalizationObjects[v]=nil
end
end
end

function r.SetLanguage(u)
r.Language=u
r.UpdateLang()
end

function r.Icon(u,v)
return l.Icon2(u,nil,v~=false)
end

function r.AddIcons(u,v)
return l.AddIcons(u,v)
end

function r.New(u,v,x)
local z=Instance.new(u)

for A,B in next,r.DefaultProperties[u]or{}do
z[A]=B
end

for A,B in next,v or{}do
if A~="ThemeTag"then
z[A]=B
end
if r.Localization and r.Localization.Enabled and A=="Text"then
local C=string.match(B,"^"..r.Localization.Prefix.."(.+)")
if C then
local F=#r.LocalizationObjects+1
r.LocalizationObjects[F]={TranslationId=C,Object=z}

r.SetLangForObject(F)
end
end
end

for A,B in next,x or{}do
if B then
B.Parent=z
end
end

if v and v.ThemeTag then
r.AddThemeObject(z,v.ThemeTag)
end
if v and v.FontFace then
r.AddFontObject(z)
end
return z
end

function r.Tween(u,v,x,...)
return f:Create(u,TweenInfo.new(v,...),x)
end

function r.NewRoundFrame(u,v,x,z,A,B)
local function getImageForType(C)
return r.Shapes[C]
end

local function getSliceCenterForType(C)
return not table.find({"Shadow-sm","Glass-0.7","Glass-1","Glass-1.4"},C)
and Rect.new(256,256,256,256)
or Rect.new(512,512,512,512)
end

local C=r.New(A and"ImageButton"or"ImageLabel",{
Image=getImageForType(v),
ScaleType="Slice",
SliceCenter=getSliceCenterForType(v),
SliceScale=1,
BackgroundTransparency=1,
ThemeTag=x.ThemeTag and x.ThemeTag,
},z)

for F,G in pairs(x or{})do
if F~="ThemeTag"then
C[F]=G
end
end

local function UpdateSliceScale(F)
local G=not table.find({"Shadow-sm","Glass-0.7","Glass-1","Glass-1.4"},v)
and(F/(256))
or(F/512)
C.SliceScale=math.max(G,0.0001)
end

local F={}

function F.SetRadius(G,H)
UpdateSliceScale(H)
end

function F.SetType(G,H)
v=H
C.Image=getImageForType(H)
C.SliceCenter=getSliceCenterForType(H)
UpdateSliceScale(u)
end

function F.UpdateShape(G,H,J)
if J then
v=J
C.Image=getImageForType(J)
C.SliceCenter=getSliceCenterForType(J)
end
if H then
u=H
end
UpdateSliceScale(u)
end

function F.GetRadius(G)
return u
end

function F.GetType(G)
return v
end

UpdateSliceScale(u)

return C,B and F or nil
end

local u=r.New local v=
r.Tween

function r.SetDraggable(x)
r.CanDraggable=x
end

function r.Drag(x,z,A,B)
local C
local F
local G=false
local H
local J
local L=4
local M={
CanDraggable=true,
}

if not z or typeof(z)~="table"then
z={x}
end

local function update(N)
if not C or not M.CanDraggable then
return
end

local O=N.Position-H
if not G then
if O.Magnitude<L then
return
end
G=true
if A and typeof(A)=="function"then
A(true,C)
end
end

local P=UDim2.new(
J.X.Scale,
J.X.Offset+O.X,
J.Y.Scale,
J.Y.Offset+O.Y
)
if typeof(B)=="function"then
P=B(x,P)or P
end

r.Tween(x,0.02,{
Position=P,
}):Play()
end

for N,O in pairs(z)do
O.InputBegan:Connect(function(P)
if
(
P.UserInputType==Enum.UserInputType.MouseButton1
or P.UserInputType==Enum.UserInputType.Touch
)and M.CanDraggable
then
if C==nil then
C=O
F=P
G=false
H=P.Position
J=x.Position

P.Changed:Connect(function()
if F==P and P.UserInputState==Enum.UserInputState.End then
local Q=G
G=false
C=nil
F=nil

if Q and A and typeof(A)=="function"then
A(false,nil)
end
end
end)
end
end
end)
end

e.InputChanged:Connect(function(N)
if C~=nil then
if
N.UserInputType==Enum.UserInputType.MouseMovement
or N.UserInputType==Enum.UserInputType.Touch
then
update(N)
end
end
end)

function M.Set(N,O)
M.CanDraggable=O
end

return M
end

l.Init(u,"Icon")

function r.SanitizeFilename(x)
local z=x:match"([^/]+)$"or x

z=z:gsub("%.[^%.]+$","")

z=z:gsub("[^%w%-_]","_")

if#z>50 then
z=z:sub(1,50)
end

return z
end

function r.Image(x,z,A,B,C,F,G,H)
B=B or"Temp"
z=r.SanitizeFilename(z)
local J

local L=u("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
u("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(r.Icon(x)or G)and{
ImageColor3=F and(H or"Icon")or nil,
}or nil,
},{
u("UICorner",{
CornerRadius=UDim.new(0,A),
}),
}),
})
J=L:FindFirstChildWhichIsA"ImageLabel"
if r.Icon(x)then
J:Destroy()

local M=l.Image{
Icon=x,
Size=UDim2.new(1,0,1,0),
Colors={
(F and(H or"Icon")or false),
"Button",
},
}.IconFrame
M.Name="ImageLabel"
M.Parent=L
J=M
elseif string.find(x,"http")and not string.find(x,"roblox.com")then
local M="WindUI/"..B.."/assets/."..C.."-"..z..".png"
local N,O=pcall(function()
task.spawn(function()
local N=r.Request
and r.Request{
Url=x,
Method="GET",
}.Body
or{}

if not d:IsStudio()and writefile then
writefile(M,N)
end


local O,P=pcall(getcustomasset,M)
if O then
J.Image=P
else
warn(
string.format(
"[ WindUI.Creator ] Failed to load custom asset '%s': %s",
M,
tostring(P)
)
)
L:Destroy()

return
end
end)
end)
if not N then
warn(
"[ WindUI.Creator ]  '"..identifyexecutor()
or"Studio".."' doesnt support the URL Images. Error: "..O
)

L:Destroy()
end
elseif x==""then
L.Visible=false
else
J.Image=x
end

return L
end

function r.Color3ToHSB(x)
local z,A,B=x.R,x.G,x.B
local C=math.max(z,A,B)
local F=math.min(z,A,B)
local G=C-F

local H=0
if G~=0 then
if C==z then
H=(A-B)/G%6
elseif C==A then
H=(B-z)/G+2
else
H=(z-A)/G+4
end
H=H*60
else
H=0
end

local J=(C==0)and 0 or(G/C)
local L=C

return{
h=math.floor(H+0.5),
s=J,
b=L,
}
end

function r.GetPerceivedBrightness(x)
local z=x.R
local A=x.G
local B=x.B
return 0.299*z+0.587*A+0.114*B
end

function r.GetTextColorForHSB(x,z)
local A=r.Color3ToHSB(x)local
B, C, F=A.h, A.s, A.b
if r.GetPerceivedBrightness(x)>(z or 0.5)then
return Color3.fromHSV(B/360,0,0.05)
else
return Color3.fromHSV(B/360,0,0.98)
end
end

function r.GetAverageColor(x)
local z,A,B=0,0,0
local C=x.Color.Keypoints
for F,G in ipairs(C)do

z=z+G.Value.R
A=A+G.Value.G
B=B+G.Value.B
end
local F=#C
return Color3.new(z/F,A/F,B/F)
end

function r.GenerateUniqueID(x)
return h:GenerateGUID(false)
end

function r.OnThemeChange(x,z)
if typeof(z)~="function"then
return
end

local A=h:GenerateGUID(false)
r.ThemeChangeCallbacks[A]=z

return{
Disconnect=function()
r.ThemeChangeCallbacks[A]=nil
end,
}
end

function r.AddColor(x,z,A,B)
B=math.clamp(B or 1,0,1)
if typeof(A)=="string"then A=Color3.fromHex(A)end

return function(C)
local F
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
F=r.GetThemeProperty(z,C)
elseif typeof(z)=="string"then
F=Color3.fromHex(z)
else
F=z
end

if not F or typeof(F)~="Color3"then
return nil
end

return Color3.new(
math.clamp(F.R+A.R*B,0,1),
math.clamp(F.G+A.G*B,0,1),
math.clamp(F.B+A.B*B,0,1)
)
end
end

return r end function a.e()

local b={}







function b.New(d,e,f)
local g={
Enabled=e.Enabled or false,
Translations=e.Translations or{},
Prefix=e.Prefix or"loc:",
DefaultLanguage=e.DefaultLanguage or"en"
}

f.Localization=g

return g
end



return b end function a.f()
local b=a.load'd'
local d=b.New
local e=b.Tween

local f={
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=18,
UIPadding=14,

Holder=nil,
NotificationIndex=0,
Notifications={},
SoundEnabled=false,
SoundId="rbxassetid://128187340772806",
}

local g

function f.PlaySound()
pcall(function()
if not g then
g=Instance.new"Sound"
g.Name="WindUI/Notification"
g.Volume=1
g.Parent=game:GetService"SoundService"
end
g.SoundId=f.SoundId
g.TimePosition=0
game:GetService"SoundService":PlayLocalSound(g)
end)
end

function f.Init(h)
local i={
Lower=false
}

function i.SetLower(l)
i.Lower=l
i.Frame.Size=l and f.SizeLower or f.Size
end

i.Frame=d("Frame",{
Position=UDim2.new(1,-29,0,56),
AnchorPoint=Vector2.new(1,0),
Size=f.Size,
Parent=h,
BackgroundTransparency=1,




},{
d("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment="Bottom",
Padding=UDim.new(0,8),
}),
d("UIPadding",{
PaddingBottom=UDim.new(0,29)
})
})
return i
end

function f.New(h)
local i={
Title=h.Title or"Notification",
Content=h.Content or nil,
Icon=h.Icon or nil,
IconThemed=h.IconThemed,
Background=h.Background,
BackgroundImageTransparency=h.BackgroundImageTransparency,
Duration=h.Duration or 5,
Buttons=h.Buttons or{},
CanClose=h.CanClose~=false,
UIElements={},
Closed=false,
}



if f.SoundEnabled then
f.PlaySound()
end
f.NotificationIndex=f.NotificationIndex+1
f.Notifications[f.NotificationIndex]=i









local l

if i.Icon then





















l=b.Image(
i.Icon,
i.Title..":"..i.Icon,
0,
h.Window,
"Notification",
i.IconThemed
)
l.Size=UDim2.new(0,26,0,26)
l.Position=UDim2.new(0,f.UIPadding,0,f.UIPadding)

end

local m
if i.CanClose then
m=d("ImageButton",{
Image=b.Icon"x"[1],
ImageRectSize=b.Icon"x"[2].ImageRectSize,
ImageRectOffset=b.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-f.UIPadding,0,f.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text"
},
ImageTransparency=.4,
},{
d("UIScale",{
Scale=1,
}),
d("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
})
})
end

local p=d("UIStroke",{
ThemeTag={
Color="NotificationAccent",
},
Transparency=.9,
Thickness=.75,
})
local r=d("Frame",{
Name="DurationTrack",
AnchorPoint=Vector2.new(0,1),

Position=UDim2.new(0,f.UICorner,1,-1),
Size=UDim2.new(1,-f.UICorner*2,0,3),
ThemeTag={
BackgroundColor3="NotificationAccent",
},
BackgroundTransparency=.9,
BorderSizePixel=0,
ClipsDescendants=true,
},{
d("UICorner",{
CornerRadius=UDim.new(1,0),
}),
d("Frame",{
Name="Bar",
Size=UDim2.new(1,0,1,0),
ThemeTag={
BackgroundColor3="NotificationAccent",
},
BackgroundTransparency=.12,
BorderSizePixel=0,
},{
d("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
p,
})
local u=r.Bar

local v=d("Frame",{
Size=UDim2.new(1,
i.Icon and-28-f.UIPadding or 0,
1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
d("UIPadding",{
PaddingTop=UDim.new(0,f.UIPadding),
PaddingLeft=UDim.new(0,f.UIPadding),
PaddingRight=UDim.new(0,f.UIPadding),
PaddingBottom=UDim.new(0,f.UIPadding),
}),
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-f.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=18,
ThemeTag={
TextColor3="NotificationTitle",
TextTransparency="NotificationTitleTransparency",
},
Text=i.Title,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold)
}),
d("UIListLayout",{
Padding=UDim.new(0,f.UIPadding/3)
})
})

if i.Content then
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,

TextSize=15,
ThemeTag={
TextColor3="NotificationContent",
TextTransparency="NotificationContentTransparency",
},
Text=i.Content,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Parent=v
})
end


local x=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(1.08,0,1,0),
AnchorPoint=Vector2.new(0,1),
AutomaticSize="Y",
ImageTransparency=1,
ThemeTag={
ImageColor3="Notification"
},

},{
b.NewRoundFrame(f.UICorner,"Glass-1",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="NotificationBorder",
ImageTransparency="NotificationBorderTransparency",
},
}),
d("ImageLabel",{
Name="Background",
Image=i.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=i.BackgroundImageTransparency

},{
d("UICorner",{
CornerRadius=UDim.new(0,f.UICorner),
})
}),

v,
l,m,
d("UIScale",{
Name="AnimationScale",
Scale=.94,
}),
r,
})
local z=x.AnimationScale

local A=d("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=h.Holder
},{
x
})

function i.Close(B)
if not i.Closed then
i.Closed=true
e(A,0.32,{Size=UDim2.new(1,0,0,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
e(x,0.32,{
Position=UDim2.new(1.08,0,1,0),
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
e(z,0.32,{Scale=.92},Enum.EasingStyle.Back,Enum.EasingDirection.In):Play()
e(r,0.24,{BackgroundTransparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.In):Play()
e(u,0.24,{BackgroundTransparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.In):Play()
e(p,0.24,{Transparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.In):Play()
task.wait(.34)
A:Destroy()
end
end

task.spawn(function()
task.wait()
e(A,0.48,{Size=UDim2.new(
1,
0,
0,
x.AbsoluteSize.Y
)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(x,0.48,{
Position=UDim2.new(0,0,1,0),
ImageTransparency=.05,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(z,0.55,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
if i.Duration then
e(u,i.Duration,{Size=UDim2.new(0,0,1,0)},Enum.EasingStyle.Linear,Enum.EasingDirection.InOut):Play()
task.wait(i.Duration)
i:Close()
end
end)

if m then
local B=m.UIScale
b.AddSignal(m.MouseEnter,function()
e(m,0.2,{Rotation=45},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(B,0.2,{Scale=1.15},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
e(m,0.15,{ImageTransparency=0},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
end)
b.AddSignal(m.MouseLeave,function()
e(m,0.2,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(B,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(m,0.15,{ImageTransparency=.4},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
end)
b.AddSignal(m.TextButton.MouseButton1Click,function()
i:Close()
end)
end


return i
end

return f end function a.g()












local b=4294967296;local d=b-1;local function c(e,f)local g,h=0,1;while e~=0 or f~=0 do local i,l=e%2,f%2;local m=(i+l)%2;g=g+m*h;e=math.floor(e/2)f=math.floor(f/2)h=h*2 end;return g%b end;local function k(e,f,g,...)local h;if f then e=e%b;f=f%b;h=c(e,f)if g then h=k(h,g,...)end;return h elseif e then return e%b else return 0 end end;local function n(e,f,g,...)local h;if f then e=e%b;f=f%b;h=(e+f-c(e,f))/2;if g then h=n(h,g,...)end;return h elseif e then return e%b else return d end end;local function o(e)return d-e end;local function q(e,f)if f<0 then return lshift(e,-f)end;return math.floor(e%4294967296/2^f)end;local function s(e,f)if f>31 or f<-31 then return 0 end;return q(e%b,f)end;local function lshift(e,f)if f<0 then return s(e,-f)end;return e*2^f%4294967296 end;local function t(e,f)e=e%b;f=f%32;local g=n(e,2^f-1)return s(e,f)+lshift(g,32-f)end;local e={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(f)return string.gsub(f,".",function(g)return string.format("%02x",string.byte(g))end)end;local function y(f,g)local h=""for i=1,g do local l=f%256;h=string.char(l)..h;f=(f-l)/256 end;return h end;local function D(f,g)local h=0;for i=g,g+3 do h=h*256+string.byte(f,i)end;return h end;local function E(f,g)local h=64-(g+9)%64;g=y(8*g,8)f=f.."\128"..string.rep("\0",h)..g;assert(#f%64==0)return f end;local function I(f)f[1]=0x6a09e667;f[2]=0xbb67ae85;f[3]=0x3c6ef372;f[4]=0xa54ff53a;f[5]=0x510e527f;f[6]=0x9b05688c;f[7]=0x1f83d9ab;f[8]=0x5be0cd19;return f end;local function K(f,g,h)local i={}for l=1,16 do i[l]=D(f,g+(l-1)*4)end;for l=17,64 do local m=i[l-15]local p=k(t(m,7),t(m,18),s(m,3))m=i[l-2]i[l]=(i[l-16]+p+i[l-7]+k(t(m,17),t(m,19),s(m,10)))%b end;local l,m,p,r,u,v,x,z=h[1],h[2],h[3],h[4],h[5],h[6],h[7],h[8]for A=1,64 do local B=k(t(l,2),t(l,13),t(l,22))local C=k(n(l,m),n(l,p),n(m,p))local F=(B+C)%b;local G=k(t(u,6),t(u,11),t(u,25))local H=k(n(u,v),n(o(u),x))local J=(z+G+H+e[A]+i[A])%b;z=x;x=v;v=u;u=(r+J)%b;r=p;p=m;m=l;l=(J+F)%b end;h[1]=(h[1]+l)%b;h[2]=(h[2]+m)%b;h[3]=(h[3]+p)%b;h[4]=(h[4]+r)%b;h[5]=(h[5]+u)%b;h[6]=(h[6]+v)%b;h[7]=(h[7]+x)%b;h[8]=(h[8]+z)%b end;local function Z(f)f=E(f,#f)local g=I{}for h=1,#f,64 do K(f,h,g)end;return w(y(g[1],4)..y(g[2],4)..y(g[3],4)..y(g[4],4)..y(g[5],4)..y(g[6],4)..y(g[7],4)..y(g[8],4))end;local f;local g={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local h={["/"]="/"}for i,l in pairs(g)do h[l]=i end;local i=function(i)return"\\"..(g[i]or string.format("u%04x",i:byte()))end;local l=function(l)return"null"end;local m=function(m,p)local r={}p=p or{}if p[m]then error"circular reference"end;p[m]=true;if rawget(m,1)~=nil or next(m)==nil then local u=0;for v in pairs(m)do if type(v)~="number"then error"invalid table: mixed or invalid key types"end;u=u+1 end;if u~=#m then error"invalid table: sparse array"end;for v,x in ipairs(m)do table.insert(r,f(x,p))end;p[m]=nil;return"["..table.concat(r,",").."]"else for u,v in pairs(m)do if type(u)~="string"then error"invalid table: mixed or invalid key types"end;table.insert(r,f(u,p)..":"..f(v,p))end;p[m]=nil;return"{"..table.concat(r,",").."}"end end;local p=function(p)return'"'..p:gsub('[%z\1-\31\\"]',i)..'"'end;local r=function(r)if r~=r or r<=-math.huge or r>=math.huge then error("unexpected number value '"..tostring(r).."'")end;return string.format("%.14g",r)end;local u={["nil"]=l,table=m,string=p,number=r,boolean=tostring}f=function(v,x)local z=type(v)local A=u[z]if A then return A(v,x)end;error("unexpected type '"..z.."'")end;local v=function(v)return f(v)end;local x;local z=function(...)local z={}for A=1,select("#",...)do z[select(A,...)]=true end;return z end;local A=z(" ","\t","\r","\n")local B=z(" ","\t","\r","\n","]","}",",")local C=z("\\","/",'"',"b","f","n","r","t","u")local F=z("true","false","null")local G={["true"]=true,["false"]=false,null=nil}local H=function(H,J,L,M)for N=J,#H do if L[H:sub(N,N)]~=M then return N end end;return#H+1 end;local J=function(J,L,M)local N=1;local O=1;for P=1,L-1 do O=O+1;if J:sub(P,P)=="\n"then N=N+1;O=1 end end;error(string.format("%s at line %d col %d",M,N,O))end;local L=function(L)local M=math.floor;if L<=0x7f then return string.char(L)elseif L<=0x7ff then return string.char(M(L/64)+192,L%64+128)elseif L<=0xffff then return string.char(M(L/4096)+224,M(L%4096/64)+128,L%64+128)elseif L<=0x10ffff then return string.char(M(L/262144)+240,M(L%262144/4096)+128,M(L%4096/64)+128,L%64+128)end;error(string.format("invalid unicode codepoint '%x'",L))end;local M=function(M)local N=tonumber(M:sub(1,4),16)local O=tonumber(M:sub(7,10),16)if O then return L((N-0xd800)*0x400+O-0xdc00+0x10000)else return L(N)end end;local N=function(N,O)local P=""local Q=O+1;local R=Q;while Q<=#N do local S=N:byte(Q)if S<32 then J(N,Q,"control character in string")elseif S==92 then P=P..N:sub(R,Q-1)Q=Q+1;local T=N:sub(Q,Q)if T=="u"then local U=N:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",Q+1)or N:match("^%x%x%x%x",Q+1)or J(N,Q-1,"invalid unicode escape in string")P=P..M(U)Q=Q+#U else if not C[T]then J(N,Q-1,"invalid escape char '"..T.."' in string")end;P=P..h[T]end;R=Q+1 elseif S==34 then P=P..N:sub(R,Q-1)return P,Q+1 end;Q=Q+1 end;J(N,O,"expected closing quote for string")end;local O=function(O,P)local Q=H(O,P,B)local R=O:sub(P,Q-1)local S=tonumber(R)if not S then J(O,P,"invalid number '"..R.."'")end;return S,Q end;local P=function(P,Q)local R=H(P,Q,B)local S=P:sub(Q,R-1)if not F[S]then J(P,Q,"invalid literal '"..S.."'")end;return G[S],R end;local Q=function(Q,R)local S={}local T=1;R=R+1;while 1 do local U;R=H(Q,R,A,true)if Q:sub(R,R)=="]"then R=R+1;break end;U,R=x(Q,R)S[T]=U;T=T+1;R=H(Q,R,A,true)local V=Q:sub(R,R)R=R+1;if V=="]"then break end;if V~=","then J(Q,R,"expected ']' or ','")end end;return S,R end;local R=function(R,S)local T={}S=S+1;while 1 do local U,V;S=H(R,S,A,true)if R:sub(S,S)=="}"then S=S+1;break end;if R:sub(S,S)~='"'then J(R,S,"expected string for key")end;U,S=x(R,S)S=H(R,S,A,true)if R:sub(S,S)~=":"then J(R,S,"expected ':' after key")end;S=H(R,S+1,A,true)V,S=x(R,S)T[U]=V;S=H(R,S,A,true)local W=R:sub(S,S)S=S+1;if W=="}"then break end;if W~=","then J(R,S,"expected '}' or ','")end end;return T,S end;local S={['"']=N,["0"]=O,["1"]=O,["2"]=O,["3"]=O,["4"]=O,["5"]=O,["6"]=O,["7"]=O,["8"]=O,["9"]=O,["-"]=O,t=P,f=P,n=P,["["]=Q,["{"]=R}x=function(T,U)local V=T:sub(U,U)local W=S[V]if W then return W(T,U)end;J(T,U,"unexpected character '"..V.."'")end;local T=function(T)if type(T)~="string"then error("expected argument of type string, got "..type(T))end;local U,V=x(T,H(T,1,A,true))V=H(T,V,A,true)if V<=#T then J(T,V,"trailing garbage")end;return U end;
local U,V,W=v,T,Z;





local X={}

local Y=(cloneref or clonereference or function(Y)return Y end)


function X.New(_,aa)

local ab=_;
local ac=aa;
local ad=true;


local ae=function(ae)end;


repeat task.wait(1)until game:IsLoaded();


local af=false;
local ag,ah,ai,aj,ak,al,am,an,ao=setclipboard or toclipboard,request or http_request or syn_request,string.char,tostring,string.sub,os.time,math.random,math.floor,gethwid or function()return Y(game:GetService"Players").LocalPlayer.UserId end
local ap,aq="",0;


local ar="https://api.platoboost.app";
local as=ah{
Url=ar.."/public/connectivity",
Method="GET"
};
if as.StatusCode~=200 and as.StatusCode~=429 then
ar="https://api.platoboost.net";
end


function cacheLink()
if aq+(600)<al()then
local at=ah{
Url=ar.."/public/start",
Method="POST",
Body=U{
service=ab,
identifier=W(ao())
},
Headers={
["Content-Type"]="application/json",
["User-Agent"]="Roblox/Exploit"
}
};

if at.StatusCode==200 then
local au=V(at.Body);

if au.success==true then
ap=au.data.url;
aq=al();
return true,ap
else
ae(au.message);
return false,au.message
end
elseif at.StatusCode==429 then
local au="you are being rate limited, please wait 20 seconds and try again.";
ae(au);
return false,au
end

local au="Failed to cache link.";
ae(au);
return false,au
else
return true,ap
end
end

cacheLink();


local at=function()
local at=""
for au=1,16 do
at=at..ai(an(am()*(26))+97)
end
return at
end


for au=1,5 do
local av=at();
task.wait(0.2)
if at()==av then
local aw="platoboost nonce error.";
ae(aw);
error(aw);
end
end


local au=function()
local au,av=cacheLink();

if au then
ag(av);
end
end


local av=function(av)
local aw=at();
local ax=ar.."/public/redeem/"..aj(ab);

local ay={
identifier=W(ao()),
key=av
}

if ad then
ay.nonce=aw;
end

local az=ah{
Url=ax,
Method="POST",
Body=U(ay),
Headers={
["Content-Type"]="application/json"
}
};

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..aw.."-"..ac)then
return true
else
ae"failed to verify integrity.";
return false
end
else
return true
end
else
ae"key is invalid.";
return false
end
else
if ak(aA.message,1,27)=="unique constraint violation"then
ae"you already have an active key, please wait for it to expire before redeeming it.";
return false
else
ae(aA.message);
return false
end
end
elseif az.StatusCode==429 then
ae"you are being rate limited, please wait 20 seconds and try again.";
return false
else
ae"server returned an invalid status code, please try again later.";
return false
end
end


local aw=function(aw)
if af==true then
return false,("A request is already being sent, please slow down.")
else
af=true;
end

local ax=at();
local ay=ar.."/public/whitelist/"..aj(ab).."?identifier="..W(ao()).."&key="..aw;

if ad then
ay=ay.."&nonce="..ax;
end

local az=ah{
Url=ay,
Method="GET",
};

af=false;

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..ax.."-"..ac)then
return true,""
else
return false,("failed to verify integrity.")
end
else
return true
end
else
if ak(aw,1,4)=="KEY_"then
return true,av(aw)
else
return false,("Key is invalid.")
end
end
else
return false,(aA.message)
end
elseif az.StatusCode==429 then
return false,("You are being rate limited, please wait 20 seconds and try again.")
else
return false,("Server returned an invalid status code, please try again later.")
end
end


local ax=function(ax)
local ay=at();
local az=ar.."/public/flag/"..aj(ab).."?name="..ax;

if ad then
az=az.."&nonce="..ay;
end

local aA=ah{
Url=az,
Method="GET",
};

if aA.StatusCode==200 then
local aB=V(aA.Body);

if aB.success==true then
if ad then
if aB.data.hash==W(aj(aB.data.value).."-"..ay.."-"..ac)then
return aB.data.value
else
ae"failed to verify integrity.";
return nil
end
else
return aB.data.value
end
else
ae(aB.message);
return nil
end
else
return nil
end
end


return{
Verify=aw,
GetFlag=ax,
Copy=au,
}
end


return X end function a.h()






local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=aa(game:GetService"HttpService")
local ac={}

function ac.New(ad)
local ae=gethwid or function()
return aa(game:GetService"Players").LocalPlayer.UserId
end
local af,ag=request or http_request or syn_request,setclipboard or toclipboard

function ValidateKey(ah)
local ai="https://new.pandadevelopment.net/api/v1/keys/validate"

local aj={
ServiceID=ad,
HWID=tostring(ae()),
Key=tostring(ah),
}

local ak=ab:JSONEncode(aj)
local al,am=pcall(function()
return af{
Url=ai,
Method="POST",
Headers={
["User-Agent"]="Roblox/Exploit",
["Content-Type"]="application/json",
},
Body=ak,
}
end)

if al and am then
if am.Success then
local an,ao=pcall(function()
return ab:JSONDecode(am.Body)
end)

if an and ao then
if ao.Authenticated_Status and ao.Authenticated_Status=="Success"then
return true,"Authenticated"
else
local ap=ao.Note or"Unknown reason"
return false,"Authentication failed: "..ap
end
else
return false,"JSON decode error"
end
else
warn(
" HTTP request was not successful. Code: "
..tostring(am.StatusCode)
.." Message: "
..am.StatusMessage
)
return false,"HTTP request failed: "..am.StatusMessage
end
else
return false,"Request pcall error"
end
end

function GetKeyLink()
return"https://new.pandadevelopment.net/getkey/"..tostring(ad).."?hwid="..tostring(ae())
end

function CopyLink()
return ag(GetKeyLink())
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return ac end function a.i()









local aa={}


function aa.New(ab,ac)
local ad="https://sdkapi-public.luarmor.net/library.lua"

local ae=loadstring(
game.HttpGetAsync and game:HttpGetAsync(ad)
or HttpService:GetAsync(ad)
)()
local af=setclipboard or toclipboard

ae.script_id=ab

function ValidateKey(ag)
local ah=ae.check_key(ag);


if(ah.code=="KEY_VALID")then
return true,"Whitelisted!"

elseif(ah.code=="KEY_HWID_LOCKED")then
return false,"Key linked to a different HWID. Please reset it using our bot"

elseif(ah.code=="KEY_INCORRECT")then
return false,"Key is wrong or deleted!"
else
return false,"Key check failed:"..ah.message.." Code: "..ah.code
end
end

function CopyLink()
af(tostring(ac))
end

return{
Verify=ValidateKey,
Copy=CopyLink
}
end


return aa end function a.j()








local aa={}

function aa.New(ab,ac,ad)
JunkieProtected.API_KEY=ac
JunkieProtected.PROVIDER=ad
JunkieProtected.SERVICE_ID=ab

local function ValidateKey(ae)
if not ae or ae==""then
print"No key provided!"

return false,"No key provided. Please get a key."
end

local af=JunkieProtected.IsKeylessMode()
if af and af.keyless_mode then
print"Keyless mode enabled. Starting script..."
return true,"Keyless mode enabled. Starting script..."
end

local ag=JunkieProtected.ValidateKey{Key=ae}
if ag=="valid"then
print"Key is valid! Starting script..."
load()
if _G.JD_IsPremium then
print"Premium user detected!"
else
print"Standard user"
end

return true,"Key is valid!"
else
local ah=JunkieProtected.GetKeyLink()
print"Invalid key!"

return false,"Invalid key. Get one from:"..ah
end
end

local function copyLink()
local ae=JunkieProtected.GetKeyLink()

if setclipboard then
setclipboard(ae)
end
end
return{
Verify=ValidateKey,
Copy=copyLink
}
end

return aa end function a.k()



return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},

New=a.load'g'.New
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},

New=a.load'h'.New
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},

New=a.load'i'.New
},
junkiedevelopment={
Name="Junkie Development",
Icon="rbxassetid://106310347705078",
Args={"ServiceId","ApiKey","Provider"},

New=a.load'j'.New
},


}end function a.l()



return[[
{
    "name": "PeakxHub",
    "version": "2.1.1",
    "main": "./dist/main.lua",
    "repository": "https://github.com/Txzp/xFuxkUI-main",
    "discord": "https://discord.gg/NtaW8MjZfX",
    "author": "Pkx",
    "description": "Roblox UI Library for scripts",
    "license": "MIT",
    "scripts": {
        "dev": "bash build/build.sh dev $INPUT_FILE",
        "build": "bash build/build.sh build $INPUT_FILE",
        "live": "python3 -m http.server 8642",
        "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
        "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
        "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
        "updater": "python3 updater/main.py"
    },
    "keywords": [
        "ui-library",
        "ui-design",
        "script",
        "script-hub",
        "exploiting"
    ],
    "devDependencies": {
        "chokidar-cli": "^3.0.0",
        "concurrently": "^9.2.0"
    }
}
]]end function a.m()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al,am)
ah=ah or"Primary"
local an=al or(not ak and 10 or 99)
local ao=am or(ae=="Confirm"and Color3.fromRGB(255,60,60))
local ap
if af and af~=""then
ap=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end

local aq=ac("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=ai,
BackgroundTransparency=1,
},{
ab.NewRoundFrame(an,"Squircle",{
ThemeTag={
ImageColor3=ah=="Primary"and"Primary"or(ah=="White"and"White")or"Button",
},
ImageColor3=ao or(ah=="White"and Color3.new(1,1,1))or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=ah=="Primary"and 0 or ah=="White"and 0 or 0.9,
}),

ab.NewRoundFrame(an,"Squircle",{
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=ah=="Secondary"and 0.95 or 1,
}),

ab.NewRoundFrame(an,"Shadow-sm",{
ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",
ImageTransparency=1,
Visible=not ak,
}),




ab.NewRoundFrame(an,not ak and"Glass-1"or"Glass-0.7",{
ThemeTag={
ImageColor3="White",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.6,
Name="Outline",
}),

ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=ah~="White"and"Text"or nil,
},
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
ap,
ac("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ae or"Button",
ThemeTag={
TextColor3=(not ao and ah~="Primary"and ah~="White")and"Text",
},
TextColor3=(ao and Color3.new(1,1,1))or ah=="Primary"and Color3.new(1,1,1)
or ah=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})
local ar=ac("UIScale",{
Scale=1,
Parent=aq,
})

ab.AddSignal(aq.MouseEnter,function()
ad(ar,0.14,{Scale=1.025},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(aq.Frame,0.12,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(aq.MouseLeave,function()
ad(ar,0.18,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(aq.Frame,0.16,{ImageTransparency=1}):Play()
end)
ab.AddSignal(aq.MouseButton1Up,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)

return aq
end

return aa end function a.n()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween


function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Input"
local am=ak or 10
local an
if af and af~=""then
an=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
}
})
end

local ao=ah~="Input"

local ap=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,an and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=ao,
MultiLine=ao,
TextXAlignment="Left",
TextYAlignment=ah=="Input"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local aq=ac("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(am,"Squircle",{
ThemeTag={
ImageColor3="Accent",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=.97,
}),
ab.NewRoundFrame(am,"Glass-1",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=.75,
},{













}),
ab.NewRoundFrame(am,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=.95
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,ah=="Input"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,ah=="Input"and 0 or 12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=ah=="Input"and"Center"or"Top",
HorizontalAlignment="Left",
}),
an,
ap,
})
})
})










if aj then
ab.AddSignal(ap:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,ap.Text)
end
end)
else
ab.AddSignal(ap.FocusLost,function()
if ai then
ab.SafeCallback(ai,ap.Text)
end
end)
end

return aq
end


return aa end function a.o()
local aa=a.load'd'
local ab=aa.New
local ac=aa.Tween

local ad={
Holder=nil,
Parent=nil,
}

function ad.Create(ae,af,ag,ah,ai)
local aj={
UICorner=28,
UIPadding=12,
Window=ag,
WindUI=ah,
UIElements={},
}

if ae then
aj.UIPadding=0
end
if ae then
aj.UICorner=26
end

af=af or"Dialog"

if not ae then
aj.UIElements.FullScreen=ab("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=false,
Visible=false,
Parent=ad.Parent
or(ag and ag.UIElements and ag.UIElements.Main and ag.UIElements.Main.Main),
},{
ab("UICorner",{
CornerRadius=UDim.new(0,ag.UICorner),
}),
})
end

ab("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",
},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

aj.UIElements.Main=ab("Frame",{
Size=UDim2.new(0,280,0,0),
ThemeTag={
BackgroundColor3=af.."Background",
},
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
ZIndex=99999,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,aj.UIPadding),
PaddingLeft=UDim.new(0,aj.UIPadding),
PaddingRight=UDim.new(0,aj.UIPadding),
PaddingBottom=UDim.new(0,aj.UIPadding),
}),
})

aj.UIElements.MainContainer=aa.NewRoundFrame(aj.UICorner,"Squircle",{
Visible=false,
ImageTransparency=ae and 0.15 or 0,
Parent=ai or aj.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3=af.."Background",
ImageTransparency=af.."BackgroundTransparency",
},
ZIndex=9999,
},{
aa.NewRoundFrame(aj.UICorner,"Glass-1",{
ImageTransparency=0.89,
Size=UDim2.new(1,0,1,0)
}),
aj.UIElements.Main,
})

function aj.Open(ak)
if not ae then
aj.UIElements.FullScreen.Visible=true
aj.UIElements.FullScreen.Active=true
end

task.spawn(function()
if af=="Dialog"then
local al=aj.UIElements.MainContainer
local am=al.Position
local an=UDim2.new(
am.X.Scale,
am.X.Offset,
am.Y.Scale,
am.Y.Offset+10
)
local ao=ab("UIScale",{
Scale=0.94,
Parent=al,
})

al.Position=an
ac(
al,
0.42,
{Position=am},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ac(ao,0.42,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end

aj.UIElements.MainContainer.Visible=true

if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=0.3}):Play()
end
ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=0}):Play()

task.spawn(function()
task.wait(0.05)
aj.UIElements.Main.Visible=true
end)
end)
end

function aj.Close(ak)
if aj.IsClosing then
return function()end
end
aj.IsClosing=true

if aj.DragModule then
aj.DragModule:Set(false)
end

if not ae then
ac(aj.UIElements.FullScreen,0.2,{BackgroundTransparency=1}):Play()
aj.UIElements.FullScreen.Active=false
end
local al=aj.UIElements.MainContainer:FindFirstChildOfClass"UIScale"
if not al then
al=ab("UIScale",{
Scale=1,
Parent=aj.UIElements.MainContainer,
})
end

ac(al,0.2,{Scale=0.94},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
ac(aj.UIElements.MainContainer,0.2,{ImageTransparency=1}):Play()

task.delay(0.2,function()
if aj.UIElements.MainContainer.Parent then
aj.UIElements.MainContainer:Destroy()
end
if not ae and aj.UIElements.FullScreen.Parent then
aj.UIElements.FullScreen:Destroy()
end
end)

return function()end
end

return aj
end

return ad end function a.p()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

local ae=a.load'm'.New
local af=a.load'n'.New

function aa.new(ag,ah,ai,aj)
local ak=a.load'o'
local al=ak.Create(true,"Popup",ag.Window,ag.WindUI,ag.WindUI.ScreenGui.KeySystem)

local am={}

local an

local ao=(ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width)or 200

local ap=430
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
ap=430+(ao/2)
end

al.UIElements.Main.AutomaticSize="Y"
al.UIElements.Main.Size=UDim2.new(0,ap,0,0)

local aq

if ag.Icon then
aq=
ab.Image(ag.Icon,ag.Title..":"..ag.Icon,0,"Temp","KeySystem",ag.IconThemed)
aq.Size=UDim2.new(0,24,0,24)
aq.LayoutOrder=-1
end

local ar=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text=ag.KeySystem.Title or ag.Title,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
TextSize=20,
})

local as=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text="Key System",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
TextTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
TextSize=16,
})

local at=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aq,
ar,
})

local au=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Active=true,
},{





at,
as,
})

local av=af("Enter Key","key",nil,"Input",function(av)
an=av
end)

local aw
if ag.KeySystem.Note and ag.KeySystem.Note~=""then
aw=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.KeySystem.Note,
TextSize=18,
TextTransparency=0.4,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local ax=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
}),
}),
})

local ay
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
local az
if ag.KeySystem.Thumbnail.Title then
az=ac("TextLabel",{
Text=ag.KeySystem.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ay=ac("ImageLabel",{
Image=ag.KeySystem.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,ao,1,-12),
Position=UDim2.new(0,6,0,6),
Parent=al.UIElements.Main,
ScaleType="Crop",
},{
az,
ac("UICorner",{
CornerRadius=UDim.new(0,20),
}),
})
end

ac("Frame",{

Size=UDim2.new(1,ay and-ao or 0,1,0),
Position=UDim2.new(0,ay and ao or 0,0,0),
BackgroundTransparency=1,
Parent=al.UIElements.Main,
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
au,
aw,
av,
ax,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})

local az=ac("UIScale",{
Scale=1,
Parent=al.UIElements.MainContainer,
})

local aA=ab.Drag(al.UIElements.MainContainer,{au})
local aB=false

local function CloseKeyDialog()
if aB then
return
end
aB=true
aA:Set(false)
ad(az,0.24,{Scale=0.94},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
ad(al.UIElements.MainContainer,0.24,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
task.delay(0.24,function()
if al.UIElements.MainContainer then
al:Close()()
end
end)
end





local b=ae("Exit","log-out",function()
CloseKeyDialog()
end,"Primary",ax.Frame,nil,nil,nil,Color3.fromRGB(220,78,78))

if ay then
b.Parent=ay
b.Size=UDim2.new(0,0,0,42)
b.Position=UDim2.new(0,10,1,-10)
b.AnchorPoint=Vector2.new(0,1)
end

if ag.KeySystem.URL then
ae("Get key","key",function()
setclipboard(ag.KeySystem.URL)
end,"Secondary",ax.Frame)
end

if ag.KeySystem.API then








local d=240
local f=false
local g=ae("Get key","key",nil,"Secondary",ax.Frame)

local h=ab.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,1,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
})

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=g.Frame,
},{
h,
ac("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
}),
})

local i=ab.Image("chevron-down","chevron-down",0,"Temp","KeySystem",true)

i.Size=UDim2.new(1,0,1,0)

ac("Frame",{
Size=UDim2.new(0,21,0,21),
Parent=g.Frame,
BackgroundTransparency=1,
},{
i,
})

local l=ab.NewRoundFrame(15,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Background",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
}),
})

local m=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,d,0,0),
ClipsDescendants=true,
AnchorPoint=Vector2.new(1,0),
Parent=g,
Position=UDim2.new(1,0,1,15),
},{
l,
})

ac("TextLabel",{
Text="Select Service",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Parent=l,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
})

for p,r in next,ag.KeySystem.API do
local u=ag.WindUI.Services[r.Type]
if u then
local v={}
for x,z in next,u.Args do
table.insert(v,r[z])
end

local x=u.New(table.unpack(v))
x.Type=r.Type
table.insert(am,x)

local z=ab.Image(
r.Icon or u.Icon or Icons[r.Type]or"user",
r.Icon or u.Icon or Icons[r.Type]or"user",
0,
"Temp",
"KeySystem",
true
)
z.Size=UDim2.new(0,24,0,24)

local A=ab.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
Parent=l,
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,10),
VerticalAlignment="Center",
}),
z,
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,-34,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
HorizontalAlignment="Center",
}),
ac("TextLabel",{
Text=r.Title or u.Name,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.05,
TextSize=18,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
}),
ac("TextLabel",{
Text=r.Desc or"",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
Visible=r.Desc and true or false,
TextXAlignment="Left",
}),
}),
},true)

ab.AddSignal(A.MouseEnter,function()
ad(A,0.08,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(A.InputEnded,function()
ad(A,0.08,{ImageTransparency=1}):Play()
end)
ab.AddSignal(A.MouseButton1Click,function()
x.Copy()
ag.WindUI:Notify{
Title="Key System",
Content="Key link copied to clipboard.",
Image="key",
}
end)
end
end

ab.AddSignal(g.MouseButton1Click,function()
if not f then
ad(
m,
0.3,
{Size=UDim2.new(0,d,0,l.AbsoluteSize.Y+1)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(i,0.3,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
ad(
m,
0.25,
{Size=UDim2.new(0,d,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(i,0.25,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
f=not f
end)
end

local function handleSuccess(d)
CloseKeyDialog()
writefile("WindUI/"..(ag.Folder or"Temp").."/"..ah..".key",tostring(d))
task.wait(0.4)
ai(true)
end

local d=ae("Submit","arrow-right",function()
local d=tostring(an or"empty")local f=
ag.Folder or ag.Title

if ag.KeySystem.KeyValidator then
local g=ag.KeySystem.KeyValidator(d)

if g then
if ag.KeySystem.SaveKey then
handleSuccess(d)
else
CloseKeyDialog()
task.wait(0.4)
ai(true)
end
else
ag.WindUI:Notify{
Title="Key System. Error",
Content="Invalid key.",
Icon="triangle-alert",
}
end
elseif not ag.KeySystem.API then
local g=type(ag.KeySystem.Key)=="table"and table.find(ag.KeySystem.Key,d)
or ag.KeySystem.Key==d

if g then
if ag.KeySystem.SaveKey then
handleSuccess(d)
else
CloseKeyDialog()
task.wait(0.4)
ai(true)
end
end
else
local g,h
for i,l in next,am do
local m,p=l.Verify(d)
if m then
g,h=true,p
break
end
h=p
end

if g then
handleSuccess(d)
else
ag.WindUI:Notify{
Title="Key System. Error",
Content=h,
Icon="triangle-alert",
}
end
end
end,"Primary",ax,nil,nil,nil,Color3.fromRGB(70,190,105))

d.AnchorPoint=Vector2.new(1,0.5)
d.Position=UDim2.new(1,0,0.5,0)










al:Open()
end

return aa end function a.q()




local aa=(cloneref or clonereference or function(aa)return aa end)


local function map(ab,ac,ad,ae,af)
return(ab-ac)*(af-ae)/(ad-ac)+ae
end

local function viewportPointToWorld(ab,ac)
local ad=aa(game:GetService"Workspace").CurrentCamera:ScreenPointToRay(ab.X,ab.Y)
return ad.Origin+ad.Direction*ac
end

local function getOffset()
local ab=aa(game:GetService"Workspace").CurrentCamera.ViewportSize.Y
return map(ab,0,2560,8,56)
end

return{viewportPointToWorld,getOffset}end function a.r()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=a.load'd'
local ac=ab.New


local ad,ae=unpack(a.load'q')
local af=Instance.new("Folder",aa(game:GetService"Workspace").CurrentCamera)


local function createAcrylic()
local ag=ac("Part",{
Name="Body",
Color=Color3.new(0,0,0),
Material=Enum.Material.Glass,
Size=Vector3.new(1,1,0),
Anchored=true,
CanCollide=false,
Locked=true,
CastShadow=false,
Transparency=0.98,
},{
ac("SpecialMesh",{
MeshType=Enum.MeshType.Brick,
Offset=Vector3.new(0,0,-1E-6),
}),
})

return ag
end


local function createAcrylicBlur(ag)
local ah={}

ag=ag or 0.001
local ai={
topLeft=Vector2.new(),
topRight=Vector2.new(),
bottomRight=Vector2.new(),
}
local aj=createAcrylic()
aj.Parent=af

local function updatePositions(ak,al)
ai.topLeft=al
ai.topRight=al+Vector2.new(ak.X,0)
ai.bottomRight=al+ak
end

local function render()
local ak=aa(game:GetService"Workspace").CurrentCamera
if ak then
ak=ak.CFrame
end
local al=ak
if not al then
al=CFrame.new()
end

local am=al
local an=ai.topLeft
local ao=ai.topRight
local ap=ai.bottomRight

local aq=ad(an,ag)
local ar=ad(ao,ag)
local as=ad(ap,ag)

local at=(ar-aq).Magnitude
local au=(ar-as).Magnitude

aj.CFrame=
CFrame.fromMatrix((aq+as)/2,am.XVector,am.YVector,am.ZVector)
aj.Mesh.Scale=Vector3.new(at,au,0)
end

local function onChange(ak)
local al=ae()
local am=ak.AbsoluteSize-Vector2.new(al,al)
local an=ak.AbsolutePosition+Vector2.new(al/2,al/2)

updatePositions(am,an)
task.spawn(render)
end

local function renderOnChange()
local ak=aa(game:GetService"Workspace").CurrentCamera
if not ak then
return
end

table.insert(ah,ak:GetPropertyChangedSignal"CFrame":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"ViewportSize":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"FieldOfView":Connect(render))
task.spawn(render)
end

aj.Destroying:Connect(function()
for ak,al in ah do
pcall(function()
al:Disconnect()
end)
end
end)

renderOnChange()

return onChange,aj
end

return function(ag)
local ah={}
local ai,aj=createAcrylicBlur(ag)

local ak=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
})

ab.AddSignal(ak:GetPropertyChangedSignal"AbsolutePosition",function()
ai(ak)
end)

ab.AddSignal(ak:GetPropertyChangedSignal"AbsoluteSize",function()
ai(ak)
end)

ah.AddParent=function(al)
ab.AddSignal(al:GetPropertyChangedSignal"Visible",function()

end)
end

ah.SetVisibility=function(al)
aj.Transparency=al and 0.98 or 1
end

ah.Frame=ak
ah.Model=aj

return ah
end end function a.s()


local aa=a.load'd'
local ab=a.load'r'

local ac=aa.New

return function(ad)
local ae={}

ae.Frame=ac("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{












ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{










}),

ac("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{










}),
})


local af

task.wait()
if ad.UseAcrylic then
af=ab()

af.Frame.Parent=ae.Frame
ae.Model=af.Model
ae.AddParent=af.AddParent
ae.SetVisibility=af.SetVisibility
end

return ae,af
end end function a.t()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab={
AcrylicBlur=a.load'r',

AcrylicPaint=a.load's',
}

function ab.init()
local ac=Instance.new"DepthOfFieldEffect"
ac.FarIntensity=0
ac.InFocusRadius=0.1
ac.NearIntensity=1

local ad={}

function ab.Enable()
for ae,af in pairs(ad)do
af.Enabled=false
end
ac.Parent=aa(game:GetService"Lighting")
end

function ab.Disable()
for ae,af in pairs(ad)do
af.Enabled=af.enabled
end
ac.Parent=nil
end

local function registerDefaults()
local function register(ae)
if ae:IsA"DepthOfFieldEffect"then
ad[ae]={enabled=ae.Enabled}
end
end

for ae,af in pairs(aa(game:GetService"Lighting"):GetChildren())do
register(af)
end

if aa(game:GetService"Workspace").CurrentCamera then
for ae,af in pairs(aa(game:GetService"Workspace").CurrentCamera:GetChildren())do
register(af)
end
end
end

registerDefaults()
ab.Enable()
end

return ab end function a.u()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween


function aa.new(ae,af)
local ag={
Title=ae.Title or"Dialog",
Version=ae.Version and tostring(ae.Version),
Content=ae.Content,
Icon=ae.Icon,
IconThemed=ae.IconThemed,
Thumbnail=ae.Thumbnail,
Buttons=ae.Buttons,

IconSize=22,
}

local ah=a.load'o'
local ai=ah.Create(true,"Popup",ae.WindUI.Window,ae.WindUI,af)

local aj=200

local ak=430
if ag.Thumbnail and ag.Thumbnail.Image then
ak=430+(aj/2)
end

ai.UIElements.Main.AutomaticSize="Y"
ai.UIElements.Main.Size=UDim2.new(0,ak,0,0)



local al

if ag.Icon then
al=ab.Image(
ag.Icon,
ag.Title..":"..ag.Icon,
0,
ae.WindUI.Window,
"Popup",
true,
ae.IconThemed,
"PopupIcon"
)
al.Size=UDim2.new(0,ag.IconSize,0,ag.IconSize)
al.LayoutOrder=-1
end


local am=ac("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=ag.Title,
TextXAlignment="Left",
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="PopupTitle",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,al and-ag.IconSize-14 or 0,0,0)
})

local an
if ag.Version and ag.Version~=""then
local ao=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ag.Version,
TextSize=13,
ThemeTag={
TextColor3="Text",
},
})

an=ac("Frame",{
AutomaticSize="XY",
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.92,
},{
ac("UICorner",{
CornerRadius=UDim.new(1,0),
}),
ac("UIStroke",{
ThemeTag={
Color="Text",
},
Transparency=0.72,
Thickness=1,
}),
ao,
ac("UIPadding",{
PaddingLeft=UDim.new(0,9),
PaddingRight=UDim.new(0,9),
PaddingTop=UDim.new(0,4),
PaddingBottom=UDim.new(0,4),
}),
})
end

local ao=al and-(ag.IconSize+14)or 0
if an then
ao=ao-math.max(54,#ag.Version*8+18)-14
end
am.Size=UDim2.new(1,ao,0,0)

local ap=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
al,am,an
})

local aq=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Active=true,
},{
ap,
})

local ar=ac("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.82,
BorderSizePixel=0,
})

local as
if ag.Content and ag.Content~=""then
if ae.BulletPoints then
local at=ac("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,6),
})
local au=ac("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
at,
})

local av=0
local aw=string.gsub(tostring(ag.Content),"\r\n","\n")
for ax in string.gmatch(aw.."\n","(.-)\n")do
ax=string.gsub(ax,"^%s*(.-)%s*$","%1")
if ax~=""then
av=av+1
if string.sub(ax,1,#"•")~="•"then
ax="• "..ax
end

ac("TextLabel",{
LayoutOrder=av,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ax,
TextSize=18,
TextTransparency=0,
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
ThemeTag={
TextColor3="PopupContent",
},
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,2),
PaddingRight=UDim.new(0,2),
}),
}).Parent=au
end
end

if av>0 then
local ax=workspace.CurrentCamera
local ay=ax and ax.ViewportSize.Y or 720
local az=math.clamp(ay-220,80,320)

as=ac("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="None",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
ScrollingDirection="Y",
ScrollBarThickness=0,
ScrollBarImageTransparency=1,
ElasticBehavior="Never",
ClipsDescendants=true,
BackgroundTransparency=1,
},{
au,
})

local function UpdateContentHeight()
as.Size=UDim2.new(
1,
0,
0,
math.min(at.AbsoluteContentSize.Y,az)
)
end

ab.AddSignal(at:GetPropertyChangedSignal"AbsoluteContentSize",UpdateContentHeight)
UpdateContentHeight()
end
else
as=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.Content,
TextSize=18,
TextTransparency=0,
ThemeTag={
TextColor3="PopupContent",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end
end

local at=ac("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
HorizontalAlignment="Right"
})
})

local au
if ag.Thumbnail and ag.Thumbnail.Image then
local av
if ag.Thumbnail.Title then
av=ac("TextLabel",{
Text=ag.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
au=ac("ImageLabel",{
Image=ag.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,aj,1,0),
Parent=ai.UIElements.Main,
ScaleType="Crop"
},{
av,
ac("UICorner",{
CornerRadius=UDim.new(0,0),
})
})
end

ac("Frame",{

Size=UDim2.new(1,au and-aj or 0,1,0),
Position=UDim2.new(0,au and aj or 0,0,0),
BackgroundTransparency=1,
Parent=ai.UIElements.Main
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
aq,
ar,
as,
at,
ac("UIPadding",{
PaddingTop=UDim.new(0,18),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,24),
})
}),
})



local av=a.load'm'.New

for aw,ax in next,ag.Buttons do
av(ax.Title,ax.Icon,ax.Callback,ax.Variant,at,ai,nil,nil,ax.Color)
end

local aw=ac("UIScale",{
Scale=0.92,
Parent=ai.UIElements.MainContainer,
})

ai.DragModule=ab.Drag(ai.UIElements.MainContainer,{aq})
ai:Open()
ad(aw,0.42,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()

return ag
end

return aa end function a.v()
return function(aa,ab)
return{
Light={
Name="Light",
Accent=Color3.fromHex"#f4f4f5",
Dialog=Color3.fromHex"#ffffff",
Outline=Color3.fromHex"#000000",
Text=Color3.fromHex"#18181b",
Placeholder=Color3.fromHex"#71717a",
Background=Color3.fromHex"#f4f4f5",
Button=Color3.fromHex"#a1a1aa",
Icon=Color3.fromHex"#27272a",
Toggle=Color3.fromHex"#18181b",
Checkbox=Color3.fromHex"#18181b",
PanelBackground=Color3.fromHex"#ffffff",
PanelBackgroundTransparency=0.25,
Primary=Color3.fromHex"#0091FF",
LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.92,
SliderFill=Color3.fromHex"#18181b",
SliderKnob=Color3.fromHex"#18181b",
SliderBox=Color3.fromHex"#e4e4e7",
NotificationAccent=Color3.fromHex"#18181b",
BorderTrace=Color3.fromHex"#52525b",
DropdownTabBorder=Color3.fromHex"#000000",
CheckboxBorder=Color3.fromHex"#000000",
TabBorder=Color3.fromHex"#000000",
SectionBox=Color3.fromHex"#000000",
SectionBoxBorder=Color3.fromHex"#000000",
SectionBoxBackground=Color3.fromHex"#000000",
SectionExpandIcon=Color3.fromHex"#18181b",
SearchBarBorder=Color3.fromHex"#000000",
NotificationBorder=Color3.fromHex"#000000",
NotificationDuration=Color3.fromHex"#000000",
},
Dark={
Name="Dark",
Accent=Color3.fromHex"#0d0d0d",
Dialog=Color3.fromHex"#000000",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#7a7a7a",
Background=Color3.fromHex"#000000",
Button=Color3.fromHex"#52525b",
Icon=Color3.fromHex"#f9f9fa",
Toggle=Color3.fromHex"#2a9d5e",
Slider=Color3.fromHex"#07a4f3",
Checkbox=Color3.fromHex"#23bb42",
PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,
SliderIcon=Color3.fromHex"#908F95",
Primary=Color3.fromHex"#0091FF",
LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.83,
ElementBackground=Color3.fromHex"#000000",
ElementBackgroundTransparency=0,
ElementBorder=Color3.fromHex"#000000",
ElementBorderTransparency=0.5,
},



}

end end function a.w()
local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai)
local aj=ai or 10
local ak
if af and af~=""then
ak=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local al=ac("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,ak and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=ah and"Placeholder"or"Text",
},
Text=ae,
})

local am=ac("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
Text="",
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(aj,"Squircle",{
ThemeTag={
ImageColor3="Accent",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.97,
}),
ab.NewRoundFrame(aj,"Glass-1.4",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.48,
},{













}),
ab.NewRoundFrame(aj,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ak,
al,
}),
}),
})

return am
end

return aa end function a.x()

local aa={}

local ab=(cloneref or clonereference or function(ab)return ab end)


local ac=ab(game:GetService"UserInputService")

local ad=a.load'd'
local ae=ad.New local af=
ad.Tween


function aa.New(ag,ah,ai,aj)
local ak=ae("Frame",{
Size=UDim2.new(0,aj,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=ah,
ZIndex=999,
Active=true,
})

local al=ad.NewRoundFrame(aj/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=ak,
})

local am=ae("Frame",{
Size=UDim2.new(1,12,1,12),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
ZIndex=999,
Parent=al,
})

local an=false
local ao=0

local function updateSliderSize()
local ap=ag
local aq=ap.AbsoluteCanvasSize.Y
local ar=ap.AbsoluteWindowSize.Y

if aq<=ar then
al.Visible=false
return
end

local as=math.clamp(ar/aq,0.1,1)
al.Size=UDim2.new(1,0,as,0)
al.Visible=true
end

local function updateScrollingFramePosition()
local ap=al.Position.Y.Scale
local aq=ag.AbsoluteCanvasSize.Y
local ar=ag.AbsoluteWindowSize.Y
local as=math.max(aq-ar,0)

if as<=0 then return end

local at=math.max(1-al.Size.Y.Scale,0)
if at<=0 then return end

local au=ap/at

ag.CanvasPosition=Vector2.new(
ag.CanvasPosition.X,
au*as
)
end

local function updateThumbPosition()
if an then return end

local ap=ag.CanvasPosition.Y
local aq=ag.AbsoluteCanvasSize.Y
local ar=ag.AbsoluteWindowSize.Y
local as=math.max(aq-ar,0)

if as<=0 then
al.Position=UDim2.new(0,0,0,0)
return
end

local at=ap/as
local au=math.max(1-al.Size.Y.Scale,0)
local av=math.clamp(at*au,0,au)

al.Position=UDim2.new(0,0,av,0)
end

ad.AddSignal(ak.InputBegan,function(ap)
if(ap.UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.UserInputType.Touch)then
local aq=al.AbsolutePosition.Y
local ar=aq+al.AbsoluteSize.Y

if not(ap.Position.Y>=aq and ap.Position.Y<=ar)then
local as=ak.AbsolutePosition.Y
local at=ak.AbsoluteSize.Y
local au=al.AbsoluteSize.Y

local av=ap.Position.Y-as-au/2
local aw=at-au

local ax=math.clamp(av/aw,0,1-al.Size.Y.Scale)

al.Position=UDim2.new(0,0,ax,0)
updateScrollingFramePosition()
end
end
end)

ad.AddSignal(am.InputBegan,function(ap)
if ap.UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.UserInputType.Touch then
an=true
ao=ap.Position.Y-al.AbsolutePosition.Y

local aq
local ar

aq=ac.InputChanged:Connect(function(as)
if as.UserInputType==Enum.UserInputType.MouseMovement or as.UserInputType==Enum.UserInputType.Touch then
local at=ak.AbsolutePosition.Y
local au=ak.AbsoluteSize.Y
local av=al.AbsoluteSize.Y

local aw=as.Position.Y-at-ao
local ax=au-av

local ay=math.clamp(aw/ax,0,1-al.Size.Y.Scale)

al.Position=UDim2.new(0,0,ay,0)
updateScrollingFramePosition()
end
end)

ar=ac.InputEnded:Connect(function(as)
if as.UserInputType==Enum.UserInputType.MouseButton1 or as.UserInputType==Enum.UserInputType.Touch then
an=false
if aq then aq:Disconnect()end
if ar then ar:Disconnect()end
end
end)
end
end)

ad.AddSignal(ag:GetPropertyChangedSignal"AbsoluteWindowSize",function()
updateSliderSize()
updateThumbPosition()
end)

ad.AddSignal(ag:GetPropertyChangedSignal"AbsoluteCanvasSize",function()
updateSliderSize()
updateThumbPosition()
end)

ad.AddSignal(ag:GetPropertyChangedSignal"CanvasPosition",function()
if not an then
updateThumbPosition()
end
end)

updateSliderSize()
updateThumbPosition()

return ak
end


return aa end function a.y()
local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag)
local ah={
Title=af.Title or"Tag",
Icon=af.Icon,
Color=af.Color or Color3.fromHex"#315dff",
Radius=af.Radius or 999,
Border=af.Border or false,

TagFrame=nil,
Height=26,
Padding=10,
TextSize=14,
IconSize=16,
}

local ai
if ah.Icon then
ai=ab.Image(ah.Icon,ah.Icon,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.ImageLabel.ImageColor3=typeof(ah.Color)=="Color3"
and ab.GetTextColorForHSB(ah.Color)
or typeof(ah.Color)=="string"
and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme)))
end

local aj=ac("TextLabel",{
BackgroundTransparency=1,
AutomaticSize="XY",
TextSize=ah.TextSize,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ah.Title,
TextColor3=typeof(ah.Color)=="Color3"and ab.GetTextColorForHSB(ah.Color)or typeof(
ah.Color
)=="string"and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))),
})

local ak

if typeof(ah.Color)=="table"then
ak=ac"UIGradient"
for al,am in next,ah.Color do
ak[al]=am
end

aj.TextColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
if ai then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
end

local al=ab.NewRoundFrame(ah.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,ah.Height),
Parent=ag,
ImageColor3=typeof(ah.Color)=="Color3"and ah.Color
or typeof(ah.Color)=="table"and Color3.new(1,1,1)
or nil,
ThemeTag=typeof(ah.Color)=="string"and{
ImageColor3=ah.Color,
},
},{
ak,
ac("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Name="Content",
BackgroundTransparency=1,
},{
ai,
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,ah.Padding),
PaddingRight=UDim.new(0,ah.Padding),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,ah.Padding/1.5),
}),
}),
})

function ah.SetTitle(am,an)
ah.Title=an
aj.Text=an

return ah
end

function ah.SetColor(am,an)
ah.Color=an
if typeof(an)=="table"then
local ao=ab.GetAverageColor(an)
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(ao)}):Play()
local ap=al:FindFirstChildOfClass"UIGradient"or ac("UIGradient",{Parent=al})
for aq,ar in next,an do
ap[aq]=ar
end
ad(al,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if ak then
ak:Destroy()
end
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(an)}):Play()
if ai then
ad(ai.ImageLabel,0.06,{ImageColor3=ab.GetTextColorForHSB(an)}):Play()
end
ad(al,0.06,{ImageColor3=an}):Play()
end

return ah
end

function ah.SetIcon(am,an)
ah.Icon=an

if an then
ai=ab.Image(an,an,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.Parent=al

if typeof(ah.Color)=="Color3"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ah.Color)
elseif typeof(ah.Color)=="table"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
else
if ai then
ai:Destroy()
ai=nil
end
end
return ah
end

function ah.Destroy(am)
al:Destroy()
return ah
end

ab:OnThemeChange(function(am,an)
aj.TextColor3=ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
ai.ImageLabel.ImageColor3=
ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
end)

return ah
end

return aa end function a.z()

local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=aa(game:GetService"RunService")
local ac=aa(game:GetService"HttpService")

local ad

local ae
ae={
Folder=nil,
Path=nil,
Configs={},
Parser={
Colorpicker={
Save=function(af)
return{
__type=af.__type,
value=af.Default:ToHex(),
transparency=af.Transparency or nil,
}
end,
Load=function(af,ag)
if af and af.Update then
af:Update(Color3.fromHex(ag.value),ag.transparency or nil)
if af.Callback then
task.spawn(function()
pcall(af.Callback,af.Default,af.Transparency)
end)
end
end
end
},
Dropdown={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Select then
af:Select(ag.value)
if af.Callback then
task.spawn(function()
pcall(af.Callback,af.Value)
end)
end
end
end
},
Input={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Keybind={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Slider={
Save=function(af)
return{
__type=af.__type,
value=af.Value.Default,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(tonumber(ag.value))
end
end
},
Toggle={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
}
}

function ae.Init(af,ag)
if not ag.Folder then
warn"[ WindUI.ConfigManager ] Window.Folder is not specified."
return false
end
if ab:IsStudio()or not writefile then
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return false
end

ad=ag
ad.DataKeyCounts={}
ad.DataLoading=false
ae.Folder=ad.Folder
ae.Path="WindUI/"..tostring(ae.Folder).."/config/"

if not isfolder"WindUI"then
makefolder"WindUI"
end
if not isfolder("WindUI/"..tostring(ae.Folder))then
makefolder("WindUI/"..tostring(ae.Folder))
end
if not isfolder(ae.Path)then
makefolder(ae.Path)
end

local ah=ae:AllConfigs()

for ai,aj in next,ah do
if isfile and readfile and isfile(aj..".json")then
ae.Configs[aj]=readfile(aj..".json")
end
end

return ae
end

function ae.SetPath(af,ag)
if not ag then
warn"[ WindUI.ConfigManager ] Custom path is not specified."
return false
end

ae.Path=ag
if not ag:match"/$"then
ae.Path=ag.."/"
end

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

return true
end

function ae.CreateConfig(af,ag,ah)
local ai={
Path=ae.Path..ag..".json",
Elements={},
CustomData={},
AutoLoad=ah or false,
Version=1.2,
}

if not ag then
return false,"No config file is selected"
end

function ai.SetAsCurrent(aj)
ad.CurrentConfig=ai
end

function ai.Register(aj,ak,al)
ai.Elements[ak]=al
end

function ai.Set(aj,ak,al)
ai.CustomData[ak]=al
end

function ai.Get(aj,ak)
return ai.CustomData[ak]
end

function ai.SetAutoLoad(aj,ak)
ai.AutoLoad=ak
end

function ai.Save(aj)
if ad.PendingFlags then
for ak,al in next,ad.PendingFlags do
ai:Register(ak,al)
end
end

local ak={
__version=ai.Version,
__elements={},
__autoload=ai.AutoLoad,
__custom=ai.CustomData
}

for al,am in next,ai.Elements do
if ae.Parser[am.__type]then
ak.__elements[tostring(al)]=ae.Parser[am.__type].Save(am)
end
end

local al=ac:JSONEncode(ak)
if writefile then
writefile(ai.Path,al)
end

return ak
end

function ai.Load(aj)
if isfile and not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
local ak=readfile or function()
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return nil
end
return ac:JSONDecode(ak(ai.Path))
end)

if not ak then
return false,"Failed to parse config file"
end

if not al.__version then
local am={
__version=ai.Version,
__elements=al,
__custom={}
}
al=am
end

ad.DataLoading=true
ad.PendingConfigData=al.__elements or{}

if ad.PendingFlags then
for am,an in next,ad.PendingFlags do
ai:Register(am,an)
end
end

for am,an in next,(al.__elements or{})do
if ai.Elements[am]and ae.Parser[an.__type]then
task.spawn(function()
ae.Parser[an.__type].Load(ai.Elements[am],an)
end)
end
end

ai.CustomData=al.__custom or{}
ad.DataLoading=false

return ai.CustomData
end

function ai.Delete(aj)
if not delfile then
return false,"delfile function is not available"
end

if not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
delfile(ai.Path)
end)

if not ak then
return false,"Failed to delete config file: "..tostring(al)
end

ae.Configs[ag]=nil

if ad.CurrentConfig==ai then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ai.GetData(aj)
return{
elements=ai.Elements,
custom=ai.CustomData,
autoload=ai.AutoLoad
}
end


if isfile(ai.Path)then
local aj,ak=pcall(function()
return ac:JSONDecode(readfile(ai.Path))
end)

if aj and ak and ak.__autoload then
ai.AutoLoad=true

task.spawn(function()
task.wait(0.5)
local al,am=pcall(function()
return ai:Load()
end)
if al then
if ad.Debug then print("[ WindUI.ConfigManager ] AutoLoaded config: "..ag)end
else
warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: "..ag.." - "..tostring(am))
end
end)
end
end


ai:SetAsCurrent()
ae.Configs[ag]=ai
return ai
end

function ae.MarkDirty(af)
if not ad or not ad.DataSave or ad.DataLoading then
return
end

ad.DataDirty=true
if ad.DataSaveTask then
return
end

ad.DataSaveTask=task.delay(0.35,function()
ad.DataSaveTask=nil
if ad.DataDirty then
ad:SaveData()
end
end)
end

function ae.Config(af,ag,ah)
return ae:CreateConfig(ag,ah)
end

function ae.GetAutoLoadConfigs(af)
local ag={}

for ah,ai in pairs(ae.Configs)do
if ai.AutoLoad then
table.insert(ag,ah)
end
end

return ag
end

function ae.DeleteConfig(af,ag)
if not delfile then
return false,"delfile function is not available"
end

local ah=ae.Path..ag..".json"

if not isfile(ah)then
return false,"Config file does not exist"
end

local ai,aj=pcall(function()
delfile(ah)
end)

if not ai then
return false,"Failed to delete config file: "..tostring(aj)
end

ae.Configs[ag]=nil

if ad.CurrentConfig and ad.CurrentConfig.Path==ah then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ae.AllConfigs(af)
if not listfiles then return{}end

local ag={}
if not isfolder(ae.Path)then
makefolder(ae.Path)
return ag
end

for ah,ai in next,listfiles(ae.Path)do
local aj=ai:match"([^\\/]+)%.json$"
if aj then
table.insert(ag,aj)
end
end

return ag
end

function ae.GetConfig(af,ag)
return ae.Configs[ag]
end

return ae end function a.A()
local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween


local ae=(cloneref or clonereference or function(ae)return ae end)


ae(game:GetService"UserInputService")


function aa.New(af)
local ag={
Button=nil
}

local ah













local ai=ac("TextLabel",{
Text=af.Title,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
})

local aj=ac("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
ac("ImageLabel",{
Image=ab.Icon"move"[1],
ImageRectOffset=ab.Icon"move"[2].ImageRectPosition,
ImageRectSize=ab.Icon"move"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageColor3=Color3.new(1,1,1),
ImageTransparency=0,
})
})
local ak=ac("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=.9,
})

local al=ac("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=af.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})


local am=ac("UIScale",{
Scale=1,
})

local an=ac("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=al,
Active=false,
BackgroundTransparency=0,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
am,
ac("UICorner",{
CornerRadius=UDim.new(1,0)
}),
aj,
ak,

ac("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

ac("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),

BackgroundColor3=Color3.new(1,1,1),
},{
ac("UICorner",{
CornerRadius=UDim.new(1,-4)
}),
ah,
ac("UIListLayout",{
Padding=UDim.new(0,af.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ac("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
})
})

ag.Button=an



function ag.SetIcon(ao,ap)
if ah then
ah:Destroy()
end
if ap then
ah=ab.Image(
ap,
af.Title,
0,
af.Folder,
"OpenButton",
true,
af.IconThemed
)
ah.Size=UDim2.new(0,22,0,22)
ah.LayoutOrder=-1
ah.Parent=ag.Button.TextButton
end
end

if af.Icon then
ag:SetIcon(af.Icon)
end



ab.AddSignal(an:GetPropertyChangedSignal"AbsoluteSize",function()
al.Size=UDim2.new(
0,an.AbsoluteSize.X,
0,an.AbsoluteSize.Y
)
end)

ab.AddSignal(an.TextButton.MouseEnter,function()
ad(an.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
ab.AddSignal(an.TextButton.MouseLeave,function()
ad(an.TextButton,.1,{BackgroundTransparency=1}):Play()
end)

local ao=ab.Drag(al,nil,function(ao)
if not ao and af.SaveData then
af:SaveData()
end
end)
ag.Container=al


function ag.Visible(ap,aq)
al.Visible=aq
end

function ag.SetScale(ap,aq)
am.Scale=aq
end

function ag.Edit(ap,aq)
local ar={
Title=aq.Title,
Icon=aq.Icon,
Enabled=aq.Enabled,
Position=aq.Position,
OnlyIcon=aq.OnlyIcon or false,
Draggable=aq.Draggable or nil,
OnlyMobile=aq.OnlyMobile,
CornerRadius=aq.CornerRadius or UDim.new(1,0),
StrokeThickness=aq.StrokeThickness or 2,
Scale=aq.Scale or 1,
Color=aq.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}



if ar.Enabled==false then
af.IsOpenButtonEnabled=false
end

if ar.OnlyMobile~=false then
ar.OnlyMobile=true
else
af.IsPC=false
end


if ar.Draggable==false and aj and ak then
aj.Visible=ar.Draggable
ak.Visible=ar.Draggable

if ao then
ao:Set(ar.Draggable)
end
end

if ar.Position and al then
al.Position=ar.Position
end

if ar.OnlyIcon==true and ai then
ai.Visible=false
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
elseif ar.OnlyIcon==false then
ai.Visible=true
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end





if ai then
if ar.Title then
ai.Text=ar.Title
ab:ChangeTranslationKey(ai,ar.Title)
elseif ar.Title==nil then

end
end

if ar.Icon then
ag:SetIcon(ar.Icon)
end

if Glow then
Glow.UIGradient.Color=ar.Color
end

an.UICorner.CornerRadius=ar.CornerRadius
an.TextButton.UICorner.CornerRadius=UDim.new(ar.CornerRadius.Scale,ar.CornerRadius.Offset-4)

ag:SetScale(ar.Scale)
end

return ag
end



return aa end function a.B()

local aa={
Language="en",
Languages={
{Code="en",Name="English"},
{Code="es",Name="Español"},
{Code="uk",Name="Українська"},
},
}

local ab={
es={Settings=
"Ajustes",
["Custom settings"]="Personalizar",Zoom=
"Zoom",Transparency=
"Transparencia",Theme=
"Tema",Dark=
"Oscuro",Light=
"Claro",Language=
"Idioma",
["Notification sound"]="Sonido de avisos",
["Close Interface"]="Cerrar interfaz",Cancel=
"Cancelar",
["Yes, Close"]="Sí, cerrar",Search=
"Buscar",
["Loading..."]="Cargando...",
["Change language"]="Cambiar idioma",LanguageContent=
"El idioma se aplica a todo el hub. Pulsa Reiniciar para aplicarlo ahora, o Más tarde para la próxima vez.",Later=
"Más tarde",Restart=
"Reiniciar",
},
uk={Settings=
"Налаштування",
["Custom settings"]="Власні налаштування",Zoom=
"Масштаб",Transparency=
"Прозорість",Theme=
"Тема",Dark=
"Темна",Light=
"Світла",Language=
"Мова",
["Notification sound"]="Звук сповіщень",
["Close Interface"]="Закрити інтерфейс",CloseContent=
"Ваші налаштування збережено. Запустіть скрипт знову, коли захочете.",Cancel=
"Скасувати",
["Yes, Close"]="Так, закрити",Search=
"Пошук",
["Loading..."]="Завантаження...",
["Change language"]="Змінити мову",LanguageContent=
"Мова застосовується до всього хабу. Натисніть «Перезапустити», щоб застосувати зараз, або «Пізніше» — наступного разу.",Later=
"Пізніше",Restart=
"Перезапустити",
},
}
ab.es.CloseContent="Tus ajustes quedan guardados. Ejecuta el script de nuevo cuando quieras volver."

local ac={LanguageContent=
"The language applies to the whole hub. Restart to apply it now, or Later to use it next time.",CloseContent=
"Your settings stay saved. Run the script again whenever you want it back.",
}

local ad={}

function aa.IsBound(ae)
return ad[ae]~=nil
end

function aa.Get(ae)
local af=ab[aa.Language]
return af and af[ae]or ac[ae]or ae
end


function aa.Bind(ae,af,ag)
if not ad[ae]then
ae.Destroying:Connect(function()
ad[ae]=nil
end)
end
ad[ae]={af,ag or""}
ae.Text=aa.Get(af)..(ag or"")
end

function aa.Set(ae)
aa.Language=ae
for af,ag in next,ad do
af.Text=aa.Get(ag[1])..ag[2]
end
end

return aa end function a.C()




local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=aa(game:GetService"HttpService")
local ac=aa(game:GetService"Players")

local ad=a.load'B'

local ae={
Language=nil,
Auto=true,
Custom={},
Skip={},
}

local af={}
local ag={}
local ah={}
local ai=false
local aj=false

local function CachePath(ak)
return"WindUI/.translations-"..ak..".json"
end

local function GetCache(ak)
if not ag[ak]then
ag[ak]={}
pcall(function()
if isfile(CachePath(ak))then
ag[ak]=ab:JSONDecode(readfile(CachePath(ak)))
end
end)
end
return ag[ak]
end

local function MentionsPlayer(ak)
for al,am in next,ac:GetPlayers()do
if string.find(ak,am.Name,1,true)or string.find(ak,am.DisplayName,1,true)then
return true
end
end
return false
end

local function IsKeyName(ak)
return pcall(function()
return Enum.KeyCode[ak]
end)
end

local function IsExcluded(ak)
while ak do
if ak:GetAttribute"NoTranslate"then
return true
end
ak=ak.Parent
end
return false
end

local function CanSend(ak)
return#ak>1
and#ak<600
and string.find(ak,"%a%a")~=nil
and string.find(ak,"<",1,true)==nil
and not IsKeyName(ak)
and not MentionsPlayer(ak)
end

local function Request(ak,al)
local am=game:HttpGet(
"https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&dt=t&tl="
..al
.."&q="
..ab:UrlEncode(ak)
)
local an={}
for ao,ap in ipairs(ab:JSONDecode(am)[1])do
table.insert(an,ap[1])
end
return table.concat(an)
end

local function Show(ak,al,am)
al.Shown=am
ak.Text=am
end


local function Work()
if ai then
return
end
ai=true
task.spawn(function()
local ak=0
while#ah>0 and ak<3 do
local al=table.remove(ah,1)
local am,an=al.Language,al.Text
local ao=GetCache(am)
if am==ae.Language then
if not ao[an]then
local ap,aq=pcall(Request,an,am)
if ap and aq~=""then
ao[an]=aq
ak=0
else
ak=ak+1
end
task.wait(0.05)
end
local ap=af[al.Label]
if ao[an]and ap and ap.Original==an and am==ae.Language then
Show(al.Label,ap,ao[an])
end
end
end
table.clear(ah)
ai=false
pcall(function()
if ae.Language then
writefile(CachePath(ae.Language),ab:JSONEncode(GetCache(ae.Language)))
end
end)
end)
end

local function Apply(ak,al)
local am,an=ae.Language,al.Original
if not am or ae.Skip[an]or ad.IsBound(ak)or IsExcluded(ak)then
return
end

local ao=ae.Custom[am]
local ap=(ao and ao[an])or GetCache(am)[an]
if ap then
Show(ak,al,ap)
elseif ae.Auto and al.Requests<6 and CanSend(an)then

al.Requests=al.Requests+1
table.insert(ah,{Label=ak,Text=an,Language=am})
Work()
end
end

local function Track(ak)
if af[ak]or not(ak:IsA"TextLabel"or ak:IsA"TextButton")then
return
end
local al={Original=ak.Text,Shown=ak.Text,Requests=0}
af[ak]=al

ak:GetPropertyChangedSignal"Text":Connect(function()
if ak.Text~=al.Shown then
al.Original,al.Shown=ak.Text,ak.Text
Apply(ak,al)
end
end)
ak.Destroying:Connect(function()
af[ak]=nil
end)
Apply(ak,al)
end


function ae.Set(ak,al)
if ak==ae.Language then
return
end
ae.Language=ak
table.clear(ah)

for am,an in next,af do
if not ad.IsBound(am)then
Show(am,an,an.Original)
an.Requests=0
Apply(am,an)
end
end

if ak and not aj then
aj=true
for am,an in next,al do
an.DescendantAdded:Connect(function(ao)
task.defer(Track,ao)
end)
for ao,ap in next,an:GetDescendants()do
Track(ap)
end
end
end
end

return ae end function a.D()

local aa=a.load'd'
local ab=aa.New
local ac=aa.Tween

local ad=(cloneref or clonereference or function(ad)
return ad
end)

local ae=ad(game:GetService"HttpService")

local af=ad(game:GetService"UserInputService")

local ag=a.load'B'
local ah=a.load'C'
local ai=a.load'o'
local aj=a.load'f'

local ak={}

local al=250
local am,an,ao=50,150,10
local ap,aq,ar=50,100,10

local function GetPath(as)
local at=tostring(as.Folder or as.Title or"UI Library"):gsub("[^%w%-_ ]","_")
return"WindUI/"..at,"WindUI/"..at.."/.hub-settings.json"
end

local function Load(as)
local at={Custom=false,Zoom=100,Opacity=100,Theme=nil,Language=nil,Sound=false}
pcall(function()local
au, av=GetPath(as)
if isfile(av)then
local aw=ae:JSONDecode(readfile(av))
at.Custom=aw.Custom==true
at.Zoom=math.clamp(tonumber(aw.Zoom)or 100,am,an)
at.Theme=(aw.Theme=="Dark"or aw.Theme=="Light")and aw.Theme or nil
at.Sound=aw.Sound==true
at.Opacity=math.clamp(tonumber(aw.Opacity)or 100,ap,aq)
for ax,ay in next,ag.Languages do
if aw.Language==ay.Code then
at.Language=ay.Code
end
end
at.X,at.Y=tonumber(aw.X),tonumber(aw.Y)
end
end)
return at
end

local function Save(as,at)
pcall(function()
local au,av=GetPath(as)
if not isfolder"WindUI"then
makefolder"WindUI"
end
if not isfolder(au)then
makefolder(au)
end
writefile(av,ae:JSONEncode(at))
end)
end


function ak.GetTheme(as)
if as.Settings==false then
return nil
end
local at=Load(as)
return at.Custom and at.Theme or nil
end


function ak.GetLoadingText(as)
if as.Settings~=false then
local at=Load(as)
ag.Language=at.Custom and at.Language or"en"
end
return ag.Get"Loading..."
end

local function Text(as,at,au)
local av=ab("TextLabel",{
Text=as,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextSize=at,
TextXAlignment="Left",
BackgroundTransparency=1,
ThemeTag={
TextColor3="Text",
},
})
for aw,ax in next,au or{}do
av[aw]=ax
end
return av
end

local function Button(as,at,au,av)
local aw=ab("TextButton",{
Text=as,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextSize=14,
Size=at,
Position=au,
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=0.9,
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
},{
ab("UICorner",{
CornerRadius=UDim.new(0,7),
}),
})
aa.AddSignal(aw.MouseButton1Click,av)
return aw
end

local function Row(as,at)
return ab("Frame",{
Size=UDim2.new(1,0,0,32),
BackgroundTransparency=1,
LayoutOrder=at,
},{
Text(as,15,{Size=UDim2.new(0.5,0,1,0)}),
})
end

local function TranslatedRow(as,at)
local au=Row(as,at)
ag.Bind(au:FindFirstChildOfClass"TextLabel",as)
return au
end

local function Switch(as,at,au)
local av=ab("Frame",{
Size=UDim2.new(0,16,0,16),
AnchorPoint=Vector2.new(0,0.5),
ThemeTag={
BackgroundColor3=at and"Background"or"Text",
},
},{
ab("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

local aw=ab("TextButton",{
Text="",
Size=UDim2.new(0,40,0,22),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=as,
},{
ab("UICorner",{
CornerRadius=UDim.new(1,0),
}),
av,
})

local function Render(ax)
ac(aw,ax,{BackgroundTransparency=at and 0 or 0.82}):Play()
ac(av,ax,{Position=UDim2.new(0,at and 21 or 3,0.5,0)}):Play()
aa.SetThemeTag(av,{BackgroundColor3=at and"Background"or"Text"},ax)
end
Render(0)

aa.AddSignal(aw.MouseButton1Click,function()
at=not at
Render(0.15)
au(at)
end)
end

function ak.new(as,at,au)
local av={
State=Load(au),
Dialog=nil,
}

local aw=av.State
local ax=au.Theme or"Dark"

aj.SoundId=au.NotificationSound or aj.SoundId

local ay=aa.Language
local az

ah.Custom=au.Translations or{}
ah.Auto=au.AutoTranslate~=false
ah.Skip={}
for aA,aB in next,{au.Title,au.Author}do
ah.Skip[aB]=true
end


function av.ApplyLanguage(aA)
local aB=aw.Custom and aw.Language or nil
if aB==az then
return
end
az=aB
ag.Set(aB or"en")
at:SetLanguage(aB or ay)
aa.Language=aB or ay
ah.Set(aB,{at.ScreenGui,at.NotificationGui,at.DropdownGui,at.TooltipGui})
end

local function AskRestart()
av:Close()
as:Dialog{
Title=ag.Get"Change language",
Content=ag.Get"LanguageContent",
Buttons={
{Title=ag.Get"Later",Variant="Secondary"},
{
Title=ag.Get"Restart",
Variant="Primary",
Callback=function()

if au.OnRestart then
as:Destroy()
au.OnRestart()
else
av:ApplyLanguage()
end
end,
},
},
}
end

function av.Apply(aA)
local aB=aw.Custom
at:SetTheme(aB and aw.Theme or ax)
as:SetZoom(aB and aw.Zoom/100 or 1)
as:SetOpacity(aB and aw.Opacity/100 or 1)
aj.SoundEnabled=aB and aw.Sound
end

local function Changed()
Save(au,aw)
av:Apply()
end

local aA={}
local function StopDrag()
for aB,b in next,aA do
b:Disconnect()
end
table.clear(aA)
end


local function MakeDraggable(aB,b,d)
local f,g
table.insert(aA,b.InputBegan:Connect(function(h)
if
h.UserInputType==Enum.UserInputType.MouseButton1
or h.UserInputType==Enum.UserInputType.Touch
then
f,g=h.Position,aB.Position
end
end))
table.insert(aA,af.InputChanged:Connect(function(h)
if
f
and(
h.UserInputType==Enum.UserInputType.MouseMovement
or h.UserInputType==Enum.UserInputType.Touch
)
then
local i=h.Position-f
local l=d.AbsoluteSize
aw.X=math.clamp(g.X.Offset+i.X,al,math.max(al,l.X))
aw.Y=math.clamp(g.Y.Offset+i.Y,0,math.max(0,l.Y-60))
aB.Position=UDim2.new(0,aw.X,0,aw.Y)
end
end))
table.insert(aA,af.InputEnded:Connect(function(h)
if
f
and(
h.UserInputType==Enum.UserInputType.MouseButton1
or h.UserInputType==Enum.UserInputType.Touch
)
then
f=nil
Save(au,aw)
end
end))
end

function av.Close(aB)
StopDrag()
local b=av.Dialog
if b then
av.Dialog=nil
b:Close()
end
end

function av.Open(aB,b)
local d=at.ScreenGui.Popups
local f=ai.Create(true,"Popup",as,at,d)
av.Dialog=f

local g=f.UIElements.MainContainer
local h=f.UIElements.Main
h.AutomaticSize="Y"
h.Size=UDim2.new(0,al,0,0)


if aw.X and aw.Y then
local i=d.Parent.AbsoluteSize
g.AnchorPoint=Vector2.new(1,0)
g.Position=UDim2.new(
0,
math.clamp(aw.X,al,math.max(al,i.X)),
0,
math.clamp(aw.Y,0,math.max(0,i.Y-60))
)
elseif b then
local i=b.AbsolutePosition.X+b.AbsoluteSize.X-d.Parent.AbsolutePosition.X
local l=b.AbsolutePosition.Y+b.AbsoluteSize.Y+8-d.Parent.AbsolutePosition.Y
local m=d.Parent.AbsoluteSize
g.AnchorPoint=Vector2.new(1,0)
g.Position=UDim2.new(
0,
math.clamp(i,al+8,math.max(al+8,m.X-8)),
0,
math.clamp(l,8,math.max(8,m.Y-380))
)
end

local i=ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=aw.Custom,
LayoutOrder=3,
},{
ab("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,8),
}),
ab("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.82,
LayoutOrder=0,
ThemeTag={
BackgroundColor3="Text",
},
}),
})


local function Stepper(l,m,p,r,u,v)
local x=TranslatedRow(l,m)
local z=Text(aw[p].."%",14,{
Size=UDim2.new(0,52,1,0),
Position=UDim2.new(1,-28,0,0),
AnchorPoint=Vector2.new(1,0),
TextXAlignment="Center",
})
local function Set(A)
aw[p]=math.clamp(A,r,u)
z.Text=aw[p].."%"
Changed()
end
Button("+",UDim2.new(0,28,0,26),UDim2.new(1,-80,0.5,0),function()
Set(aw[p]+v)
end).Parent=x
z.Parent=x
Button("-",UDim2.new(0,28,0,26),UDim2.new(1,0,0.5,0),function()
Set(aw[p]-v)
end).Parent=x
x.Parent=i
end
Stepper("Zoom",1,"Zoom",am,an,ao)
Stepper("Transparency",2,"Opacity",ap,aq,ar)


local l={}
local function Choices(m,p,r,u,v,x)
local z=TranslatedRow(m,p)
local A=ab("Frame",{
Size=UDim2.new(1,0,0,#r*30-4),
BackgroundTransparency=1,
Visible=false,
LayoutOrder=p+1,
},{
ab("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,4),
}),
})
table.insert(l,A)

local B
B=Button("",UDim2.new(0,108,0,26),UDim2.new(1,0,0.5,0),function()
local C=not A.Visible
for F,G in next,l do
G.Visible=false
end
A.Visible=C
end)
B.Parent=z

local function Show(C)
for F,G in next,r do
if G[1]==C then
ag.Bind(B,G[2],"  v")
end
end
end
B.Text=tostring(aw[u]or v).."  v"
Show(aw[u]or v)

for C,F in next,r do
local G=Button("",UDim2.new(1,0,0,26),UDim2.new(1,0,0,13),function()
aw[u]=F[1]
Show(F[1])
A.Visible=false
Changed()
if x then
x(F[1])
end
end)
ag.Bind(G,F[2])
G.LayoutOrder=C
G.Parent=A
end
z.Parent=i
A.Parent=i
end

Choices("Theme",3,{{"Dark","Dark"},{"Light","Light"}},"Theme",ax)
local m={}
for p,r in next,ag.Languages do
table.insert(m,{r.Code,r.Name})
end
Choices("Language",5,m,"Language","en",function(p)
if p~=(az or"en")then
AskRestart()
end
end)

local p=TranslatedRow("Notification sound",7)
p:FindFirstChildOfClass"TextLabel".Size=UDim2.new(1,-48,1,0)
Switch(p,aw.Sound,function(r)
aw.Sound=r
Changed()
if r then
aj.PlaySound()
end
end)
p.Parent=i

local r=TranslatedRow("Custom settings",2)
r:FindFirstChildOfClass"TextLabel".Size=UDim2.new(1,-48,1,0)
Switch(r,aw.Custom,function(u)
aw.Custom=u
i.Visible=u
Changed()
av:ApplyLanguage()
end)

local u=ab("Frame",{
Size=UDim2.new(1,0,0,24),
BackgroundTransparency=1,
LayoutOrder=1,
},{
Text("Settings",18,{
Size=UDim2.new(1,-30,1,0),
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
}),
})
local v=u:FindFirstChildOfClass"TextLabel"
ag.Bind(v,"Settings")
v.Active=true
MakeDraggable(g,v,d.Parent)

Button("x",UDim2.new(0,24,0,24),UDim2.new(1,0,0.5,0),function()
av:Close()
end).Parent=u

ab("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=h,
},{
ab("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,8),
}),
ab("UIPadding",{
PaddingTop=UDim.new(0,14),
PaddingBottom=UDim.new(0,14),
PaddingLeft=UDim.new(0,14),
PaddingRight=UDim.new(0,14),
}),
u,
r,
i,
})

local x=ab("UIScale",{
Scale=0.92,
Parent=g,
})
f:Open()
ac(x,0.3,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function av.Toggle(aB,b)
if av.Dialog then
av:Close()
else
av:Open(b)
end
end

return av
end

return ak end function a.E()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={
Container=nil,
TooltipSize=16,

TooltipArrowSizeX=ai=="Small"and 16 or 24,
TooltipArrowSizeY=ai=="Small"and 6 or 9,

PaddingX=ai=="Small"and 12 or 14,
PaddingY=ai=="Small"and 7 or 9,

Radius=999,

TitleFrame=nil,
}

ah=ah or""
aj=aj~=false

local al=ac("TextLabel",{
AutomaticSize="XY",
TextWrapped=aj,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ae,
TextSize=ai=="Small"and 15 or 17,
TextTransparency=1,
ThemeTag={
TextColor3="Tooltip"..ah.."Text",
}
})

ak.TitleFrame=al

local am=ac("UIScale",{
Scale=.9
})

local an=ac("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=af,

Visible=false
},{
ac("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge)
}),
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=ag,
Name="Arrow",
},{
ac("ImageLabel",{
Size=UDim2.new(0,ak.TooltipArrowSizeX,0,ak.TooltipArrowSizeY),
BackgroundTransparency=1,

Image="rbxassetid://105854070513330",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
},{










}),
}),
ab.NewRoundFrame(ak.Radius,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
ImageTransparency=1,
Name="Background",
},{



ac("Frame",{



AutomaticSize="XY",
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ac("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),

al,
ac("UIPadding",{
PaddingTop=UDim.new(0,ak.PaddingY),
PaddingLeft=UDim.new(0,ak.PaddingX),
PaddingRight=UDim.new(0,ak.PaddingX),
PaddingBottom=UDim.new(0,ak.PaddingY),
}),
})
}),
am,
ac("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
ak.Container=an

function ak.Open(ao)
an.Visible=true


ad(an.Background,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function ak.Close(ao,ap)

ad(an.Background,.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.35,{Scale=.9},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()

ap=ap~=false
if ap then
task.wait(.35)

an.Visible=false
an:Destroy()
end
end

return ak
end



return aa end function a.F()
game:GetService"ReplicatedStorage"
local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween

local ae=(cloneref or clonereference or function(ae)
return ae
end)

ae(game:GetService"UserInputService")

local function Color3ToHSB(af)
local ag,ah,ai=af.R,af.G,af.B
local aj=math.max(ag,ah,ai)
local ak=math.min(ag,ah,ai)
local al=aj-ak

local am=0
if al~=0 then
if aj==ag then
am=(ah-ai)/al%6
elseif aj==ah then
am=(ai-ag)/al+2
else
am=(ag-ah)/al+4
end
am=am*60
else
am=0
end

local an=(aj==0)and 0 or(al/aj)
local ao=aj

return{
h=math.floor(am+0.5),
s=an,
b=ao,
}
end

local function GetPerceivedBrightness(af)
local ag=af.R
local ah=af.G
local ai=af.B
return 0.299*ag+0.587*ah+0.114*ai
end

local function GetTextColorForHSB(af)
local ag=Color3ToHSB(af)local
ah, ai, aj=ag.h, ag.s, ag.b
if GetPerceivedBrightness(af)>0.5 then
return Color3.fromHSV(ah/360,0,0.05)
else
return Color3.fromHSV(ah/360,0,0.98)
end
end

local function getElementPosition(af,ag)
if type(ag)~="number"or ag~=math.floor(ag)then
return nil,1
end






local ah=#af


if ah==0 or ag<1 or ag>ah then
return nil,2
end

local function isDelimiter(ai)
if ai==nil then
return true
end
local aj=ai.__type
return aj=="Divider"or aj=="Space"or aj=="Section"or aj=="Code"
end

if isDelimiter(af[ag])then
return nil,3
end

local function calculate(ai,aj)
if aj==1 then
return"Squircle"
end
if ai==1 then
return"Squircle-TL-TR"
end
if ai==aj then
return"Squircle-BL-BR"
end
return"Square"
end

local ai=1
local aj=0

for ak=1,ah do
local al=af[ak]
if isDelimiter(al)then
if ag>=ai and ag<=ak-1 then
local am=ag-ai+1
return calculate(am,aj)
end
ai=ak+1
aj=0
else
aj=aj+1
end
end

if ag>=ai and ag<=ah then
local ak=ag-ai+1
return calculate(ak,aj)
end

return nil,4
end

return function(af)
local ag={
Title=af.Title,
Desc=af.Desc or nil,
Hover=af.Hover,
Thumbnail=af.Thumbnail,
ThumbnailSize=af.ThumbnailSize or 80,
Image=af.Image,
IconThemed=af.IconThemed or false,
ImageSize=af.ImageSize or 30,
Color=af.Color,
Scalable=af.Scalable,
Parent=af.Parent,
Justify=af.Justify or"Between",
UIPadding=af.Window.ElementConfig.UIPadding,
UICorner=af.Window.ElementConfig.UICorner,
Size=af.Size or"Default",
UIElements={},

Index=af.Index,
}

local ah=ag.Size=="Small"and-4 or ag.Size=="Large"and 4 or 0
local ai=ag.Size=="Small"and-4 or ag.Size=="Large"and 4 or 0

local aj=ag.ImageSize
local ak=ag.ThumbnailSize
local al=true


local am=0

local an
local ao
if ag.Thumbnail then
an=aa.Image(
ag.Thumbnail,
ag.Title,
af.Window.NewElements and ag.UICorner-11 or(ag.UICorner-4),
af.Window.Folder,
"Thumbnail",
false,
ag.IconThemed
)
an.Size=UDim2.new(1,0,0,ak)
end
if ag.Image then
ao=aa.Image(
ag.Image,
ag.Title,
af.Window.NewElements and ag.UICorner-11 or(ag.UICorner-4),
af.Window.Folder,
"Image",
ag.IconThemed,
not ag.Color and true or false,
"ElementIcon"
)

if typeof(ag.Color)=="string"and not string.find(ag.Image,"rbxthumb")then
ao.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[ag.Color]))
elseif typeof(ag.Color)=="Color3"and not string.find(ag.Image,"rbxthumb")then
ao.ImageLabel.ImageColor3=GetTextColorForHSB(ag.Color)
end

ao.Size=UDim2.new(0,aj,0,aj)

am=aj
end

local function CreateText(ap,aq)
local ar=typeof(ag.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ag.Color]))
or typeof(ag.Color)=="Color3"and GetTextColorForHSB(ag.Color)

return ab("TextLabel",{
BackgroundTransparency=1,
Text=ap or"",
TextSize=aq=="Desc"and 15 or 17,
TextXAlignment="Left",
ThemeTag={
TextColor3=not ag.Color and("Element"..aq)or nil,
},
TextColor3=ag.Color and ar or nil,
TextTransparency=aq=="Desc"and 0.3 or 0,
TextWrapped=true,
Size=UDim2.new(ag.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=ag.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(aa.Font,aq=="Desc"and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
})
end

local ap=CreateText(ag.Title,"Title")
local aq=CreateText(ag.Desc,"Desc")
if not ag.Title or ag.Title==""then
aq.Visible=false
end
if not ag.Desc or ag.Desc==""then
aq.Visible=false
end

ag.UIElements.Title=ap
ag.UIElements.Desc=aq

ag.UIElements.Container=ab("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ab("UIListLayout",{
Padding=UDim.new(0,ag.UIPadding),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment=ag.Justify=="Between"and"Left"or"Center",
}),
an,
ab("Frame",{
Size=UDim2.new(
ag.Justify=="Between"and 1 or 0,
ag.Justify=="Between"and-af.TextOffset or 0,
0,
0
),
AutomaticSize=ag.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
ab("UIListLayout",{
Padding=UDim.new(0,ag.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=af.Window.NewElements and(ag.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=ag.Justify~="Between"and ag.Justify or"Center",
}),
ao,
ab("Frame",{
BackgroundTransparency=1,
AutomaticSize=ag.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
ag.Justify=="Between"and 1 or 0,
ag.Justify=="Between"and(ao and-am-ag.UIPadding or-am)
or 0,
1,
0
),
Name="TitleFrame",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,(af.Window.NewElements and ag.UIPadding/2 or 0)+ai),
PaddingLeft=UDim.new(0,(af.Window.NewElements and ag.UIPadding/2 or 0)+ah),
PaddingRight=UDim.new(
0,
(af.Window.NewElements and ag.UIPadding/2 or 0)+ah
),
PaddingBottom=UDim.new(
0,
(af.Window.NewElements and ag.UIPadding/2 or 0)+ai
),
}),
ab("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ap,
aq,
}),
}),
})





local ar=aa.Image("lock","lock",0,af.Window.Folder,"Lock",false)
ar.Size=UDim2.new(0,20,0,20)
ar.ImageLabel.ImageColor3=Color3.new(1,1,1)
ar.ImageLabel.ImageTransparency=0.4

local as=ab("TextLabel",{
Text="Locked",
TextSize=18,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
AutomaticSize="XY",
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.05,
})

local at=ab("Frame",{
Size=UDim2.new(1,ag.UIPadding*2,1,ag.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})

local au,av=ac(ag.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=at,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
ar,
as,
},nil,true)

local aw,ax=ac(ag.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=at,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local ay,az=ac(ag.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=at,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local aA,aB=ac(ag.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=at,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
},nil,true)

local b,d=ac(ag.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=at,
},{
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local f,g=ac(ag.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=ag.Color and 0.05 or nil,



Parent=af.Parent,
ThemeTag={
ImageColor3=not ag.Color and"ElementBackground"or nil,
ImageTransparency=not ag.Color and"ElementBackgroundTransparency"or nil,
},
ImageColor3=ag.Color and(typeof(ag.Color)=="string"and Color3.fromHex(
aa.Colors[ag.Color]
)or typeof(ag.Color)=="Color3"and ag.Color)or nil,
},{
ag.UIElements.Container,
at,
ab("UIPadding",{
PaddingTop=UDim.new(0,ag.UIPadding),
PaddingLeft=UDim.new(0,ag.UIPadding),
PaddingRight=UDim.new(0,ag.UIPadding),
PaddingBottom=UDim.new(0,ag.UIPadding),
}),
},true,true)

ag.UIElements.Main=f
ag.UIElements.Locked=au

if ag.Hover then
aa.AddSignal(f.MouseEnter,function()
if al then

ad(b,0.12,{ImageTransparency=0.9}):Play()
ad(aA,0.12,{ImageTransparency=0.8}):Play()
aa.AddSignal(f.MouseMoved,function(h,i)
b.HoverGradient.Offset=
Vector2.new(((h-f.AbsolutePosition.X)/f.AbsoluteSize.X)-0.5,0)
aA.HoverGradient.Offset=
Vector2.new(((h-f.AbsolutePosition.X)/f.AbsoluteSize.X)-0.5,0)
end)
end
end)
aa.AddSignal(f.InputEnded,function()
if al then

ad(b,0.12,{ImageTransparency=1}):Play()
ad(aA,0.12,{ImageTransparency=1}):Play()
end
end)
end

function ag.SetTitle(h,i)
ag.Title=i
ap.Text=i
end

function ag.SetDesc(h,i)
ag.Desc=i
aq.Text=i or""
if not i then
aq.Visible=false
elseif not aq.Visible then
aq.Visible=true
end
end

function ag.Colorize(h,i,l)
if ag.Color then
i[l]=typeof(ag.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ag.Color]))
or typeof(ag.Color)=="Color3"and GetTextColorForHSB(ag.Color)
or nil
end
end

if af.ElementTable then
aa.AddSignal(ap:GetPropertyChangedSignal"Text",function()
if ag.Title~=ap.Text then
ag:SetTitle(ap.Text)
af.ElementTable.Title=ap.Text
end
end)
aa.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ag.Desc~=aq.Text then
ag:SetDesc(aq.Text)
af.ElementTable.Desc=aq.Text
end
end)
end





function ag.SetThumbnail(h,i,l)
ag.Thumbnail=i
if l then
ag.ThumbnailSize=l
ak=l
end

if an then
if i then
an:Destroy()
an=aa.Image(
i,
ag.Title,
ag.UICorner-3,
af.Window.Folder,
"Thumbnail",
false,
ag.IconThemed
)
if an then
an.Size=UDim2.new(1,0,0,ak)
an.Parent=ag.UIElements.Container
local m=ag.UIElements.Container:FindFirstChild"UIListLayout"
if m then
an.LayoutOrder=-1
end
end
else
an.Visible=false

end
else
if i then
an=aa.Image(
i,
ag.Title,
ag.UICorner-3,
af.Window.Folder,
"Thumbnail",
false,
ag.IconThemed
)
if an then
an.Size=UDim2.new(1,0,0,ak)
an.Parent=ag.UIElements.Container
local m=ag.UIElements.Container:FindFirstChild"UIListLayout"
if m then
an.LayoutOrder=-1
end
end
end
end
end

function ag.SetImage(h,i,l)
ag.Image=i
if l then
ag.ImageSize=l
aj=l
end

if i then
local m=ao and ao.Parent or ag.UIElements.Container.TitleFrame
if ao then ao:Destroy()end

ao=aa.Image(
i,
i,
ag.UICorner-3,
af.Window.Folder,
"Image",
not ag.Color and true or false
)
if ao then
if typeof(ag.Color)=="string"and not string.find(ag.Image,"rbxthumb")then
ao.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[ag.Color]))
elseif typeof(ag.Color)=="Color3"and not string.find(ag.Image,"rbxthumb")then
ao.ImageLabel.ImageColor3=GetTextColorForHSB(ag.Color)
end


ao.Visible=true
ao.Parent=m
ao.LayoutOrder=-99

ao.Size=UDim2.new(0,aj,0,aj)
am=ag.ImageSize+ag.UIPadding
end
else
if ao then
ao.Visible=true
end
am=0
end

ag.UIElements.Container.TitleFrame.TitleFrame.Size=UDim2.new(1,-am,1,0)
end

function ag.Destroy(h)
f:Destroy()
end

function ag.Lock(h,i)
al=false
au.Active=true
au.Visible=true
as.Text=i or"Locked"
end

function ag.Unlock(h)
al=true
au.Active=false
au.Visible=false
end

function ag.Highlight(h)
local i=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.1,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.9,0.9),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=aw,
})

local l=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ay,
})

aw.ImageTransparency=0.65
ay.ImageTransparency=0.88

ad(i,0.75,{
Offset=Vector2.new(1,0),
}):Play()

ad(l,0.75,{
Offset=Vector2.new(1,0),
}):Play()

task.spawn(function()
task.wait(0.75)
aw.ImageTransparency=1
ay.ImageTransparency=1
i:Destroy()
l:Destroy()
end)
end

function ag.UpdateShape(h)
if af.Window.NewElements then
local i
if af.ParentConfig.ParentType=="Group"then
i="Squircle"
else
i=getElementPosition(h.Elements,ag.Index)
end

if i and f then
g:SetType(i)
av:SetType(i)
az:SetType(i)
ax:SetType(i.."-Outline")
d:SetType(i)
aB:SetType(i.."-Outline")
end
end
end





return ag
end end function a.G()

local aa=a.load'd'
local ab=aa.New

local ac={}

local ad=a.load'm'.New

function ac.New(ae,af)
af.Hover=false
af.TextOffset=0
af.ParentConfig=af
af.IsButtons=af.Buttons and#af.Buttons>0 and true or false

local ag={
__type="Paragraph",
Title=af.Title or"Paragraph",
Desc=af.Desc or nil,

Locked=af.Locked or false,
}
local ah=a.load'F'(af)

ag.ParagraphFrame=ah
if af.Buttons and#af.Buttons>0 then
local ai=ab("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ah.UIElements.Container
},{
ab("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
})
})


for aj,ak in next,af.Buttons do
local al=ad(ak.Title,ak.Icon,ak.Callback,"White",ai,nil,nil,af.Window.NewElements and 999 or 10)
al.Size=UDim2.new(1,0,0,38)

end
end

return ag.__type,ag

end

return ac end function a.H()
local aa=game:GetService"Players"
local ab=game:GetService"RunService"

local ac=a.load'd'
local ad=ac.New

local ae=aa.LocalPlayer
local af=ac.Icon"terminal"

local ag={}

local function FormatElapsedTime(ah)
ah=math.max(0,math.floor(ah))
local ai=math.floor(ah/3600)
local aj=math.floor(ah%3600/60)
local ak=ah%60
return string.format("%02d:%02d:%02d",ai,aj,ak)
end

local function GetExecutorName()
if ab:IsStudio()then
return"Studio"
end

local ah=identifyexecutor
if type(ah)~="function"then
ah=getexecutorname
end

if type(ah)~="function"then
return"Unknown"
end

local ai,aj=pcall(ah)
if not ai then
warn("[ WindUI.PlayerInfo ] Executor identification failed: "..tostring(aj))
return"Unknown"
end

if type(aj)~="string"or aj:match"^%s*$"then
return"Unknown"
end

return aj
end

function ag.New(ah,ai)
local aj=ai.ShowAvatar~=false
local ak=ai.ShowDisplayName~=false
local al=ai.ShowUsername~=false
local am=ai.ShowSessionTime~=false
local an=ai.ShowExecutor~=false

local ao={
__type="PlayerInfo",
Title=ai.Title or"Player",
Locked=ai.Locked or false,
Player=ae,
UIElements={},
}

local ap={
Title="",
Desc=nil,
Hover=false,
TextOffset=0,
ParentConfig=ai,
Parent=ai.Parent,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=ao,
}

local aq=a.load'F'(ap)
aq.UIElements.Container.Size=UDim2.new(1,0,0,0)
aq.UIElements.Container.TitleFrame.Visible=false

local ar=70
local as=82
local at=10
local au={}
local av=0
local aw=0

local function AddColumn(ax,ay)
table.insert(au,ax)
aw+=1
if ay then
av+=ay
end
end

if aj then
local ax=ad("ImageLabel",{
Name="Avatar",
Size=UDim2.new(0,ar,0,ar),
BackgroundTransparency=1,
Image=string.format(
"rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150",
ae.UserId
),
ScaleType="Crop",
LayoutOrder=1,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,math.max(ai.Window.ElementConfig.UICorner-4,0)),
}),
})
AddColumn(ax,ar)
end

local ax={}
local ay
local az
local function AddInfoLabel(aA,aB,b,d,f)
local g=ad("TextLabel",{
Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1,
Text=aA,
TextSize=b,
TextTransparency=f or 0,
TextXAlignment="Left",
TextTruncate="AtEnd",
FontFace=Font.new(ac.Font,d),
ThemeTag={
TextColor3="Text",
},
LayoutOrder=aB,
})
table.insert(ax,g)
return g
end

if ak then
ay=AddInfoLabel(ae.DisplayName,1,17,Enum.FontWeight.SemiBold)
end

if al then
az=AddInfoLabel("@"..ae.Name,2,14,Enum.FontWeight.Medium,0.2)
end

if an then
local aA=GetExecutorName()
local aB=ad("Frame",{
Name="Executor",
Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1,
LayoutOrder=3,
},{
ad("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,5),
}),
ad("ImageLabel",{
Size=UDim2.new(0,14,0,14),
BackgroundTransparency=1,
Image=af[1],
ImageRectOffset=af[2].ImageRectPosition,
ImageRectSize=af[2].ImageRectSize,
ThemeTag={
ImageColor3="Text",
},
}),
ad("TextLabel",{
Name="Value",
Size=UDim2.new(1,-19,1,0),
BackgroundTransparency=1,
Text="Exe: "..aA,
TextSize=13,
TextTransparency=0.2,
TextXAlignment="Left",
TextTruncate="AtEnd",
FontFace=Font.new(ac.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
}),
})
table.insert(ax,aB)
end

local aA
if#ax>0 or am then
aA=ad("Frame",{
Name="PlayerDetails",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
LayoutOrder=2,
},{
ad("UIListLayout",{
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,3),
}),
})
for aB,b in ipairs(ax)do
b.Parent=aA
end
AddColumn(aA)
end

local aB
if am then
local b=ad("Frame",{
Name="Session",
Size=UDim2.new(0,as,0,42),
BackgroundTransparency=1,
LayoutOrder=3,
},{
ad("UIListLayout",{
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Right",
Padding=UDim.new(0,2),
}),
ad("TextLabel",{
Size=UDim2.new(1,0,0,18),
BackgroundTransparency=1,
Text="Session",
TextSize=12,
TextTransparency=0.35,
TextXAlignment="Right",
FontFace=Font.new(ac.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
}),
ad("TextLabel",{
Name="Time",
Size=UDim2.new(1,0,0,22),
BackgroundTransparency=1,
Text="00:00:00",
TextSize=16,
TextXAlignment="Right",
FontFace=Font.new(ac.Font,Enum.FontWeight.SemiBold),
TextColor3=Color3.fromRGB(46,204,113),
}),
})
aB=b.Time
AddColumn(b,as)
end

local b=ad("Frame",{
Name="PlayerInfo",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ad("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,at),
}),
})

b:SetAttribute("NoTranslate",true)

local d=math.max(aw-1,0)
if aA then
aA.Size=UDim2.new(1,-av-d*at,0,0)
end

for f,g in ipairs(au)do
g.Parent=b
end

b.Parent=aq.UIElements.Container
aq.UIElements.Container.Visible=true

ao.PlayerInfoFrame=aq
ao.UIElements.Avatar=aq.UIElements.Container:FindFirstChild("Avatar",true)
ao.UIElements.DisplayName=ay
ao.UIElements.Username=az
ao.UIElements.SessionTime=aB

if aB then
task.spawn(function()
while aq.UIElements.Main.Parent do
aB.Text=FormatElapsedTime(os.clock()-ai.WindUI.StartedAt)
task.wait(1)
end
end)
end

return ao.__type,ao
end

return ag end function a.I()

local aa=a.load'd'

local ab={}

function ab.New(ac,ad)
local ae={
__type="Button",
Title=ad.Title or"Button",
Desc=ad.Desc,
Icon=ad.Icon or"mouse-pointer-click",
IconThemed=ad.IconThemed or false,
IconColor=ad.IconColor,
Color=ad.Color,
Justify=ad.Justify or"Between",
IconAlign=ad.IconAlign or"Right",
Locked=ad.Locked or false,
LockedTitle=ad.LockedTitle,
Callback=ad.Callback or function()end,
UIElements={},
}

local af=true

ae.ButtonFrame=a.load'F'{
Title=ae.Title,
Desc=ae.Desc,
Parent=ad.Parent,
Window=ad.Window,
Color=ae.Color,
Justify=ae.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=ad.Tab,
Index=ad.Index,
ElementTable=ae,
ParentConfig=ad,
Size=ad.Size,
Tags=ad.Tags,
}

ae.UIElements.ButtonIcon=aa.Image(
ae.Icon,
ae.Icon,
0,
ad.Window.Folder,
"Button",
not(ae.Color or ae.IconColor)and true or nil,
ae.IconThemed
)

if ae.IconColor then
ae.UIElements.ButtonIcon.ImageLabel.ImageColor3=ae.IconColor
end

ae.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
ae.UIElements.ButtonIcon.Parent=ae.Justify=="Between"and ae.ButtonFrame.UIElements.Main
or ae.ButtonFrame.UIElements.Container.TitleFrame
ae.UIElements.ButtonIcon.LayoutOrder=ae.IconAlign=="Left"and-99999 or 99999
ae.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
ae.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)

ae.ButtonFrame:Colorize(ae.UIElements.ButtonIcon.ImageLabel,"ImageColor3")

function ae.Lock(ag)
ae.Locked=true
af=false
return ae.ButtonFrame:Lock(ae.LockedTitle)
end

function ae.Unlock(ag)
ae.Locked=false
af=true
return ae.ButtonFrame:Unlock()
end

if ae.Locked then
ae:Lock()
end

aa.AddSignal(ae.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if af then
task.spawn(function()
aa.SafeCallback(ae.Callback)
end)
end
end)

return ae.__type,ae
end

return ab end function a.J()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

local ae=game:GetService"UserInputService"

function aa.New(af,ag)
ag=ag or{}

local ah=ag.Value~=nil and ag.Value or false
local ai=ag.Icon local aj=
ag.IconSize
local ak=ag.Parent
local al=ag.Callback
local am=ag.Window and ag.Window.NewElements or false
local an={
__type="Toggle",
Title=ag.Title or"Toggle",
Desc=ag.Desc,
Locked=ag.Locked or false,
LockedTitle=ag.LockedTitle,
Value=ah,
Callback=al or function()end,
UIElements={},

GlassSpritesheet={
Id="rbxassetid://77297718671545",
MirroredId="rbxassetid://92258969882244",
Size=Vector2.new(102,128),
Total=80,
Cols=10,
}
}

function an.GetGlassFrame(ao,ap:number):(string,Vector2,Vector2)
local aq=an.GlassSpritesheet
local ar:number

if ap<=0.4 then
ar=math.floor((ap/0.4)*(aq.Total-1))
elseif ap<0.6 then
ar=aq.Total-1
else
ar=math.floor(((ap-0.6)/0.4)*(aq.Total-1))
end

ar=math.clamp(ar,0,aq.Total-1)

local as=ap>=0.6
if as then
ar=(aq.Total-1)-ar
end

local at=as and aq.MirroredId or aq.Id

return at,
aq.Size,
Vector2.new(
(ar%aq.Cols)*aq.Size.X,
math.floor(ar/aq.Cols)*aq.Size.Y
)
end

local ao=12
local ap
if ai and ai~=""then
local aq=ab.Icon(ai)

if aq then
ap=ac("ImageLabel",{
Size=UDim2.new(0,13,0,13),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=aq[1],
ImageRectOffset=aq[2].ImageRectPosition,
ImageRectSize=aq[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end
end

local aq=a.load'F'{
Title=an.Title,
Desc=an.Desc,
Parent=ak,
TextOffset=am and 52 or 41,
Hover=false,
Tab=ag.Tab,
Index=ag.Index,
Window=ag.Window,
ElementTable=an,
ParentConfig=ag,
}

an.ToggleFrame=aq

local ar=ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Parent=aq.UIElements.Main,
})

local as=ab.NewRoundFrame(ao,"Squircle",{
ImageTransparency=.85,
ThemeTag={
ImageColor3="Text"
},
Parent=ar,
Size=UDim2.new(0,am and(52)or(40.8),0,24),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
Name="ToggleFrame",
},{
ab.NewRoundFrame(ao,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
},{
ac("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
}
})
}),


ab.NewRoundFrame(ao,"Squircle",{
Size=UDim2.new(0,am and 30 or 20,0,20),
Position=UDim2.new(0,2,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
ImageTransparency=1,
Name="Frame",
},{
ab.NewRoundFrame(ao,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,

AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Bar"
},{
ab.NewRoundFrame(ao,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=1,
},{













ab.NewRoundFrame(ao,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="GlassBackground",
ImageTransparency=0,
ThemeTag={
ImageColor3="ElementBackground",
},
ZIndex=-1,
}),
ac("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Glass",
ImageTransparency=0,
},{
ac("UICorner",{
CornerRadius=UDim.new(1,0),
})
}),
ab.NewRoundFrame(ao,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=0.3,
}),
ab.NewRoundFrame(ao,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="BarOverlay",
ImageColor3=Color3.new(1,1,1),
ZIndex=999,
})
}),
ap,
ac("UIScale",{
Scale=1,
})
}),
}),
ac("TextButton",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Name="Hitbox",
Text="",
})
})

an.UIElements.Toggle=as

local at=as:FindFirstChild("Hitbox",true)

local au
local av

local aw=am and 30 or 20
local ax=as.Size.X.Offset

function an.Set(ay,az,aA,aB)
local b=an.Value~=az
an.Value=az

if b and ag.Window and ag.Window.ConfigManager then
ag.Window.ConfigManager:MarkDirty()
end

if not aB then
if az then
ad(as.Frame,0.35,{
Position=UDim2.new(0,ax-aw-2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
else
ad(as.Frame,0.35,{
Position=UDim2.new(0,2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
else
if az then
as.Frame.Position=UDim2.new(0,ax-aw-2,0.5,0)
else
as.Frame.Position=UDim2.new(0,2,0.5,0)
end
end

local d=az and Color3.new(1,1,1)or Color3.fromRGB(145,145,145)
local f=as.Frame.Bar.Highlight.Glass
local g=as.Frame.Bar.Highlight.BarOverlay
if aB then
g.ImageColor3=d
f.ImageColor3=d
f.ImageTransparency=az and 0 or 0.15
else
ad(g,0.15,{
ImageColor3=d,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(f,{ImageColor3=d},0.15)
ad(f,0.15,{
ImageTransparency=az and 0 or 0.15,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

if az then
if ap then
ad(ap,0.1,{
ImageTransparency=0,
}):Play()
end

local h,i,l=an:GetGlassFrame(1)

as.Frame.Bar.Highlight.Glass.Image=h
as.Frame.Bar.Highlight.Glass.ImageRectSize=i
as.Frame.Bar.Highlight.Glass.ImageRectOffset=l
else
if ap then
ad(ap,0.1,{
ImageTransparency=1,
}):Play()
end

local h,i,l=an:GetGlassFrame(0)

as.Frame.Bar.Highlight.Glass.Image=h
as.Frame.Bar.Highlight.Glass.ImageRectSize=i
as.Frame.Bar.Highlight.Glass.ImageRectOffset=l
end

aA=aA~=false

task.spawn(function()
if al and aA then
ab.SafeCallback(al,az)
end
end)
end

an.SetValue=an.Set
an.SetState=an.Set

function an.Lock(ay)
an.Locked=true
if an.ToggleFrame.Lock then
return an.ToggleFrame:Lock(an.LockedTitle)
end
end

function an.Unlock(ay)
an.Locked=false
if an.ToggleFrame.Unlock then
return an.ToggleFrame:Unlock()
end
end

if an.Locked then
an:Lock()
end

if at then
ab.AddSignal(at.InputBegan,function(ay)
if an.Locked then return end
if ay.UserInputType~=Enum.UserInputType.MouseButton1 and ay.UserInputType~=Enum.UserInputType.Touch then
return
end
an:Animate(ay,an)
end)
end

function an.Animate(ay,az,aA)
if not ag.Window.IsToggleDragging then
ag.Window.IsToggleDragging=true

local aB=az.Position.X
local b=az.Position.Y
local d=as.Frame.Position.X.Offset
local f=false
local g=false

ad(as.Frame.Bar.UIScale,0.28,{Scale=1.5},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(as.Frame.Bar.Highlight.BarOverlay,0.28,{ImageTransparency=.86},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if au then au:Disconnect()end

au=ae.InputChanged:Connect(function(h)
if not ag.Window.IsToggleDragging then return end
if h.UserInputType~=Enum.UserInputType.MouseMovement and h.UserInputType~=Enum.UserInputType.Touch then return end
if f then return end

local i=math.abs(h.Position.X-aB)
math.abs(h.Position.Y-b)

if not g and i>8 then
g=true
end

local l=h.Position.X-aB
local m=math.max(2,math.min(d+l,ax-aw-2))

local p=math.clamp((m-2)/(ax-aw-4),0,1)

local r,u,v=an:GetGlassFrame(p)
as.Frame.Bar.Highlight.Glass.Image=r
as.Frame.Bar.Highlight.Glass.ImageRectSize=u
as.Frame.Bar.Highlight.Glass.ImageRectOffset=v

ad(as.Frame,0.12,{
Position=UDim2.new(0,m,0.5,0)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

if av then av:Disconnect()end

av=ae.InputEnded:Connect(function(h)
if not ag.Window.IsToggleDragging then return end
if h.UserInputType~=Enum.UserInputType.MouseButton1 and h.UserInputType~=Enum.UserInputType.Touch then return end

ag.Window.IsToggleDragging=false

if au then au:Disconnect()au=nil end
if av then av:Disconnect()av=nil end

if f then return end

if not g then
aA:Set(not aA.Value,true,false)
else
local i=as.Frame.Position.X.Offset
local l=i+aw/2
local m=l>ax/2
aA:Set(m,true,false)
end

ad(as.Frame.Bar.UIScale,0.23,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(as.Frame.Bar.Highlight.BarOverlay,0.23,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end
end

an:Set(an.Value,false,true)

return an.__type,an
end

return aa end function a.K()
local aa=(cloneref or clonereference or function(aa)return aa end)

local ab=aa(game:GetService"UserInputService")
local ac=aa(game:GetService"RunService")

local ad=a.load'd'
local ae=ad.New
local af=ad.Tween

local ag={}

local ah=false

function ag.New(ai,aj)
local ak={
__type="Slider",
Title=aj.Title or nil,
Desc=aj.Desc or nil,
Locked=aj.Locked or nil,
LockedTitle=aj.LockedTitle,
Value=aj.Value or{},
Icons=aj.Icons or nil,
IsTooltip=aj.IsTooltip or false,
IsTextbox=aj.IsTextbox,
Step=aj.Step or 1,
Callback=aj.Callback or function()end,
UIElements={},
IsFocusing=false,

Width=aj.Width or 130,
TextBoxWidth=aj.Window.NewElements and 52 or 46,
ThumbSize=13,
IconSize=26,
}
if ak.Icons=={}then
ak.Icons={
From="sfsymbols:sunMinFill",
To="sfsymbols:sunMaxFill",
}
end
if ak.IsTextbox==nil and ak.Title==nil then ak.IsTextbox=false else ak.IsTextbox=ak.IsTextbox~=false end

local al
local am
local an
local ao=ak.Value.Default or ak.Value.Min or 0

local ap=ao
local aq=(ao-(ak.Value.Min or 0))/((ak.Value.Max or 100)-(ak.Value.Min or 0))

local ar=true
local as=ak.Step%1~=0

local function FormatValue(at)
if as then
return tonumber(string.format("%.2f",at))
end
return math.floor(at+0.5)
end

local function CalculateValue(at)
if as then
return math.floor(at/ak.Step+0.5)*ak.Step
else
return math.floor(at/ak.Step+0.5)*ak.Step
end
end

local at,au
local av=32
if ak.Icons then
if ak.Icons.From then
at=ad.Image(
ak.Icons.From,
ak.Icons.From,
0,
aj.Window.Folder,
"SliderIconFrom",
true,
true,
"SliderIconFrom"
)
at.Size=UDim2.new(0,ak.IconSize,0,ak.IconSize)
av=av+ak.IconSize-2
end
if ak.Icons.To then
au=ad.Image(
ak.Icons.To,
ak.Icons.To,
0,
aj.Window.Folder,
"SliderIconTo",
true,
true,
"SliderIconTo"
)
au.Size=UDim2.new(0,ak.IconSize,0,ak.IconSize)
av=av+ak.IconSize-2
end
end
ak.SliderFrame=a.load'F'{
Title=ak.Title,
Desc=ak.Desc,
Parent=aj.Parent,
TextOffset=ak.Width,
Hover=false,
Tab=aj.Tab,
Index=aj.Index,
Window=aj.Window,
ElementTable=ak,
ParentConfig=aj,
}

ak.UIElements.SliderIcon=ad.NewRoundFrame(99,"Squircle",{
ImageTransparency=.95,
Size=UDim2.new(1,not ak.IsTextbox and-av or(-ak.TextBoxWidth-8),0,6),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
ad.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new(aq,0,1,0),
ImageTransparency=.1,
ThemeTag={
ImageColor3="SliderFill",
},
},{
ad.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,aj.Window.NewElements and(ak.ThumbSize*2)or(ak.ThumbSize+2),0,aj.Window.NewElements and(ak.ThumbSize+4)or(ak.ThumbSize+2)),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="SliderKnob",
},
Name="Thumb",
},{
ad.NewRoundFrame(99,"Glass-1",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=.6,
}),
ae("UIScale",{
Scale=1,
}),
})
})
})

ak.UIElements.SliderContainer=ae("Frame",{
Size=UDim2.new(ak.Title==nil and 1 or 0,ak.Title==nil and 0 or ak.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,ak.IsTextbox and(aj.Window.NewElements and-16 or 0)or 0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=ak.SliderFrame.UIElements.Main,
},{
ae("UIListLayout",{
Padding=UDim.new(0,ak.Title~=nil and 8 or 12),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=ak.Icons and(ak.Icons.From and(ak.Icons.To and"Center"or"Left")or ak.Icons.To and"Right")or"Center",
}),
at,
ak.UIElements.SliderIcon,
au,
ae("TextBox",{
Name="TextBox",
Size=UDim2.new(0,ak.TextBoxWidth,0,24),
TextXAlignment="Center",
Text=FormatValue(ao),
ThemeTag={
TextColor3="Text",
BackgroundColor3="SliderBox",
},
TextTransparency=.2,
BackgroundTransparency=.2,
BorderSizePixel=0,
TextSize=14,
FontFace=Font.new(ad.Font,Enum.FontWeight.Medium),
ClearTextOnFocus=false,
LayoutOrder=-1,
Visible=ak.IsTextbox,
},{
ae("UICorner",{
CornerRadius=UDim.new(0,7),
}),
ae("UIStroke",{
ThemeTag={
Color="Text",
},
Thickness=1,
Transparency=0.78,
}),
})
})

local aw
local ax=ak.UIElements.SliderIcon.Frame.Thumb.UIScale
if ak.IsTooltip then
aw=a.load'E'.New(ao,ak.UIElements.SliderIcon.Frame.Thumb,true,"Secondary","Small",false)
aw.Container.AnchorPoint=Vector2.new(0.5,1)
aw.Container.Position=UDim2.new(0.5,0,0,-8)
end

function ak.Lock(ay)
ak.Locked=true
ar=false
return ak.SliderFrame:Lock(ak.LockedTitle)
end
function ak.Unlock(ay)
ak.Locked=false
ar=true
return ak.SliderFrame:Unlock()
end

if ak.Locked then
ak:Lock()
end

local ay=aj.Tab.UIElements.ContainerFrame

function ak.Set(az,aA,aB)
if ar then
if not ak.IsFocusing and not ah and(not aB or(aB.UserInputType==Enum.UserInputType.MouseButton1 or aB.UserInputType==Enum.UserInputType.Touch))then
if aB then
al=(aB.UserInputType==Enum.UserInputType.Touch)
ay.ScrollingEnabled=false
ah=true

local b=al and aB.Position.X or ab:GetMouseLocation().X
local d=math.clamp((b-ak.UIElements.SliderIcon.AbsolutePosition.X)/ak.UIElements.SliderIcon.AbsoluteSize.X,0,1)
aA=CalculateValue(ak.Value.Min+d*(ak.Value.Max-ak.Value.Min))
aA=math.clamp(aA,ak.Value.Min or 0,ak.Value.Max or 100)
d=math.clamp((aA-(ak.Value.Min or 0))/((ak.Value.Max or 100)-(ak.Value.Min or 0)),0,1)

if aA~=ap then
ak.UIElements.SliderIcon.Frame.Size=UDim2.new(d,0,1,0)
ak.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if aw then aw.TitleFrame.Text=FormatValue(aA)end
ak.Value.Default=FormatValue(aA)
ap=aA
if aj.Window.ConfigManager then aj.Window.ConfigManager:MarkDirty()end
ad.SafeCallback(ak.Callback,FormatValue(aA))
end

am=ac.RenderStepped:Connect(function()
local f=al and aB.Position.X or ab:GetMouseLocation().X
local g=math.clamp((f-ak.UIElements.SliderIcon.AbsolutePosition.X)/ak.UIElements.SliderIcon.AbsoluteSize.X,0,1)
aA=CalculateValue(ak.Value.Min+g*(ak.Value.Max-ak.Value.Min))
aA=math.clamp(aA,ak.Value.Min or 0,ak.Value.Max or 100)
g=math.clamp((aA-(ak.Value.Min or 0))/((ak.Value.Max or 100)-(ak.Value.Min or 0)),0,1)

if aA~=ap then
ak.UIElements.SliderIcon.Frame.Size=UDim2.new(g,0,1,0)
ak.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if aw then aw.TitleFrame.Text=FormatValue(aA)end
ak.Value.Default=FormatValue(aA)
ap=aA
if aj.Window.ConfigManager then aj.Window.ConfigManager:MarkDirty()end
ad.SafeCallback(ak.Callback,FormatValue(aA))
end
end)

an=ab.InputEnded:Connect(function(f)
if(f.UserInputType==Enum.UserInputType.MouseButton1 or f.UserInputType==Enum.UserInputType.Touch)and aB==f then
am:Disconnect()
an:Disconnect()
ah=false
ay.ScrollingEnabled=true
af(ax,0.2,{Scale=1},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()

if aj.Window.NewElements then
af(ak.UIElements.SliderIcon.Frame.Thumb,.2,{ImageTransparency=0,Size=UDim2.new(0,aj.Window.NewElements and(ak.ThumbSize*2)or(ak.ThumbSize+2),0,aj.Window.NewElements and(ak.ThumbSize+4)or(ak.ThumbSize+2))},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
if aw then aw:Close(false)end
end
end)
else
aA=math.clamp(aA,ak.Value.Min or 0,ak.Value.Max or 100)

local b=math.clamp((aA-(ak.Value.Min or 0))/((ak.Value.Max or 100)-(ak.Value.Min or 0)),0,1)
aA=CalculateValue(ak.Value.Min+b*(ak.Value.Max-ak.Value.Min))
aA=math.clamp(aA,ak.Value.Min or 0,ak.Value.Max or 100)
b=math.clamp((aA-(ak.Value.Min or 0))/((ak.Value.Max or 100)-(ak.Value.Min or 0)),0,1)

if aA~=ap then
af(ak.UIElements.SliderIcon.Frame,0.12,{
Size=UDim2.new(b,0,1,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if aw then aw.TitleFrame.Text=FormatValue(aA)end
ak.Value.Default=FormatValue(aA)
ap=aA
if aj.Window.ConfigManager then aj.Window.ConfigManager:MarkDirty()end
ad.SafeCallback(ak.Callback,FormatValue(aA))
end
end
end
end
end

function ak.SetMax(az,aA)
ak.Value.Max=aA

local aB=tonumber(ak.Value.Default)or ap
if aB>aA then
ak:Set(aA)
else
local b=math.clamp((aB-(ak.Value.Min or 0))/(aA-(ak.Value.Min or 0)),0,1)
af(ak.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

function ak.SetMin(az,aA)
ak.Value.Min=aA

local aB=tonumber(ak.Value.Default)or ap
if aB<aA then
ak:Set(aA)
else
local b=math.clamp((aB-aA)/((ak.Value.Max or 100)-aA),0,1)
af(ak.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

ad.AddSignal(ak.UIElements.SliderContainer.TextBox.FocusLost,function()
local az=tonumber(ak.UIElements.SliderContainer.TextBox.Text)
if az then
ak:Set(az)
else
ak.UIElements.SliderContainer.TextBox.Text=FormatValue(ap)
if aw then aw.TitleFrame.Text=FormatValue(ap)end
end
end)

ad.AddSignal(ak.UIElements.SliderContainer.InputBegan,function(az)
if ak.Locked or ah then
return
end

ak:Set(ao,az)

if az.UserInputType==Enum.UserInputType.MouseButton1 or az.UserInputType==Enum.UserInputType.Touch then
af(ax,0.2,{Scale=1.18},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
if aj.Window.NewElements then
af(ak.UIElements.SliderIcon.Frame.Thumb,.24,{ImageTransparency=.85,Size=UDim2.new(0,(aj.Window.NewElements and(ak.ThumbSize*2)or(ak.ThumbSize))+8,0,ak.ThumbSize+8)},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
if aw then aw:Open()end
end
end)

return ak.__type,ak
end

return ag end function a.L()

local aa=(cloneref or clonereference or function(aa)return aa end)

local ab=aa(game:GetService"UserInputService")

local ac=a.load'd'
local ad=ac.New local ae=
ac.Tween

local af={
UICorner=6,
UIPadding=8,
}

local ag=a.load'w'.New

function af.New(ah,ai)
local function NormalizeKeyCode(aj)
if typeof(aj)=="EnumItem"then
return aj.Name
elseif type(aj)=="string"then
return aj
else
return"F"
end
end

local aj={
__type="Keybind",
Title=ai.Title or"Keybind",
Desc=ai.Desc or nil,
Locked=ai.Locked or false,
LockedTitle=ai.LockedTitle,
Value=NormalizeKeyCode(ai.Value)or"F",
Callback=ai.Callback or function()end,
CanChange=ai.CanChange or true,
Picking=false,
UIElements={},
}
local ak=ai.Window.Keybinds
table.insert(ak,aj)

local al=true

aj.KeybindFrame=a.load'F'{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=85,
Hover=aj.CanChange,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
ParentConfig=ai,
}

aj.UIElements.Keybind=ag(aj.Value,nil,aj.KeybindFrame.UIElements.Main,nil,ai.Window.NewElements and 12 or 10)

aj.UIElements.Keybind.Size=UDim2.new(
0,24
+aj.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,
0,
42
)
aj.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
aj.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)

ad("UIScale",{
Parent=aj.UIElements.Keybind,
Scale=.85,
})

ac.AddSignal(aj.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal"TextBounds",function()
aj.UIElements.Keybind.Size=UDim2.new(
0,24
+aj.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,
0,
42
)
end)

function aj.Lock(am)
aj.Locked=true
al=false
return aj.KeybindFrame:Lock(aj.LockedTitle)
end
function aj.Unlock(am)
aj.Locked=false
al=true
return aj.KeybindFrame:Unlock()
end

function aj.Set(am,an)
local ao=NormalizeKeyCode(an)
for ap,aq in next,ak do
if aq~=aj and aq.__type=="Keybind"and aq.Value==ao then
return false
end
end

aj.Value=ao
aj.UIElements.Keybind.Frame.Frame.TextLabel.Text=ao
if ai.Window.ConfigManager then
ai.Window.ConfigManager:MarkDirty()
end
return true
end

if aj.Locked then
aj:Lock()
end

local am
local an

local function StopPicking()
if am then
am:Disconnect()
am=nil
end
if an then
an:Disconnect()
an=nil
end
aj.Picking=false
aj.UIElements.Keybind.Frame.Frame.TextLabel.Text=aj.Value
end
aj.CancelPicking=StopPicking

local function GetInputKey(ao)
if ao.UserInputType==Enum.UserInputType.Keyboard and ao.KeyCode~=Enum.KeyCode.Unknown then
return ao.KeyCode.Name
elseif ao.UserInputType==Enum.UserInputType.MouseButton1 then
return"MouseLeft"
elseif ao.UserInputType==Enum.UserInputType.MouseButton2 then
return"MouseRight"
end
end

local function IsDuplicateKey(ao)
for ap,aq in next,ak do
if aq~=aj and aq.__type=="Keybind"and aq.Value==ao then
return true
end
end
return false
end

local function IsAnyKeybindPicking()
for ao,ap in next,ak do
if ap.__type=="Keybind"and ap.Picking then
return true
end
end
return false
end

ac.AddSignal(aj.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if al then
if aj.CanChange then
if aj.Picking then
return
end

aj.Picking=true
aj.UIElements.Keybind.Frame.Frame.TextLabel.Text="..."

task.delay(0.2,function()
if not aj.Picking or not aj.KeybindFrame.UIElements.Main.Parent then
return
end

am=ab.InputBegan:Connect(function(ao)
local ap=GetInputKey(ao)
if not ap then
return
end

if am then
am:Disconnect()
am=nil
end

an=ab.InputEnded:Connect(function(aq)
if GetInputKey(aq)~=ap then
return
end

if IsDuplicateKey(ap)then
StopPicking()
ai.Window:Dialog{
Title="Peakx Warning",
Content="No duplicate keys are allowed.",
Buttons={
{
Title="Confirm",
Variant="Primary",
Callback=function()
print"Confirmed"
end,
},
},
}
return
end

local ar=aj.Picking
StopPicking()
if ar then
aj:Set(ap)
end
end)
end)
end)
end
end
end)

ac.AddSignal(ab.InputBegan,function(ao,ap)
if ab:GetFocusedTextBox()then
return
end

if not al or IsAnyKeybindPicking()then
return
end

if ao.UserInputType==Enum.UserInputType.Keyboard then
if ao.KeyCode.Name==aj.Value then
ac.SafeCallback(aj.Callback,ao.KeyCode.Name)
end
elseif ao.UserInputType==Enum.UserInputType.MouseButton1 and aj.Value=="MouseLeft"then
ac.SafeCallback(aj.Callback,"MouseLeft")
elseif ao.UserInputType==Enum.UserInputType.MouseButton2 and aj.Value=="MouseRight"then
ac.SafeCallback(aj.Callback,"MouseRight")
end
end)

return aj.__type,aj
end

return af end function a.M()
local aa=a.load'd'
local ab=aa.New local ac=
aa.Tween

local ad={
UICorner=8,
UIPadding=8,
}local ae=a.load'm'


.New
local af=a.load'n'.New

function ad.New(ag,ah)
local ai={
__type="Input",
Title=ah.Title or"Input",
Desc=ah.Desc or nil,
Type=ah.Type or"Input",
Locked=ah.Locked or false,
LockedTitle=ah.LockedTitle,
InputIcon=ah.InputIcon or false,
Placeholder=ah.Placeholder or"Enter Text...",
Value=ah.Value or"",
Callback=ah.Callback or function()end,
ClearTextOnFocus=ah.ClearTextOnFocus or false,
UIElements={},

Width=150,
}

local aj=true

ai.InputFrame=a.load'F'{
Title=ai.Title,
Desc=ai.Desc,
Parent=ah.Parent,
TextOffset=ai.Width,
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
Window=ah.Window,
ElementTable=ai,
ParentConfig=ah,
}

local ak=af(
ai.Placeholder,
ai.InputIcon,
ai.Type=="Textarea"and ai.InputFrame.UIElements.Container or ai.InputFrame.UIElements.Main,
ai.Type,
function(ak)
ai:Set(ak,true)
end,
nil,
ah.Window.NewElements and 12 or 10,
ai.ClearTextOnFocus
)

if ai.Type=="Input"then
ak.Size=UDim2.new(0,ai.Width,0,36)
ak.Position=UDim2.new(1,0,ah.Window.NewElements and 0 or 0.5,0)
ak.AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5)
else
ak.Size=UDim2.new(1,0,0,148)
end

ab("UIScale",{
Parent=ak,
Scale=1,
})

function ai.Lock(al)
ai.Locked=true
aj=false
return ai.InputFrame:Lock(ai.LockedTitle)
end
function ai.Unlock(al)
ai.Locked=false
aj=true
return ai.InputFrame:Unlock()
end


function ai.Set(al,am,an)
if aj then
ai.Value=am
if ah.Window.ConfigManager then
ah.Window.ConfigManager:MarkDirty()
end
aa.SafeCallback(ai.Callback,am)

if not an then
ak.Frame.Frame.TextBox.Text=am
end
end
end

function ai.SetPlaceholder(al,am)
ak.Frame.Frame.TextBox.PlaceholderText=am
ai.Placeholder=am
end

ai:Set(ai.Value)

if ai.Locked then
ai:Lock()
end

return ai.__type,ai
end

return ad end function a.N()
local aa=a.load'd'
local ab=aa.New

local ad={}

function ad.New(ae,af)
local ag=ab("Frame",{
Size=af.ParentType~="Group"and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=.9,
ThemeTag={
BackgroundColor3="Text"
}
})
local ah=ab("Frame",{
Parent=af.Parent,
Size=af.ParentType~="Group"and UDim2.new(1,-7,0,7)or UDim2.new(0,7,1,-7),
BackgroundTransparency=1,
},{
ag
})

return"Divider",{__type="Divider",ElementFrame=ah}
end

return ad end function a.O()
local aa={}

local ab=(cloneref or clonereference or function(ab)
return ab
end)

local ad=ab(game:GetService"UserInputService")
local ae=ab(game:GetService"Players").LocalPlayer:GetMouse()
local af=ab(game:GetService"Workspace").CurrentCamera

local ag=workspace.CurrentCamera

local ah=a.load'n'.New

local ai=a.load'd'
local aj=ai.New
local ak=ai.Tween

function aa.New(al,am,an,ao,ap)
local aq={}

if not am.Callback then
ap="Menu"
end

am.UIElements.UIListLayout=aj("UIListLayout",{
Padding=UDim.new(0,an.MenuPadding/1.5),
FillDirection="Vertical",
HorizontalAlignment="Center",
})

am.UIElements.Menu=ai.NewRoundFrame(an.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="Background",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
aj("UIPadding",{
PaddingTop=UDim.new(0,an.MenuPadding),
PaddingLeft=UDim.new(0,an.MenuPadding),
PaddingRight=UDim.new(0,an.MenuPadding),
PaddingBottom=UDim.new(0,an.MenuPadding),
}),
aj("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,an.MenuPadding),
}),
aj("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,am.SearchBarEnabled and-an.MenuPadding-an.SearchBarHeight),

ClipsDescendants=true,
LayoutOrder=999,
Name="Frame",
},{
aj("UICorner",{
CornerRadius=UDim.new(0,an.MenuCorner-an.MenuPadding),
}),
aj("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
},{
am.UIElements.UIListLayout,
}),
}),
})
local ar=aj("UIScale",{
Scale=1,
Parent=am.UIElements.Menu,
})

am.UIElements.MenuCanvas=aj("Frame",{
Size=UDim2.new(0,am.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,

Parent=al.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
am.UIElements.Menu,
aj("UISizeConstraint",{
MinSize=Vector2.new(170,0),
MaxSize=Vector2.new(300,400),
}),
})

local function RecalculateCanvasSize()
am.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,am.UIElements.UIListLayout.AbsoluteContentSize.Y)
end

local function RecalculateListSize()
local as=ag.ViewportSize.Y*0.6

local at=am.UIElements.UIListLayout.AbsoluteContentSize.Y
local au=am.SearchBarEnabled and(an.SearchBarHeight+(an.MenuPadding*3))
or(an.MenuPadding*2)
local av=at+au

if av>as then
am.UIElements.MenuCanvas.Size=
UDim2.fromOffset(am.UIElements.MenuCanvas.AbsoluteSize.X,as)
else
am.UIElements.MenuCanvas.Size=
UDim2.fromOffset(am.UIElements.MenuCanvas.AbsoluteSize.X,av)
end
end

function UpdatePosition()
local as=am.UIElements.Dropdown or am.DropdownFrame.UIElements.Main
local at=am.UIElements.MenuCanvas

local au=af.ViewportSize.Y
-(as.AbsolutePosition.Y+as.AbsoluteSize.Y)
-an.MenuPadding
-54
local av=at.AbsoluteSize.Y+an.MenuPadding

local aw=-54
if au<av then
aw=av-au-54
end

at.Position=UDim2.new(
0,
as.AbsolutePosition.X+as.AbsoluteSize.X,
0,
as.AbsolutePosition.Y+as.AbsoluteSize.Y-aw+(an.MenuPadding*2)
)
end

local as

function aq.Display(at)
local au=am.Values
local av=""

if am.Multi then
local aw={}
if typeof(am.Value)=="table"then
for ax,ay in ipairs(am.Value)do
local az=typeof(ay)=="table"and ay.Title or ay
aw[az]=true
end
end

for ax,ay in ipairs(au)do
local az=typeof(ay)=="table"and ay.Title or ay
if aw[az]then
av=av..az..", "
end
end

if#av>0 then
av=av:sub(1,#av-2)
end
else
av=typeof(am.Value)=="table"and(am.Value.Title or am.Value[1])or am.Value or""
end

if am.UIElements.Dropdown then
am.UIElements.Dropdown.Frame.Frame.TextLabel.Text=(av==""and"--"or av)
end
end

local function Callback(at)
aq:Display()
if al.Window.ConfigManager then
al.Window.ConfigManager:MarkDirty()
end
if am.Callback then
task.spawn(function()
ai.SafeCallback(am.Callback,am.Value)
end)
else
task.spawn(function()
ai.SafeCallback(at)
end)
end
end

function aq.LockValues(at,au)
if not au then
return
end

for av,aw in next,am.Tabs do
if aw and aw.UIElements and aw.UIElements.TabItem then
local ax=aw.Name
local ay=false

for az,aA in next,au do
if ax==aA then
ay=true
break
end
end

if ay then
ak(aw.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()
ak(aw.UIElements.TabItem.Highlight,0.1,{ImageTransparency=1}):Play()
ak(aw.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.6}):Play()
if aw.UIElements.TabIcon then
ak(aw.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.6}):Play()
end

aw.UIElements.TabItem.Active=false
aw.Locked=true
else
if aw.Selected then
ak(aw.UIElements.TabItem,0.1,{ImageTransparency=0.95}):Play()
ak(aw.UIElements.TabItem.Highlight,0.1,{ImageTransparency=0.75}):Play()
ak(aw.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if aw.UIElements.TabIcon then
ak(aw.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
else
ak(aw.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()
ak(aw.UIElements.TabItem.Highlight,0.1,{ImageTransparency=1}):Play()
ak(
aw.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=ap=="Dropdown"and 0.4 or 0.05}
):Play()
if aw.UIElements.TabIcon then
ak(
aw.UIElements.TabIcon.ImageLabel,
0.1,
{ImageTransparency=ap=="Dropdown"and 0.2 or 0}
):Play()
end
end

aw.UIElements.TabItem.Active=true
aw.Locked=false
end
end
end
end

function aq.Refresh(at,au)
for av,aw in next,am.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not aw:IsA"UIListLayout"then
aw:Destroy()
end
end

am.Tabs={}

if am.SearchBarEnabled then
if not as then
as=ah("Search...","search",am.UIElements.Menu,nil,function(av)
for aw,ax in next,am.Tabs do
if string.find(string.lower(ax.Name),string.lower(av),1,true)then
ax.UIElements.TabItem.Visible=true
else
ax.UIElements.TabItem.Visible=false
end
RecalculateListSize()
RecalculateCanvasSize()
end
end,true)
as.Size=UDim2.new(1,0,0,an.SearchBarHeight)
as.Position=UDim2.new(0,0,0,0)
as.Name="SearchBar"
end
end

for av,aw in next,au do
if aw.Type~="Divider"then
local ax={
Name=typeof(aw)=="table"and aw.Title or aw,
Desc=typeof(aw)=="table"and aw.Desc or nil,
Icon=typeof(aw)=="table"and aw.Icon or nil,
IconSize=typeof(aw)=="table"and aw.IconSize or nil,
Original=aw,
Selected=false,
Locked=typeof(aw)=="table"and aw.Locked or false,
UIElements={},
}
local ay
if ax.Icon then
ay=ai.Image(ax.Icon,ax.Icon,0,al.Window.Folder,"Dropdown",true)
ay.Size=
UDim2.new(0,ax.IconSize or an.TabIcon,0,ax.IconSize or an.TabIcon)
ay.ImageLabel.ImageTransparency=ap=="Dropdown"and 0.2 or 0
ax.UIElements.TabIcon=ay
end
ax.UIElements.TabItem=ai.NewRoundFrame(
an.MenuCorner-an.MenuPadding,
"Squircle",
{
Size=UDim2.new(1,0,0,36),
AutomaticSize=ax.Desc and"Y",
ImageTransparency=1,
Parent=am.UIElements.Menu.Frame.ScrollingFrame,
ThemeTag={
ImageColor3="Text",
},
Active=not ax.Locked,
},
{
ai.NewRoundFrame(an.MenuCorner-an.MenuPadding,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="DropdownTabBorder",
},
ImageTransparency=1,
Name="Highlight",
},{













}),
aj("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
aj("UIListLayout",{
Padding=UDim.new(0,an.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aj("UIPadding",{
PaddingTop=UDim.new(0,an.TabPadding),
PaddingLeft=UDim.new(0,an.TabPadding),
PaddingRight=UDim.new(0,an.TabPadding),
PaddingBottom=UDim.new(0,an.TabPadding),
}),
aj("UICorner",{
CornerRadius=UDim.new(0,an.MenuCorner-an.MenuPadding),
}),
ay,
aj("Frame",{
Size=UDim2.new(1,ay and-an.TabPadding-an.TabIcon or 0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Name="Title",
},{
aj("TextLabel",{
Text=ax.Name,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ap=="Dropdown"and 0.4 or 0.05,
LayoutOrder=999,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
}),
aj("TextLabel",{
Text=ax.Desc or"",
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ap=="Dropdown"and 0.6 or 0.35,
LayoutOrder=999,
AutomaticSize="Y",
TextWrapped=true,
Size=UDim2.new(1,0,0,0),
Visible=ax.Desc and true or false,
Name="Desc",
}),
aj("UIListLayout",{
Padding=UDim.new(0,an.TabPadding/3),
FillDirection="Vertical",
}),
}),
}),
},
true
)
ax.UIElements.HoverScale=aj("UIScale",{
Scale=1,
Parent=ax.UIElements.TabItem,
})

if ax.Locked then
ax.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.6
if ax.UIElements.TabIcon then
ax.UIElements.TabIcon.ImageLabel.ImageTransparency=0.6
end
end

if am.Multi and typeof(am.Value)=="string"then
for az,aA in next,am.Values do
if typeof(aA)=="table"then
if aA.Title==am.Value then
am.Value={aA}
end
else
if aA==am.Value then
am.Value={am.Value}
end
end
end
end

if am.Multi then
local az=false
if typeof(am.Value)=="table"then
for aA,aB in ipairs(am.Value)do
local b=typeof(aB)=="table"and aB.Title or aB
if b==ax.Name then
az=true
break
end
end
end
ax.Selected=az
else
local az=typeof(am.Value)=="table"and am.Value.Title or am.Value
ax.Selected=az==ax.Name
end

if ax.Selected and not ax.Locked then
ax.UIElements.TabItem.ImageTransparency=0.95
ax.UIElements.TabItem.Highlight.ImageTransparency=0.75
ax.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0
if ax.UIElements.TabIcon then
ax.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
end

am.Tabs[av]=ax

aq:Display()

if ap=="Dropdown"then
if not ax.Locked then
ai.AddSignal(ax.UIElements.TabItem.MouseEnter,function()
ak(ax.UIElements.HoverScale,0.12,{Scale=0.98}):Play()
ak(ax.UIElements.TabItem,0.12,{
Position=UDim2.new(0,3,0,0),
ImageTransparency=0.95,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
ai.AddSignal(ax.UIElements.TabItem.MouseLeave,function()
ak(ax.UIElements.HoverScale,0.16,{Scale=1}):Play()
ak(ax.UIElements.TabItem,0.16,{
Position=UDim2.new(0,0,0,0),
ImageTransparency=ax.Selected and 0.95 or 1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end
ai.AddSignal(ax.UIElements.TabItem.MouseButton1Click,function()
if ax.Locked then
return
end

if am.Multi then
if not ax.Selected then
ax.Selected=true
ak(ax.UIElements.TabItem,0.1,{ImageTransparency=0.95}):Play()
ak(ax.UIElements.TabItem.Highlight,0.1,{ImageTransparency=0.75}):Play()
ak(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
ak(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(am.Value,ax.Original)
else
if not am.AllowNone and#am.Value==1 then
return
end
ax.Selected=false
ak(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()
ak(ax.UIElements.TabItem.Highlight,0.1,{ImageTransparency=1}):Play()
ak(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.4}):Play()
if ax.UIElements.TabIcon then
ak(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end

for az,aA in next,am.Value do
if typeof(aA)=="table"and(aA.Title==ax.Name)or(aA==ax.Name)then
table.remove(am.Value,az)
break
end
end
end
else
for az,aA in next,am.Tabs do
ak(aA.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()
ak(aA.UIElements.TabItem.Highlight,0.1,{ImageTransparency=1}):Play()
ak(
aA.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=0.4}
):Play()
if aA.UIElements.TabIcon then
ak(aA.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
aA.Selected=false
end
ax.Selected=true
ak(ax.UIElements.HoverScale,0.1,{Scale=0.97},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(ax.UIElements.TabItem,0.1,{ImageTransparency=0.95}):Play()
ak(ax.UIElements.TabItem.Highlight,0.1,{ImageTransparency=0.75}):Play()
ak(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
ak(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
am.Value=ax.Original
end
Callback()
if not am.Multi then
aq:Close()
end
end)
elseif ap=="Menu"then
if not ax.Locked then
ai.AddSignal(ax.UIElements.TabItem.MouseEnter,function()
ak(ax.UIElements.HoverScale,0.12,{Scale=0.98}):Play()
ak(ax.UIElements.TabItem,0.12,{
Position=UDim2.new(0,3,0,0),
ImageTransparency=0.95,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
ai.AddSignal(ax.UIElements.TabItem.InputEnded,function()
ak(ax.UIElements.HoverScale,0.16,{Scale=1}):Play()
ak(ax.UIElements.TabItem,0.16,{
Position=UDim2.new(0,0,0,0),
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end
ai.AddSignal(ax.UIElements.TabItem.MouseButton1Click,function()
if ax.Locked then
return
end
ak(ax.UIElements.HoverScale,0.1,{Scale=0.97}):Play()
Callback(aw.Callback or function()end)
aq:Close(true)
end)
end

RecalculateCanvasSize()
RecalculateListSize()
else a.load'N'
:New{Parent=am.UIElements.Menu.Frame.ScrollingFrame}
end
end










am.UIElements.MenuCanvas.Size=UDim2.new(
0,
am.MenuWidth+6+6+5+5+18+6+6,
am.UIElements.MenuCanvas.Size.Y.Scale,
am.UIElements.MenuCanvas.Size.Y.Offset
)
Callback()

am.Values=au
end

aq:Refresh(am.Values)

function aq.Select(at,au)
if au then
am.Value=au
else
if am.Multi then
am.Value={}
else
am.Value=nil
end
end
aq:Refresh(am.Values)
if al.Window.ConfigManager then
al.Window.ConfigManager:MarkDirty()
end
end

RecalculateListSize()
RecalculateCanvasSize()

function aq.Open(at)
if ao and not am.Opened then
am.Opened=true
UpdatePosition()
am.UIElements.Menu.Visible=true
am.UIElements.MenuCanvas.Visible=true
am.UIElements.MenuCanvas.Active=true
am.UIElements.Menu.Size=UDim2.new(1,0,0,0)
am.UIElements.Menu.ImageTransparency=1
ar.Scale=0.96
ak(am.UIElements.Menu,0.2,{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.05,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(ar,0.24,{
Scale=1,
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
end

function aq.Close(at,au)
am.Opened=false

if au then
am.UIElements.Menu.Visible=false
am.UIElements.MenuCanvas.Visible=false
am.UIElements.MenuCanvas.Active=false
ar.Scale=1
return
end

ak(am.UIElements.Menu,0.18,{
Size=UDim2.new(1,0,0,0),
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()
ak(ar,0.18,{
Scale=0.96,
},Enum.EasingStyle.Quad,Enum.EasingDirection.In):Play()

task.spawn(function()
task.wait(0.18)
if am.Opened then
return
end
am.UIElements.Menu.Visible=false
am.UIElements.MenuCanvas.Visible=false
am.UIElements.MenuCanvas.Active=false
ar.Scale=1
end)
end

ai.AddSignal(
(
am.UIElements.Dropdown and am.UIElements.Dropdown.MouseButton1Click
or am.DropdownFrame.UIElements.Main.MouseButton1Click
),
function()
aq:Open()
end
)

ai.AddSignal(ad.InputBegan,function(at)
if
at.UserInputType==Enum.UserInputType.MouseButton1
or at.UserInputType==Enum.UserInputType.Touch
then
local au=am.UIElements.MenuCanvas
local av,aw=au.AbsolutePosition,au.AbsoluteSize

local ax=am.UIElements.Dropdown or am.DropdownFrame.UIElements.Main
local ay=ax.AbsolutePosition
local az=ax.AbsoluteSize

local aA=ae.X>=ay.X
and ae.X<=ay.X+az.X
and ae.Y>=ay.Y
and ae.Y<=ay.Y+az.Y

local aB=ae.X>=av.X
and ae.X<=av.X+aw.X
and ae.Y>=av.Y
and ae.Y<=av.Y+aw.Y

if al.Window.CanDropdown and am.Opened and not aA and not aB then
aq:Close()
end
end
end)

ai.AddSignal(
am.UIElements.Dropdown and am.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition"
or am.DropdownFrame.UIElements.Main:GetPropertyChangedSignal"AbsolutePosition",
UpdatePosition
)

return aq
end

return aa end function a.P()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")
aa(game:GetService"Players").LocalPlayer:GetMouse()local ab=
aa(game:GetService"Workspace").CurrentCamera

local ad=a.load'd'
local ae=ad.New local af=
ad.Tween

local ag=a.load'w'.New local ah=a.load'n'
.New
local ai=a.load'O'.New local aj=

workspace.CurrentCamera

local ak={
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}

function ak.New(al,am)
local an={
__type="Dropdown",
Title=am.Title or"Dropdown",
Desc=am.Desc or nil,
Locked=am.Locked or false,
LockedTitle=am.LockedTitle,
Values=am.Values or{},
MenuWidth=am.MenuWidth or 180,
Value=am.Value~=nil and am.Value or am.Default,
AllowNone=am.AllowNone,
SearchBarEnabled=am.SearchBarEnabled or false,
Multi=am.Multi,
Callback=am.Callback or nil,

UIElements={},

Opened=false,
Tabs={},

Width=150,
}

if an.Multi and not an.Value then
an.Value={}
end
if an.Values and typeof(an.Value)=="number"then
an.Value=an.Values[an.Value]
end

local ao=true

an.DropdownFrame=a.load'F'{
Title=an.Title,
Desc=an.Desc,
Parent=am.Parent,
TextOffset=an.Callback and an.Width or 20,
Hover=not an.Callback and true or false,
Tab=am.Tab,
Index=am.Index,
Window=am.Window,
ElementTable=an,
ParentConfig=am,
}

if an.Callback then
an.UIElements.Dropdown=
ag("",nil,an.DropdownFrame.UIElements.Main,nil,am.Window.NewElements and 12 or 10)

an.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
an.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,an.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)

an.UIElements.Dropdown.Size=UDim2.new(0,an.Width,0,36)
an.UIElements.Dropdown.Position=UDim2.new(1,0,am.Window.NewElements and 0 or 0.5,0)
an.UIElements.Dropdown.AnchorPoint=Vector2.new(1,am.Window.NewElements and 0 or 0.5)





end

an.DropdownMenu=ai(am,an,ak,ao,"Dropdown")

an.Display=an.DropdownMenu.Display
an.Refresh=an.DropdownMenu.Refresh
an.Select=an.DropdownMenu.Select
an.Open=an.DropdownMenu.Open
an.Close=an.DropdownMenu.Close

ae("ImageLabel",{
Image=ad.Icon"chevrons-up-down"[1],
ImageRectOffset=ad.Icon"chevrons-up-down"[2].ImageRectPosition,
ImageRectSize=ad.Icon"chevrons-up-down"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,an.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=an.UIElements.Dropdown and an.UIElements.Dropdown.Frame
or an.DropdownFrame.UIElements.Main,
})

function an.Lock(ap)
an.Locked=true
ao=false
return an.DropdownFrame:Lock(an.LockedTitle)
end
function an.Unlock(ap)
an.Locked=false
ao=true
return an.DropdownFrame:Unlock()
end

if an.Locked then
an:Lock()
end

return an.__type,an
end

return ak end function a.Q()







local aa={}
local ad={
lua={
"and","break","or","else","elseif","if","then","until","repeat","while","do","for","in","end",
"local","return","function","export",
},
rbx={
"game","workspace","script","math","string","table","task","wait","select","next","Enum",
"tick","assert","shared","loadstring","tonumber","tostring","type",
"typeof","unpack","Instance","CFrame","Vector3","Vector2","Color3","UDim","UDim2","Ray","BrickColor",
"OverlapParams","RaycastParams","Axes","Random","Region3","Rect","TweenInfo",
"collectgarbage","not","utf8","pcall","xpcall","_G","setmetatable","getmetatable","os","pairs","ipairs"
},
operators={
"#","+","-","*","%","/","^","=","~","=","<",">",
}
}

local ae={
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}

local function createKeywordSet(ag)
local ai={}
for aj,ak in ipairs(ag)do
ai[ak]=true
end
return ai
end

local ag=createKeywordSet(ad.lua)
local ai=createKeywordSet(ad.rbx)
local aj=createKeywordSet(ad.operators)

local function getHighlight(ak,al)
local am=ak[al]

if ae[am.."_color"]then
return ae[am.."_color"]
end

if tonumber(am)then
return ae.numbers
elseif am=="nil"then
return ae.null
elseif am:sub(1,2)=="--"then
return ae.comment
elseif aj[am]then
return ae.operator
elseif ag[am]then
return ae.lua
elseif ai[am]then
return ae.rbx
elseif am:sub(1,1)=="\""or am:sub(1,1)=="\'"then
return ae.str
elseif am=="true"or am=="false"then
return ae.boolean
end

if ak[al+1]=="("then
if ak[al-1]==":"then
return ae.self_call
end

return ae.call
end

if ak[al-1]=="."then
if ak[al-2]=="Enum"then
return ae.rbx
end

return ae.local_property
end
end

function aa.run(ak)
local al={}
local am=""

local an=false
local ao=false
local ap=false

for aq=1,#ak do
local ar=ak:sub(aq,aq)

if ao then
if ar=="\n"and not ap then
table.insert(al,am)
table.insert(al,ar)
am=""

ao=false
elseif ak:sub(aq-1,aq)=="]]"and ap then
am=am.."]"

table.insert(al,am)
am=""

ao=false
ap=false
else
am=am..ar
end
elseif an then
if ar==an and ak:sub(aq-1,aq-1)~="\\"or ar=="\n"then
am=am..ar
an=false
else
am=am..ar
end
else
if ak:sub(aq,aq+1)=="--"then
table.insert(al,am)
am="-"
ao=true
ap=ak:sub(aq+2,aq+3)=="[["
elseif ar=="\""or ar=="\'"then
table.insert(al,am)
am=ar
an=ar
elseif aj[ar]then
table.insert(al,am)
table.insert(al,ar)
am=""
elseif ar:match"[%w_]"then
am=am..ar
else
table.insert(al,am)
table.insert(al,ar)
am=""
end
end
end

table.insert(al,am)

local aq={}

for ar,as in ipairs(al)do
local at=getHighlight(al,ar)

if at then
local au=string.format("<font color = \"#%s\">%s</font>",at:ToHex(),as:gsub("<","&lt;"):gsub(">","&gt;"))

table.insert(aq,au)
else
table.insert(aq,as)
end
end

return table.concat(aq)
end

return aa end function a.R()
local aa={}

local ad=a.load'd'
local ae=ad.New
local ag=ad.Tween

local ai=a.load'Q'

function aa.New(aj,ak,al,am,an)
local ao={
Radius=12,
Padding=10
}

local ap=ae("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=14,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ae("UIPadding",{
PaddingTop=UDim.new(0,ao.Padding+3),
PaddingLeft=UDim.new(0,ao.Padding+3),
PaddingRight=UDim.new(0,ao.Padding+3),
PaddingBottom=UDim.new(0,ao.Padding+3),
})
})
ap.Font="Code"

local aq=ae("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticCanvasSize="X",
ScrollingDirection="X",
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
},{
ap
})

local ar=ae("TextButton",{
BackgroundTransparency=1,
Size=UDim2.new(0,30,0,30),
Position=UDim2.new(1,-ao.Padding/2,0,ao.Padding/2),
AnchorPoint=Vector2.new(1,0),
Visible=am and true or false,
},{
ad.NewRoundFrame(ao.Radius-4,"Squircle",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Button",
},{
ae("UIScale",{
Scale=1,
}),
ae("ImageLabel",{
Image=ad.Icon"copy"[1],
ImageRectSize=ad.Icon"copy"[2].ImageRectSize,
ImageRectOffset=ad.Icon"copy"[2].ImageRectPosition,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=.1,
})
})
})

ad.AddSignal(ar.MouseEnter,function()
ag(ar.Button,.05,{ImageTransparency=.95}):Play()
ag(ar.Button.UIScale,.05,{Scale=.9}):Play()
end)
ad.AddSignal(ar.InputEnded,function()
ag(ar.Button,.08,{ImageTransparency=1}):Play()
ag(ar.Button.UIScale,.08,{Scale=1}):Play()
end)

local as=ad.NewRoundFrame(ao.Radius,"Squircle",{



ImageColor3=Color3.fromHex"#212121",
ImageTransparency=.035,
Size=UDim2.new(1,0,0,20+(ao.Padding*2)),
AutomaticSize="Y",
Parent=al,
},{
ad.NewRoundFrame(ao.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=.955,
}),
ae("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
},{
ad.NewRoundFrame(ao.Radius,"Squircle-TL-TR",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=.96,
Size=UDim2.new(1,0,0,20+(ao.Padding*2)),
Visible=ak and true or false
},{
ae("ImageLabel",{
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Image="rbxassetid://132464694294269",



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=.2,
}),
ae("TextLabel",{
Text=ak,



TextColor3=Color3.fromHex"#ffffff",
TextTransparency=.2,
TextSize=16,
AutomaticSize="Y",
FontFace=Font.new(ad.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,ar and-20-(ao.Padding*2),0,0)
}),
ae("UIPadding",{

PaddingLeft=UDim.new(0,ao.Padding+3),
PaddingRight=UDim.new(0,ao.Padding+3),

}),
ae("UIListLayout",{
Padding=UDim.new(0,ao.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
})
}),
aq,
ae("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
})
}),
ar,
})

ao.CodeFrame=as
aq:SetAttribute("NoTranslate",true)

ad.AddSignal(ap:GetPropertyChangedSignal"TextBounds",function()
aq.Size=UDim2.new(1,0,0,(ap.TextBounds.Y/(an or 1))+((ao.Padding+3)*2))
end)

function ao.Set(at)
ap.Text=ai.run(at)
end

function ao.Destroy()
as:Destroy()
ao=nil
end

ao.Set(aj)

ad.AddSignal(ar.MouseButton1Click,function()
if am then
am()
local at=ad.Icon"check"
ar.Button.ImageLabel.Image=at[1]
ar.Button.ImageLabel.ImageRectSize=at[2].ImageRectSize
ar.Button.ImageLabel.ImageRectOffset=at[2].ImageRectPosition

task.wait(1)
local au=ad.Icon"copy"
ar.Button.ImageLabel.Image=au[1]
ar.Button.ImageLabel.ImageRectSize=au[2].ImageRectSize
ar.Button.ImageLabel.ImageRectOffset=au[2].ImageRectPosition
end
end)
return ao
end


return aa end function a.S()
local aa=a.load'd'local ad=
aa.New


local ae=a.load'R'

local ag={}

function ag.New(ai,aj)
local ak={
__type="Code",
Title=aj.Title,
Code=aj.Code,
OnCopy=aj.OnCopy,
}

local al=not ak.Locked











local am=ae.New(ak.Code,ak.Title,aj.Parent,function()
if al then
local am=ak.Title or"code"
local an,ao=pcall(function()
toclipboard(ak.Code)

if ak.OnCopy then ak.OnCopy()end
end)
if not an then
aj.WindUI:Notify{
Title="Error",
Content="The "..am.." is not copied. Error: "..ao,
Icon="x",
Duration=5,
}
end
end
end,aj.WindUI.UIScale,ak)

function ak.SetCode(an,ao)
am.Set(ao)
ak.Code=ao
end

function ak.Set(an,ao)
return ak.SetCode(ao)
end

function ak.Destroy(an)
am.Destroy()
ak=nil
end

ak.ElementFrame=am.CodeFrame

return ak.__type,ak
end

return ag end function a.T()
local aa=a.load'd'
local ad=aa.New local ae=
aa.Tween

local ag=(cloneref or clonereference or function(ag)return ag end)

local ai=ag(game:GetService"UserInputService")
ag(game:GetService"TouchInputService")
local aj=ag(game:GetService"RunService")
local ak=ag(game:GetService"Players")

local al=aj.RenderStepped
local am=ak.LocalPlayer
local an=am:GetMouse()

local ao=a.load'm'.New
local ap=a.load'n'.New

local aq={
UICorner=9,

}

function aq.Colorpicker(ar,as,at,au,av)
local aw={
__type="Colorpicker",
Title=as.Title,
Desc=as.Desc,
Default=as.Value or as.Default,
Callback=as.Callback,
Transparency=as.Transparency,
UIElements=as.UIElements,

TextPadding=10,
}

function aw.SetHSVFromRGB(ax,ay)
local az,aA,aB=Color3.toHSV(ay)
aw.Hue=az
aw.Sat=aA
aw.Vib=aB
end

aw:SetHSVFromRGB(aw.Default)

local ax=a.load'o'
local ay=ax.Create(nil,"Dialog",at,au,at.UIElements.Main.Main)

aw.ColorpickerFrame=ay

ay.UIElements.Main.Size=UDim2.new(1,0,0,0)



local az,aA,aB=aw.Hue,aw.Sat,aw.Vib

aw.UIElements.Title=ad("TextLabel",{
Text=aw.Title,
TextSize=20,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text"
},
BackgroundTransparency=1,
Parent=ay.UIElements.Main
},{
ad("UIPadding",{
PaddingTop=UDim.new(0,aw.TextPadding/2),
PaddingLeft=UDim.new(0,aw.TextPadding/2),
PaddingRight=UDim.new(0,aw.TextPadding/2),
PaddingBottom=UDim.new(0,aw.TextPadding/2),
})
})





local b=ad("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=HueDragHolder,
BackgroundColor3=aw.Default
},{
ad("UICorner",{
CornerRadius=UDim.new(1,0),
})
})

aw.UIElements.SatVibMap=ad("ImageLabel",{
Size=UDim2.fromOffset(160,158),
Position=UDim2.fromOffset(0,40+aw.TextPadding),
Image="rbxassetid://4155801252",
BackgroundColor3=Color3.fromHSV(az,1,1),
BackgroundTransparency=0,
Parent=ay.UIElements.Main,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=.85,
ZIndex=99999,
},{
ad("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
}
})
}),

b,
})

aw.UIElements.Inputs=ad("Frame",{
AutomaticSize="XY",
Size=UDim2.new(0,0,0,0),
Position=UDim2.fromOffset(aw.Transparency and 240 or 210,40+aw.TextPadding),
BackgroundTransparency=1,
Parent=ay.UIElements.Main
},{
ad("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Vertical",
})
})





local d=ad("Frame",{
BackgroundColor3=aw.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=aw.Transparency,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

ad("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(85,208+aw.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=ay.UIElements.Main,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=.85,
ZIndex=99999,
},{
ad("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
}
})
}),







d,
})

local f=ad("Frame",{
BackgroundColor3=aw.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,
ZIndex=9,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

ad("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,208+aw.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=ay.UIElements.Main,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,8),
}),







aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=.85,
ZIndex=99999,
},{
ad("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
}
})
}),
f,
})

local g={}

for h=0,1,0.1 do
table.insert(g,ColorSequenceKeypoint.new(h,Color3.fromHSV(h,1,1)))
end

local h=ad("UIGradient",{
Color=ColorSequence.new(g),
Rotation=90,
})

local i=ad("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
})

local l=ad("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=i,


BackgroundColor3=aw.Default
},{
ad("UIStroke",{
Thickness=2,
Transparency=.1,
ThemeTag={
Color="Text",
},
}),
ad("UICorner",{
CornerRadius=UDim.new(1,0),
})
})

local m=ad("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(180,40+aw.TextPadding),
Parent=ay.UIElements.Main,
},{
ad("UICorner",{
CornerRadius=UDim.new(1,0),
}),
h,
i,
})


function CreateNewInput(p,r)
local u=ap(p,nil,aw.UIElements.Inputs)

ad("TextLabel",{
BackgroundTransparency=1,
TextTransparency=.4,
TextSize=17,
FontFace=Font.new(aa.Font,Enum.FontWeight.Regular),
AutomaticSize="XY",
ThemeTag={
TextColor3="Placeholder",
},
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Parent=u.Frame,
Text=p,
})

ad("UIScale",{
Parent=u,
Scale=.85,
})

u.Frame.Frame.TextBox.Text=r
u.Size=UDim2.new(0,150,0,42)

return u
end

local function ToRGB(p)
return{
R=math.floor(p.R*255),
G=math.floor(p.G*255),
B=math.floor(p.B*255)
}
end

local p=CreateNewInput("Hex","#"..aw.Default:ToHex())

local r=CreateNewInput("Red",ToRGB(aw.Default).R)
local u=CreateNewInput("Green",ToRGB(aw.Default).G)
local v=CreateNewInput("Blue",ToRGB(aw.Default).B)
local x
if aw.Transparency then
x=CreateNewInput("Alpha",((1-aw.Transparency)*100).."%")
end

local z=ad("Frame",{
Size=UDim2.new(1,0,0,40),
AutomaticSize="Y",
Position=UDim2.new(0,0,0,254+aw.TextPadding),
BackgroundTransparency=1,
Parent=ay.UIElements.Main,
LayoutOrder=4,
},{
ad("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),






})

local A={
{
Title="Cancel",
Variant="Secondary",
Callback=function()end
},
{
Title="Apply",
Icon="chevron-right",
Variant="Primary",
Callback=function()av(Color3.fromHSV(aw.Hue,aw.Sat,aw.Vib),aw.Transparency)end
}
}

for B,C in next,A do
local F=ao(C.Title,C.Icon,C.Callback,C.Variant,z,ay,false)
F.Size=UDim2.new(0.5,-3,0,40)
F.AutomaticSize="None"
end



local B,C,F
if aw.Transparency then
local G=ad("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
})

C=ad("ImageLabel",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=G,

},{
ad("UIStroke",{
Thickness=2,
Transparency=.1,
ThemeTag={
Color="Text",
},
}),
ad("UICorner",{
CornerRadius=UDim.new(1,0),
})

})

F=ad("Frame",{
Size=UDim2.fromScale(1,1),
},{
ad("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
Rotation=270,
}),
ad("UICorner",{
CornerRadius=UDim.new(0,6),
}),
})

B=ad("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(210,40+aw.TextPadding),
Parent=ay.UIElements.Main,
BackgroundTransparency=1,
},{
ad("UICorner",{
CornerRadius=UDim.new(1,0),
}),
ad("ImageLabel",{
Image="rbxassetid://14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
ad("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
F,
G,
})
end

function aw.Round(G,H,J)
if J==0 then
return math.floor(H)
end
H=tostring(H)
return H:find"%."and tonumber(H:sub(1,H:find"%."+J))or H
end


function aw.Update(G,H,J)
if H then az,aA,aB=Color3.toHSV(H)else az,aA,aB=aw.Hue,aw.Sat,aw.Vib end

aw.UIElements.SatVibMap.BackgroundColor3=Color3.fromHSV(az,1,1)
b.Position=UDim2.new(aA,0,1-aB,0)
b.BackgroundColor3=Color3.fromHSV(az,aA,aB)
f.BackgroundColor3=Color3.fromHSV(az,aA,aB)
l.BackgroundColor3=Color3.fromHSV(az,1,1)
l.Position=UDim2.new(0.5,0,az,0)

p.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(az,aA,aB):ToHex()
r.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(az,aA,aB)).R
u.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(az,aA,aB)).G
v.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(az,aA,aB)).B

if J or aw.Transparency then
f.BackgroundTransparency=aw.Transparency or J
F.BackgroundColor3=Color3.fromHSV(az,aA,aB)
C.BackgroundColor3=Color3.fromHSV(az,aA,aB)
C.BackgroundTransparency=aw.Transparency or J
C.Position=UDim2.new(0.5,0,1-aw.Transparency or J,0)
x.Frame.Frame.TextBox.Text=aw:Round((1-aw.Transparency or J)*100,0).."%"
end
end

aw:Update(aw.Default,aw.Transparency)




local function GetRGB()
local G=Color3.fromHSV(aw.Hue,aw.Sat,aw.Vib)
return{R=math.floor(G.r*255),G=math.floor(G.g*255),B=math.floor(G.b*255)}
end



local function clamp(G,H,J)
return math.clamp(tonumber(G)or 0,H,J)
end

aa.AddSignal(p.Frame.Frame.TextBox.FocusLost,function(G)
if G then
local H=p.Frame.Frame.TextBox.Text:gsub("#","")
local J,L=pcall(Color3.fromHex,H)
if J and typeof(L)=="Color3"then
aw.Hue,aw.Sat,aw.Vib=Color3.toHSV(L)
aw:Update()
aw.Default=L
end
end
end)

local function updateColorFromInput(G,H)
aa.AddSignal(G.Frame.Frame.TextBox.FocusLost,function(J)
if J then
local L=G.Frame.Frame.TextBox
local M=GetRGB()
local N=clamp(L.Text,0,255)
L.Text=tostring(N)

M[H]=N
local O=Color3.fromRGB(M.R,M.G,M.B)
aw.Hue,aw.Sat,aw.Vib=Color3.toHSV(O)
aw:Update()
end
end)
end

updateColorFromInput(r,"R")
updateColorFromInput(u,"G")
updateColorFromInput(v,"B")

if aw.Transparency then
aa.AddSignal(x.Frame.Frame.TextBox.FocusLost,function(G)
if G then
local H=x.Frame.Frame.TextBox
local J=clamp(H.Text,0,100)
H.Text=tostring(J)

aw.Transparency=1-J*0.01
aw:Update(nil,aw.Transparency)
end
end)
end



local G=aw.UIElements.SatVibMap
aa.AddSignal(G.InputBegan,function(H)
if H.UserInputType==Enum.UserInputType.MouseButton1 or H.UserInputType==Enum.UserInputType.Touch then
while ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
local J=G.AbsolutePosition.X
local L=J+G.AbsoluteSize.X
local M=math.clamp(an.X,J,L)

local N=G.AbsolutePosition.Y
local O=N+G.AbsoluteSize.Y
local P=math.clamp(an.Y,N,O)

aw.Sat=(M-J)/(L-J)
aw.Vib=1-((P-N)/(O-N))
aw:Update()

al:Wait()
end
end
end)

aa.AddSignal(m.InputBegan,function(H)
if H.UserInputType==Enum.UserInputType.MouseButton1 or H.UserInputType==Enum.UserInputType.Touch then
while ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
local J=m.AbsolutePosition.Y
local L=J+m.AbsoluteSize.Y
local M=math.clamp(an.Y,J,L)

aw.Hue=((M-J)/(L-J))
aw:Update()

al:Wait()
end
end
end)

if aw.Transparency then
aa.AddSignal(B.InputBegan,function(H)
if H.UserInputType==Enum.UserInputType.MouseButton1 or H.UserInputType==Enum.UserInputType.Touch then
while ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
local J=B.AbsolutePosition.Y
local L=J+B.AbsoluteSize.Y
local M=math.clamp(an.Y,J,L)

aw.Transparency=1-((M-J)/(L-J))
aw:Update()

al:Wait()
end
end
end)
end

return aw
end

function aq.New(ar,as)
local at={
__type="Colorpicker",
Title=as.Title or"Colorpicker",
Desc=as.Desc or nil,
Locked=as.Locked or false,
LockedTitle=as.LockedTitle,
Default=as.Default or Color3.new(1,1,1),
Callback=as.Callback or function()end,

UIScale=as.UIScale,
Transparency=as.Transparency,
UIElements={}
}

local au=true



at.ColorpickerFrame=a.load'F'{
Title=at.Title,
Desc=at.Desc,
Parent=as.Parent,
TextOffset=40,
Hover=false,
Tab=as.Tab,
Index=as.Index,
Window=as.Window,
ElementTable=at,
ParentConfig=as,
}

at.UIElements.Colorpicker=aa.NewRoundFrame(aq.UICorner,"Squircle",{
ImageTransparency=0,
Active=true,
ImageColor3=at.Default,
Parent=at.ColorpickerFrame.UIElements.Main,
Size=UDim2.new(0,26,0,26),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
ZIndex=2
},nil,true)


function at.Lock(av)
at.Locked=true
au=false
return at.ColorpickerFrame:Lock(at.LockedTitle)
end
function at.Unlock(av)
at.Locked=false
au=true
return at.ColorpickerFrame:Unlock()
end

if at.Locked then
at:Lock()
end


function at.Update(av,aw,ax)
at.UIElements.Colorpicker.ImageTransparency=ax or 0
at.UIElements.Colorpicker.ImageColor3=aw
at.Default=aw
if ax then
at.Transparency=ax
end
if as.Window.ConfigManager then
as.Window.ConfigManager:MarkDirty()
end
end

function at.Set(av,aw,ax)
return at:Update(aw,ax)
end

aa.AddSignal(at.UIElements.Colorpicker.MouseButton1Click,function()
if au then
aq:Colorpicker(at,as.Window,as.WindUI,function(av,aw)
at:Update(av,aw)
at.Default=av
at.Transparency=aw
aa.SafeCallback(at.Callback,av,aw)
end).ColorpickerFrame:Open()
end
end)

return at.__type,at
end

return aq end function a.U()
local aa=a.load'd'
local ad=aa.New
local ae=aa.Tween

local ag={}

function ag.New(ai,aj)
local ak={
__type="Section",
Title=aj.Title or"Section",
Desc=aj.Desc,
Icon=aj.Icon,
IconThemed=aj.IconThemed,
TextXAlignment=aj.TextXAlignment or"Left",
TextSize=aj.TextSize or 19,
DescTextSize=aj.DescTextSize or 16,
Box=aj.Box or false,
BoxBorder=aj.BoxBorder or false,
FontWeight=aj.FontWeight or Enum.FontWeight.SemiBold,
DescFontWeight=aj.DescFontWeight or Enum.FontWeight.Medium,
TextTransparency=aj.TextTransparency or 0.05,
DescTextTransparency=aj.DescTextTransparency or 0.4,
Opened=aj.Opened or false,
UIElements={},

HeaderSize=42,
IconSize=20,
Padding=10,

Elements={},

Expandable=false,
}

local al


function ak.SetIcon(am,an)
ak.Icon=an or nil
if al then al:Destroy()end
if an then
al=aa.Image(
an,
an..":"..ak.Title,
0,
aj.Window.Folder,
ak.__type,
true,
ak.IconThemed,
"SectionIcon"
)
al.Size=UDim2.new(0,ak.IconSize,0,ak.IconSize)
end
end

local am=ad("Frame",{
Size=UDim2.new(0,ak.IconSize,0,ak.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ad("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=aa.Icon"chevron-down"[1],
ImageRectSize=aa.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=aa.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
})
})


if ak.Icon then
ak:SetIcon(ak.Icon)
end

local an=ad("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ad("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment=ak.TextXAlignment,
VerticalAlignment="Center",
Padding=UDim.new(0,4)
})
})

local ao,ap

local function createTitle(aq,ar)
return ad("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=ak.TextXAlignment,
AutomaticSize="Y",
TextSize=ar=="Title"and ak.TextSize or ak.DescTextSize,
TextTransparency=ar=="Title"and ak.TextTransparency or ak.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,ar=="Title"and ak.FontWeight or ak.DescFontWeight),


Text=aq,
Size=UDim2.new(
1,
0,
0,
0
),
TextWrapped=true,
Parent=an,
})
end

ao=createTitle(ak.Title,"Title")
if ak.Desc then
ap=createTitle(ak.Desc,"Desc")
end

local function UpdateTitleSize()
local aq=0
if al then
aq=aq-(ak.IconSize+8)
end
if am.Visible then
aq=aq-(ak.IconSize+8)
end
an.Size=UDim2.new(1,aq,0,0)
end


local aq=aa.NewRoundFrame(aj.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=aj.Parent,
ClipsDescendants=true,
AutomaticSize="Y",
ThemeTag={
ImageTransparency=ak.Box and"SectionBoxBackgroundTransparency"or nil,
ImageColor3="SectionBoxBackground",
},
ImageTransparency=not ak.Box and 1 or nil,
},{
aa.NewRoundFrame(aj.Window.ElementConfig.UICorner,aj.Window.NewElements and"Glass-1"or"SquircleOutline",{
Size=UDim2.new(1,0,1,0),

ThemeTag={
ImageTransparency="SectionBoxBorderTransparency",
ImageColor3="SectionBoxBorder",
},
Visible=ak.Box and ak.BoxBorder,
Name="Outline",
}),
ad("TextButton",{
Size=UDim2.new(1,0,0,ak.Expandable and 0 or(not ap and ak.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not ak.Expandable or ap)and"Y"or nil,
Text="",
Name="Top",
},{
ak.Box and ad("UIPadding",{
PaddingTop=UDim.new(0,aj.Window.ElementConfig.UIPadding+(aj.Window.NewElements and 4 or 0)),
PaddingLeft=UDim.new(0,aj.Window.ElementConfig.UIPadding+(aj.Window.NewElements and 4 or 0)),
PaddingRight=UDim.new(0,aj.Window.ElementConfig.UIPadding+(aj.Window.NewElements and 4 or 0)),
PaddingBottom=UDim.new(0,aj.Window.ElementConfig.UIPadding+(aj.Window.NewElements and 4 or 0)),
})or nil,
al,
an,
ad("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
am,
}),
ad("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,ak.HeaderSize)
},{
ak.Box and ad("UIPadding",{
PaddingLeft=UDim.new(0,aj.Window.ElementConfig.UIPadding),
PaddingRight=UDim.new(0,aj.Window.ElementConfig.UIPadding),
PaddingBottom=UDim.new(0,aj.Window.ElementConfig.UIPadding),
})or nil,
ad("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aj.Tab.Gap),
VerticalAlignment="Top",
}),
})
})





ak.ElementFrame=aq

if ap then
aq.Top:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
aq.Content.Position=UDim2.new(0,0,0,aq.Top.AbsoluteSize.Y/aj.UIScale)

if ak.Opened then ak:Open(true)else ak.Close(true)end
end)
end


local ar=aj.ElementsModule

ar.Load(ak,aq.Content,ar.Elements,aj.Window,aj.WindUI,function()
if not ak.Expandable then
ak.Expandable=true
am.Visible=true
UpdateTitleSize()
end
end,ar,aj.UIScale,aj.Tab)


UpdateTitleSize()

function ak.SetTitle(as,at)
ak.Title=at
ao.Text=at
end

function ak.SetDesc(as,at)
ak.Desc=at
if not ap then
ap=createTitle(at,"Desc")
end
ap.Text=at
end

function ak.Destroy(as)
for at,au in next,ak.Elements do
au:Destroy()
end








aq:Destroy()
end

function ak.Open(as,at)
if ak.Expandable then
ak.Opened=true
if at then
aq.Size=UDim2.new(aq.Size.X.Scale,aq.Size.X.Offset,0,(aq.Top.AbsoluteSize.Y)/aj.UIScale+(aq.Content.AbsoluteSize.Y/aj.UIScale))
am.ImageLabel.Rotation=180
else
ae(aq,0.33,{
Size=UDim2.new(aq.Size.X.Scale,aq.Size.X.Offset,0,(aq.Top.AbsoluteSize.Y)/aj.UIScale+(aq.Content.AbsoluteSize.Y/aj.UIScale))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ae(am.ImageLabel,0.2,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
end
function ak.Close(as,at)
if ak.Expandable then
ak.Opened=false
if at then
aq.Size=UDim2.new(aq.Size.X.Scale,aq.Size.X.Offset,0,(aq.Top.AbsoluteSize.Y/aj.UIScale))
am.ImageLabel.Rotation=0
else
ae(aq,0.26,{
Size=UDim2.new(aq.Size.X.Scale,aq.Size.X.Offset,0,(aq.Top.AbsoluteSize.Y/aj.UIScale))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ae(am.ImageLabel,0.2,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
end

aa.AddSignal(aq.Top.MouseButton1Click,function()
if ak.Expandable then
if ak.Opened then
ak:Close()
else
ak:Open()
end
end
end)

aa.AddSignal(aq.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ak.Opened then
ak:Open(true)
end
end)

task.spawn(function()
task.wait(0.02)
if ak.Expandable then








aq.Size=UDim2.new(aq.Size.X.Scale,aq.Size.X.Offset,0,aq.Top.AbsoluteSize.Y/aj.UIScale)
aq.AutomaticSize="None"
aq.Top.Size=UDim2.new(1,0,0,(not ap and ak.HeaderSize or 0))
aq.Top.AutomaticSize=(not ak.Expandable or ap)and"Y"or"None"
aq.Content.Visible=true
end
if ak.Opened then
ak:Open()
end

end)

return ak.__type,ak
end

return ag end function a.V()

local aa=a.load'd'
local ad=aa.New

local ae={}

function ae.New(ag,ai)
local aj=ad("Frame",{
Parent=ai.Parent,
Size=not table.find({"Group","HStack"},ai.ParentType)and UDim2.new(1,-7,0,7*(ai.Columns or 1))or UDim2.new(0,7*(ai.Columns or 1),0,0),
BackgroundTransparency=1,
})

return"Space",{__type="Space",ElementFrame=aj}
end

return ae end function a.W()
local aa=a.load'd'
local ad=aa.New

local ae={}

local function ParseAspectRatio(ag)
if type(ag)=="string"then
local ai,aj=ag:match"(%d+):(%d+)"
if ai and aj then
return tonumber(ai)/tonumber(aj)
end
elseif type(ag)=="number"then
return ag
end
return nil
end

function ae.New(ag,ai)
local aj={
__type="Image",
Image=ai.Image or"",
AspectRatio=ai.AspectRatio or"16:9",
Radius=ai.Radius or ai.Window.ElementConfig.UICorner,
}
local ak=aa.Image(
aj.Image,
aj.Image,
aj.Radius,
ai.Window.Folder,
"Image",
false
)

if ak then
ak.Parent=ai.Parent
ak.Size=UDim2.new(1,0,0,0)
ak.BackgroundTransparency=1

local al=ParseAspectRatio(aj.AspectRatio)
local am

if al then
am=ad("UIAspectRatioConstraint",{
Parent=ak,
AspectRatio=al,
AspectType="ScaleWithParentSize",
DominantAxis="Width"
})
end

function aj.Destroy(an)
ak:Destroy()
end
end

return aj.__type,aj
end

return ae end function a.X()
local aa=a.load'd'
local ad=aa.New

local ae={}

function ae.New(ag,ai)
local aj={
__type="Group",
Elements={},
ElementFrame=nil,
}

local ak=ad("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ai.Parent,
},{
ad("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,ai.Tab and ai.Tab.Gap or(ai.Window.NewElements and 1 or 6))
}),
})

aj.ElementFrame=ak

local al=ai.ElementsModule
al.Load(
aj,
ak,
al.Elements,
ai.Window,
ai.WindUI,
function(am,an)
local ao=ai.Tab and ai.Tab.Gap or(ai.Window.NewElements and 1 or 6)

local ap={}
local aq=0

for ar,as in next,an do
if as.__type=="Space"then
aq=aq+(as.ElementFrame.Size.X.Offset or 6)
elseif as.__type=="Divider"then
aq=aq+(as.ElementFrame.Size.X.Offset or 1)
else
table.insert(ap,as)
end
end

local ar=#ap
if ar==0 then return end

local as=1/ar

local at=ao*(ar-1)

local au=-(at+aq)

local av=math.floor(au/ar)
local aw=au-(av*ar)

for ax,ay in next,ap do
local az=av
if ax<=math.abs(aw)then
az=az-1
end

if ay.ElementFrame then
ay.ElementFrame.Size=UDim2.new(as,az,1,0)
end
end
end,
al,
ai.UIScale,
ai.Tab
)



return aj.__type,aj
end

return ae end function a.Y()
local aa=a.load'd'
local ad=aa.New

local ae={}

function ae.New(ag,ai)
local aj={
__type="HStack",
AutoSpace=ai.AutoSpace or false,
Elements={},
ElementFrame=nil,
}

local ak=ad("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ai.Parent,
},{
ad("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,ai.Tab and ai.Tab.Gap or(ai.Window.NewElements and 1 or 6))
}),
})

aj.ElementFrame=ak

local al=ai.ElementsModule
al.Load(
aj,
ak,
al.Elements,
ai.Window,
ai.WindUI,
function(am,an)
local ao=ai.Tab and ai.Tab.Gap or(ai.Window.NewElements and 1 or 6)

local ap={}
local aq=0

for ar,as in next,an do
if as.__type=="Space"then
aq=aq+(as.ElementFrame.Size.X.Offset or 6)
elseif as.__type=="Divider"then
aq=aq+(as.ElementFrame.Size.X.Offset or 1)
else
table.insert(ap,as)
end
end

local ar=#ap
if ar==0 then return end

local as=1/ar

local at=ao*(ar-1)

local au=-(at+aq)

local av=math.floor(au/ar)
local aw=au-(av*ar)

for ax,ay in next,ap do
local az=av
if ax<=math.abs(aw)then
az=az-1
end

if ay.ElementFrame then
ay.ElementFrame.Size=UDim2.new(as,az,1,0)
end
end
end,
al,
ai.UIScale,
ai.Tab
)

if aj.AutoSpace then
for am in next,al.Elements do
if am~="Space"and am~="Divider"then
local an=aj[am]
aj[am]=function(ao,ap)
if#aj.Elements>0 then
aj:Space()
end
return an(ao,ap)
end
end
end
end


return aj.__type,aj
end

return ae end function a.Z()
local aa=a.load'd'
local ad=aa.New

local ae={}

function ae.New(ag,ai)
local aj={
__type="VStack",
Elements={},
ElementFrame=nil,
}

local ak=ad("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ai.Parent,
},{
ad("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment="Center",

Padding=UDim.new(0,ai.Tab and ai.Tab.Gap or(ai.Window.NewElements and 1 or 6))
}),
})

aj.ElementFrame=ak

local al=ai.ElementsModule
al.Load(
aj,
ak,
al.Elements,
ai.Window,
ai.WindUI,







































nil,
al,
ai.UIScale,
ai.Tab
)



return aj.__type,aj
end

return ae end function a._()
return{
Elements={
Paragraph=a.load'G',
PlayerInfo=a.load'H',
Button=a.load'I',
Toggle=a.load'J',
Slider=a.load'K',
Keybind=a.load'L',
Input=a.load'M',
Dropdown=a.load'P',
Code=a.load'S',
Colorpicker=a.load'T',
Section=a.load'U',
Divider=a.load'N',
Space=a.load'V',
Image=a.load'W',
Group=a.load'X',
HStack=a.load'Y',
VStack=a.load'Z',

},
Load=function(aa,ad,ae,ag,ai,aj,ak,al,am)
local function DataSegment(an)
local ao=tostring(an or"")
ao=ao:gsub("[^%w]+","_")
ao=ao:gsub("^_+",""):gsub("_+$","")
return ao
end

local function GetAutomaticDataKey(an,ao)
local ap=am and am.Title or"Tab"
local aq=aa~=am and aa.Title or nil
local ar={DataSegment(ap)}
if aq then
table.insert(ar,DataSegment(aq))
end
table.insert(ar,DataSegment(ao.__type))
table.insert(ar,DataSegment(ao.Title))

local as="__auto/"..table.concat(ar,"/")
local at=(ag.DataKeyCounts[as]or 0)+1
ag.DataKeyCounts[as]=at
return at==1 and as or as.."_"..tostring(at)
end

for an,ao in next,ae do
aa[an]=function(ap,aq)
aq=aq or{}
aq.Tab=am or aa
aq.ParentType=aa.__type
aq.ParentTable=aa
aq.Index=#aa.Elements+1
aq.GlobalIndex=#ag.AllElements+1
aq.Parent=ad
aq.Window=ag
aq.WindUI=ai
aq.UIScale=al
aq.ElementsModule=ak local

ar, as=ao:New(aq)
local at=aq.Flag
if not at and ag.DataSave then
at=GetAutomaticDataKey(aq,as)
as.__dataKey=at
end

if at and typeof(at)=="string"then
if ag.CurrentConfig then
ag.CurrentConfig:Register(at,as)

local au=at
if ag.PendingConfigData and not ag.PendingConfigData[au]and aq.GlobalIndex then
au="__auto_"..tostring(aq.GlobalIndex).."_"..tostring(as.__type)
end
if ag.PendingConfigData and ag.PendingConfigData[au]then
local av=ag.PendingConfigData[au]

local aw=ag.ConfigManager
if aw.Parser[av.__type]then
task.defer(function()
local ax,ay=pcall(function()
aw.Parser[av.__type].Load(as,av)
end)

if ax then
ag.PendingConfigData[au]=nil
else
warn(
"[ WindUI ] Failed to apply pending config for '"
..at
.."': "
..tostring(ay)
)
end
end)
end
end
else
ag.PendingFlags=ag.PendingFlags or{}
ag.PendingFlags[at]=as
end
end

local au
for av,aw in next,as do
if typeof(aw)=="table"and av~="ElementFrame"and av:match"Frame$"then
au=aw
break
end
end

if au then
as.ElementFrame=au.UIElements.Main
function as.SetTitle(av,aw)
return au.SetTitle and au:SetTitle(aw)
end
function as.SetDesc(av,aw)
return au.SetDesc and au:SetDesc(aw)
end
function as.SetImage(av,aw,ax)
return au.SetImage and au:SetImage(aw,ax)
end
function as.SetThumbnail(av,aw,ax)
return au.SetThumbnail and au:SetThumbnail(aw,ax)
end
function as.Highlight(av)
au:Highlight()
end
function as.Destroy(av)
if as.CancelPicking then
as:CancelPicking()
end
au:Destroy()
if as.__type=="Keybind"then
for aw=#ag.Keybinds,1,-1 do
if ag.Keybinds[aw]==as then
table.remove(ag.Keybinds,aw)
break
end
end
end

table.remove(ag.AllElements,aq.GlobalIndex)
table.remove(aa.Elements,aq.Index)
table.remove(am.Elements,aq.Index)
aa:UpdateAllElementShapes(aa)
end
end

ag.AllElements[aq.Index]=as
aa.Elements[aq.Index]=as
if am then
am.Elements[aq.Index]=as
end

if ag.NewElements then
aa:UpdateAllElementShapes(aa)
end

if aj then
aj(as,aa.Elements)
end
return as
end
end
function aa.UpdateAllElementShapes(an,ao)
for ap,aq in next,ao.Elements do
local ar
for as,at in pairs(aq)do
if typeof(at)=="table"and as:match"Frame$"then
ar=at
break
end
end

if ar then

ar.Index=ap
if ar.UpdateShape then

ar.UpdateShape(ao)
end
end
end
end
end,
}end function a.aa()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ad=game:GetService"Players"

aa(game:GetService"UserInputService")
local ae=ad.LocalPlayer:GetMouse()

local ag=a.load'd'
local ai=ag.New

local aj=a.load'E'.New
local ak=a.load'x'.New



local al={


Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,

OnChangeFunc=function(al)end,
}

function al.Init(am,an,ao,ap)
Window=am
WindUI=an
al.ToolTipParent=ao
al.TabHighlight=ap
return al
end

function al.New(am,an)
local ao={
__type="Tab",
Title=am.Title or"Tab",
Desc=am.Desc,
Icon=am.Icon,
IconColor=am.IconColor,
IconShape=am.IconShape,
IconThemed=am.IconThemed,
Locked=am.Locked,
ShowTabTitle=am.ShowTabTitle,
TabTitleAlign=am.TabTitleAlign or"Left",
CustomEmptyPage=(am.CustomEmptyPage and next(am.CustomEmptyPage)~=nil)and am.CustomEmptyPage
or{Icon="lucide:frown",IconSize=48,Title="This tab is Empty",Desc=nil},
Border=am.Border,
Selected=false,
Index=nil,
Parent=am.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),

Gap=Window.NewElements and 1 or 6,

TabPaddingX=4+(Window.UIPadding/2),
TabPaddingY=3+(Window.UIPadding/2),
TitlePaddingY=0,
}









if ao.IconShape then
ao.TabPaddingX=2+(Window.UIPadding/4)
ao.TabPaddingY=2+(Window.UIPadding/4)
ao.TitlePaddingY=2+(Window.UIPadding/4)
end

al.TabCount=al.TabCount+1

local ap=al.TabCount
ao.Index=ap

ao.UIElements.Main=ag.NewRoundFrame(ao.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=am.Parent,
ThemeTag={
ImageColor3="TabBackground",
},
ImageTransparency=1,
},{
ag.NewRoundFrame(ao.UICorner,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="TabBorder",
},
ImageTransparency=1,
Name="Outline",
},{













}),
ag.NewRoundFrame(ao.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
ai("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,2+(Window.UIPadding/2)),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai("TextLabel",{
Text=ao.Title,
ThemeTag={
TextColor3="TabTitle",
},
TextTransparency=not ao.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ag.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
},{
ai("UIPadding",{
PaddingTop=UDim.new(0,ao.TitlePaddingY),


PaddingBottom=UDim.new(0,ao.TitlePaddingY),
}),
}),
ai("UIPadding",{
PaddingTop=UDim.new(0,ao.TabPaddingY),
PaddingLeft=UDim.new(0,ao.TabPaddingX),
PaddingRight=UDim.new(0,ao.TabPaddingX),
PaddingBottom=UDim.new(0,ao.TabPaddingY),
}),
}),
},true)

local aq=ai("UIScale",{
Scale=1,
Parent=ao.UIElements.Main,
})


local ar=false

ag.AddSignal(ao.UIElements.Main.MouseEnter,function()
ar=true
if not ao.Locked then
ag.Tween(aq,0.2,{Scale=1.08},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

ag.AddSignal(ao.UIElements.Main.MouseLeave,function()
ar=false
ag.Tween(aq,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if not ao.Locked then
ag.SetThemeTag(ao.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
end
end)

ag.AddSignal(ao.UIElements.Main.InputBegan,function(as)
if ao.Locked then
return
end

if as.UserInputType==Enum.UserInputType.Touch
or as.UserInputType==Enum.UserInputType.MouseButton1 then
ag.Tween(aq,0.1,{Scale=0.97},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)


ao.UIElements.ActiveIndicator=ag.NewRoundFrame(ao.UICorner,"Squircle",{
Size=UDim2.new(0,0,1,-8),
Position=UDim2.new(0,2,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
ImageColor3=Color3.fromHex"#FFFFFF",
ImageTransparency=1,
LayoutOrder=1,
ZIndex=10,
Parent=ao.UIElements.Main,
})

local as=0
local at
local au

if ao.Icon then
at=ag.Image(
ao.Icon,
ao.Icon..":"..ao.Title,
0,
Window.Folder,
ao.__type,
ao.IconColor and false or true,
ao.IconThemed,
"TabIcon"
)
at.Size=UDim2.new(0,16,0,16)
if ao.IconColor then
at.ImageLabel.ImageColor3=ao.IconColor
end
if not ao.IconShape then
at.Parent=ao.UIElements.Main.Frame
ao.UIElements.Icon=at
at.ImageLabel.ImageTransparency=not ao.Locked and 0 or 0.7
as=-18-(Window.UIPadding/2)
ao.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,as,0,0)
elseif ao.IconColor then
ag.NewRoundFrame(
ao.IconShape~="Circle"and(ao.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Squircle",
{
Size=UDim2.new(0,26,0,26),
ImageColor3=ao.IconColor,
Parent=ao.UIElements.Main.Frame,
},
{
at,
ag.NewRoundFrame(
ao.IconShape~="Circle"and(ao.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Glass-1.4",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0,
Name="Outline",
},
{













}
),
}
)
at.AnchorPoint=Vector2.new(0.5,0.5)
at.Position=UDim2.new(0.5,0,0.5,0)
at.ImageLabel.ImageTransparency=0
at.ImageLabel.ImageColor3=ag.GetTextColorForHSB(ao.IconColor,0.68)
as=-28-(Window.UIPadding/2)
ao.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,as,0,0)
end

au=
ag.Image(ao.Icon,ao.Icon..":"..ao.Title,0,Window.Folder,ao.__type,true,ao.IconThemed)
au.Size=UDim2.new(0,16,0,16)
au.ImageLabel.ImageTransparency=not ao.Locked and 0 or 0.7
as=-30




end

ao.UIElements.ContainerFrame=ai("ScrollingFrame",{
Size=UDim2.new(1,0,1,ao.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",

ScrollingDirection="Y",
},{
ai("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
}),
ai("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,ao.Gap),
HorizontalAlignment="Center",
}),
})





ao.UIElements.ContainerFrameCanvas=ai("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
ao.UIElements.ContainerFrame,
ai("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=ao.ShowTabTitle or false,
Name="TabTitle",
},{
au,
ai("TextLabel",{
Text=ao.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ag.Font,Enum.FontWeight.SemiBold),

RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
ai("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
ai("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=ao.TabTitleAlign,
}),
}),
ai("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=ao.ShowTabTitle or false,
}),
})
ao.UIElements.ContainerRevealScale=ai("UIScale",{
Scale=1,
Parent=ao.UIElements.ContainerFrameCanvas,
})

al.Containers[ap]=ao.UIElements.ContainerFrameCanvas
al.Tabs[ap]=ao

ao.ContainerFrame=ao.UIElements.ContainerFrameCanvas
if ap==1 then
al:SelectTab(ap)
end
if Window.SavedTab==ap then
Window.SavedTab=nil
al:SelectTab(ap)
end

ag.AddSignal(ao.UIElements.Main.MouseButton1Click,function()
if not ao.Locked then
al:SelectTab(ap)
end
end)

if Window.ScrollBarEnabled then
ak(ao.UIElements.ContainerFrame,ao.UIElements.ContainerFrameCanvas,Window,3)
end

local av
local aw
local ax
local ay=false


if ao.Desc then
ag.AddSignal(ao.UIElements.Main.InputBegan,function()
ay=true
aw=task.spawn(function()
task.wait(0.35)
if ay and not av then
av=aj(ao.Desc,al.ToolTipParent,true)
av.Container.AnchorPoint=Vector2.new(0.5,0.5)

local function updatePosition()
if av then
av.Container.Position=UDim2.new(0,ae.X,0,ae.Y-4)
end
end

updatePosition()
ax=ae.Move:Connect(updatePosition)
av:Open()
end
end)
end)
end

ag.AddSignal(ao.UIElements.Main.MouseEnter,function()
if not ao.Locked then
ag.SetThemeTag(ao.UIElements.Main.Frame,{
ImageTransparency="TabBackgroundHoverTransparency",
ImageColor3="TabBackgroundHover",
},0.1)
end
end)
ag.AddSignal(ao.UIElements.Main.InputEnded,function(az)
if ao.Desc then
ay=false
if aw then
task.cancel(aw)
aw=nil
end
if ax then
ax:Disconnect()
ax=nil
end
if av then
av:Close()
av=nil
end
end

if not ao.Locked and not ar then
ag.SetThemeTag(ao.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
end

if az.UserInputType==Enum.UserInputType.Touch
or az.UserInputType==Enum.UserInputType.MouseButton1 then
local aA=ar and not ao.Locked and 1.08 or 1
ag.Tween(aq,0.16,{Scale=aA},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
end)

function ao.ScrollToTheElement(az,aA)
ao.UIElements.ContainerFrame.ScrollingEnabled=false

ag.Tween(ao.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,
ao.Elements[aA].ElementFrame.AbsolutePosition.Y
-ao.UIElements.ContainerFrame.AbsolutePosition.Y
-ao.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.48)

if ao.Elements[aA].Highlight then
ao.Elements[aA]:Highlight()
end
ao.UIElements.ContainerFrame.ScrollingEnabled=true
end)

return ao
end



local az=a.load'_'

az.Load(
ao,
ao.UIElements.ContainerFrame,
az.Elements,
Window,
WindUI,
nil,
az,
an,
ao
)

function ao.AddButton(aA,aB)
return ao:Button(aB)
end

function ao.AddToggle(aA,aB)
aB=aB or{}
if aB.Value==nil and aB.Default~=nil then
aB.Value=aB.Default
end
return ao:Toggle(aB)
end

function ao.AddSlider(aA,aB)
aB=aB or{}
if aB.Value==nil then
aB.Value={
Min=aB.Min,
Max=aB.Max,
Default=aB.Default,
}
end
return ao:Slider(aB)
end

function ao.LockAll(aA)

for aB,b in next,Window.AllElements do
if b.Tab and b.Tab.Index and b.Tab.Index==ao.Index and b.Lock then
b:Lock()
end
end
end
function ao.UnlockAll(aA)
for aB,b in next,Window.AllElements do
if b.Tab and b.Tab.Index and b.Tab.Index==ao.Index and b.Unlock then
b:Unlock()
end
end
end
function ao.GetLocked(aA)
local aB={}

for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ao.Index and d.Locked==true then
table.insert(aB,d)
end
end

return aB
end
function ao.GetUnlocked(aA)
local aB={}

for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ao.Index and d.Locked==false then
table.insert(aB,d)
end
end

return aB
end

function ao.Select(aA)
return al:SelectTab(ao.Index)
end

task.spawn(function()
local aA
if ao.CustomEmptyPage.Icon then
aA=
ag.Image(ao.CustomEmptyPage.Icon,ao.CustomEmptyPage.Icon,0,"Temp","EmptyPage",true)
aA.Size=
UDim2.fromOffset(ao.CustomEmptyPage.IconSize or 48,ao.CustomEmptyPage.IconSize or 48)
end

local aB=ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
Parent=ao.UIElements.ContainerFrame,
},{
ai("UIListLayout",{
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
VerticalAlignment="Center",
HorizontalAlignment="Center",
FillDirection="Vertical",
}),











aA,
ao.CustomEmptyPage.Title
and ai("TextLabel",{
AutomaticSize="XY",
Text=ao.CustomEmptyPage.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
TextTransparency=0.5,
BackgroundTransparency=1,
FontFace=Font.new(ag.Font,Enum.FontWeight.Medium),
})
or nil,
ao.CustomEmptyPage.Desc
and ai("TextLabel",{
AutomaticSize="XY",
Text=ao.CustomEmptyPage.Desc,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.65,
BackgroundTransparency=1,
FontFace=Font.new(ag.Font,Enum.FontWeight.Regular),
})
or nil,
})





local b
b=ag.AddSignal(ao.UIElements.ContainerFrame.ChildAdded,function()
aB.Visible=false
b:Disconnect()
end)
end)

return ao
end

function al.OnChange(am,an)
al.OnChangeFunc=an
end

function al.SelectTab(am,an)
if not al.Tabs[an].Locked then
al.SelectedTab=an

for ao,ap in next,al.Tabs do
if not ap.Locked then
ag.SetThemeTag(ap.UIElements.Main,{
ImageTransparency="TabBorderTransparency",
},0.15)
if ap.Border then
ag.SetThemeTag(ap.UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparency",
},0.15)
end
ag.SetThemeTag(ap.UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparency",
},0.15)
if ap.UIElements.Icon and not ap.IconColor then
ag.SetThemeTag(ap.UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparency",
},0.15)
end

if ap.UIElements.ActiveIndicator then
ag.Tween(ap.UIElements.ActiveIndicator,0.2,{
Size=UDim2.new(0,0,1,-8),
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
ap.Selected=false
end
end
ag.SetThemeTag(al.Tabs[an].UIElements.Main,{
ImageTransparency="TabBackgroundActiveTransparency",
},0.15)
if al.Tabs[an].Border then
ag.SetThemeTag(al.Tabs[an].UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparencyActive",
},0.15)
end
ag.SetThemeTag(al.Tabs[an].UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparencyActive",
},0.15)
if al.Tabs[an].UIElements.Icon and not al.Tabs[an].IconColor then
ag.SetThemeTag(al.Tabs[an].UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparencyActive",
},0.15)
end

if al.Tabs[an].UIElements.ActiveIndicator then
ag.Tween(al.Tabs[an].UIElements.ActiveIndicator,0.2,{
Size=UDim2.new(0,4,1,-8),
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
al.Tabs[an].Selected=true

task.spawn(function()
for ao,ap in next,al.Containers do
ap.AnchorPoint=Vector2.new(0,0)
ap.Position=UDim2.new(0,0,0,12)
ap.Visible=false
end
local ao=al.Containers[an]
local ap=al.Tabs[an]
ao.Visible=true
ap.UIElements.ContainerRevealScale.Scale=0.985

ag.Tween(ao,0.28,{
Position=UDim2.new(0,0,0,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ag.Tween(ap.UIElements.ContainerRevealScale,0.28,{
Scale=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

al.OnChangeFunc(an)
end
end

return al end function a.ab()

local aa={}


local ad=a.load'd'
local ae=ad.New
local ag=ad.Tween

local ai=a.load'aa'

function aa.New(aj,ak,al,am,an)
local ao={
Title=aj.Title or"Section",
Icon=aj.Icon,
IconThemed=aj.IconThemed,
Opened=aj.Opened or false,

HeaderSize=42,
IconSize=18,

Expandable=false,
}

local ap
if ao.Icon then
ap=ad.Image(
ao.Icon,
ao.Icon,
0,
al,
"Section",
true,
ao.IconThemed,
"TabSectionIcon"
)

ap.Size=UDim2.new(0,ao.IconSize,0,ao.IconSize)
ap.ImageLabel.ImageTransparency=.25
end

local aq=ae("Frame",{
Size=UDim2.new(0,ao.IconSize,0,ao.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ae("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=ad.Icon"chevron-down"[1],
ImageRectSize=ad.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=ad.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})

local ar=ae("Frame",{
Size=UDim2.new(1,0,0,ao.HeaderSize),
BackgroundTransparency=1,
Parent=ak,
ClipsDescendants=true,
},{
ae("TextButton",{
Size=UDim2.new(1,0,0,ao.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
ap,
ae("TextLabel",{
Text=ao.Title,
TextXAlignment="Left",
Size=UDim2.new(
1,
ap and(-ao.IconSize-10)*2
or(-ao.IconSize-10),

1,
0
),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(ad.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=0,
TextWrapped=true
}),
ae("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10)
}),
aq,
ae("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
})
}),
ae("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,ao.HeaderSize)
},{
ae("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,an.Gap),
VerticalAlignment="Bottom",
}),
})
})


function ao.Tab(as,at)
if not ao.Expandable then
ao.Expandable=true
aq.Visible=true
end
at.Parent=ar.Content
return ai.New(at,am)
end

function ao.Open(as)
if ao.Expandable then
ao.Opened=true
ag(ar,0.33,{
Size=UDim2.new(1,0,0,ao.HeaderSize+(ar.Content.AbsoluteSize.Y/am))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ag(aq.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ao.Close(as)
if ao.Expandable then
ao.Opened=false
ag(ar,0.26,{
Size=UDim2.new(1,0,0,ao.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ag(aq.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

ad.AddSignal(ar.TextButton.MouseButton1Click,function()
if ao.Expandable then
if ao.Opened then
ao:Close()
else
ao:Open()
end
end
end)

ad.AddSignal(ar.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ao.Opened then
ao:Open()
end
end)

if ao.Opened then
task.spawn(function()
task.wait()
ao:Open()
end)
end



return ao
end


return aa end function a.ac()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
}end function a.ad()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")

local ad={
Margin=8,
Padding=9,
}

local ae=a.load'd'
local ag=ae.New
local ai=ae.Tween

function ad.new(aj,ak,al)
local am={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,

Icons=a.load'ac',
}

local an=ag("TextBox",{
Text="",
PlaceholderText="Search...",
ThemeTag={
PlaceholderColor3="Placeholder",
TextColor3="Text",
},
Size=UDim2.new(1,-((am.IconSize*2)+(am.Padding*2)),0,0),
AutomaticSize="Y",
ClipsDescendants=true,
ClearTextOnFocus=false,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ae.Font,Enum.FontWeight.Regular),
TextSize=18,
})

local ao=ag("ImageLabel",{
Image=ae.Icon"x"[1],
ImageRectSize=ae.Icon"x"[2].ImageRectSize,
ImageRectOffset=ae.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,am.IconSize,0,am.IconSize),
},{
ag("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
Active=true,
ZIndex=999999999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})

local ap=ag("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ag("UIPadding",{
PaddingTop=UDim.new(0,am.Padding),
PaddingLeft=UDim.new(0,am.Padding),
PaddingRight=UDim.new(0,am.Padding),
PaddingBottom=UDim.new(0,am.Padding),
}),
})

local aq=ae.NewRoundFrame(am.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="WindowSearchBarBackground",
},
ImageTransparency=0,
},{
ae.NewRoundFrame(am.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,

Visible=false,
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Frame",
},{
ag("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{








ag("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ag("ImageLabel",{
Image=ae.Icon"search"[1],
ImageRectSize=ae.Icon"search"[2].ImageRectSize,
ImageRectOffset=ae.Icon"search"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,am.IconSize,0,am.IconSize),
}),
an,
ao,
ag("UIListLayout",{
Padding=UDim.new(0,am.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ag("UIPadding",{
PaddingLeft=UDim.new(0,am.Padding),
PaddingRight=UDim.new(0,am.Padding),
}),
}),
}),
ag("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
},{
ag("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
ap,
ag("UISizeConstraint",{
MaxSize=Vector2.new(am.Width,am.MaxHeight),
}),
}),
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})

local ar=ag("Frame",{
Size=UDim2.new(0,am.Width,0,0),
AutomaticSize="Y",
Parent=ak,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,

ZIndex=99999999,
},{
ag("UIScale",{
Scale=0.9,
}),
aq,
ae.NewRoundFrame(am.Radius,"Glass-0.7",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,


ThemeTag={
ImageColor3="SearchBarBorder",
ImageTransparency="SearchBarBorderTransparency",
},
Name="Outline",
}),
})

local function CreateSearchTab(as,at,au,av,aw,ax)
local ay=ag("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=av or nil,
},{
ae.NewRoundFrame(am.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),

ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ae.NewRoundFrame(am.Radius-11,"Glass-1",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Outline",
},{








ag("UIPadding",{
PaddingTop=UDim.new(0,am.Padding-2),
PaddingLeft=UDim.new(0,am.Padding),
PaddingRight=UDim.new(0,am.Padding),
PaddingBottom=UDim.new(0,am.Padding-2),
}),
ag("ImageLabel",{
Image=ae.Icon(au)[1],
ImageRectSize=ae.Icon(au)[2].ImageRectSize,
ImageRectOffset=ae.Icon(au)[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,am.IconSize,0,am.IconSize),
}),
ag("Frame",{
Size=UDim2.new(1,-am.IconSize-am.Padding,0,0),
BackgroundTransparency=1,
},{
ag("TextLabel",{
Text=as,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ag("TextLabel",{
Text=at or"",
Visible=at and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ag("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ag("UIListLayout",{
Padding=UDim.new(0,am.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ag("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-am.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=aw,

},{
ae.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ag("Frame",{
Size=UDim2.new(1,-am.Padding-2,0,0),
Position=UDim2.new(0,am.Padding+2,0,0),
BackgroundTransparency=1,
},{
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})



ay.Main.Size=UDim2.new(
1,
0,
0,
ay.Main.Outline.Frame.Desc.Visible
and(((am.Padding-2)*2)+ay.Main.Outline.Frame.Title.TextBounds.Y+6+ay.Main.Outline.Frame.Desc.TextBounds.Y)
or(((am.Padding-2)*2)+ay.Main.Outline.Frame.Title.TextBounds.Y)
)

ae.AddSignal(ay.Main.MouseEnter,function()
ai(ay.Main,0.04,{ImageTransparency=0.95}):Play()
ai(ay.Main.Outline,0.04,{ImageTransparency=0.75}):Play()
end)
ae.AddSignal(ay.Main.InputEnded,function()
ai(ay.Main,0.08,{ImageTransparency=1}):Play()
ai(ay.Main.Outline,0.08,{ImageTransparency=1}):Play()
end)
ae.AddSignal(ay.Main.MouseButton1Click,function()
if ax then
ax()
end
end)

return ay
end

local function ContainsText(as,at)
if not at or at==""then
return false
end

if not as or as==""then
return false
end

local au=string.lower(as)
local av=string.lower(at)

return string.find(au,av,1,true)~=nil
end

local function Search(as)
if not as or as==""then
return{}
end

local at={}
for au,av in next,aj.Tabs do
local aw=ContainsText(av.Title or"",as)
local ax={}

for ay,az in next,av.Elements do
if az.__type~="Section"then
local aA=ContainsText(az.Title or"",as)
local aB=ContainsText(az.Desc or"",as)

if aA or aB then
ax[ay]={
Title=az.Title,
Desc=az.Desc,
Original=az,
__type=az.__type,
Index=ay,
}
end
end
end

if aw or next(ax)~=nil then
at[au]={
Tab=av,
Title=av.Title,
Icon=av.Icon,
Elements=ax,
}
end
end
return at
end

ae.AddSignal(ap.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()

ai(ap,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(
ap.UIListLayout.AbsoluteContentSize.Y+(am.Padding*2),
0,
am.MaxHeight
)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()






end)

function am.Open(as)
task.spawn(function()
aq.Frame.Visible=true
ar.Visible=true
ai(ar.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function am.Close(as,at)
task.spawn(function()
al()
aq.Frame.Visible=false
ai(ar.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.12)
ar.Visible=false
if at then
ar:Destroy()
end
end)
end

ae.AddSignal(ao.TextButton.MouseButton1Click,function()
am:Close(true)
end)

am:Open()

function am.Search(as,at)
at=at or""

local au=Search(at)

ap.Visible=true
aq.Frame.Results.Frame.Visible=true
for av,aw in next,ap:GetChildren()do
if aw.ClassName~="UIListLayout"and aw.ClassName~="UIPadding"then
aw:Destroy()
end
end

if au and next(au)~=nil then
for av,aw in next,au do
local ax=am.Icons.Tab
local ay=CreateSearchTab(aw.Title,nil,ax,ap,true,function()
am:Close()
aj:SelectTab(av)
end)
if aw.Elements and next(aw.Elements)~=nil then
for az,aA in next,aw.Elements do
local aB=am.Icons[aA.__type]
CreateSearchTab(
aA.Title,
aA.Desc,
aB,
ay:FindFirstChild"ParentContainer"and ay.ParentContainer.Frame
or nil,
false,
function()
am:Close()
aj:SelectTab(av)
if aw.Tab.ScrollToTheElement then

aw.Tab:ScrollToTheElement(aA.Index)
end

end
)

end
end
end
elseif at~=""then
ag("TextLabel",{
Size=UDim2.new(1,0,0,70),
Text="No results found",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
Parent=ap,
Name="NotFound",
})
else
ap.Visible=false
aq.Frame.Results.Frame.Visible=false
end
end

ae.AddSignal(an:GetPropertyChangedSignal"Text",function()
am:Search(an.Text)
end)

return am
end

return ad end function a.ae()



local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ad=aa(game:GetService"UserInputService")
local ae=aa(game:GetService"RunService")
local ag=aa(game:GetService"Players")
local ai=aa(game:GetService"GuiService")

local aj=workspace.CurrentCamera

local ak=a.load't'

local al=a.load'd'
local am=al.New
local an=al.Tween


local ao=a.load'w'.New
local ap=a.load'm'.New
local aq=a.load'x'.New
local ar=a.load'y'

local as=a.load'z'



return function(at)
local au={
Title=at.Title or"UI Library",
Author=at.Author,
Icon=at.Icon,
IconSize=at.IconSize or 22,
IconThemed=at.IconThemed,
IconRadius=at.IconRadius or 0,
Folder=at.Folder or(at.DataSystem and at.DataSystem.DataSave and(at.Title or"UI Library")),
Resizable=at.Resizable~=false,
Background=at.Background,
BackgroundImageTransparency=at.BackgroundImageTransparency or 0,
ShadowTransparency=at.ShadowTransparency or 0.6,
User=at.User or{},
Footer=at.Footer or{},
Topbar=at.Topbar or{Height=52,ButtonsType="Default"},

Size=at.Size,

MinSize=at.MinSize or Vector2.new(560,350),
MaxSize=at.MaxSize or Vector2.new(850,560),

TopBarButtonIconSize=at.TopBarButtonIconSize,

ToggleKey=at.ToggleKey,
ElementsRadius=at.ElementsRadius,
Radius=at.Radius or 16,
Transparent=at.Transparent or false,
HideSearchBar=at.HideSearchBar~=false,
ScrollBarEnabled=at.ScrollBarEnabled or false,
SideBarWidth=at.SideBarWidth or 200,
Acrylic=at.Acrylic or false,
NewElements=at.NewElements or false,
IgnoreAlerts=at.IgnoreAlerts or false,
HidePanelBackground=at.HidePanelBackground or false,
AutoScale=at.AutoScale~=false,
OpenButton=at.OpenButton,
DataSave=at.DataSystem and at.DataSystem.DataSave==true,
DragFrameSize=160,

Position=UDim2.new(0.5,0,0.5,0),
UICorner=16,
UIPadding=14,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=at.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=at.Resizable~=false,
IsOpenButtonEnabled=true,

CurrentConfig=nil,
ConfigManager=nil,
AcrylicPaint=nil,
CurrentTab=nil,
TabModule=nil,

OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,

IsPC=false,

Gap=5,

TopBarButtons={},
AllElements={},
Keybinds={},

ElementConfig={},

PendingFlags={},
DataKeyCounts={},
DataDirty=false,
DataSaveTask=nil,
DataLoading=false,

IsToggleDragging=false,
}

au.UICorner=au.Radius

au.TopBarButtonIconSize=au.TopBarButtonIconSize or(au.Topbar.ButtonsType=="Mac"and 11 or 16)

au.ElementConfig={
UIPadding=(au.NewElements and 10 or 13),
UICorner=au.ElementsRadius or(au.NewElements and 23 or 12),
}

local av=au.Size or UDim2.new(0,580,0,460)
au.Size=UDim2.new(
av.X.Scale,
math.clamp(av.X.Offset,au.MinSize.X,au.MaxSize.X),
av.Y.Scale,
math.clamp(av.Y.Offset,au.MinSize.Y,au.MaxSize.Y)
)

if au.Topbar=={}then
au.Topbar={Height=52,ButtonsType="Default"}
end

if not ae:IsStudio()and au.Folder and writefile then
if not isfolder("WindUI/"..au.Folder)then
makefolder("WindUI/"..au.Folder)
end
if not isfolder("WindUI/"..au.Folder.."/assets")then
makefolder("WindUI/"..au.Folder.."/assets")
end
end

local aw=am("UICorner",{
CornerRadius=UDim.new(0,au.UICorner),
})

if au.Folder then
au.ConfigManager=as:Init(au)
if au.DataSave and au.ConfigManager then
local ax=ag.LocalPlayer and ag.LocalPlayer.UserId or 0
au.DataConfig=au.ConfigManager:CreateConfig("__autosave_"..tostring(ax),false)
au.DataConfig:Load()

local ay=au.DataConfig:Get"windowPosition"
if ay then
au.Position=UDim2.new(
ay.xScale or 0.5,
ay.xOffset or 0,
ay.yScale or 0.5,
ay.yOffset or 0
)
end

local az=au.DataConfig:Get"windowSize"
if az then
au.Size=UDim2.fromOffset(
math.clamp(az.width,au.MinSize.X,au.MaxSize.X),
math.clamp(az.height,au.MinSize.Y,au.MaxSize.Y)
)

au.SavedScale=az.scale
end


au.SavedTab=au.DataConfig:Get"selectedTab"
end
end

if au.Acrylic then local
ax=ak.AcrylicPaint{UseAcrylic=au.Acrylic}

au.AcrylicPaint=ax
end

local ax=am("Frame",{
Size=UDim2.new(0,32,0,32),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=99,
Active=true,
},{
am("ImageLabel",{
Size=UDim2.new(0,96,0,96),
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
Position=UDim2.new(0.5,-16,0.5,-16),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local ay=al.NewRoundFrame(au.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
am("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=al.Icon"expand"[1],
ImageRectOffset=al.Icon"expand"[2].ImageRectPosition,
ImageRectSize=al.Icon"expand"[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})

local az=al.NewRoundFrame(au.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})









au.UIElements.SideBar=am("ScrollingFrame",{
Size=UDim2.new(
1,
au.ScrollBarEnabled and-3-(au.UIPadding/2)or 0,
1,
not au.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
am("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
am("UIPadding",{



PaddingBottom=UDim.new(0,au.UIPadding/2),
}),
am("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,au.Gap),
}),
}),
am("UIPadding",{

PaddingLeft=UDim.new(0,au.UIPadding/2),
PaddingRight=UDim.new(0,au.UIPadding/2),

}),

})

au.UIElements.SideBarContainer=am("Frame",{
Size=UDim2.new(
0,
au.SideBarWidth,
1,
au.User.Enabled and-au.Topbar.Height-42-(au.UIPadding*2)or-au.Topbar.Height
),
Position=UDim2.new(0,0,0,au.Topbar.Height),
BackgroundTransparency=1,
Visible=true,
},{
am("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not au.HideSearchBar and-45-au.UIPadding/2 or 0),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
}),
au.UIElements.SideBar,
})

if au.ScrollBarEnabled then
aq(au.UIElements.SideBar,au.UIElements.SideBarContainer.Content,au,3)
end

au.UIElements.MainBar=am("Frame",{
Size=UDim2.new(1,-au.UIElements.SideBarContainer.AbsoluteSize.X,1,-au.Topbar.Height),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,
},{
al.NewRoundFrame(au.UICorner-(au.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="PanelBackground",
ImageTransparency="PanelBackgroundTransparency",
},


ZIndex=3,
Name="Background",
Visible=not au.HidePanelBackground,
}),
am("UIPadding",{

PaddingLeft=UDim.new(0,au.UIPadding/2),
PaddingRight=UDim.new(0,au.UIPadding/2),
PaddingBottom=UDim.new(0,au.UIPadding/2),
}),
})

local aA=am("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

if ad.TouchEnabled and not ad.KeyboardEnabled then
au.IsPC=false
elseif ad.KeyboardEnabled then
au.IsPC=true
else
au.IsPC=nil
end







local aB
if au.User then
local function GetUserThumb()local
b=ag:GetUserThumbnailAsync(
au.User.Anonymous and 1 or ag.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return b
end

aB=am("TextButton",{
Size=UDim2.new(
0,
au.UIElements.SideBarContainer.AbsoluteSize.X-(au.UIPadding/2),
0,
42+au.UIPadding
),
Position=UDim2.new(0,au.UIPadding/2,1,-(au.UIPadding/2)),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=au.User.Enabled or false,
},{
al.NewRoundFrame(au.UICorner-(au.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
am("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
am("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="UserIcon",
},{
am("ImageLabel",{
Image=GetUserThumb(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=1,
},{
am("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
am("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
am("TextLabel",{
Text=au.User.Anonymous and"Anonymous"or ag.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(al.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
am("TextLabel",{
Text=au.User.Anonymous and"anonymous"or ag.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(al.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
am("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
am("UIListLayout",{
Padding=UDim.new(0,au.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
am("UIPadding",{
PaddingLeft=UDim.new(0,au.UIPadding/2),
PaddingRight=UDim.new(0,au.UIPadding/2),
}),
}),
})

function au.User.Enable(b)
au.User.Enabled=true
an(
au.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,au.SideBarWidth,1,-au.Topbar.Height-42-(au.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
aB.Visible=true
end
function au.User.Disable(b)
au.User.Enabled=false
an(
au.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,au.SideBarWidth,1,-au.Topbar.Height)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
aB.Visible=false
end
function au.User.SetAnonymous(b,d)
if d~=false then
d=true
end
au.User.Anonymous=d
aB.UserIcon.ImageLabel.Image=GetUserThumb()
aB.UserIcon.Frame.DisplayName.Text=d and"Anonymous"or ag.LocalPlayer.DisplayName
aB.UserIcon.Frame.UserName.Text=d and"anonymous"or ag.LocalPlayer.Name
end

if au.User.Enabled then
au.User:Enable()
else
au.User:Disable()
end

if au.User.Callback then
al.AddSignal(aB.MouseButton1Click,function()
au.User.Callback()
end)
al.AddSignal(aB.MouseEnter,function()
an(aB.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
al.AddSignal(aB.InputEnded,function()
an(aB.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

local b
local d

local f=false
local g

local h=typeof(au.Background)=="string"and string.match(au.Background,"^video:(.+)")or nil
local i=typeof(au.Background)=="string"
and not h
and string.match(au.Background,"^(https?://.+|rbx%w+://.+)")
or nil

local function GetImageExtension(l)
local m=l:match"%.(%w+)$"or l:match"%.(%w+)%?"
if m then
m=m:lower()
if m=="jpg"or m=="jpeg"or m=="png"or m=="webp"then
return"."..m
end
end
return".png"
end

if typeof(au.Background)=="string"and h then
f=true

if string.find(h,"http")then
local l="WindUI/"..au.Folder.."/assets/."..al.SanitizeFilename(h)..".webm"
if not isfile(l)then
local m,p=pcall(function()





local m=game.HttpGet and game:HttpGet(h)
writefile(l,m.Body)
end)
if not m then
warn("[ WindUI.Window.Background ] Failed to download video: "..tostring(p))
return
end
end

local m,p=pcall(function()
return getcustomasset(l)
end)
if not m then
warn("[ WindUI.Window.Background ] Failed to load custom asset: "..tostring(p))
return
end
warn"[ WindUI.Window.Background ] VideoFrame may not work with custom video"
h=p
end

g=am("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=h,
Looped=true,
Volume=0,
},{
am("UICorner",{
CornerRadius=UDim.new(0,au.UICorner),
}),
})
g:Play()
elseif i then
local l=au.Folder
.."/assets/."
..al.SanitizeFilename(i)
..GetImageExtension(i)
if isfile and not isfile(l)then
local m,p=pcall(function()





local m=game.HttpGet and game:HttpGet(i)
writefile(l,m.Body)
end)
if not m then
warn("[ Window.Background ] Failed to download image: "..tostring(p))
return
end
end

local m,p=pcall(function()
return getcustomasset(l)
end)
if not m then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(p))
return
end

g=am("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=p or i,
ImageTransparency=0,
ScaleType="Crop",
},{
am("UICorner",{
CornerRadius=UDim.new(0,au.UICorner),
}),
})
elseif au.Background then
g=am("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=typeof(au.Background)=="string"and au.Background or"",
ImageTransparency=1,
ScaleType="Crop",
},{
am("UICorner",{
CornerRadius=UDim.new(0,au.UICorner),
}),
})
end

local l=al.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ThemeTag={
ImageColor3="Text",
},
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
am("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})

function createAuthor(m)
return am("TextLabel",{
Text=m,
FontFace=Font.new(al.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=au.UIElements.Main and au.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="WindowTopbarAuthor",
},
Name="Author",
})
end

local m
local p

if au.Author then
m=createAuthor(au.Author)
end

local r=am("TextLabel",{
Text=au.Title,
FontFace=Font.new(al.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="WindowTopbarTitle",
},
})

au.UIElements.Main=am("Frame",{
Size=au.Size,
Position=au.Position,
BackgroundTransparency=1,
Parent=at.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
},{
at.WindUI.UIScaleObj,
au.AcrylicPaint and au.AcrylicPaint.Frame or nil,
aA,
al.NewRoundFrame(au.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,-240),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="WindowBackground",
},

},{
g,
l,
ax,



}),

aw,
ay,
az,
am("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",

Visible=false,
ZIndex=97,
},{
am("UICorner",{
CornerRadius=UDim.new(0,au.UICorner),
}),
am("Frame",{
Name="BorderTrace",
Size=UDim2.new(1,2,1,2),
Position=UDim2.new(0,-1,0,-1),
BackgroundTransparency=1,
ZIndex=1200,
Active=false,
Selectable=false,
},{
am("UICorner",{
CornerRadius=UDim.new(0,au.UICorner+1),
}),
am("UIStroke",{
Name="BorderStroke",
ThemeTag={
Color="BorderTrace",
},
Thickness=1.25,
Transparency=0.2,
},{
am("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.43,1),
NumberSequenceKeypoint.new(0.48,0),
NumberSequenceKeypoint.new(0.52,0),
NumberSequenceKeypoint.new(0.57,1),
NumberSequenceKeypoint.new(1,1),
},
Offset=Vector2.new(-1,0),
}),
}),
}),
au.UIElements.SideBarContainer,
au.UIElements.MainBar,

aB,

d,
am("Frame",{
Size=UDim2.new(1,0,0,au.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
b,






am("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
am("UIListLayout",{
Padding=UDim.new(0,au.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
am("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Name="Title",
Size=UDim2.new(0,0,1,0),
LayoutOrder=2,
},{
am("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
}),
r,
m,
}),
am("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
am("ScrollingFrame",{
Name="Center",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
Visible=false,
},{
am("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,au.UIPadding/2),
}),
}),
am("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(au.Topbar.ButtonsType=="Default"and 1 or 0,0,0.5,0),
AnchorPoint=Vector2.new(au.Topbar.ButtonsType=="Default"and 1 or 0,0.5),
Name="Right",
},{
am("UIListLayout",{
Padding=UDim.new(0,au.Topbar.ButtonsType=="Default"and 9 or 0),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
am("UIPadding",{
PaddingTop=UDim.new(0,au.UIPadding),
PaddingLeft=UDim.new(
0,
au.Topbar.ButtonsType=="Default"and au.UIPadding or au.UIPadding-2
),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,au.UIPadding),
}),
}),
am("Frame",{
Name="HeaderDivider",
Size=UDim2.new(1,-(au.UIPadding*2),0,1),
Position=UDim2.new(0.5,0,0,au.Topbar.Height-5),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Active=false,
Selectable=false,
}),
am("Frame",{
Name="DragDimmer",
Size=UDim2.new(1,0,1,0),
BackgroundColor3=Color3.new(0,0,0),
BackgroundTransparency=1,
BorderSizePixel=0,
Visible=false,
Active=false,
Selectable=false,
ZIndex=1100,
},{
am("UICorner",{
CornerRadius=UDim.new(0,au.UICorner),
}),
}),
}),
})

local u=au.UIElements.Main.Main.BorderTrace.BorderStroke.UIGradient
task.spawn(function()
while u.Parent and au.UIElements.Main.Parent do
for v=1,2 do
local x=an(
u,
6.5,
{Offset=Vector2.new(1,0)},
Enum.EasingStyle.Sine,
Enum.EasingDirection.InOut
)
x:Play()
if x.Completed:Wait()~=Enum.PlaybackState.Completed then
return
end
u.Offset=Vector2.new(-1,0)
end

if not u.Parent or not au.UIElements.Main.Parent then
break
end
task.wait(3)
end
end)

al.AddSignal(au.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
local v=0
local x=au.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
/at.WindUI.UIScale





v=au.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X/at.WindUI.UIScale
if au.Topbar.ButtonsType~="Default"then
v=v+x+au.UIPadding-4
end



au.UIElements.Main.Main.Topbar.Center.Position=
UDim2.new(0,v+(au.UIPadding/at.WindUI.UIScale),0.5,0)
au.UIElements.Main.Main.Topbar.Center.Size=
UDim2.new(1,-v-x-((au.UIPadding*2)/at.WindUI.UIScale),1,0)
end)

if au.Topbar.ButtonsType~="Default"then
al.AddSignal(au.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
au.UIElements.Main.Main.Topbar.Left.Position=UDim2.new(
0,
(au.UIElements.Main.Main.Topbar.Right.AbsoluteSize.X/at.WindUI.UIScale)+au.UIPadding-4,
0,
0
)
end)
end

function au.CreateTopbarButton(v,x,z,A,B,C,F,G)
local H=al.Image(
z,
z,
0,
au.Folder,
"WindowTopbarIcon",
au.Topbar.ButtonsType=="Default"and true or false,
C,
"WindowTopbarButtonIcon"
)
H.Size=au.Topbar.ButtonsType=="Default"
and UDim2.new(0,G or au.TopBarButtonIconSize,0,G or au.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
H.AnchorPoint=Vector2.new(0.5,0.5)
H.Position=UDim2.new(0.5,0,0.5,0)
H.ImageLabel.ImageTransparency=au.Topbar.ButtonsType=="Default"and 0 or 1

if au.Topbar.ButtonsType~="Default"then
H.ImageLabel.ImageColor3=al.GetTextColorForHSB(F)
end

local J=al.NewRoundFrame(
au.Topbar.ButtonsType=="Default"and au.UICorner-(au.UIPadding/2)or 999,
"Squircle",
{
Size=au.Topbar.ButtonsType=="Default"
and UDim2.new(0,au.Topbar.Height-16,0,au.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=B or 999,


ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=au.Topbar.ButtonsType~="Default"and(F or Color3.fromHex"#ff3030")or nil,
ThemeTag=au.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=au.Topbar.ButtonsType=="Default"and 1 or 0,
},
{
al.NewRoundFrame(
au.Topbar.ButtonsType=="Default"and au.UICorner-(au.UIPadding/2)or 999,
"Glass-1",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=au.Topbar.ButtonsType=="Default"and 1 or 0.5,
Name="Outline",
}
),
H,
am("UIScale",{
Scale=1,
}),
},
true
)

am("Frame",{
Size=au.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,au.Topbar.Height-16,0,au.Topbar.Height-16),
BackgroundTransparency=1,
Parent=au.UIElements.Main.Main.Topbar.Right,
LayoutOrder=B or 999,
},{
J,
})



au.TopBarButtons[100-B]={
Name=x,
Object=J,
}

local L=x=="Minimize"or x=="Close"
local M=false
al.AddSignal(J.MouseButton1Click,function()
if A then
A()
end
end)
al.AddSignal(J.MouseEnter,function()
M=true
if au.Topbar.ButtonsType=="Default"then
an(J,0.15,{ImageTransparency=0.93}):Play()
an(J.Outline,0.15,{ImageTransparency=0.75}):Play()

else

an(
H.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
an(H,0.1,{
Size=UDim2.new(
0,
G or au.TopBarButtonIconSize,
0,
G or au.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
if L then
an(J.UIScale,0.24,{Scale=1.08},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
an(
J,
0.24,
{Position=UDim2.new(0.5,0,0.5,-2)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

al.AddSignal(J.MouseButton1Down,function()
an(J.UIScale,0.2,{Scale=0.92},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

al.AddSignal(J.MouseLeave,function()
M=false
if au.Topbar.ButtonsType=="Default"then
an(J,0.1,{ImageTransparency=1}):Play()
an(J.Outline,0.1,{ImageTransparency=1}):Play()

else

an(
H.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
an(
H,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
if L then
an(
J,
0.28,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
an(J.UIScale,0.28,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

al.AddSignal(J.InputEnded,function()
local N=L and M and 1.08 or 1
an(J.UIScale,0.24,{Scale=N},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

return J
end

function au.Topbar.Button(v,x:{
Name:string,
Icon:string,
Callback:any,
LayoutOrder:number,
IconThemed:boolean,
Color:Color3,
IconSize:number,
})
return au:CreateTopbarButton(
x.Name,
x.Icon,
x.Callback,
x.LayoutOrder or 0,
x.IconThemed,
x.Color,
x.IconSize
)
end



local v=false

local function GetSafeViewportBounds()
local x=aj.ViewportSize
local z,A=ai:GetGuiInset()
return z.X,z.Y,x.X-A.X,x.Y-A.Y
end

local function ConstrainWindowPosition(x,z)
local A,B,C,F=GetSafeViewportBounds()
local G=math.max(C-A,0)
local H=math.max(F-B,0)
local J=x.Position
local L=x.AbsolutePosition
local M=L.X
+(z.X.Scale-J.X.Scale)*G
+z.X.Offset
-J.X.Offset
local N=L.Y
+(z.Y.Scale-J.Y.Scale)*H
+z.Y.Offset
-J.Y.Offset
local O=math.max(A,C-x.AbsoluteSize.X)
local P=math.max(B,F-x.AbsoluteSize.Y)
local Q=math.clamp(M,A,O)
local R=math.clamp(N,B,P)

return UDim2.new(
z.X.Scale,
z.X.Offset+Q-M,
z.Y.Scale,
z.Y.Offset+R-N
)
end

local function ClampWindowPosition()
local x=au.UIElements.Main
if v or not x or not x.Parent then
return
end

local z=ConstrainWindowPosition(x,x.Position)
if z~=x.Position then
v=true
x.Position=z
au.Position=z
v=false
end
end

local x=al.Drag(
au.UIElements.Main,
{au.UIElements.Main.Main.Topbar,l.Frame},
function(x,z)
if not au.Closed then
au.Dragging=x
if x and z==l.Frame then
an(l,0.1,{ImageTransparency=0.35}):Play()
else
an(l,0.2,{ImageTransparency=0.8}):Play()
end
au.Position=au.UIElements.Main.Position
local A=au.UIElements.Main.Main.DragDimmer
if x then
A.Visible=true
an(A,0.08,{BackgroundTransparency=0.64}):Play()
else
local B=an(A,0.12,{BackgroundTransparency=1},Enum.EasingStyle.Quad)
B:Play()
local C
C=B.Completed:Connect(function()
C:Disconnect()
if not au.Dragging and A.Parent then
A.Visible=false
end
end)

local F=au.UIElements.Main
local G=ConstrainWindowPosition(F,F.Position)
local H=UDim2.new(
G.X.Scale,
G.X.Offset,
G.Y.Scale,
G.Y.Offset+3
)
H=ConstrainWindowPosition(F,H)
local J=an(F,0.1,{
Position=H,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
J:Play()
local L
L=J.Completed:Connect(function()
L:Disconnect()
if not au.Dragging and not au.Closed and F.Parent then
an(F,0.2,{
Position=G,
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
end
end)
end
if au.ConfigManager then
au.ConfigManager:MarkDirty()
end
end
end,
ConstrainWindowPosition
)

al.AddSignal(au.UIElements.Main:GetPropertyChangedSignal"Position",ClampWindowPosition)
al.AddSignal(au.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize",ClampWindowPosition)

local function UpdateWindowViewport()
local z=au.UIElements.Main
local A,B,C,F=GetSafeViewportBounds()

if au.ZoomBaseSize and not au.IsFullscreen then

local G=au.ZoomBaseSize
local H=aj.ViewportSize
local J,L=C-A,F-B
local M=G.X.Scale*H.X+G.X.Offset
local N=G.Y.Scale*H.Y+G.Y.Offset
local O=au.AutoScale and math.clamp(math.min(J/M,L/N,1),0.3,1)or 1
local P=O*au.Zoom
local Q=math.min(M,math.max(360,J/P))
local R=math.min(N,math.max(260,L/P))
P=math.min(P,J/Q,L/R)

if au.Zoom==1 then
z.Size=G
au.ZoomBaseSize=nil
else
z.Size=UDim2.fromOffset(Q,R)
end
au:SetUIScale(P)
elseif au.AutoScale and not au.IsFullscreen and z.AbsoluteSize.X>0 and z.AbsoluteSize.Y>0 then
local G=math.max(at.WindUI.UIScaleObj.Scale,0.01)
local H=z.AbsoluteSize.X/G
local J=z.AbsoluteSize.Y/G
local L=math.min((C-A)/H,(F-B)/J,1)
local M=math.clamp(math.min(L,au.SavedScale or 1),0.3,1)

if math.abs(M-G)>0.01 then
au:SetUIScale(M)
end
end

ClampWindowPosition()
end

if aj then
al.AddSignal(aj:GetPropertyChangedSignal"ViewportSize",UpdateWindowViewport)
end
task.defer(UpdateWindowViewport)

au.Zoom=1
function au.SetZoom(z,A)
if A==au.Zoom then
return
end
au.ZoomBaseSize=au.ZoomBaseSize or au.UIElements.Main.Size
au.Zoom=A
UpdateWindowViewport()
end

if not f and au.Background and typeof(au.Background)=="table"then
local z=am"UIGradient"
for A,B in next,au.Background do
z[A]=B
end

au.UIElements.BackgroundGradient=al.NewRoundFrame(au.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=au.UIElements.Main.Background,
ImageTransparency=au.Transparent and at.WindUI.TransparencyValue or 0,
},{
z,
})
end














au.OpenButtonMain=a.load'A'.New(au)

task.spawn(function()
if au.Icon then
local z=am("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=au.UIElements.Main.Main.Topbar.Left,
})

p=al.Image(
au.Icon,
au.Title,
au.IconRadius,
au.Folder,
"Window",
true,
au.IconThemed,
"WindowTopbarIcon"
)
p.Parent=z
p.Size=UDim2.new(0,au.IconSize,0,au.IconSize)
p.Position=UDim2.new(0.5,0,0.5,0)
p.AnchorPoint=Vector2.new(0.5,0.5)

au.OpenButtonMain:SetIcon(au.Icon)











else
au.OpenButtonMain:SetIcon(au.Icon)

end
end)

function au.SetToggleKey(z,A)
au.ToggleKey=A
end

function au.SetTitle(z,A)
au.Title=A
r.Text=A
end

function au.SetAuthor(z,A)
au.Author=A
if not m then
m=createAuthor(au.Author)
end

m.Text=A
end

function au.SetSize(z,A)
if typeof(A)=="UDim2"then
au.Size=A

an(au.UIElements.Main,0.08,{Size=A},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function au.SetBackgroundImage(z,A)
au.UIElements.Main.Background.ImageLabel.Image=A
end
function au.SetBackgroundImageTransparency(z,A)
if g and g:IsA"ImageLabel"then
g.ImageTransparency=math.floor(A*10+0.5)/10
end
au.BackgroundImageTransparency=math.floor(A*10+0.5)/10
end

function au.SetBackgroundTransparency(z,A)
local B=math.floor(tonumber(A)*10+0.5)/10
at.WindUI.TransparencyValue=B
au:ToggleTransparency(B>0)
end

local z
local A
al.Icon"minimize"
al.Icon"maximize"

function au.ToggleFullscreen(B)
local C=au.IsFullscreen

x:Set(C)

if not C then
z=au.UIElements.Main.Position
A=au.UIElements.Main.Size

au.CanResize=false
else
if au.Resizable then
au.CanResize=true
end
end

an(
au.UIElements.Main,
0.45,
{Size=C and A or UDim2.new(1,-20,1,-72)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

an(
au.UIElements.Main,
0.45,
{Position=C and z or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()



au.IsFullscreen=not C
end

au:CreateTopbarButton("Minimize","minus",function()
au:Close()






















end,(au.Topbar.ButtonsType=="Default"and 997 or 999),nil,Color3.fromHex"#F4C948")

if at.Settings~=false then
au.Settings=a.load'D'.new(au,at.WindUI,at)
local B
B=au:CreateTopbarButton("Settings","settings",function()
au.Settings:Toggle(B)
end,996,nil,Color3.fromHex"#8E8E93",15)
end

function au.OnOpen(B,C)
au.OnOpenCallback=C
end
function au.OnClose(B,C)
au.OnCloseCallback=C
end
function au.OnDestroy(B,C)
au.OnDestroyCallback=C
end

if at.WindUI.UseAcrylic then
au.AcrylicPaint.AddParent(au.UIElements.Main)
end

function au.SetIconSize(B,C)
local F
if typeof(C)=="number"then
F=UDim2.new(0,C,0,C)
au.IconSize=C
elseif typeof(C)=="UDim2"then
F=C
au.IconSize=C.X.Offset
end

if p then
p.Size=F
end
end

function au.Open(B)
task.spawn(function()
local C=au.UIElements.Main.Main.DragDimmer
C.BackgroundTransparency=1
C.Visible=false
au.Dragging=false

if not au.UIElements.RevealScale then
au.UIElements.RevealScale=am("UIScale",{
Scale=0.96,
Parent=au.UIElements.Main,
})
end
an(au.UIElements.RevealScale,0.45,{
Scale=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if au.OnOpenCallback then
task.spawn(function()
al.SafeCallback(au.OnOpenCallback)
end)
end

task.wait(0.06)
au.Closed=false

an(au.UIElements.Main.Background,0.2,{
ImageTransparency=au.Transparent and at.WindUI.TransparencyValue or 0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if au.UIElements.BackgroundGradient then
an(au.UIElements.BackgroundGradient,0.2,{
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

an(au.UIElements.Main.Background,0.4,{
Size=UDim2.new(1,0,1,0),
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

if g then
if g:IsA"VideoFrame"then
g.Visible=true
else
an(g,0.2,{
ImageTransparency=au.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

if au.OpenButtonMain and au.IsOpenButtonEnabled then
au.OpenButtonMain:Visible(false)
end


an(
aA,
0.25,
{ImageTransparency=au.ShadowTransparency},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

task.spawn(function()
task.wait(0.3)
an(
l,
0.45,
{Size=UDim2.new(0,au.DragFrameSize,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
x:Set(true)
task.wait(0.45)
if au.Resizable then
an(
ax.ImageLabel,
0.45,
{ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
au.CanResize=true
end
end)

au.CanDropdown=true
au.UIElements.Main.Visible=true
task.spawn(function()
task.wait(0.05)
au.UIElements.Main:WaitForChild"Main".Visible=true

at.WindUI:ToggleAcrylic(true)
end)
end)
end
function au.Close(B)
local C={}
au:SaveData()

if au.Settings then
au.Settings:Close()
end

if au.OnCloseCallback then
task.spawn(function()
al.SafeCallback(au.OnCloseCallback)
end)
end

at.WindUI:ToggleAcrylic(false)

if au.UIElements.Main and au.UIElements.Main:WaitForChild"Main"then
au.UIElements.Main.Main.Visible=false
end

au.CanDropdown=false
au.Closed=true
au.Dragging=false
local F=au.UIElements.Main.Main.DragDimmer
F.BackgroundTransparency=1
F.Visible=false

if au.UIElements.RevealScale then
an(au.UIElements.RevealScale,0.32,{
Scale=0.96,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

if au.OpenButtonMain and not au.IsPC and au.IsOpenButtonEnabled then
au.OpenButtonMain:Visible(true)
end

an(au.UIElements.Main.Background,0.32,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
if au.UIElements.BackgroundGradient then
an(au.UIElements.BackgroundGradient,0.32,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

an(au.UIElements.Main.Background,0.4,{
Size=UDim2.new(1,0,1,-240),
},Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut):Play()


if g then
if g:IsA"VideoFrame"then
g.Visible=false
else
an(g,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
an(aA,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

an(
l,
0.3,
{Size=UDim2.new(0,0,0,4),ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut
):Play()
an(
ax.ImageLabel,
0.3,
{ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
x:Set(false)
au.CanResize=false

task.spawn(function()
task.wait(0.4)
au.UIElements.Main.Visible=false

if au.OpenButtonMain and not au.Destroyed and not au.IsPC and au.IsOpenButtonEnabled then
au.OpenButtonMain:Visible(true)
end
end)

function C.Destroy(G)
task.spawn(function()
if au.OnDestroyCallback then
task.spawn(function()
al.SafeCallback(au.OnDestroyCallback)
end)
end
if au.AcrylicPaint and au.AcrylicPaint.Model then
au.AcrylicPaint.Model:Destroy()
end
au.Destroyed=true
task.wait(0.4)
at.WindUI.ScreenGui:Destroy()
at.WindUI.NotificationGui:Destroy()
at.WindUI.DropdownGui:Destroy()
at.WindUI.TooltipGui:Destroy()

al.DisconnectAll()

return
end)
end

return C
end
function au.Destroy(B)
return au:Close():Destroy()
end
function au.Toggle(B)
if au.Closed then
au:Open()
else
au:Close()
end
end

function au.ToggleTransparency(B,C)

au.Transparent=C
at.WindUI.Transparent=C

au.UIElements.Main.Background.ImageTransparency=C and at.WindUI.TransparencyValue or 0


end


au.Opacity=1
function au.SetOpacity(B,C)
if C==au.Opacity then
return
end
if au.Opacity==1 then
au.ScriptLook={au.Transparent,at.WindUI.TransparencyValue}
end
au.Opacity=C

local F=au.ScriptLook[1]
local G=au.ScriptLook[2]
if C<1 then
F,G=true,1-C
end
au.Transparent=F
at.WindUI.Transparent=F
at.WindUI.TransparencyValue=G

local H=au.UIElements.Main.Background
local J=F and G or 0
if H.ImageTransparency<1 then
H.ImageTransparency=J
end
if au.UIElements.BackgroundGradient then
au.UIElements.BackgroundGradient.ImageTransparency=J
end
end

function au.LockAll(B)
for C,F in next,au.AllElements do
if F.Lock then
F:Lock()
end
end
end
function au.UnlockAll(B)
for C,F in next,au.AllElements do
if F.Unlock then
F:Unlock()
end
end
end
function au.GetLocked(B)
local C={}

for F,G in next,au.AllElements do
if G.Locked then
table.insert(C,G)
end
end

return C
end
function au.GetUnlocked(B)
local C={}

for F,G in next,au.AllElements do
if G.Locked==false then
table.insert(C,G)
end
end

return C
end

function au.GetUIScale(B,C)
return at.WindUI.UIScale
end

function au.SetUIScale(B,C)
at.WindUI.UIScale=C
an(at.WindUI.UIScaleObj,0.2,{Scale=C},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return au
end

function au.SetToTheCenter(B)
an(
au.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return au
end

function au.SetCurrentConfig(B,C)
au.CurrentConfig=C
end

function au.SaveData(B)
if not au.DataSave or not au.DataConfig then
return false
end
au.DataSaveTask=nil

local C=au.UIElements.Main and au.UIElements.Main.Position or au.Position
au.DataConfig:Set("windowPosition",{
xScale=C.X.Scale,
xOffset=C.X.Offset,
yScale=C.Y.Scale,
yOffset=C.Y.Offset,
})
if au.Size.X.Scale==0 and au.Size.Y.Scale==0 then
au.DataConfig:Set("windowSize",{
width=au.Size.X.Offset,
height=au.Size.Y.Offset,

scale=au.Zoom==1 and at.WindUI.UIScale or au.SavedScale,
})
end
if not au.SavedTab and au.TabModule then
au.DataConfig:Set("selectedTab",au.TabModule.SelectedTab)
end
if au.OpenButtonMain and au.OpenButtonMain.Container then
local F=au.OpenButtonMain.Container.Position
au.DataConfig:Set("openButtonPosition",{
xScale=F.X.Scale,
xOffset=F.X.Offset,
yScale=F.Y.Scale,
yOffset=F.Y.Offset,
})
end
local F=au.DataConfig:Save()
au.DataDirty=false
return F
end

UpdateWindowViewport()

if au.OpenButtonMain and au.OpenButtonMain.Button then
al.AddSignal(au.OpenButtonMain.Button.TextButton.MouseButton1Click,function()


au:Open()
end)
end

al.AddSignal(ad.InputBegan,function(B,C)
if C then
return
end

if au.ToggleKey then
if B.KeyCode==au.ToggleKey then
au:Toggle()
end
end
end)

task.spawn(function()

if at.OpenOnCreate~=false then
au:Open()
end
end)

function au.EditOpenButton(B,C)
return au.OpenButtonMain:Edit(C)
end

if au.OpenButton and typeof(au.OpenButton)=="table"then
au:EditOpenButton(au.OpenButton)
end

local B=a.load'aa'
local C=a.load'ab'
local F=B.Init(au,at.WindUI,at.WindUI.TooltipGui)
F:OnChange(function(G)
au.CurrentTab=G
if au.ConfigManager then
au.ConfigManager:MarkDirty()
end
end)

if au.DataConfig then
local G=au.DataConfig:Get"openButtonPosition"
if G and au.OpenButtonMain then
au.OpenButtonMain.Container.Position=
UDim2.new(G.xScale,G.xOffset,G.yScale,G.yOffset)
end

task.delay(3,function()
au.SavedTab=nil
end)
end

au.TabModule=F

function au.Tab(G,H)
if typeof(H)=="string"then
H={Title=H}
end
H.Parent=au.UIElements.SideBar.Frame
return F.New(H,at.WindUI.UIScale)
end

function au.AddTab(G,H)
return au:Tab(H)
end

function au.SelectTab(G,H)
F:SelectTab(H)
end

function au.Section(G,H)
return C.New(
H,
au.UIElements.SideBar.Frame,
au.Folder,
at.WindUI.UIScale,
au
)
end

function au.IsResizable(G,H)
au.Resizable=H
au.CanResize=H
end

function au.SetPanelBackground(G,H)
if typeof(H)=="boolean"then
au.HidePanelBackground=H

au.UIElements.MainBar.Background.Visible=H

if F then
for J,L in next,F.Containers do
L.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,au.HidePanelBackground and 20 or 10)
L.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,au.HidePanelBackground and 20 or 10)
L.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,au.HidePanelBackground and 20 or 10)
L.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,au.HidePanelBackground and 20 or 10)
end
end
end
end

function au.Divider(G)
local H=am("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local J=am("Frame",{
Parent=au.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
H,
})

return J
end

local G=a.load'o'
function au.Dialog(H,J)
local L={
Title=J.Title or"Dialog",
Width=J.Width or 320,
Content=J.Content,
Buttons=J.Buttons or{},

TextPadding=14,
}
local M=G.Create(false,"Dialog",au,at.WindUI,au.UIElements.Main.Main)

M.UIElements.Main.Size=UDim2.new(0,L.Width,0,0)

local N=am("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=M.UIElements.Main,
},{
am("UIListLayout",{
FillDirection="Vertical",

Padding=UDim.new(0,M.UIPadding),
}),
})

local O=am("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=N,
},{
am("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,M.UIPadding),
VerticalAlignment="Center",
}),
am("UIPadding",{
PaddingTop=UDim.new(0,L.TextPadding/2),
PaddingLeft=UDim.new(0,L.TextPadding/2),
PaddingRight=UDim.new(0,L.TextPadding/2),
}),
})

local P
if J.Icon then
P=al.Image(
J.Icon,
L.Title..":"..J.Icon,
0,
au,
"Dialog",
true,
J.IconThemed
)
P.Size=UDim2.new(0,22,0,22)
P.Parent=O
end

M.UIElements.UIListLayout=am("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=M.UIElements.Main,
})

am("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=M.UIElements.Main,
})

M.UIElements.Title=am("TextLabel",{
Text=L.Title,
TextSize=20,
FontFace=Font.new(al.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,P and-26-M.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=O,
})
if L.Content then
am("TextLabel",{
Text=L.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(al.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=N,
},{
am("UIPadding",{
PaddingLeft=UDim.new(0,L.TextPadding/2),
PaddingRight=UDim.new(0,L.TextPadding/2),
PaddingBottom=UDim.new(0,L.TextPadding/2),
}),
})
end

local Q=am("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})

local R=am("Frame",{
Size=UDim2.new(1,0,0,40),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=M.UIElements.Main,
LayoutOrder=4,
},{
Q,






})



for S,T in next,L.Buttons do
local U=
ap(
T.Title,
T.Icon,
T.Callback,
T.Variant,
R,
M,
true,
nil,
T.Color
)
if T.HideOutline then
local V=U:FindFirstChild"Outline"
if V then
V:Destroy()
end
end
end





















































M:Open()

return M
end

local H=false

au:CreateTopbarButton("Close","x",function()
if not H then
if not au.IgnoreAlerts then
H=true

local J=a.load'B'
au:Dialog{
Title=J.Get"Close Interface",
Content=J.Get"CloseContent",
Buttons={
{
Title=J.Get"Cancel",
Callback=function()
H=false
end,
Variant="Secondary",
HideOutline=true,
},
{
Title=J.Get"Yes, Close",
Callback=function()
H=false
au:Destroy()
end,
Variant="Primary",
Color=Color3.fromHex"#c8323b",
HideOutline=true,
},
},
}
else
au:Destroy()
end
end
end,(au.Topbar.ButtonsType=="Default"and 999 or 997),nil,Color3.fromHex"#F4695F")

function au.Tag(J,L)
if au.UIElements.Main.Main.Topbar.Center.Visible==false then
au.UIElements.Main.Main.Topbar.Center.Visible=true
end
L.Window=au
return ar:New(L,au.UIElements.Main.Main.Topbar.Center)
end

local function startResizing(J)
if au.CanResize then
isResizing=true
ay.Active=true
initialSize=au.UIElements.Main.Size
initialInputPosition=J.Position


an(ax.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

al.AddSignal(J.Changed,function()
if J.UserInputState==Enum.UserInputState.End then
isResizing=false
ay.Active=false
if au.ConfigManager then
au.ConfigManager:MarkDirty()
end


an(ax.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end

al.AddSignal(ax.InputBegan,function(J)
if
J.UserInputType==Enum.UserInputType.MouseButton1
or J.UserInputType==Enum.UserInputType.Touch
then
if au.CanResize then
startResizing(J)
end
end
end)

al.AddSignal(ad.InputChanged,function(J)
if
J.UserInputType==Enum.UserInputType.MouseMovement
or J.UserInputType==Enum.UserInputType.Touch
then
if isResizing and au.CanResize then
local L=J.Position-initialInputPosition
local M=UDim2.new(0,initialSize.X.Offset+L.X*2,0,initialSize.Y.Offset+L.Y*2)

M=UDim2.new(
M.X.Scale,
math.clamp(M.X.Offset,au.MinSize.X,au.MaxSize.X),
M.Y.Scale,
math.clamp(M.Y.Offset,au.MinSize.Y,au.MaxSize.Y)
)

an(au.UIElements.Main,0.08,{
Size=M,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

au.Size=M
if au.ZoomBaseSize then
au.ZoomBaseSize=M
end
end
end
end)

al.AddSignal(ax.MouseEnter,function()
if not isResizing then
an(ax.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
al.AddSignal(ax.MouseLeave,function()
if not isResizing then
an(ax.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)



local J=0
local L=0.4
local M
local N=0

function onDoubleClick()
au:SetToTheCenter()
end

al.AddSignal(l.Frame.MouseButton1Up,function()
local O=tick()
local P=au.Position

N=N+1

if N==1 then
J=O
M=P

task.spawn(function()
task.wait(L)
if N==1 then
N=0
M=nil
end
end)
elseif N==2 then
if O-J<=L and P==M then
onDoubleClick()
end

N=0
M=nil
J=0
else
N=1
J=O
M=P
end
end)



if not au.HideSearchBar then
local O=a.load'ad'
local P=false





















local Q=ao("Search",nil,au.UIElements.SideBarContainer,true)
for R,S in next,Q:GetDescendants()do
if S:IsA"TextLabel"and S.Text=="Search"then a.load'B'
.Bind(S,"Search")
end
end
Q.Size=UDim2.new(1,-au.UIPadding/2,0,39)
Q.Position=UDim2.new(0,au.UIPadding/2,0,0)

al.AddSignal(Q.MouseButton1Click,function()
if P then
return
end

O.new(au.TabModule,au.UIElements.Main,function()

P=false
if au.Resizable then
au.CanResize=true
end

an(az,0.1,{ImageTransparency=1}):Play()
az.Active=false
end)
an(az,0.1,{ImageTransparency=0.65}):Play()
az.Active=true

P=true
au.CanResize=false
end)
end


if au.Settings then
local O,P=pcall(function()
au.Settings:Apply()
au.Settings:ApplyLanguage()
end)
if not O then
warn("[ WindUI.Settings ] "..tostring(P))
end
end



function au.DisableTopbarButtons(O,P)
for Q,R in next,P do
for S,T in next,au.TopBarButtons do
if T.Name==R then
T.Object.Visible=false
end
end
end
end



























return au
end end function a.af()

local aa=a.load'd'
local ad=aa.New
local ae=aa.Tween

local ag={}

local ai=270
local aj=84
local ak=16
local al=32
local am=0.86



function ag.new(an,ao)
local ap={
Title=tostring(an.Title or"UI Library"),
Icon=an.Icon,
Text=an.Text or"Loading...",
MinTime=tonumber(an.MinTime)or 1,
StartedAt=os.clock(),
Closing=false,
Closed=false,
UIElements={},
}

local aq
if type(ap.Icon)=="string"and ap.Icon~=""then

local ar,as=pcall(
aa.Image,
ap.Icon,
ap.Title..":"..ap.Icon,
0,
nil,
"Intro",
true,
an.IconThemed
)
if ar and as then
aq=as
aq.Size=UDim2.new(0,al,0,al)
aq.Position=UDim2.new(0,ak,0,ak)
end
end

local ar=aq and(ak+al+12)or ak

local as=ad("TextLabel",{
Text=ap.Title,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextSize=16,
TextXAlignment="Left",
TextTruncate="AtEnd",
BackgroundTransparency=1,
Size=UDim2.new(1,-ar-ak,0,18),
Position=UDim2.new(0,ar,0,ak-1),
ThemeTag={
TextColor3="Text",
},
})

local at=ad("TextLabel",{
Text=ap.Text,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
TextSize=13,
TextTransparency=0.45,
TextXAlignment="Left",
TextTruncate="AtEnd",
BackgroundTransparency=1,
Size=UDim2.new(1,-ar-ak,0,15),
Position=UDim2.new(0,ar,0,ak+18),
ThemeTag={
TextColor3="Text",
},
})

local au=ad("Frame",{
Size=UDim2.new(0,0,1,0),
BorderSizePixel=0,
ThemeTag={
BackgroundColor3="Text",
},
},{
ad("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

local av=ad("Frame",{
Size=UDim2.new(1,-ak*2,0,4),
Position=UDim2.new(0,ak,1,-ak),
AnchorPoint=Vector2.new(0,1),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.88,
BorderSizePixel=0,
},{
ad("UICorner",{
CornerRadius=UDim.new(1,0),
}),
au,
})

local aw=ad("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
GroupTransparency=1,
BorderSizePixel=0,
ThemeTag={
BackgroundColor3="PopupBackground",
},
},{
ad("UICorner",{
CornerRadius=UDim.new(0,16),
}),
aq or false,
as,
at,
av,
})

local ax=ad("UIStroke",{
Color=Color3.new(1,1,1),
Thickness=1,
Transparency=1,
})

local ay=ad("UIScale",{
Scale=0.94,
})

local az=ad("Frame",{
Name="Intro",
Size=UDim2.new(0,ai,0,aj),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=10000,
Parent=ao,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ax,
ay,
aw,
})

ap.UIElements.Main=az

ae(aw,0.2,{GroupTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ae(ax,0.2,{Transparency=am},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ae(ay,0.35,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()


ae(au,math.max(ap.MinTime,0.4),{
Size=UDim2.new(0.8,0,1,0),
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

function ap.Close(aA)
if ap.Closing then
while not ap.Closed do
task.wait()
end
return
end
ap.Closing=true

local aB=ap.MinTime-(os.clock()-ap.StartedAt)
if aB>0 then
task.wait(aB)
end

ae(au,0.2,{Size=UDim2.new(1,0,1,0)},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()
task.wait(0.25)

ae(aw,0.2,{GroupTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ae(ax,0.2,{Transparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ae(ay,0.2,{Scale=0.96},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.22)

ap:Destroy()
end

function ap.Destroy(aA)
ap.Closing=true
ap.Closed=true
az:Destroy()
end

return ap
end

return ag end end

local aa={
Window=nil,
Theme=nil,
StartedAt=os.clock(),
Creator=a.load'd',
LocalizationModule=a.load'e',
NotificationModule=a.load'f',
Themes=nil,
Transparent=false,

TransparencyValue=0.15,

UIScale=1,

ConfigManager=nil,
Version="0.0.0",

Services=a.load'k',

OnThemeChangeFunction=nil,

cloneref=nil,
UIScaleObj=nil,
}

local ad=(cloneref or clonereference or function(ad)
return ad
end)

aa.cloneref=ad

local ae=ad(game:GetService"HttpService")
local ag=ad(game:GetService"Players")
local ai=ad(game:GetService"CoreGui")
local aj=ad(game:GetService"RunService")

local ak=ag.LocalPlayer or nil

local al=ae:JSONDecode(a.load'l')
if al then
aa.Version=al.version
end

local am=a.load'p'
local an=aa.Creator

local ao=an.New




local ap=a.load't'

local aq=protectgui or(syn and syn.protect_gui)or function()end

local ar=gethui and gethui()or(ai or ak:WaitForChild"PlayerGui")

local as=ao("UIScale",{
Scale=aa.UIScale,
})

aa.UIScaleObj=as

aa.ScreenGui=ao("ScreenGui",{
Name="WindUI",
Parent=ar,
IgnoreGuiInset=false,
ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,
DisplayOrder=1,
},{

ao("Folder",{
Name="Window",
}),






ao("Folder",{
Name="KeySystem",
}),
ao("Folder",{
Name="Popups",
}),
ao("Folder",{
Name="ToolTips",
}),
})

aa.NotificationGui=ao("ScreenGui",{
Name="WindUI/Notifications",
Parent=ar,
IgnoreGuiInset=false,
ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,
DisplayOrder=2,
ResetOnSpawn=false,
})
aa.DropdownGui=ao("ScreenGui",{
Name="WindUI/Dropdowns",
Parent=ar,
IgnoreGuiInset=false,
ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,
DisplayOrder=3,
})
aa.TooltipGui=ao("ScreenGui",{
Name="WindUI/Tooltips",
Parent=ar,
IgnoreGuiInset=false,
ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,
DisplayOrder=4,
})
aq(aa.ScreenGui)
aq(aa.NotificationGui)
aq(aa.DropdownGui)
aq(aa.TooltipGui)

an.Init(aa)

function aa.SetParent(at,au)
if aa.ScreenGui then
aa.ScreenGui.Parent=au
end
if aa.NotificationGui then
aa.NotificationGui.Parent=au
end
if aa.DropdownGui then
aa.DropdownGui.Parent=au
end
if aa.TooltipGui then
aa.TooltipGui.Parent=au
end
end
math.clamp(aa.TransparencyValue,0,1)

local at=aa.NotificationModule.Init(aa.NotificationGui)

function aa.Notify(au,av)
av.Holder=at.Frame
av.Window=aa.Window

return aa.NotificationModule.New(av)
end

function aa.SetNotificationLower(au,av)
at.SetLower(av)
end

function aa.SetFont(au,av)
an.UpdateFont(av)
end

function aa.OnThemeChange(au,av)
aa.OnThemeChangeFunction=av
end

function aa.AddTheme(au,av)
aa.Themes[av.Name]=av
return av
end

function aa.SetTheme(au,av)
if aa.Themes[av]then
aa.Theme=aa.Themes[av]
an.SetTheme(aa.Themes[av])

if aa.OnThemeChangeFunction then
aa.OnThemeChangeFunction(av)
end

return aa.Themes[av]
end
return nil
end

function aa.GetThemes(au)
return aa.Themes
end
function aa.GetCurrentTheme(au)
return aa.Theme.Name
end
function aa.GetTransparency(au)
return aa.Transparent or false
end
function aa.GetWindowSize(au)
return aa.Window.UIElements.Main.Size
end
function aa.Localization(au,av)
return aa.LocalizationModule:New(av,an)
end

function aa.SetLanguage(au,av)
if an.Localization then
return an.SetLanguage(av)
end
return false
end

function aa.ToggleAcrylic(au,av)
if aa.Window and aa.Window.AcrylicPaint and aa.Window.AcrylicPaint.Model then
aa.Window.Acrylic=av
aa.Window.AcrylicPaint.Model.Transparency=av and 0.98 or 1
if av then
ap.Enable()
else
ap.Disable()
end
end
end

function aa.Gradient(au,av,aw)
local ax={}
local ay={}

for az,aA in next,av do
local aB=tonumber(az)
if aB then
aB=math.clamp(aB/100,0,1)

local b=aA.Color
if typeof(b)=="string"and string.sub(b,1,1)=="#"then
b=Color3.fromHex(b)
end

local d=aA.Transparency or 0

table.insert(ax,ColorSequenceKeypoint.new(aB,b))
table.insert(ay,NumberSequenceKeypoint.new(aB,d))
end
end

table.sort(ax,function(az,aA)
return az.Time<aA.Time
end)
table.sort(ay,function(az,aA)
return az.Time<aA.Time
end)

if#ax<2 then
table.insert(ax,ColorSequenceKeypoint.new(1,ax[1].Value))
table.insert(ay,NumberSequenceKeypoint.new(1,ay[1].Value))
end

local az={
Color=ColorSequence.new(ax),
Transparency=NumberSequence.new(ay),
}

if aw then
for aA,aB in pairs(aw)do
az[aA]=aB
end
end

return az
end

function aa.Popup(au,av)
av.WindUI=aa
return a.load'u'.new(av,aa.ScreenGui.Popups)
end

aa.Themes=a.load'v'(aa,an)

an.Themes=aa.Themes

aa:SetTheme"Dark"
aa:SetLanguage(an.Language)


local function GetUpdateSeenPath(au)
local av=tostring(au.Folder or au.Title or"UI Library"):gsub("[^%w%-_ ]","_")
return"WindUI/"..av,"WindUI/"..av.."/.last-update"
end

local function WasUpdateSeen(au)
local av=au.UpdateDialog
if av.ShowOnce==false or not av.Version then
return false
end

local aw,ax=pcall(function()local
aw, ax=GetUpdateSeenPath(au)
return isfile(ax)and readfile(ax)==tostring(av.Version)
end)
return aw and ax
end

local function MarkUpdateSeen(au)
if not au.UpdateDialog.Version then
return
end

pcall(function()
local av,aw=GetUpdateSeenPath(au)
if not isfolder(av)then
makefolder(av)
end
writefile(aw,tostring(au.UpdateDialog.Version))
end)
end

local function CreateWindowWithIntro(au,av)
local aw=a.load'ae'

if not aj:IsStudio()and writefile then
if not isfolder"WindUI"then
makefolder"WindUI"
end
end

au.WindUI=aa
au.Window=aa.Window
au.Parent=aa.ScreenGui.Window

if aa.Window then
warn"You cannot create more than one window"
return
end

local ax=true

local ay=a.load'D'.GetTheme(au)
local az=aa.Themes[ay or au.Theme or"Dark"]


an.SetTheme(az)

local aA=au.Intro
if aA==true then
aA={}
end
if type(aA)=="table"and aA.Enabled~=false then
av.Intro=a.load'af'.new({
Title=aA.Title or au.Title,
Icon=aA.Icon or au.Icon,
IconThemed=au.IconThemed,
Text=aA.Text or a.load'D'.GetLoadingText(au),
MinTime=aA.MinTime,
},aa.ScreenGui.Popups)


task.wait(0.1)
end

local function CloseIntro()
if av.Intro then
av.Intro:Close()
av.Intro=nil
end
end

local aB=gethwid or function()
return ag.LocalPlayer.UserId
end

local b=aB()

if au.KeySystem then
ax=false

local function loadKeysystem()
CloseIntro()
am.new(au,b,function(d)
ax=d
end)
end

local d="WindUI/"..(au.Folder or"Temp").."/"..b..".key"

if au.KeySystem.KeyValidator then
if au.KeySystem.SaveKey and isfile(d)then
local f=readfile(d)
local g=au.KeySystem.KeyValidator(f)

if g then
ax=true
else
loadKeysystem()
end
else
loadKeysystem()
end
elseif not au.KeySystem.API then
if au.KeySystem.SaveKey and isfile(d)then
local f=readfile(d)
local g=(type(au.KeySystem.Key)=="table")and table.find(au.KeySystem.Key,f)
or tostring(au.KeySystem.Key)==tostring(f)

if g then
ax=true
else
loadKeysystem()
end
else
loadKeysystem()
end
else
if isfile(d)then
local f=readfile(d)
local g=false

for h,i in next,au.KeySystem.API do
local l=aa.Services[i.Type]
if l then
local m={}
for p,r in next,l.Args do
table.insert(m,i[r])
end

local p=l.New(table.unpack(m))
local r=p.Verify(f)
if r then
g=true
break
end
end
end

ax=g
if not g then
loadKeysystem()
end
else
loadKeysystem()
end
end

repeat
task.wait()
until ax
end

au.OpenOnCreate=false


local d
local f
if av.Intro then
d=aw(au)
d.UIElements.Main.Visible=false
f=d.ToggleKey
d.ToggleKey=nil
CloseIntro()
end

local g=au.UpdateDialog
if type(g)=="table"and g.Enabled and not WasUpdateSeen(au)then
local h=false

aa:Popup{
Title=g.Title or"Update",
Version=g.Version,
Icon=g.Icon or au.Icon,
Content=g.Description,
BulletPoints=true,
Buttons={
{
Title=g.ButtonText or"Thanks!",
Variant="Primary",
Callback=function()
MarkUpdateSeen(au)
task.delay(0.2,function()
h=true
end)
end,
},
},
}

repeat
task.wait()
until h
end

if d then
d.ToggleKey=f
else
d=aw(au)
end
aa.Transparent=au.Transparent
aa.Window=d
d:Open()

if au.Acrylic then
ap.init()
end













return d
end

function aa.CreateWindow(au,av)
local aw={}
local ax,ay=pcall(CreateWindowWithIntro,av,aw)

if not ax then

if aw.Intro then
aw.Intro:Destroy()
end
error(ay,0)
end

return ay
end

return aa