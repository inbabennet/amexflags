const fs = require("fs");
const path = require("path");

const root = __dirname;
let failures = 0;
function check(value, label) {
  if (value) console.log(`PASS  ${label}`);
  else { console.error(`FAIL  ${label}`); failures++; }
}

const webIndex = path.join(root, "web", "index.html");
const manifest = path.join(root, "web", "assets", "manifest.webmanifest");
const html = fs.readFileSync(webIndex, "utf8");

check(html.includes("<h1>Goals</h1>"), "Clean title is Goals");
check(html.includes('aria-pressed="true">Flags'), "Flags is the first level");
check(html.includes("var selectedMinutes = 2"), "Two-minute default is configured");
check(html.includes("Choose 1 to 10 minutes"), "One-to-ten-minute setting remains");
check(html.includes("MAX_WRONG_TRIES = 5"), "Five-try reveal rule remains");
check(!/American Express|Brighton|Hove Albion|AmEx|Amex/i.test(html),
  "No known commercial or club trademark appears");

check(fs.existsSync(manifest), "Clean PWA manifest exists");
check(fs.existsSync(path.join(root, "web", "sw.js")), "Clean PWA service worker exists");
check(fs.existsSync(path.join(root, "web", "assets", "icons", "icon-1024.png")), "Clean 1024-pixel app icon exists");
check(fs.existsSync(path.join(root, "index.html")), "Clean Goals landing page exists");
check(fs.existsSync(path.join(root, "ios", "capacitor.config.json")), "iOS wrapper configuration exists");
check(fs.existsSync(path.join(root, "android", "capacitor.config.json")), "Android wrapper configuration exists");
check(fs.existsSync(path.join(root, "roblox", "README.md")), "Roblox implementation folder exists");
check(fs.existsSync(path.join(root, "roblox", "GoalsData.lua")), "Roblox country data exists");
check(fs.existsSync(path.join(root, "roblox", "GoalsServer.server.lua")), "Roblox server script exists");
check(fs.existsSync(path.join(root, "roblox", "GoalsClient.client.lua")), "Roblox client script exists");

const goalsDataSource = fs.readFileSync(path.join(root, "roblox", "GoalsData.lua"), "utf8");
check(goalsDataSource.includes("GoalsData.RandomCountry = function()"), "Roblox country function uses Studio-compatible syntax");
check(goalsDataSource.includes("GoalsData.MakeChoices = function(answer)"), "Roblox choices function uses Studio-compatible syntax");

const goalsServerSource = fs.readFileSync(path.join(root, "roblox", "GoalsServer.server.lua"), "utf8");
check(goalsServerSource.includes('Name = "Globe"'), "Roblox scene creates a globe");
check(goalsServerSource.includes('Name = "Pitch"'), "Roblox scene creates a stadium pitch");
check(goalsServerSource.includes('Name = "LightBlueFans"'), "Roblox scene creates light-blue fans");

const goalsClientSource = fs.readFileSync(path.join(root, "roblox", "GoalsClient.client.lua"), "utf8");
check(goalsClientSource.includes("part.Transparency = 1"), "Roblox client hides the default avatar");
check(goalsClientSource.includes("CameraType = Enum.CameraType.Scriptable"), "Roblox client uses a game presentation camera");
check(goalsClientSource.includes('local flag = Instance.new("TextLabel")'), "Roblox question panel includes a flag");
check(goalsServerSource.includes("Name = \"CountryMarkers\""), "Roblox globe creates country markers");
check(goalsServerSource.includes("roundLength = 120"), "Roblox two-minute default exists");
check(goalsServerSource.includes("wrongTries[player] >= 5"), "Roblox five-try reveal exists");
check(goalsServerSource.includes("accuracy"), "Roblox full-time accuracy exists");
check(goalsClientSource.includes("Enum.KeyCode.ButtonStart"), "Roblox Xbox pause control exists");
check(goalsClientSource.includes("minusButton"), "Roblox minute selector exists");
check(goalsClientSource.includes("UserInputType.Touch"), "Roblox drag supports touch");
check(goalsClientSource.includes("MouseWheel"), "Roblox globe zoom is supported");
check(goalsClientSource.includes("cameraYaw"), "Roblox globe orbit is supported");
check(goalsClientSource.includes("burstConfetti"), "Roblox goal confetti exists");
check(goalsClientSource.includes("cheerCrowd"), "Roblox crowd cheer exists");
check(goalsClientSource.includes("Found"), "Roblox full-time found-country reporting exists");

const sourceFiles = [
  path.join(root, "README.md"),
  path.join(root, "web", "index.html"),
  path.join(root, "roblox", "GoalsData.lua"),
  path.join(root, "roblox", "GoalsServer.server.lua"),
  path.join(root, "roblox", "GoalsClient.client.lua"),
];
for (const sourceFile of sourceFiles) {
  if (!fs.existsSync(sourceFile)) continue;
  const source = fs.readFileSync(sourceFile, "utf8");
  check(!/American Express|Brighton|Hove Albion|AmEx|Amex/i.test(source),
    `No known commercial or club trademark appears in ${path.basename(sourceFile)}`);
}

const scripts = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)];
check(scripts.length >= 1, "Clean app has at least one inline application script");
for (const match of scripts) {
  try { new Function(match[1]); } catch (error) {
    failures++;
    console.error(`FAIL  Inline JavaScript syntax: ${error.message}`);
  }
}

if (failures) {
  console.error(`\n${failures} check(s) failed.`);
  process.exit(1);
}
console.log("\nGoals platform preparation checks passed.");
