Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 THE FORGE - ADMIN PANEL 🔥"
Title.TextColor3 = Color3.fromRGB(255, 165, 0)
Title.TextSize = 17

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

MinimizeButton.Name = "Minimize"
MinimizeButton.Parent = MainFrame
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(1, -75, 0, 7)
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(0, 0, 0)
MinimizeButton.TextSize = 18

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeButton

CloseButton.Name = "Close"
CloseButton.Parent = MainFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -40, 0, 7)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
ScrollFrame.BorderSizePixel = 0
ScrollFrame.Position = UDim2.new(0, 10, 0, 55)
ScrollFrame.Size = UDim2.new(1, -20, 1, -65)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 165, 0)

local ScrollCorner = Instance.new("UICorner")
ScrollCorner.CornerRadius = UDim.new(0, 8)
ScrollCorner.Parent = ScrollFrame

UIListLayout.Parent = ScrollFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)

local function createLabel(text)
    local Label = Instance.new("TextLabel")
    Label.Parent = ScrollFrame
    Label.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    Label.BorderSizePixel = 0
    Label.Size = UDim2.new(1, -10, 0, 30)
    Label.Font = Enum.Font.GothamBold
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 165, 0)
    Label.TextSize = 14
    
    local LabelCorner = Instance.new("UICorner")
    LabelCorner.CornerRadius = UDim.new(0, 6)
    LabelCorner.Parent = Label
    
    return Label
end

local function createButton(name, callback, color)
    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Parent = ScrollFrame
    Button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 75)
    Button.BorderSizePixel = 0
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.Font = Enum.Font.Gotham
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 14
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(80, 80, 95)
    end)
    
    Button.MouseLeave:Connect(function()
        Button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 75)
    end)
    
    return Button
end

local function createInput(placeholder, defaultValue)
    local Input = Instance.new("TextBox")
    Input.Parent = ScrollFrame
    Input.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    Input.BorderSizePixel = 0
    Input.Size = UDim2.new(1, -10, 0, 35)
    Input.Font = Enum.Font.Gotham
    Input.PlaceholderText = placeholder
    Input.Text = tostring(defaultValue)
    Input.TextColor3 = Color3.fromRGB(255, 255, 255)
    Input.TextSize = 13
    
    local InputCorner = Instance.new("UICorner")
    InputCorner.CornerRadius = UDim.new(0, 6)
    InputCorner.Parent = Input
    
    return Input
end

local function createToggle(name, callback)
    local Toggle = Instance.new("TextButton")
    Toggle.Name = name
    Toggle.Parent = ScrollFrame
    Toggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
    Toggle.BorderSizePixel = 0
    Toggle.Size = UDim2.new(1, -10, 0, 40)
    Toggle.Font = Enum.Font.GothamBold
    Toggle.Text = "❌ " .. name
    Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    Toggle.TextSize = 14
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 6)
    ToggleCorner.Parent = Toggle
    
    local enabled = false
    
    Toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            Toggle.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
            Toggle.Text = "✅ " .. name
        else
            Toggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
            Toggle.Text = "❌ " .. name
        end
        callback(enabled)
    end)
    
    return Toggle
end

createLabel("👤 PLAYER SELECTION")

local PlayerDropdown = Instance.new("TextButton")
PlayerDropdown.Parent = ScrollFrame
PlayerDropdown.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
PlayerDropdown.BorderSizePixel = 0
PlayerDropdown.Size = UDim2.new(1, -10, 0, 40)
PlayerDropdown.Font = Enum.Font.Gotham
PlayerDropdown.Text = "Select Player: None"
PlayerDropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayerDropdown.TextSize = 14

local DropCorner = Instance.new("UICorner")
DropCorner.CornerRadius = UDim.new(0, 6)
DropCorner.Parent = PlayerDropdown

local PlayerList = Instance.new("Frame")
PlayerList.Parent = ScreenGui
PlayerList.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
PlayerList.BorderSizePixel = 0
PlayerList.Position = PlayerDropdown.Position
PlayerList.Size = UDim2.new(0, 430, 0, 200)
PlayerList.Visible = false

local ListCorner = Instance.new("UICorner")
ListCorner.CornerRadius = UDim.new(0, 8)
ListCorner.Parent = PlayerList

local PlayerScroll = Instance.new("ScrollingFrame")
PlayerScroll.Parent = PlayerList
PlayerScroll.BackgroundTransparency = 1
PlayerScroll.Size = UDim2.new(1, 0, 1, 0)
PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerScroll.ScrollBarThickness = 6

local PlayerUIList = Instance.new("UIListLayout")
PlayerUIList.Parent = PlayerScroll
PlayerUIList.Padding = UDim.new(0, 2)

local function updatePlayerList()
    for _, child in pairs(PlayerScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        local PlayerBtn = Instance.new("TextButton")
        PlayerBtn.Parent = PlayerScroll
        PlayerBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
        PlayerBtn.BorderSizePixel = 0
        PlayerBtn.Size = UDim2.new(1, -5, 0, 35)
        PlayerBtn.Font = Enum.Font.Gotham
        PlayerBtn.Text = player.Name
        PlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        PlayerBtn.TextSize = 13
        
        PlayerBtn.MouseButton1Click:Connect(function()
            selectedPlayer = player
            PlayerDropdown.Text = "Selected: " .. player.Name
            PlayerList.Visible = false
        end)
    end
    
    PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, PlayerUIList.AbsoluteContentSize.Y)
end

PlayerDropdown.MouseButton1Click:Connect(function()
    PlayerList.Visible = not PlayerList.Visible
    PlayerList.Position = UDim2.new(MainFrame.Position.X.Scale, MainFrame.Position.X.Offset + 10, 
                                     MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset + 145)
    if PlayerList.Visible then
        updatePlayerList()
    end
end)

createLabel("⚙️ AUTO GIFT SETTINGS")

local OreInput = createInput("Ore Amount (default: 1000)", oreAmount)
OreInput.FocusLost:Connect(function()
    oreAmount = tonumber(OreInput.Text) or 1000
end)

local MoneyInput = createInput("Money Amount (default: 10000)", moneyAmount)
MoneyInput.FocusLost:Connect(function()
    moneyAmount = tonumber(MoneyInput.Text) or 10000
end)

local DelayInput = createInput("Gift Delay in Seconds (default: 1)", giftDelay)
DelayInput.FocusLost:Connect(function()
    giftDelay = tonumber(DelayInput.Text) or 1
end)

createLabel("🎁 AUTO GIFT FEATURES")

local function giftOreToPlayer()
    if not selectedPlayer then
        warn("No player selected!")
        return
    end
    
    local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage
    local giftRemote = remotes:FindFirstChild("GiftOre") or remotes:FindFirstChild("SendOre")
    
    if giftRemote then
        pcall(function()
            giftRemote:FireServer(selectedPlayer, oreAmount)
        end)
        print("Gifted " .. oreAmount .. " ore to " .. selectedPlayer.Name)
    else
        warn("Gift ore remote not found!")
    end
end

local function giftMoneyToPlayer()
    if not selectedPlayer then
        warn("No player selected!")
        return
    end
    
    local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage
    local moneyRemote = remotes:FindFirstChild("GiftMoney") or remotes:FindFirstChild("SendMoney")
    
    if moneyRemote then
        pcall(function()
            moneyRemote:FireServer(selectedPlayer, moneyAmount)
        end)
        print("Gifted " .. moneyAmount .. " money to " .. selectedPlayer.Name)
    else
        warn("Gift money remote not found!")
    end
end

createToggle("Auto Gift Ore", function(enabled)
    autoGiftOreEnabled = enabled
    spawn(function()
        while autoGiftOreEnabled do
            giftOreToPlayer()
            wait(giftDelay)
        end
    end)
end)

createToggle("Auto Gift Money", function(enabled)
    autoGiftMoneyEnabled = enabled
    spawn(function()
        while autoGiftMoneyEnabled do
            giftMoneyToPlayer()
            wait(giftDelay)
        end
    end)
end)

createLabel("🎯 MANUAL GIFT")

createButton("Gift Ore Once", function()
    giftOreToPlayer()
end, Color3.fromRGB(70, 120, 180))

createButton("Gift Money Once", function()
    giftMoneyToPlayer()
end, Color3.fromRGB(70, 180, 120))

createLabel("🔧 OTHER FEATURES")

createButton("Give All Weapons", function()
    local weapons = {"Sword", "Bow", "Axe", "Hammer", "Spear"}
    for _, weaponName in pairs(weapons) do
        local weapon = ReplicatedStorage:FindFirstChild(weaponName)
        if weapon then
            weapon:Clone().Parent = LocalPlayer.Backpack
        end
    end
    print("All weapons given!")
end)

createButton("Speed Boost (100)", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 100
        print("Speed boost activated!")
    end
en3. Di kolom nama file, ketik: `script.lua`
4. **Copy script lengkap** yang saya buat (ada di bagian bawah tutorial ini)
5. **Paste script** ke editor GitHub
6. Scroll ke bawah, klik **"Commit new file"**

✅ **Script sudah terupload!**

---

### **STEP 4: Dapatkan Raw URL**

1. Klik file **`script.lua`** yang baru saja dibuat
2. Klik tombol **"Raw"** (ada di pojok kanan atas editor)
3. **Copy URL** yang ada di address bar browser
4. URL akan terlihat seperti ini:
   ```
   https://raw.githubusercontent.com/YourUsername/TheForge-AdminPanel/main/script.lua
   ```

✅ **URL Script siap digunakan!**

---

## 🎮 CARA MENGGUNAKAN SCRIPT

### **METODE 1: Menggunakan Loadstring (RECOMMENDED)**

#### **STEP 1: Buka Roblox The Forge**
1. Buka Roblox
2. Cari game **"The Forge"**
3. Join game

#### **STEP 2: Buka Delta Injector**
1. Buka aplikasi **Delta Injector**
2. Tunggu hingga muncul tulisan **"Ready"** atau **"Injected"**
3. Pastikan Delta sudah ter-attach ke Roblox

#### **STEP 3: Execute Loadstring**
1. Di Delta Injector, klik tab **"Execute"** atau **"Script"**
2. **Copy loadstring** ini dan **paste** ke executor:
   ```lua
   loadstring(game:HttpGet("https://raw.githubusercontent.com/YourUsername/TheForge-AdminPanel/main/script.lua"))()
   ```
3. **GANTI** `YourUsername` dengan username GitHub Anda
4. Klik tombol **"Execute"** atau **"Run"**

✅ **Admin Panel akan muncul di layar!**

---

### **METODE 2: Copy Paste Langsung (Jika Metode 1 Gagal)**

#### **STEP 1: Copy Full Script**
1. Scroll ke bagian bawah tutorial ini
2. Copy **SEMUA script** yang ada di code block
3. Script dimulai dari `-- Admin Panel Script...`

#### **STEP 2: Paste ke Delta Injector**
1. Buka Delta Injector
2. **Paste script** ke editor
3. Klik **"Execute"**

✅ **Admin Panel aktif!**

---

## 🎛️ PANDUAN FITUR LENGKAP

### **BAGIAN 1: Memilih Player Target**

#### **STEP 1: Buka Player Selection**
1. Lihat panel admin yang sudah muncul
2. Di bagian atas, ada tulisan **"👤 PLAYER SELECTION"**
3. Klik tombol **"Select Player: None"**

#### **STEP 2: Pilih Player**
1. List player akan muncul
2. **Scroll** untuk melihat semua player
3. **Klik nama player** yang ingin Anda kirimi gift
4. Nama player akan muncul di tombol

✅ **Player target dipilih!**

---

### **BAGIAN 2: Mengatur Jumlah Gift**

#### **STEP 1: Set Ore Amount**
1. Cari box dengan tulisan **"Ore Amount (default: 1000)"**
2. **Klik** di dalam box
3. **Hapus** angka yang ada
4. **Ketik** jumlah ore yang ingin dikirim (contoh: `5000`)
5. **Tekan Enter** atau klik di luar box

#### **STEP 2: Set Money Amount**
1. Cari box **"Money Amount (default: 10000)"**
2. **Klik** dan ketik jumlah money (contoh: `50000`)
3. **Tekan Enter**

#### **STEP 3: Set Gift Delay**
1. Cari box **"Gift Delay in Seconds (default: 1)"**
2. **Ketik** delay dalam detik (contoh: `2` untuk 2 detik)
3. **Tekan Enter**

✅ **Pengaturan gift sudah diatur!**

---

### **BAGIAN 3: Auto Gift System**

#### **AUTO GIFT ORE:**

**STEP 1: Aktifkan Auto Gift Ore**
1. Scroll ke bagian **"🎁 AUTO GIFT FEATURES"**
2. Cari tombol **"❌ Auto Gift Ore"** (berwarna merah)
3. **Klik tombol** tersebut
4. Tombol akan berubah menjadi **"✅ Auto Gift Ore"** (hijau)

**Apa yang terjadi:**
- Script akan otomatis mengirim ore ke player target
- Pengiriman berulang sesuai delay yang Anda set
- Contoh: Jika delay 2 detik, ore akan dikirim setiap 2 detik

**STEP 2: Matikan Auto Gift Ore**
1. **Klik tombol** yang sama lagi
2. Tombol kembali merah **"❌ Auto Gift Ore"**
3. Auto gift berhenti

---

#### **AUTO GIFT MONEY:**

**STEP 1: Aktifkan Auto Gift Money**
1. Cari tombol **"❌ Auto Gift Money"** (merah)
2. **Klik tombol**
3. Tombol berubah hijau **"✅ Auto Gift Money"**

**STEP 2: Matikan Auto Gift Money**
1. **Klik tombol** lagi
2. Tombol kembali merah
3. Auto gift berhenti

---

### **BAGIAN 4: Manual Gift (Sekali Kirim)**

Jika Anda ingin kirim gift hanya sekali (tidak otomatis):

#### **GIFT ORE SEKALI:**
1. Scroll ke bagian **"🎯 MANUAL GIFT"**
2. Klik tombol **"Gift Ore Once"** (biru)
3. Ore langsung terkirim 1x ke player target

#### **GIFT MONEY SEKALI:**
1. Klik tombol **"Gift Money Once"** (hijau)
2. Money langsung terkirim 1x ke player target

---

### **BAGIAN 5: Fitur Tambahan**

#### **GIVE ALL WEAPONS:**
1. Scroll ke **"🔧 OTHER FEATURES"**
2. Klik **"Give All Weapons"**
3. Semua senjata akan masuk ke inventory Anda

#### **SPEED BOOST:**
1. Klik **"Speed Boost (100)"**
2. Karakter Anda akan berlari sangat cepat

#### **GOD MODE:**
1. Klik **"God Mode"**
2. Health Anda menjadi tak terbatas (tidak bisa mati)

#### **ESP ALL PLAYERS:**
1. Klik **"ESP All Players"**
2. Semua player akan ter-highlight (bisa dilihat lewat tembok)

---

### **BAGIAN 6: Kontrol Panel**

#### **MINIMIZE PANEL:**
1. Klik tombol **"_"** (kuning) di pojok kanan atas
2. Panel akan mengecil (hanya title bar)
3. Klik tombol **"+"** untuk buka lagi

#### **CLOSE PANEL:**
1. Klik tombol **"X"** (merah) di pojok kanan atas
2. Panel akan hilang
3. Auto gift otomatis berhenti
4. Untuk buka lagi, execute script ulang

#### **DRAG PANEL:**
1. **Klik dan tahan** di title bar (bagian atas panel)
2. **Drag** ke posisi yang Anda mau
3. **Lepas** mouse/jari

---

## 🔍 TROUBLESHOOTING

### **❌ MASALAH 1: Script Tidak Execute**

**Penyebab:**
- Delta Injector belum ter-attach
- URL loadstring salah
- Internet bermasalah

**Solusi:**
1. ✅ Pastikan Delta sudah attach (ada tulisan "Injected")
2. ✅ Cek URL GitHub - pastikan tidak ada typo
3. ✅ Coba restart Roblox dan Delta
4. ✅ Gunakan metode copy-paste langsung

---

### **❌ MASALAH 2: Panel Tidak Muncul**

**Solusi:**
1. Tekan **F9** untuk buka console
2. Lihat apakah ada error message
3. Execute script ulang
4. Coba minimize/restore game window

---

### **❌ MASALAH 3: Auto Gift Tidak Bekerja**

**Penyebab:**
- Player belum dipilih
- Remote event berubah
- Game punya anti-cheat

**Solusi:**
1. ✅ **Pastikan player sudah dipilih** (nama muncul di tombol)
2. ✅ Coba kirim manual dulu (Gift Once)
3. ✅ Cek console (F9) untuk error
4. ✅ Delay jangan terlalu cepat (min 1-2 detik)
5. ✅ Jika tetap gagal, remote name mungkin berbeda

---

### **❌ MASALAH 4: Player List Kosong**

**Solusi:**
1. Tunggu beberapa detik
2. Klik dropdown lagi
3. Pastikan ada player lain di server
4. Rejoin server

---

### **❌ MASALAH 5: "Unable to Load Script"**

**Penyebab:**
- URL salah
- Repository private
- File script salah nama

**Solusi:**
1. ✅ Pastikan repository **PUBLIC**
2. ✅ Cek nama file: `script.lua` (lowercase)
3. ✅ Test URL di browser - harus bisa terbuka
4. ✅ Pastikan tidak ada spasi di URL

---

## 📋 CHECKLIST SEBELUM EXECUTE

Sebelum execute script, pastikan:

- [ ] ✅ Sudah di game The Forge
- [ ] ✅ Delta Injector sudah attach
- [ ] ✅ URL loadstring sudah benar
- [ ] ✅ Username di URL sudah diganti
- [ ] ✅ Internet connection stabil
- [ ] ✅ Anti-virus tidak block Delta

---

## 💡 TIPS & TRIK

### **TIP 1: Agar Tidak Ketahuan**
- Jangan kirim gift terlalu banyak sekaligus
- Set delay minimal 2-3 detik
- Jangan spam gift ke banyak player
- Gunakan di private server jika ada

### **TIP 2: Menggunakan di Mobile**
- Panel bisa di-drag dengan jari
- Tombol bisa di-tap
- Text box bisa diklik untuk ketik
- Minimize panel agar tidak menghalangi

### **TIP 3: Menyimpan Script**
- Bookmark URL GitHub Anda
- Save loadstring di Notes
- Atau gunakan Pastebin sebagai backup

### **TIP 4: Update Script**
- Edit file di GitHub untuk update
- Commit changes
- Loadstring tetap sama, tidak perlu ganti

---

## 🔐 KEAMANAN & ETIKA

### **⚠️ WARNING:**
- Script ini adalah EXPLOIT tool
- Gunakan pada **ALT ACCOUNT** recommended
- **Jangan** gunakan di main account
- **Resiko BAN** ada, gunakan dengan bijak

### **🤝 ETIKA PENGGUNAAN:**
- Jangan spam gift ke random player
- Jangan ganggu gameplay orang lain
- Gunakan untuk testing/fun saja
- Respect other players

---

## 📱 FULL SCRIPT CODE

### **Copy script di bawah ini untuk upload ke GitHub:**

```lua
-- Admin Panel Script untuk Roblox The Forge
-- Compatible dengan Delta Injector
-- Features: Auto Gift Ore & Auto Gift Money

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

-- Variables
local autoGiftOreEnabled = false
local autoGiftMoneyEnabled = false
local selectedPlayer = nil
local oreAmount = 1000
local moneyAmount = 10000
local giftDelay = 1

-- GUI Creation
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local MinimizeButton = Instance.new("TextButton")
local ScrollFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

-- GUI Properties
ScreenGui.Name = "TheForgeAdminPanel"
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.3, 0, 0.15, 0)
MainFrame.Size = UDim2.new(0, 450, 0, 550)
MainFrame.Active = true
MainFrame.Draggable = true

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = MainFrame

Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 THE FORGE - ADMIN PANEL 🔥"
Title.TextColor3 = Color3.fromRGB(255, 165, 0)
Title.TextSize = 17

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

MinimizeButton.Name = "Minimize"
MinimizeButton.Parent = MainFrame
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(1, -75, 0, 7)
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(0, 0, 0)
MinimizeButton.TextSize = 18

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeButton

CloseButton.Name = "Close"
CloseButton.Parent = MainFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -40, 0, 7)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
ScrollFrame.BorderSizePixel = 0
ScrollFrame.Position = UDim2.new(0, 10, 0, 55)
ScrollFrame.Size = UDim2.new(1, -20, 1, -65)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 165, 0)

local ScrollCorner = Instance.new("UICorner")
ScrollCorner.CornerRadius = UDim.new(0, 8)
ScrollCorner.Parent = ScrollFrame

UIListLayout.Parent = ScrollFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)

local function createLabel(text)
    local Label = Instance.new("TextLabel")
    Label.Parent = ScrollFrame
    Label.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    Label.BorderSizePixel = 0
    Label.Size = UDim2.new(1, -10, 0, 30)
    Label.Font = Enum.Font.GothamBold
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 165, 0)
    Label.TextSize = 14
    
    local LabelCorner = Instance.new("UICorner")
    LabelCorner.CornerRadius = UDim.new(0, 6)
    LabelCorner.Parent = Label
    
    return Label
end

local function createButton(name, callback, color)
    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Parent = ScrollFrame
    Button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 75)
    Button.BorderSizePixel = 0
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.Font = Enum.Font.Gotham
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 14
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(80, 80, 95)
    end)
    
    Button.MouseLeave:Connect(function()
        Button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 75)
    end)
    
    return Button
end

local function createInput(placeholder, defaultValue)
    local Input = Instance.new("TextBox")
    Input.Parent = ScrollFrame
    Input.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    Input.BorderSizePixel = 0
    Input.Size = UDim2.new(1, -10, 0, 35)
    Input.Font = Enum.Font.Gotham
    Input.PlaceholderText = placeholder
    Input.Text = tostring(defaultValue)
    Input.TextColor3 = Color3.fromRGB(255, 255, 255)
    Input.TextSize = 13
    
    local InputCorner = Instance.new("UICorner")
    InputCorner.CornerRadius = UDim.new(0, 6)
    InputCorner.Parent = Input
    
    return Input
end

local function createToggle(name, callback)
    local Toggle = Instance.new("TextButton")
    Toggle.Name = name
    Toggle.Parent = ScrollFrame
    Toggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
    Toggle.BorderSizePixel = 0
    Toggle.Size = UDim2.new(1, -10, 0, 40)
    Toggle.Font = Enum.Font.GothamBold
    Toggle.Text = "❌ " .. name
    Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    Toggle.TextSize = 14
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 6)
    ToggleCorner.Parent = Toggle
    
    local enabled = false
    
    Toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            Toggle.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
            Toggle.Text = "✅ " .. name
        else
            Toggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
            Toggle.Text = "❌ " .. name
        end
        callback(enabled)
    end)
    
    return Toggle
end

createLabel("👤 PLAYER SELECTION")

local PlayerDropdown = Instance.new("TextButton")
PlayerDropdown.Parent = ScrollFrame
PlayerDropdown.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
PlayerDropdown.BorderSizePixel = 0
PlayerDropdown.Size = UDim2.new(1, -10, 0, 40)
PlayerDropdown.Font = Enum.Font.Gotham
PlayerDropdown.Text = "Select Player: None"
PlayerDropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayerDropdown.TextSize = 14

local DropCorner = Instance.new("UICorner")
DropCorner.CornerRadius = UDim.new(0, 6)
DropCorner.Parent = PlayerDropdown

local PlayerList = Instance.new("Frame")
PlayerList.Parent = ScreenGui
PlayerList.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
PlayerList.BorderSizePixel = 0
PlayerList.Position = PlayerDropdown.Position
PlayerList.Size = UDim2.new(0, 430, 0, 200)
PlayerList.Visible = false

local ListCorner = Instance.new("UICorner")
ListCorner.CornerRadius = UDim.new(0, 8)
ListCorner.Parent = PlayerList

local PlayerScroll = Instance.new("ScrollingFrame")
PlayerScroll.Parent = PlayerList
PlayerScroll.BackgroundTransparency = 1
PlayerScroll.Size = UDim2.new(1, 0, 1, 0)
PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerScroll.ScrollBarThickness = 6

local PlayerUIList = Instance.new("UIListLayout")
PlayerUIList.Parent = PlayerScroll
PlayerUIList.Padding = UDim.new(0, 2)

local function updatePlayerList()
    for _, child in pairs(PlayerScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        local PlayerBtn = Instance.new("TextButton")
        PlayerBtn.Parent = PlayerScroll
        PlayerBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
        PlayerBtn.BorderSizePixel = 0
        PlayerBtn.Size = UDim2.new(1, -5, 0, 35)
        PlayerBtn.Font = Enum.Font.Gotham
        PlayerBtn.Text = player.Name
        PlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        PlayerBtn.TextSize = 13
        
        PlayerBtn.MouseButton1Click:Connect(function()
            selectedPlayer = player
            PlayerDropdown.Text = "Selected: " .. player.Name
            PlayerList.Visible = false
        end)
    end
    
    PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, PlayerUIList.AbsoluteContentSize.Y)
end

PlayerDropdown.MouseButton1Click:Connect(function()
    PlayerList.Visible = not PlayerList.Visible
    PlayerList.Position = UDim2.new(MainFrame.Position.X.Scale, MainFrame.Position.X.Offset + 10, 
                                     MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset + 145)
    if PlayerList.Visible then
        updatePlayerList()
    end
end)

createLabel("⚙️ AUTO GIFT SETTINGS")

local OreInput = createInput("Ore Amount (default: 1000)", oreAmount)
OreInput.FocusLost:Connect(function()
    oreAmount = tonumber(OreInput.Text) or 1000
end)

local MoneyInput = createInput("Money Amount (default: 10000)", moneyAmount)
MoneyInput.FocusLost:Connect(function()
    moneyAmount = tonumber(MoneyInput.Text) or 10000
end)

local DelayInput = createInput("Gift Delay in Seconds (default: 1)", giftDelay)
DelayInput.FocusLost:Connect(function()
    giftDelay = tonumber(DelayInput.Text) or 1
end)

createLabel("🎁 AUTO GIFT FEATURES")

local function giftOreToPlayer()
    if not selectedPlayer then
        warn("No player selected!")
        return
    end
    
    local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage
    local giftRemote = remotes:FindFirstChild("GiftOre") or remotes:FindFirstChild("SendOre")
    
    if giftRemote then
        pcall(function()
            giftRemote:FireServer(selectedPlayer, oreAmount)
        end)
        print("Gifted " .. oreAmount .. " ore to " .. selectedPlayer.Name)
    else
        warn("Gift ore remote not found!")
    end
end

local function giftMoneyToPlayer()
    if not selectedPlayer then
        warn("No player selected!")
        return
    end
    
    local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage
    local moneyRemote = remotes:FindFirstChild("GiftMoney") or remotes:FindFirstChild("SendMoney")
    
    if moneyRemote then
        pcall(function()
            moneyRemote:FireServer(selectedPlayer, moneyAmount)
        end)
        print("Gifted " .. moneyAmount .. " money to " .. selectedPlayer.Name)
    else
        warn("Gift money remote not found!")
    end
end

createToggle("Auto Gift Ore", function(enabled)
    autoGiftOreEnabled = enabled
    spawn(function()
        while autoGiftOreEnabled do
            giftOreToPlayer()
            wait(giftDelay)
        end
    end)
end)

createToggle("Auto Gift Money", function(enabled)
    autoGiftMoneyEnabled = enabled
    spawn(function()
        while autoGiftMoneyEnabled do
            giftMoneyToPlayer()
            wait(giftDelay)
        end
    end)
end)

createLabel("🎯 MANUAL GIFT")

createButton("Gift Ore Once", function()
    giftOreToPlayer()
end, Color3.fromRGB(70, 120, 180))

createButton("Gift Money Once", function()
    giftMoneyToPlayer()
end, Color3.fromRGB(70, 180, 120))

createLabel("🔧 OTHER FEATURES")

createButton("Give All Weapons", function()
    local weapons = {"Sword", "Bow", "Axe", "Hammer", "Spear"}
    for _, weaponName in pairs(weapons) do
        local weapon = ReplicatedStorage:FindFirstChild(weaponName)
        if weapon then
            weapon:Clone().Parent = LocalPlayer.Backpack
        end
    end
    print("All weapons given!")
end)

createButton("Speed Boost (100)", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 100
        print("Speed boost activated!")
    end
enTitle.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 THE FORGE - ADMIN PANEL 🔥"
Title.TextColor3 = Color3.fromRGB(255, 165, 0)
Title.TextSize = 17

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

-- Minimize Button
MinimizeButton.Name = "Minimize"
MinimizeButton.Parent = MainFrame
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(1, -75, 0, 7)
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(0, 0, 0)
MinimizeButton.TextSize = 18

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinimizeButton

-- Close Button
CloseButton.Name = "Close"
CloseButton.Parent = MainFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -40, 0, 7)
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

-- Scroll Frame
ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
ScrollFrame.BorderSizePixel = 0
ScrollFrame.Position = UDim2.new(0, 10, 0, 55)
ScrollFrame.Size = UDim2.new(1, -20, 1, -65)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 165, 0)

local ScrollCorner = Instance.new("UICorner")
ScrollCorner.CornerRadius = UDim.new(0, 8)
ScrollCorner.Parent = ScrollFrame

UIListLayout.Parent = ScrollFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 8)

-- Function to create section label
local function createLabel(text)
    local Label = Instance.new("TextLabel")
    Label.Parent = ScrollFrame
    Label.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    Label.BorderSizePixel = 0
    Label.Size = UDim2.new(1, -10, 0, 30)
    Label.Font = Enum.Font.GothamBold
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(255, 165, 0)
    Label.TextSize = 14
    
    local LabelCorner = Instance.new("UICorner")
    LabelCorner.CornerRadius = UDim.new(0, 6)
    LabelCorner.Parent = Label
    
    return Label
end

-- Function to create buttons
local function createButton(name, callback, color)
    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Parent = ScrollFrame
    Button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 75)
    Button.BorderSizePixel = 0
    Button.Size = UDim2.new(1, -10, 0, 40)
    Button.Font = Enum.Font.Gotham
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 14
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    
    Button.MouseEnter:Connect(function()
        Button.BackgroundColor3 = Color3.fromRGB(80, 80, 95)
    end)
    
    Button.MouseLeave:Connect(function()
        Button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 75)
    end)
    
    return Button
end

-- Function to create input box
local function createInput(placeholder, defaultValue)
    local Input = Instance.new("TextBox")
    Input.Parent = ScrollFrame
    Input.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    Input.BorderSizePixel = 0
    Input.Size = UDim2.new(1, -10, 0, 35)
    Input.Font = Enum.Font.Gotham
    Input.PlaceholderText = placeholder
    Input.Text = tostring(defaultValue)
    Input.TextColor3 = Color3.fromRGB(255, 255, 255)
    Input.TextSize = 13
    
    local InputCorner = Instance.new("UICorner")
    InputCorner.CornerRadius = UDim.new(0, 6)
    InputCorner.Parent = Input
    
    return Input
end

-- Function to create toggle button
local function createToggle(name, callback)
    local Toggle = Instance.new("TextButton")
    Toggle.Name = name
    Toggle.Parent = ScrollFrame
    Toggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
    Toggle.BorderSizePixel = 0
    Toggle.Size = UDim2.new(1, -10, 0, 40)
    Toggle.Font = Enum.Font.GothamBold
    Toggle.Text = "❌ " .. name
    Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    Toggle.TextSize = 14
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 6)
    ToggleCorner.Parent = Toggle
    
    local enabled = false
    
    Toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            Toggle.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
            Toggle.Text = "✅ " .. name
        else
            Toggle.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
            Toggle.Text = "❌ " .. name
        end
        callback(enabled)
    end)
    
    return Toggle
end

-- Player Selection Dropdown
createLabel("👤 PLAYER SELECTION")

local PlayerDropdown = Instance.new("TextButton")
PlayerDropdown.Parent = ScrollFrame
PlayerDropdown.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
PlayerDropdown.BorderSizePixel = 0
PlayerDropdown.Size = UDim2.new(1, -10, 0, 40)
PlayerDropdown.Font = Enum.Font.Gotham
PlayerDropdown.Text = "Select Player: None"
PlayerDropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayerDropdown.TextSize = 14

local DropCorner = Instance.new("UICorner")
DropCorner.CornerRadius = UDim.new(0, 6)
DropCorner.Parent = PlayerDropdown

-- Player list for dropdown
local PlayerList = Instance.new("Frame")
PlayerList.Parent = ScreenGui
PlayerList.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
PlayerList.BorderSizePixel = 0
PlayerList.Position = PlayerDropdown.Position
PlayerList.Size = UDim2.new(0, 430, 0, 200)
PlayerList.Visible = false

local ListCorner = Instance.new("UICorner")
ListCorner.CornerRadius = UDim.new(0, 8)
ListCorner.Parent = PlayerList

local PlayerScroll = Instance.new("ScrollingFrame")
PlayerScroll.Parent = PlayerList
PlayerScroll.BackgroundTransparency = 1
PlayerScroll.Size = UDim2.new(1, 0, 1, 0)
PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerScroll.ScrollBarThickness = 6

local PlayerUIList = Instance.new("UIListLayout")
PlayerUIList.Parent = PlayerScroll
PlayerUIList.Padding = UDim.new(0, 2)

-- Function to update player list
local function updatePlayerList()
    for _, child in pairs(PlayerScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        local PlayerBtn = Instance.new("TextButton")
        PlayerBtn.Parent = PlayerScroll
        PlayerBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
        PlayerBtn.BorderSizePixel = 0
        PlayerBtn.Size = UDim2.new(1, -5, 0, 35)
        PlayerBtn.Font = Enum.Font.Gotham
        PlayerBtn.Text = player.Name
        PlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        PlayerBtn.TextSize = 13
        
        PlayerBtn.MouseButton1Click:Connect(function()
            selectedPlayer = player
            PlayerDropdown.Text = "Selected: " .. player.Name
            PlayerList.Visible = false
        end)
    end
    
    PlayerScroll.CanvasSize = UDim2.new(0, 0, 0, PlayerUIList.AbsoluteContentSize.Y)
end

PlayerDropdown.MouseButton1Click:Connect(function()
    PlayerList.Visible = not PlayerList.Visible
    PlayerList.Position = UDim2.new(MainFrame.Position.X.Scale, MainFrame.Position.X.Offset + 10, 
                                     MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset + 145)
    if PlayerList.Visible then
        updatePlayerList()
    end
end)

-- Auto Gift Settings
createLabel("⚙️ AUTO GIFT SETTINGS")

local OreInput = createInput("Ore Amount (default: 1000)", oreAmount)
OreInput.FocusLost:Connect(function()
    oreAmount = tonumber(OreInput.Text) or 1000
end)

local MoneyInput = createInput("Money Amount (default: 10000)", moneyAmount)
MoneyInput.FocusLost:Connect(function()
    moneyAmount = tonumber(MoneyInput.Text) or 10000
end)

local DelayInput = createInput("Gift Delay in Seconds (default: 1)", giftDelay)
DelayInput.FocusLost:Connect(function()
    giftDelay = tonumber(DelayInput.Text) or 1
end)

-- Auto Gift Functions
createLabel("🎁 AUTO GIFT FEATURES")

local function giftOreToPlayer()
    if not selectedPlayer then
        warn("No player selected!")
        return
    end
    
    -- Cari remote untuk gift ore
    local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage
    local giftRemote = remotes:FindFirstChild("GiftOre") or remotes:FindFirstChild("SendOre")
    
    if giftRemote then
        pcall(function()
            giftRemote:FireServer(selectedPlayer, oreAmount)
        end)
        print("Gifted " .. oreAmount .. " ore to " .. selectedPlayer.Name)
    else
        warn("Gift ore remote not found!")
    end
end

local function giftMoneyToPlayer()
    if not selectedPlayer then
        warn("No player selected!")
        return
    end
    
    local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage
    local moneyRemote = remotes:FindFirstChild("GiftMoney") or remotes:FindFirstChild("SendMoney")
    
    if moneyRemote then
        pcall(function()
            moneyRemote:FireServer(selectedPlayer, moneyAmount)
        end)
        print("Gifted " .. moneyAmount .. " money to " .. selectedPlayer.Name)
    else
        warn("Gift money remote not found!")
    end
end

-- Toggle Auto Gift Ore
createToggle("Auto Gift Ore", function(enabled)
    autoGiftOreEnabled = enabled
    spawn(function()
        while autoGiftOreEnabled do
            giftOreToPlayer()
            wait(giftDelay)
        end
    end)
end)

-- Toggle Auto Gift Money
createToggle("Auto Gift Money", function(enabled)
    autoGiftMoneyEnabled = enabled
    spawn(function()
        while autoGiftMoneyEnabled do
            giftMoneyToPlayer()
            wait(giftDelay)
        end
    end)
end)

-- Manual Gift Buttons
createLabel("🎯 MANUAL GIFT")

createButton("Gift Ore Once", function()
    giftOreToPlayer()
end, Color3.fromRGB(70, 120, 180))

createButton("Gift Money Once", function()
    giftMoneyToPlayer()
end, Color3.fromRGB(70, 180, 120))

-- Other Features
createLabel("🔧 OTHER FEATURES")

createButton("Give All Weapons", function()
    local weapons = {"Sword", "Bow", "Axe", "Hammer", "Spear"}
    for _, weaponName in pairs(weapons) do
        local weapon = ReplicatedStorage:FindFirstChild(weaponName)
        if weapon then
            weapon:Clone().Parent = LocalPlayer.Backpack
        end
    end
    print("All weapons given!")
end)

createButton("Speed Boost (100)", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 100
        print("Speed boost activated!")
    end
end)

createButton("God Mode", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.MaxHealth = math.huge
        LocalPlayer.Character.Humanoid.Health = math.huge
        print("God mode activated!")
    end
end)

createButton("ESP All Players", function()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local highlight = Instance.new("Highlight")
            highlight.Parent = player.Character
            highlight.FillColor = Color3.fromRGB(255, 100, 0)
            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        end
    end
    print("ESP enabled!")
end)

-- Update canvas size
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)

-- Minimize functionality
local minimized = false
MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        ScrollFrame.Visible = false
        MainFrame.Size = UDim2.new(0, 450, 0, 45)
        MinimizeButton.Text = "+"
    else
        ScrollFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 450, 0, 550)
        MinimizeButton.Text = "_"
    end
end)

-- Close functionality
CloseButton.MouseButton1Click:Connect(function()
    autoGiftOreEnabled = false
    autoGiftMoneyEnabled = false
    ScreenGui:Destroy()
    print("Admin Panel Closed!")
end)

-- Hide player list when clicking outside
UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        if PlayerList.Visible then
            PlayerList.Visible = false
        end
    end
end)

print("=================================")
print("THE FORGE ADMIN PANEL LOADED!")
print("Features: Auto Gift Ore & Money")
print("Compatible with Delta Injector")
print("=================================")
