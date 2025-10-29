-- Blade Ball Enhanced Script
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

-- Custom Sword Configuration
local function customizeSword()
    local sword = Character:FindFirstChild("Sword")
    if sword then
        -- Customize sword appearance
        local handle = sword:FindFirstChild("Handle")
        if handle then
            -- Create custom particle effect
            local particle = Instance.new("ParticleEmitter")
            particle.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 255))
            })
            particle.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.5),
                NumberSequenceKeypoint.new(1, 0)
            })
            particle.Lifetime = NumberRange.new(0.5, 1)
            particle.Rate = 50
            particle.Speed = NumberRange.new(3, 5)
            particle.Parent = handle
        end
    end
end

-- Background Effects
local function customizeBackground()
    -- Add atmospheric effects
    local atmosphere = Instance.new("Atmosphere")
    atmosphere.Density = 0.3
    atmosphere.Color = Color3.fromRGB(199, 170, 255)
    atmosphere.Decay = Color3.fromRGB(92, 60, 255)
    atmosphere.Glare = 0.4
    atmosphere.Haze = 0.5
    atmosphere.Parent = Lighting
    
    -- Add blur effect
    local blur = Instance.new("BlurEffect")
    blur.Size = 2
    blur.Parent = Lighting
    
    -- Color correction
    local colorCorrection = Instance.new("ColorCorrectionEffect")
    colorCorrection.Brightness = 0.05
    colorCorrection.Contrast = 0.1
    colorCorrection.Saturation = 0.2
    colorCorrection.TintColor = Color3.fromRGB(255, 240, 255)
    colorCorrection.Parent = Lighting
end

-- Clash Effects
local function createClashEffect(position)
    local clash = Instance.new("Part")
    clash.Anchored = true
    clash.CanCollide = false
    clash.Transparency = 0.5
    clash.Position = position
    clash.Size = Vector3.new(1, 1, 1)
    
    -- Create explosion effect
    local explosion = Instance.new("Explosion")
    explosion.Position = position
    explosion.BlastPressure = 0
    explosion.BlastRadius = 10
    explosion.ExplosionType = Enum.ExplosionType.NoCraters
    explosion.Parent = workspace
    
    -- Create light effect
    local light = Instance.new("PointLight")
    light.Color = Color3.fromRGB(255, 200, 0)
    light.Range = 15
    light.Brightness = 5
    light.Parent = clash
    
    clash.Parent = workspace
    
    -- Clean up after effect
    game:GetService("Debris"):AddItem(clash, 0.3)
end

-- Auto Parry Configuration
local function getDistance(pos1, pos2)
    return (pos1 - pos2).Magnitude
end

local function findNearestBall()
    local nearestBall = nil
    local shortestDistance = math.huge
    
    for _, ball in pairs(workspace:GetChildren()) do
        if ball:IsA("BasePart") and ball.Name:find("Ball") then
            local distance = getDistance(Character.HumanoidRootPart.Position, ball.Position)
            if distance < shortestDistance then
                shortestDistance = distance
                nearestBall = ball
            end
        end
    end
    
    return nearestBall
end

-- Enhanced Auto Parry Function
local function autoParry()
    while true do
        local ball = findNearestBall()
        if ball and ball:GetAttribute("Target") == LocalPlayer.Name then
            local distance = getDistance(Character.HumanoidRootPart.Position, ball.Position)
            if distance <= 15 then
                -- Create clash effect before parrying
                createClashEffect(ball.Position)
                
                -- Attempt to parry
                ReplicatedStorage.Remotes.ParryButtonPress:Fire()
                task.wait(0.5)  -- Cooldown
            end
        end
        task.wait()
    end
end

-- Initialize everything
customizeBackground()
customizeSword()
autoParry()

--[[
To use this script from GitHub, copy this loadstring:

loadstring(game:HttpGet("YOUR_GITHUB_RAW_URL_HERE"))()

Example of how to use:
1. Upload this script to GitHub
2. Get the raw URL by clicking the "Raw" button on GitHub
3. Replace YOUR_GITHUB_RAW_URL_HERE with your actual raw GitHub URL
4. Copy and paste the loadstring into your executor

Note: Make sure to use the raw GitHub URL (should start with https://raw.githubusercontent.com/)
]]--
