local NoxHub = {
	Window = nil,
	Theme = nil,
	Creator = require("./modules/Creator"),
	LocalizationModule = require("./modules/Localization"),
	NotificationModule = require("./components/Notification"),
	Themes = nil,
	Transparent = false,

	TransparencyValue = 0.15,

	UIScale = 1,

	ConfigManager = nil,
	Version = "0.0.0",

	Services = require("./utils/services/Init"),

	OnThemeChangeFunction = nil,

	cloneref = nil,
	UIScaleObj = nil,

	CreateWindow = nil,

	CurrentInput = nil,
}

local cloneref = (cloneref or clonereference or function(instance)
	return instance
end)

NoxHub.cloneref = cloneref

local HttpService = cloneref(game:GetService("HttpService"))
local Players = cloneref(game:GetService("Players"))
local CoreGui = cloneref(game:GetService("CoreGui"))
local RunService = cloneref(game:GetService("RunService"))
local UserInputService = cloneref(game:GetService("UserInputService"))

function NoxHub.GenerateGUID()
	return HttpService:GenerateGUID(false)
end

local CurInput = NoxHub.GenerateGUID()

UserInputService.InputBegan:Connect(function(Input, GameProcessed)
	--[[if GameProcessed then
		return
	end]]

	task.defer(function()
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			if NoxHub.CurrentInput and NoxHub.CurrentInput ~= CurInput then
				return
			end

			NoxHub.CurrentInput = CurInput
			--print(CurInput)
			--NoxHub.InputStartedOnUI = false
		end
	end)
end)
UserInputService.InputEnded:Connect(function(Input, GameProcessed)
	if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
		if NoxHub.CurrentInput and NoxHub.CurrentInput ~= CurInput then
			return
		end

		NoxHub.CurrentInput = nil
	end
end)

local LocalPlayer = Players.LocalPlayer or nil

local Package = HttpService:JSONDecode(require("../build/package"))
if Package then
	NoxHub.Version = Package.version
end

local KeySystem = require("./components/KeySystem")

local Creator = NoxHub.Creator

local New = Creator.New

--local Tween = Creator.Tween
--local ServicesModule = NoxHub.Services

local Acrylic = require("./utils/Acrylic/Init")

local ProtectGui = protectgui or (syn and syn.protect_gui) or function() end

local GUIParent = gethui and gethui() or (CoreGui or LocalPlayer:WaitForChild("PlayerGui"))

local UIScaleObj = New("UIScale", {
	Scale = NoxHub.UIScale,
})

NoxHub.UIScaleObj = UIScaleObj

NoxHub.ScreenGui = New("ScreenGui", {
	Name = "NoxHub",
	Parent = GUIParent,
	IgnoreGuiInset = true,
	ScreenInsets = "None",
	DisplayOrder = -99999,
}, {

	New("Folder", {
		Name = "Window",
	}),
	-- New("Folder", {
	--     Name = "Notifications"
	-- }),
	-- New("Folder", {
	--     Name = "Dropdowns"
	-- }),
	New("Folder", {
		Name = "KeySystem",
	}),
	New("Folder", {
		Name = "Popups",
	}),
	New("Folder", {
		Name = "ToolTips",
	}),
})

NoxHub.NotificationGui = New("ScreenGui", {
	Name = "NoxHub/Notifications",
	Parent = GUIParent,
	IgnoreGuiInset = true,
})
NoxHub.DropdownGui = New("ScreenGui", {
	Name = "NoxHub/Dropdowns",
	Parent = GUIParent,
	IgnoreGuiInset = true,
})
NoxHub.TooltipGui = New("ScreenGui", {
	Name = "NoxHub/Tooltips",
	Parent = GUIParent,
	IgnoreGuiInset = true,
})
ProtectGui(NoxHub.ScreenGui)
ProtectGui(NoxHub.NotificationGui)
ProtectGui(NoxHub.DropdownGui)
ProtectGui(NoxHub.TooltipGui)

Creator.Init(NoxHub)

function NoxHub:SetParent(parent)
	if NoxHub.ScreenGui then
		NoxHub.ScreenGui.Parent = parent
	end
	if NoxHub.NotificationGui then
		NoxHub.NotificationGui.Parent = parent
	end
	if NoxHub.DropdownGui then
		NoxHub.DropdownGui.Parent = parent
	end
	if NoxHub.TooltipGui then
		NoxHub.TooltipGui.Parent = parent
	end
end
math.clamp(NoxHub.TransparencyValue, 0, 1)

local Holder = NoxHub.NotificationModule.Init(NoxHub.NotificationGui)

function NoxHub:Notify(Config)
	Config.Holder = Holder.Frame
	Config.Window = NoxHub.Window
	--Config.NoxHub = NoxHub
	return NoxHub.NotificationModule.New(Config)
end

function NoxHub:SetNotificationLower(Val)
	Holder.SetLower(Val)
end

function NoxHub:SetFont(FontId)
	Creator.UpdateFont(FontId)
end

function NoxHub:OnThemeChange(func)
	NoxHub.OnThemeChangeFunction = func
end

function NoxHub:AddTheme(LTheme)
	NoxHub.Themes[LTheme.Name] = LTheme
	return LTheme
end

function NoxHub:SetTheme(Value)
	if NoxHub.Themes[Value] then
		NoxHub.Theme = NoxHub.Themes[Value]
		Creator.SetTheme(NoxHub.Themes[Value])

		if NoxHub.OnThemeChangeFunction then
			NoxHub.OnThemeChangeFunction(Value)
		end

		return NoxHub.Themes[Value]
	end
	return nil
end

function NoxHub:GetThemes()
	return NoxHub.Themes
end
function NoxHub:GetCurrentTheme()
	return NoxHub.Theme.Name
end
function NoxHub:GetTransparency()
	return NoxHub.Transparent or false
end
function NoxHub:GetWindowSize()
	return NoxHub.Window.UIElements.Main.Size
end
function NoxHub:Localization(LocalizationConfig)
	return NoxHub.LocalizationModule:New(LocalizationConfig, Creator)
end

function NoxHub:SetLanguage(Value)
	if Creator.Localization then
		return Creator.SetLanguage(Value)
	end
	return false
end

function NoxHub:ToggleAcrylic(Value)
	if NoxHub.Window and NoxHub.Window.AcrylicPaint and NoxHub.Window.AcrylicPaint.Model then
		NoxHub.Window.Acrylic = Value
		NoxHub.Window.AcrylicPaint.Model.Transparency = Value and 0.98 or 1
		if Value then
			Acrylic.Enable()
		else
			Acrylic.Disable()
		end
	end
end

function NoxHub:Gradient(stops, props)
	local colorSequence = {}
	local transparencySequence = {}

	for posStr, stop in next, stops do
		local position = tonumber(posStr)
		if position then
			position = math.clamp(position / 100, 0, 1)

			local color = stop.Color
			if typeof(color) == "string" and string.sub(color, 1, 1) == "#" then
				color = Color3.fromHex(color)
			end

			local transparency = stop.Transparency or 0

			table.insert(colorSequence, ColorSequenceKeypoint.new(position, color))
			table.insert(transparencySequence, NumberSequenceKeypoint.new(position, transparency))
		end
	end

	table.sort(colorSequence, function(a, b)
		return a.Time < b.Time
	end)
	table.sort(transparencySequence, function(a, b)
		return a.Time < b.Time
	end)

	if #colorSequence < 2 then
		table.insert(colorSequence, ColorSequenceKeypoint.new(1, colorSequence[1].Value))
		table.insert(transparencySequence, NumberSequenceKeypoint.new(1, transparencySequence[1].Value))
	end

	local gradientData = {
		Color = ColorSequence.new(colorSequence),
		Transparency = NumberSequence.new(transparencySequence),
	}

	if props then
		for k, v in pairs(props) do
			gradientData[k] = v
		end
	end

	return gradientData
end

function NoxHub:Popup(PopupConfig)
	PopupConfig.NoxHub = NoxHub
	return require("./components/popup/Init").new(PopupConfig, NoxHub.ScreenGui.Popups)
end

NoxHub.Themes = require("./themes/Init")(NoxHub, Creator)

Creator.Themes = NoxHub.Themes

NoxHub:SetTheme("Dark")
NoxHub:SetLanguage(Creator.Language)

function NoxHub:CreateWindow(Config)
	local CreateWindow = require("./components/window/Init")

	if not RunService:IsStudio() and writefile then
		if not isfolder("NoxHub") then
			makefolder("NoxHub")
		end
		if Config.Folder then
			makefolder(Config.Folder)
		else
			makefolder(Config.Title)
		end
	end

	Config.NoxHub = NoxHub
	Config.Window = NoxHub.Window
	Config.Parent = NoxHub.ScreenGui.Window

	if NoxHub.Window then
		warn("You cannot create more than one window")
		return
	end

	local CanLoadWindow = true

	local Theme = NoxHub.Themes[Config.Theme or "Dark"]

	--NoxHub.Theme = Theme
	Creator.SetTheme(Theme)

	local hwid = gethwid or function()
		return Players.LocalPlayer.UserId
	end

	local Filename = hwid()

	if Config.KeySystem then
		CanLoadWindow = false

		local function loadKeysystem()
			KeySystem.new(Config, Filename, function(c)
				CanLoadWindow = c
			end)
		end

		local keyPath = (Config.Folder or "Temp") .. "/" .. Filename .. ".key"

		if Config.KeySystem.KeyValidator then
			if Config.KeySystem.SaveKey and isfile(keyPath) then
				local savedKey = readfile(keyPath)
				local isValid = Config.KeySystem.KeyValidator(savedKey)

				if isValid then
					CanLoadWindow = true
				else
					loadKeysystem()
				end
			else
				loadKeysystem()
			end
		elseif not Config.KeySystem.API then
			if Config.KeySystem.SaveKey and isfile(keyPath) then
				local savedKey = readfile(keyPath)
				local isKey = (type(Config.KeySystem.Key) == "table") and table.find(Config.KeySystem.Key, savedKey)
					or tostring(Config.KeySystem.Key) == tostring(savedKey)

				if isKey then
					CanLoadWindow = true
				else
					loadKeysystem()
				end
			else
				loadKeysystem()
			end
		else
			if isfile(keyPath) then
				local fileKey = readfile(keyPath)
				local isSuccess = false

				for _, i in next, Config.KeySystem.API do
					local serviceData = NoxHub.Services[i.Type]
					if serviceData then
						local args = {}
						for _, argName in next, serviceData.Args do
							table.insert(args, i[argName])
						end

						local service = serviceData.New(table.unpack(args))
						local success = service.Verify(fileKey)
						if success then
							isSuccess = true
							break
						end
					end
				end

				CanLoadWindow = isSuccess
				if not isSuccess then
					loadKeysystem()
				end
			else
				loadKeysystem()
			end
		end

		repeat
			task.wait()
		until CanLoadWindow
	end

	local Window = CreateWindow(Config)

	NoxHub.Transparent = Config.Transparent
	NoxHub.Window = Window

	if Config.Acrylic then
		Acrylic.init()
	end

	-- function Window:ToggleTransparency(Value)
	--     NoxHub.Transparent = Value
	--     NoxHub.Window.Transparent = Value

	--     Window.UIElements.Main.Background.BackgroundTransparency = Value and NoxHub.TransparencyValue or 0
	--     Window.UIElements.Main.Background.ImageLabel.ImageTransparency = Value and NoxHub.TransparencyValue or 0
	--     Window.UIElements.Main.Gradient.UIGradient.Transparency = NumberSequence.new{
	--         NumberSequenceKeypoint.new(0, 1),
	--         NumberSequenceKeypoint.new(1, Value and 0.85 or 0.7),
	--     }
	-- end

	return Window
end

return NoxHub
