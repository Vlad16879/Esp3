local Players = game:GetService("Players")
local player = Players.LocalPlayer
local highlights = {}

local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 200, 0, 50)
toggleButton.Position = UDim2.new(0.5, -100, 0, 20)
toggleButton.Text = "Включить подсветку"
toggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
toggleButton.TextColor3 = Color3.new(1, 1, 1)
toggleButton.Parent = screenGui

local function createHighlight(character)
    if not character or character:FindFirstChild("PlayerHighlight") then return end
    local highlight = Instance.new("Highlight")
    highlight.Name = "PlayerHighlight"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.Parent = character
    return highlight
end

local function removeHighlight(character)
    if not character then return end
    local highlight = character:FindFirstChild("PlayerHighlight")
    if highlight then highlight:Destroy() end
end

local function updateHighlights()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player then
            if toggleButton.Text == "Выключить подсветку" then
                if plr.Character then
                    highlights[plr] = createHighlight(plr.Character)
                end
                plr.CharacterAdded:Connect(function(char)
                    highlights[plr] = createHighlight(char)
                end)
            else
                if plr.Character then
                    removeHighlight(plr.Character)
                end
                highlights[plr] = nil
            end
        end
    end
end

toggleButton.MouseButton1Click:Connect(function()
    if toggleButton.Text == "Включить подсветку" then
        toggleButton.Text = "Выключить подсветку"
        toggleButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    else
        toggleButton.Text = "Включить подсветку"
        toggleButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    end
    updateHighlights()
end)

for _, plr in pairs(Players:GetPlayers()) do
    if plr ~= player then
        plr.CharacterAdded:Connect(function(char)
            if toggleButton.Text == "Выключить подсветку" then
                highlights[plr] = createHighlight(char)
            end
        end)
    end
end
