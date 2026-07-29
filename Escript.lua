-- Загрузка красивой библиотеки интерфейса (Rayfield)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()

-- Создание главного окна (адаптивно для ПК и Мобильных)
local Window = Rayfield:CreateWindow({
   Name = "UNX Hub | Mobile & PC",
   LoadingTitle = "Загрузка UNX...",
   LoadingSubtitle = "by GitHub Developer",
   ConfigurationSaving = {
      Enabled = false
   },
   KeySystem = false -- Отключено для простоты, можно включить позже
})

-- Создание вкладки меню
local MainTab = Window:CreateTab("Главная", 4483362458) -- ID иконки

-- Кнопка для запуска вашего внешнего скрипта UNX
MainTab:CreateButton({
   Name = "Запустить UNX Скрипт",
   Callback = function()
       -- Красивое уведомление о запуске
       Rayfield:Notify({
          Title = "Запуск",
          Content = "Скачивание и выполнение UNX.lua...",
          Duration = 3,
          Image = 4483362458,
       })
       
       -- Безопасный запуск вашего скрипта Vercel
       pcall(function()
           loadstring(game:HttpGet("https://vercel.app", true))()
       end)
    Downs
})

-- Ползунок (Slider) для изменения скорости (WalkSpeed)
MainTab:CreateSlider({
   Name = "Скорость бега (WalkSpeed)",
   Range = {16, 150},
   Increment = 1,
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
       local player = game.Players.LocalPlayer
       if player.Character and player.Character:FindFirstChild("Humanoid") then
           player.Character.Humanoid.WalkSpeed = Value
       end
   end,
})

-- Кнопка для закрытия меню
MainTab:CreateButton({
   Name = "Закрыть меню",
   Callback = function()
       Rayfield:Destroy()
   end,
})

  
