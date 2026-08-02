local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Lucky Block Hub",
   LoadingTitle = "Loading Rayfield UI...",
   LoadingSubtitle = "by Assistant",
   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil,
      FileName = "LuckyBlockConfig"
   },
   Discord = {
      Enabled = false
   },
   -- ตั้งค่าระบบ Key
   KeySystem = true,
   KeySettings = {
      Title = "Key System",
      Subtitle = "กรอก Key เพื่อเข้าใช้งาน",
      Note = "ใส่ Key ที่ถูกต้องเพื่อเข้าหน้าเมนูหลัก",
      FileName = "LuckyBlockKey",
      SaveKey = true, -- บันทึก Key ไว้ในเครื่อง ครั้งหน้าจะไม่ต้องกรอกซ้ำ
      GrabKeyFromSite = false,
      Key = {"กล้าคนหล่อ"} -- Key ที่กำหนดไว้
   }
})

local Tab = Window:CreateTab("Main", 4483362458)

-- ดึงข้อมูล Events จาก ReplicatedStorage
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LuckyBlockEvent = ReplicatedStorage:WaitForChild("SpawnLuckyBlock")
local GalaxyBlockEvent = ReplicatedStorage:WaitForChild("SpawnGalaxyBlock")
local RainbowBlockEvent = ReplicatedStorage:WaitForChild("SpawnRainbowBlock")

-- ฟังก์ชันสำหรับส่งสัญญาณ Event
local function triggerEvent(event)
   if event:IsA("RemoteEvent") then
      event:FireServer()
   elseif event:IsA("BindableEvent") then
      event:Fire()
   elseif event:IsA("RemoteFunction") then
      event:InvokeServer()
   end
end

-- ปุ่ม Spawn Lucky Block
Tab:CreateButton({
   Name = "Spawn Lucky Block",
   Callback = function()
      triggerEvent(LuckyBlockEvent)
   end,
})

-- ปุ่ม Spawn Galaxy Block
Tab:CreateButton({
   Name = "Spawn Galaxy Block",
   Callback = function()
      triggerEvent(GalaxyBlockEvent)
   end,
})

-- ปุ่ม Spawn Rainbow Block
Tab:CreateButton({
   Name = "Spawn Rainbow Block",
   Callback = function()
      triggerEvent(RainbowBlockEvent)
   end,
})
