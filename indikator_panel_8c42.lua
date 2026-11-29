-- Indikator panel Roblox
-- Simpan sebagai ModuleScript bernama IndikatorPanel.
-- Pemakaian dari LocalScript:
-- local buatIndikator = require(lokasi.IndikatorPanel)
-- local status = buatIndikator(panel) -- Frame panel yang sudah ada
-- status.update("tersedia") -- Panggil saat item terdeteksi
-- status.update("diambil") -- Panggil setelah pengambilan terkonfirmasi
-- status.update("menunggu") -- Reset
-- Jangan anggap item hilang dari jangkauan berarti sudah diambil.

local function buatIndikator(panel)
    assert(typeof(panel) == "Instance" and panel:IsA("GuiObject"),
        "Berikan Frame atau GuiObject panel yang sudah ada")

    local indikator = Instance.new("TextLabel")
    indikator.Name = "IndikatorStatus"
    indikator.Size = UDim2.new(1, -16, 0, 26)
    indikator.Position = UDim2.new(0, 8, 1, -34)
    indikator.BorderSizePixel = 0
    indikator.TextColor3 = Color3.fromRGB(255, 255, 255)
    indikator.Font = Enum.Font.GothamBold
    indikator.TextSize = 13
    indikator.ZIndex = panel.ZIndex + 1
    indikator.Parent = panel

    local sudut = Instance.new("UICorner")
    sudut.CornerRadius = UDim.new(0, 6)
    sudut.Parent = indikator

    local function update(status)
        if status == "tersedia" then
            indikator.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            indikator.Text = "ITEM TERDETEKSI"
        elseif status == "diambil" then
            indikator.BackgroundColor3 = Color3.fromRGB(220, 45, 45)
            indikator.Text = "SUDAH DIAMBIL"
        else
            indikator.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
            indikator.Text = "MENUNGGU"
        end
    end

    update("menunggu")

    return {
        update = update,
        label = indikator,
        destroy = function()
            indikator:Destroy()
        end,
    }
end

return buatIndikator
