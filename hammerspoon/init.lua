require("hs.ipc")
require("hs.eventtap")
require("hs.notify")



-- Load wormhole module from wormhole repo
package.path = package.path .. ";/Users/catherine/src/3p/wormhole/hammerspoon/?.lua"
local wormhole = require("wormhole")

-- Terminal toggle
local function terminal()
    -- Wormhole's server returns the terminal it currently opens projects in.
    local _, name = hs.http.get(wormhole.host .. "/terminal")
    local isRex = name == "rex"
    local app = hs.application.get(isRex and "com.superlogical.rex" or "org.alacritty")
    if app then
        if app:isFrontmost() then
            app:hide()
        else
            app:activate()
        end
    else
        hs.application.launchOrFocus(isRex and "/Applications/Rex.app" or "/Applications/Alacritty.app")
    end
end

-- VS Code toggle
local function vscode()
    local app = hs.application.find("com.microsoft.VSCode")
    if app then
        if app:isFrontmost() then
            app:hide()
        else
            app:activate()
        end
    else
        hs.application.launchOrFocus("/Applications/Visual Studio Code.app")
    end
end

-- Project hotkey mappings (personal config)
local keymap = {
    [1] = "art",
}

-- Keybindings
wormhole.bindKeys(keymap)
hs.hotkey.bind({}, "f16", terminal)
hs.hotkey.bind({}, "f17", vscode)
hs.hotkey.bind({ "cmd", "alt" }, "r", function()
    hs.reload()
end)
hs.alert.show("♻️", 0.5)
