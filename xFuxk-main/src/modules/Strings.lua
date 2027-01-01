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
		["Change language"] = "Cambiar idioma",
		["LanguageContent"] = "El idioma se aplica a todo el hub. Pulsa Reiniciar para aplicarlo ahora, o Más tarde para la próxima vez.",
		["Later"] = "Más tarde",
		["Restart"] = "Reiniciar",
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
		["Change language"] = "Змінити мову",
		["LanguageContent"] = "Мова застосовується до всього хабу. Натисніть «Перезапустити», щоб застосувати зараз, або «Пізніше» — наступного разу.",
		["Later"] = "Пізніше",
		["Restart"] = "Перезапустити",
	},
}
Translations.es["CloseContent"] = "Tus ajustes quedan guardados. Ejecuta el script de nuevo cuando quieras volver."

local English = {
	["LanguageContent"] = "The language applies to the whole hub. Restart to apply it now, or Later to use it next time.",
	["CloseContent"] = "Your settings stay saved. Run the script again whenever you want it back.",
}

local Bound = {}

function Strings.IsBound(Object)
	return Bound[Object] ~= nil
end

function Strings.Get(Key)
	local Table = Translations[Strings.Language]
	return Table and Table[Key] or English[Key] or Key
end

-- Keeps the object's text in the current language.
function Strings.Bind(Object, Key, Suffix)
	if not Bound[Object] then
		Object.Destroying:Connect(function()
			Bound[Object] = nil
		end)
	end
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
