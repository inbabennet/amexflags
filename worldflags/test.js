const fs = require("fs");
const path = require("path");

const root = __dirname;
let failures = 0;

function check(condition, label) {
  if (condition) {
    console.log(`PASS  ${label}`);
  } else {
    console.error(`FAIL  ${label}`);
    failures++;
  }
}

const webIndex = path.join(root, "web", "index.html");
const manifest = path.join(root, "web", "manifest.webmanifest");
const serviceWorker = path.join(root, "web", "sw.js");
const iosConfig = path.join(root, "ios", "capacitor.config.json");
const androidConfig = path.join(root, "android", "capacitor.config.json");

check(fs.existsSync(webIndex), "GeoGoal web entry exists");
check(fs.existsSync(manifest), "Web manifest exists");
check(fs.existsSync(serviceWorker), "Web service worker exists");
check(fs.existsSync(path.join(root, "web", "icon.svg")), "Original app icon exists");
check(fs.existsSync(iosConfig), "iOS wrapper configuration exists");
check(fs.existsSync(androidConfig), "Android wrapper configuration exists");
check(fs.existsSync(path.join(root, "ios", "ios", "App", "App.xcodeproj")), "iOS native project exists");
check(fs.existsSync(path.join(root, "android", "android", "gradlew")), "Android Gradle wrapper exists");
check(fs.existsSync(path.join(root, "roblox", "GeoGoalData.lua")), "Roblox geography data exists");
check(fs.existsSync(path.join(root, "roblox", "GeoGoalServer.server.lua")), "Roblox server script exists");

if (fs.existsSync(webIndex)) {
  const html = fs.readFileSync(webIndex, "utf8");
  check(html.includes("GeoGoal Academy"), "Web name is present");
  check(html.includes('data-mode="flags"'), "Flag mode is present");
  check(html.includes('data-mode="capitals"'), "Capital mode is present");
  check(html.includes('data-mode="continents"'), "Continent mode is present");
  check(html.includes('data-mode="landmarks"'), "Landmark mode is present");
  check(html.includes("Math.ceil((deadline-Date.now())/1000)"),
    "Round timer uses a deadline-based countdown");
  check(!/American Express|Brighton|Amex|Premier League|Hove Albion/i.test(html),
    "No known football or stadium trademark appears in web copy");

  const scripts = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)];
  check(scripts.length === 1, "One inline application script is present");
  if (scripts.length === 1) {
    try {
      new Function(scripts[0][1]);
      console.log("PASS  Web application JavaScript has valid syntax");
    } catch (error) {
      failures++;
      console.error(`FAIL  Web application JavaScript syntax: ${error.message}`);
    }
  }
}

for (const configPath of [iosConfig, androidConfig]) {
  if (fs.existsSync(configPath)) {
    try {
      const config = JSON.parse(fs.readFileSync(configPath, "utf8"));
      check(config.appName === "GeoGoal Academy", `${path.basename(path.dirname(configPath))} app name is configured`);
      check(config.appId === "academy.geogoal.app", `${path.basename(path.dirname(configPath))} app ID is configured`);
      check(config.webDir === "../web", `${path.basename(path.dirname(configPath))} points to the shared web edition`);
    } catch (error) {
      failures++;
      console.error(`FAIL  Invalid wrapper config ${configPath}: ${error.message}`);
    }
  }
}

for (const luaPath of [
  path.join(root, "roblox", "GeoGoalData.lua"),
  path.join(root, "roblox", "GeoGoalServer.server.lua"),
]) {
  if (fs.existsSync(luaPath)) {
    const lua = fs.readFileSync(luaPath, "utf8");
    check(!/American Express|Brighton|Amex|Premier League|Hove Albion/i.test(lua),
      `No known football or stadium trademark appears in ${path.basename(luaPath)}`);
  }
}

if (failures) {
  console.error(`\n${failures} check(s) failed.`);
  process.exit(1);
}
console.log("\nAll GeoGoal platform preparation checks passed.");
