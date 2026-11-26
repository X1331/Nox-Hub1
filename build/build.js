const fs = require("node:fs");
const path = require("node:path");
const { spawnSync } = require("node:child_process");

const root = path.resolve(__dirname, "..");
const mode = process.argv[2] || "build";
const input = mode === "dev" ? (process.argv[3] || process.env.INPUT_FILE || "main.lua") : "src/Init.lua";
const output = path.join(root, "dist", "main.lua");
const temporary = path.join(root, "dist", "temp.lua");
const minified = path.join(root, "dist", "minified.lua");
const config = path.join(root, "build", "darklua.dev.config.json");
const pkg = require(path.join(root, "package.json"));
const maxLineWidth = "180";

const packageLua = [
    "-- Generated from package.json | build/build.js",
    "",
    "return [[",
    JSON.stringify(pkg, null, 2),
    "]]",
    "",
].join("\n");
fs.writeFileSync(path.join(root, "build", "package.lua"), packageLua, "utf8");

const started = Date.now();
const darklua = process.platform === "win32" ? "darklua.exe" : "darklua";
const result = spawnSync(darklua, ["process", input, temporary, "--config", config], {
    cwd: root,
    encoding: "utf8",
});

if (result.error || result.status !== 0) {
    if (fs.existsSync(temporary)) fs.rmSync(temporary, { force: true });
    process.stderr.write(result.error ? `${result.error.message}\n` : (result.stderr || result.stdout || "Darklua failed\n"));
    process.exit(result.status || 1);
}

const minifyResult = spawnSync(darklua, ["minify", temporary, minified, "--column-span", maxLineWidth], {
    cwd: root,
    encoding: "utf8",
});

if (minifyResult.error || minifyResult.status !== 0) {
    if (fs.existsSync(temporary)) fs.rmSync(temporary, { force: true });
    if (fs.existsSync(minified)) fs.rmSync(minified, { force: true });
    process.stderr.write(
        minifyResult.error
            ? `${minifyResult.error.message}\n`
            : (minifyResult.stderr || minifyResult.stdout || "Darklua minification failed\n")
    );
    process.exit(minifyResult.status || 1);
}

const values = {
    VERSION: pkg.version || "",
    BUILD_DATE: new Date().toISOString().slice(0, 10),
    DESCRIPTION: pkg.description || "",
    REPOSITORY: pkg.repository || "",
    DISCORD: pkg.discord || "",
    LICENSE: pkg.license || "",
};
let header = fs.readFileSync(path.join(root, "build", "header.lua"), "utf8");
for (const [key, value] of Object.entries(values)) {
    header = header.replaceAll(`{{${key}}}`, value);
}
fs.writeFileSync(output, `${header.trimEnd()}\n\n${fs.readFileSync(minified, "utf8")}`, "utf8");
fs.rmSync(temporary, { force: true });
fs.rmSync(minified, { force: true });

console.log(`[ Nox Hub ] Build completed successfully`);
console.log(`Version: ${values.VERSION}`);
console.log(`Time: ${Date.now() - started}ms`);
const outputContent = fs.readFileSync(output, "utf8");
const outputLines = outputContent.split(/\r?\n/).length;
console.log(
    `Output: ${path.relative(root, output)} (${Math.ceil(fs.statSync(output).size / 1024)} KB, ${outputLines} lines)`
);
