-- Generated from package.json | build/build.js

return [[
{
  "name": "nox-hub-ui",
  "version": "1.6.66",
  "main": "./dist/main.lua",
  "repository": "https://github.com/X1331/Nox-Hub1",
  "discord": "https://discord.gg/Z4sTw3Aekq",
  "author": "Nox Hub",
  "description": "Roblox UI library maintained by Nox Hub",
  "license": "MIT",
  "scripts": {
    "dev": "node build/build.js dev",
    "build": "node build/build.js build",
    "live": "node build/serve.js",
    "watch": "chokidar . -i node_modules -i dist -i build -c \"npm run dev --\"",
    "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
    "example-live-build": "node build/example-live-build.js"
  },
  "keywords": [
    "ui-library",
    "ui-design",
    "script",
    "roblox",
    "luau"
  ],
  "devDependencies": {
    "chokidar-cli": "^3.0.0",
    "concurrently": "^9.2.0"
  }
}
]]
