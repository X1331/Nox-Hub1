<p align="center">
  <img src="docs/nox-hub-logo.png" alt="Nox Hub" width="220">
</p>

<h1 align="center">Nox Hub UI</h1>

<p align="center">A customizable Roblox interface library maintained by Nox Hub.</p>

<p align="center">
  <a href="https://github.com/X1331/Nox-Hub1">Source</a> ·
  <a href="https://github.com/X1331/Nox-Hub1/blob/main/docs/API.md">API guide</a> ·
  <a href="https://discord.gg/Z4sTw3Aekq">Discord</a>
</p>

Nox Hub UI is a community-maintained fork of [WindUI](https://github.com/Footagesus/WindUI). It keeps the upstream component set and interface behavior while maintaining this repository's branding and release path. The original MIT license and third-party icon notices are included in this repository.

## Install

Load the compiled library from the repository's `main` branch:

```lua
local NoxHub = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/X1331/Nox-Hub1/main/dist/main.lua"
))()
```

The library needs an environment that supports the HTTP and dynamic-loading functions used by the loader. To use it directly in a Roblox Studio project, add the source folder with [Rojo](https://rojo.space/) and use the project mapping in `default.project.json`.

## Quick example

```lua
local NoxHub = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/X1331/Nox-Hub1/main/dist/main.lua"
))()

local Window = NoxHub:CreateWindow({
    Title = "Nox Hub Example",
    Icon = "layout-dashboard",
    Author = "Nox Hub",
    Folder = "NoxHubExample",
})

local Tab = Window:Tab({
    Title = "Home",
    Icon = "house",
})

local Section = Tab:Section({
    Title = "Controls",
})

Section:Button({
    Title = "Say hello",
    Callback = function()
        NoxHub:Notify({
            Title = "Nox Hub",
            Content = "Your button callback ran.",
        })
    end,
})

Section:Toggle({
    Title = "Example toggle",
    Value = false,
    Callback = function(enabled)
        print("Enabled:", enabled)
    end,
})
```

For a complete component showcase, see [`main.client.lua`](main.client.lua). For build instructions and the public API overview, see [`docs/API.md`](docs/API.md).

## Features

- Resizable windows, tabs, sections, search, and window controls
- Buttons, toggles, sliders, dropdowns, inputs, keybinds, color pickers, paragraphs, code blocks, and other UI elements
- Built-in themes, custom themes, transparency, acrylic effects, localization, and notifications
- Configuration save/load helpers and key-system service hooks
- Icon packs: Lucide, Solar, Craft, Geist, SF Symbols, and Gravity UI
- Source modules, compiled distribution, examples, tests, and GitHub Actions build workflows

## Build from source

Requirements: Node.js, npm, and Darklua. On Windows, install Darklua with Cargo (`cargo install darklua --version 0.17.1`) or use the version managed by Aftman. Then:

```powershell
npm.cmd ci
npm.cmd run build
```

The build bundles `src/Init.lua` into `dist/main.lua` and adds repository metadata. GitHub Actions runs the same build for pushes, pull requests, and tagged releases.

## Upstream documentation and credits

The API guide here covers the main entry points. The original [WindUI documentation](https://footagesus.github.io/WindUI-Docs/docs/installation) remains available for detailed component options. Nox Hub UI is based on WindUI by Footagesus; original license and attribution details are in [`LICENSE`](LICENSE) and [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md). Icon pack credits are preserved with the vendored icon source in [`src/Icons`](src/Icons).

