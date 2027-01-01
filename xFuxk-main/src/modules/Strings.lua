-- Texts of the library's own UI. Scripts translate their own texts with WindUI:Localization.
local Strings = {
	Language = "en",
	Languages = {
		{ Code = "en", Name = "English" },
		{ Code = "es", Name = "Español" },
		{ Code = "uk", Name = "Українська" },
	},
}

local Translations = {
	es = {
		["Settings"] = "Ajustes",
		["Custom settings"] = "Personalizar",
		["Zoom"] = "Zoom",
		["Transparency"] = "Transparencia",
		["Theme"] = "Tema",
		["Dark"] = "Oscuro",
		["Light"] = "Claro",
		["Language"] = "Idioma",
		["Notification sound"] = "Sonido de avisos",
		["Close Interface"] = "Cerrar interfaz",
		["Cancel"] = "Cancelar",
		["Yes, Close"] = "Sí, cerrar",
		["Search"] = "Buscar",
		["Loading..."] = "Cargando...",
	},
	uk = {
		["Settings"] = "Налаштування",
		["Custom settings"] = "Власні налаштування",
		["Zoom"] = "Масштаб",
		["Transparency"] = "Прозорість",
		["Theme"] = "Тема",
		["Dark"] = "Темна",
		["Light"] = "Світла",
		["Language"] = "Мова",
		["Notification sound"] = "Звук сповіщень",
		["Close Interface"] = "Закрити інтерфейс",
		["CloseContent"] = "Ваші налаштування збережено. Запустіть скрипт знову, коли захочете.",
		["Cancel"] = "Скасувати",
		["Yes, Close"] = "Так, закрити",
		["Search"] = "Пошук",
		["Loading..."] = "Завантаження...",
	},
}
Translations.es["CloseContent"] = "Tus ajustes quedan guardados. Ejecuta el script de nuevo cuando quieras volver."

local English = {
	["CloseContent"] = "Your settings stay saved. Run the script again whenever you want it back.",
}

local Bound = setmetatable({}, { __mode = "k" })

function Strings.Get(Key)
	local Table = Translations[Strings.Language]
	return Table and Table[Key] or English[Key] or Key
end

-- Keeps the object's text in the current language.
function Strings.Bind(Object, Key, Suffix)
	Bound[Object] = { Key, Suffix or "" }
	Object.Text = Strings.Get(Key) .. (Suffix or "")
end

function Strings.Set(Language)
	Strings.Language = Language
	for Object, Data in next, Bound do
		Object.Text = Strings.Get(Data[1]) .. Data[2]
	end
end

return Strings
