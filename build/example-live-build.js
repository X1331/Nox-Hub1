const { spawnSync } = require("node:child_process");
const path = require("node:path");

const root = path.resolve(__dirname, "..");
const npm = process.platform === "win32" ? "npm.cmd" : "npm";
const result = spawnSync(npm, ["run", "live-build"], {
    cwd: root,
    env: { ...process.env, INPUT_FILE: "main_example.lua" },
    stdio: "inherit",
    shell: process.platform === "win32",
});

if (result.error) {
    console.error(result.error.message);
    process.exit(1);
}
process.exit(result.status ?? 1);
