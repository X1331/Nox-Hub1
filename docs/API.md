# Nox Hub UI API guide

This is a quick reference for the library's main public entry points. Component options are passed as tables; optional fields can be omitted. The examples in [`main.client.lua`](../main.client.lua) exercise the broader component set. For detailed field-by-field options inherited from the upstream API, see the [WindUI installation and component documentation](https://footagesus.github.io/WindUI-Docs/docs/installation).

## Load the library

```lua
local NoxHub = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/X1331/Nox-Hub1/main/dist/main.lua"
))()
```

The returned table is the library object. Its common methods include:

| Method or property | Purpose |
| --- | --- |
| `NoxHub:CreateWindow(config)` | Create the main window. |
| `NoxHub:Notify(config)` | Show a notification. |
| `NoxHub:Popup(config)` | Show a popup dialog. |
| `NoxHub:SetTheme(name)` | Apply a built-in or registered theme. |
| `NoxHub:AddTheme(theme)` | Register a custom theme. |
| `NoxHub:GetThemes()` | Return available themes. |
| `NoxHub:GetCurrentTheme()` | Return the active theme name. |
| `NoxHub:SetLanguage(locale)` | Select the interface locale. |
| `NoxHub:Localization(config)` | Create a localization table. |
| `NoxHub:SetParent(instance)` | Set the parent for the library's screen layers. |
| `NoxHub:SetFont(fontId)` | Set the interface font. |
| `NoxHub:ToggleAcrylic(enabled)` | Enable or disable the acrylic effect where supported. |
| `NoxHub.Version` | Current library version. |

## Window and navigation

Create a window, then add tabs and sections:

```lua
local Window = NoxHub:CreateWindow({
    Title = "My interface",
    Icon = "layout-dashboard",
    Author = "Nox Hub",
    Folder = "MyInterface",
    Theme = "Dark",
})

local Tab = Window:Tab({ Title = "Home", Icon = "house" })
local Section = Tab:Section({ Title = "Controls" })
```

Window settings commonly include `Title`, `Icon`, `Author`, `Folder`, `Theme`, `Size`, `Transparent`, `Acrylic`, `SideBarWidth`, and `HasOutline`. See the window reference for supported options and defaults.

## UI elements

Sections provide methods for creating controls. The available set includes:

- `Button(config)`
- `Toggle(config)`
- `Slider(config)`
- `Dropdown(config)`
- `Input(config)`
- `Keybind(config)`
- `Colorpicker(config)`
- `Paragraph(config)`
- `Code(config)`
- `ProgressBar(config)`
- `Divider(config)`

Common control fields include a `Title`, optional `Desc` and `Icon`, an initial `Value`, and a `Callback` invoked when its value changes or the user activates it. The accepted values are specific to each component; use the component examples in [`main.client.lua`](../main.client.lua) or the linked upstream reference for full option tables.

## Notifications and popups

```lua
NoxHub:Notify({
    Title = "Saved",
    Content = "Your settings were saved.",
    Duration = 4,
})
```

`Popup` accepts a title, icon, content, and a list of buttons with callbacks. Consult the example for the complete button configuration.

## Themes, localization, and configuration

- Use `SetTheme`, `AddTheme`, `GetThemes`, and `GetCurrentTheme` to work with themes.
- Use `Localization` and `SetLanguage` to translate UI text.
- `Window.ConfigManager` exposes configuration helpers such as `Init(Window)`, `AllConfigs()`, `CreateConfig(name)`, and `Config(name)`. Configuration files use the `Folder` name supplied when creating the window.
- The `Services` table contains adapters for supported key-system providers. Check the source under [`src/utils/services`](../src/utils/services) before enabling a provider.

## Icons

Icons use names such as `house` or a namespaced form such as `solar:home`. The icon source and its license notices are included under [`src/Icons`](../src/Icons). The icon pack loader fetches those checked-in files from this repository's `main` branch when running in an HTTP-enabled environment.

## Full reference

The source modules are the definitive reference for all supported fields and return values. Browse [`src/components`](../src/components), [`src/elements`](../src/elements), [`src/themes`](../src/themes), and [`src/utils`](../src/utils). The original documentation site provides expanded component examples and remains linked above with its original attribution.

