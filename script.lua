--NXC Bắt đầu Script by Nguyễn Quốc Bảo

local menuVisible = false

local function createMenu()
    if game.CoreGui:FindFirstChild("MenuNQB") then return end

    local sg = Instance.new("ScreenGui", game.CoreGui)
    sg.Name = "MenuNQB"

    local frame = Instance.new("Frame", sg)
    frame.Size = UDim2.new(0, 300, 0, 400)
    frame.Position = UDim2.new(0.02, 0, 0.3, 0)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Text = "Nguyễn Quốc Bảo"
    title.TextColor3 = Color3.new(1, 1, 1)
    title.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 22

    local function createButton(text, posY)
        local btn = Instance.new("TextButton", frame)
        btn.Size = UDim2.new(1, -20, 0, 30)
        btn.Position = UDim2.new(0, 10, 0, posY)
        btn.Text = text .. " [OFF]"
        btn.TextColor3 = Color3.new(1,1,1)
        btn.BackgroundColor3 = Color3.fromRGB(50,50,50)
        btn.Font = Enum.Font.SourceSans
        btn.TextSize = 18
        local toggle = false
        btn.MouseButton1Click:Connect(function()
            toggle = not toggle
            btn.Text = text .. (toggle and " [ON]" or " [OFF]")
        end)
    end

    createButton("Chạy Vòng", 50)
    createButton("Auto Aim", 90)
    createButton("Auto Đánh", 130)
    createButton("Noclip", 170)
    createButton("Ẩn/Hiện Menu", 210)
    createButton("Hiện Vùng Sát Thương", 250)

    local closeBtn = Instance.new("TextButton", frame)
    closeBtn.Size = UDim2.new(0, 100, 0, 30)
    closeBtn.Position = UDim2.new(1, -110, 1, -40)
    closeBtn.Text = "Tắt Menu"
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
    closeBtn.MouseButton1Click:Connect(function()
        sg:Destroy()
        menuVisible = false
    end)
end

game:GetService("UserInputService").InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.G then
        if menuVisible then
            if game.CoreGui:FindFirstChild("MenuNQB") then
                game.CoreGui.MenuNQB:Destroy()
            end
            menuVisible = false
        else
            createMenu()
            menuVisible = true
        end
    end
end)

--NXC Kết thúc Script
