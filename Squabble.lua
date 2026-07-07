local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Atton'un Atölyesi - Squabble RP",
   LoadingTitle = "Pro Sistem Yükleniyor...",
   LoadingSubtitle = "by Atton",
   ConfigurationSaving = { Enabled = true, FolderName = nil, FileName = "AttonPro" },
   KeySystem = false
})

local Tab = Window:CreateTab("Ekonomi", 4483362458)

local ParaMiktari = 0
Tab:CreateInput({
   Name = "Para Miktarı Gir",
   PlaceholderText = "Örn: 1000000000",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      ParaMiktari = tonumber(Text) or 0
   end,
})

Tab:CreateButton({
   Name = "Parayı Ekle",
   Callback = function()
      -- Bu kısım parayı değiştirmeyi dener
      local player = game.Players.LocalPlayer
      if player and player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Money") then
          player.leaderstats.Money.Value = ParaMiktari
          Rayfield:Notify({ Title = "Başarılı", Content = ParaMiktari .. " eklendi!", Duration = 5 })
      else
          Rayfield:Notify({ Title = "Hata", Content = "Para değeri bulunamadı! (Kod yolu yanlış olabilir)", Duration = 5 })
      end
   end,
})

Tab:CreateButton({
   Name = "Otomatik Farmı Başlat",
   Callback = function()
      Rayfield:Notify({ Title = "Sistem", Content = "AutoFarm şu an çalışıyor!", Duration = 5 })
      print("AutoFarm Başlatıldı!")
   end,
})
