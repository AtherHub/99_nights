-- LocalScript dentro de StarterPlayerScripts ou StarterGui

local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Cria o GUI do jumpscare
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.IgnoreGuiInset = true -- Faz a GUI ignorar a barra do Roblox
screenGui.Name = "JumpscareGUI"

-- Cria o vídeo do jumpscare
local video = Instance.new("VideoFrame")
video.Size = UDim2.new(1, 0, 1, 0)
video.Position = UDim2.new(0, 0, 0, 0)
video.AnchorPoint = Vector2.new(0,0) -- Começa do canto superior esquerdo
video.BorderSizePixel = 0 -- Remove borda
video.BackgroundTransparency = 1
video.Video = "rbxassetid://5608297917" -- Seu vídeo de 11s
video.Looped = true
video.Visible = false
video.Parent = screenGui

-- Adiciona som
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://140028279221307" -- Seu som de 9s
sound.Looped = true
sound.Parent = camera

-- Função para ativar o jumpscare
local function triggerJumpscare()
    video.Visible = true
    video:Play()
    sound:Play()
    
    -- Fade-in do vídeo
    for i = 0, 1, 0.05 do
        video.BackgroundTransparency = 1 - i
        wait(0.05)
    end

    -- Duração total do jumpscare: 60 segundos
    wait(60)

    -- Fade-out do vídeo
    for i = 0, 1, 0.05 do
        video.BackgroundTransparency = i
        wait(0.05)
    end

    video:Stop()
    video.Visible = false
    sound:Stop()
end

-- Dispara o jumpscare quando o jogador toca em uma parte
local triggerPart = workspace:WaitForChild("JumpscareTrigger")
triggerPart.Touched:Connect(function(hit)
    if hit.Parent == player.Character then
        triggerJumpscare()
    end
end)
