_G.BoxFarm = true

local ProximityPromptService = game:GetService("ProximityPromptService")
local player = game.Players.LocalPlayer
local holdDuration = 1.15

local TakeBoxPos = Vector3.new(-23.70, 4.36, -456.97)
local DropBoxPos = Vector3.new(49.30, 3.40, -473.44)

local function forceInteract()
    local found = false
    for _, prompt in ipairs(workspace:GetDescendants()) do
        if prompt:IsA("ProximityPrompt") then
            local part = prompt.Parent
            if part and part:IsA("BasePart") and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local distance = (part.Position - player.Character.HumanoidRootPart.Position).Magnitude
                if distance <= 30 then
                    prompt.RequiresLineOfSight = false
                    prompt.Enabled = true
                    prompt.MaxActivationDistance = 100
                    
                    prompt:InputHoldBegin()
                    task.wait(holdDuration + 0.1)
                    prompt:InputHoldEnd()
                    
                    found = true
                    break
                end
            end
        end
    end
    return found
end

task.spawn(function()
    while _G.BoxFarm do
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        
        if hrp then
            hrp.CFrame = CFrame.new(TakeBoxPos)
            task.wait(0.8)
            forceInteract()
            task.wait(0.4)
            
            hrp.CFrame = CFrame.new(DropBoxPos)
            task.wait(0.8)
            forceInteract()
            task.wait(0.4)
        else
            task.wait(1)
        end
    end
end)
