-- =============================================
-- FastClick by Prag (10 CPS + F Toggle + Fixed Position)
-- =============================================

local selectedTheme = "Sentinel"

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("FastClick (By Prag)", selectedTheme)

-- Tabs & Sections
local AutoClickerTab = Window:NewTab("AutoClicker")
local SettingsTab = Window:NewTab("Settings")

local BasicSection = AutoClickerTab:NewSection("Basic")
local PositionSection = AutoClickerTab:NewSection("Fixed Position")
local UISSection = SettingsTab:NewSection("UI")

-- Variables
local autoClicking = false
local clickSpeed = 0.1          -- 0.1s = 100ms = 10 CPS
local useFixedPos = false
local fixedX = 960
local fixedY = 540

local toggleKey = Enum.KeyCode.F
local setPosKey = Enum.KeyCode.C

local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- Hotkeys
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == toggleKey then
        autoClicking = not autoClicking
        print("FastClick: " .. (autoClicking and "ON ✅ (10 CPS)" or "OFF ❌"))
    elseif input.KeyCode == setPosKey then
        local mouse = UserInputService:GetMouseLocation()
        fixedX = math.floor(mouse.X)
        fixedY = math.floor(mouse.Y)
        print("Fixed position set to: X=" .. fixedX .. " | Y=" .. fixedY)
    end
end)

-- Main Autoclick Loop
task.spawn(function()
    while true do
        if autoClicking then
            local clickX = useFixedPos and fixedX or UserInputService:GetMouseLocation().X
            local clickY = useFixedPos and fixedY or UserInputService:GetMouseLocation().Y
            
            VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, true, game, 0)
            task.wait()
            VirtualInputManager:SendMouseButtonEvent(clickX, clickY, 0, false, game, 0)
            task.wait(clickSpeed)
        else
            task.wait(0.1)
        end
    end
end)

-- GUI Controls
BasicSection:NewToggle("Enable AutoClicker", "Turn the autoclicker on/off", function(state)
    autoClicking = state
    print("FastClick: " .. (state and "ON ✅ (10 CPS)" or "OFF ❌"))
end)

BasicSection:NewTextBox("Click Speed (seconds)", "0.1 = 10 CPS | Smaller = faster", function(text)
    local num = tonumber(text)
    if num and num > 0 then
        clickSpeed = num
        print("Click speed set to " .. num .. " seconds")
    else
        warn("Invalid speed! Enter number > 0")
    end
end)

-- Fixed Position Section
PositionSection:NewToggle("Use Fixed Position", "Click only at saved coordinates (instead of mouse)", function(state)
    useFixedPos = state
    print("Fixed Position: " .. (state and "ENABLED" or "DISABLED"))
end)

PositionSection:NewLabel("Press C key to save current mouse position as fixed click spot")

UISSection:NewKeybind("Toggle GUI", "Show/Hide menu", Enum.KeyCode.Insert, function()
    Library:ToggleUI()
end)

print("✅ FastClick by Prag loaded!")
print("F = Toggle Autoclicker | C = Set Fixed Position | Default: 10 CPS")
