-- HUA Script - 完整版
-- 修复 by CUA
-- 原始功能 by 三岁高材生

local PlaceName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
if not game:IsLoaded() then repeat game.Loaded:Wait() until game:IsLoaded() end
repeat wait() until game:GetService("Players")
if not game:GetService("Players").LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
    repeat wait() until game:GetService("Players").LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
end
wait(1)

do
    local GUI = game.CoreGui:FindFirstChild("Darkrai")
    if GUI then GUI:Destroy() end
    if _G.Color == nil then _G.Color = Color3.fromRGB(66,133,244) end
end

-- 加载 DarkraiX UI
local DarkraiX = loadstring(game:HttpGet("https://raw.githubusercontent.com/2233qazwsx0/DarkraiX/refs/heads/main/DX.lua"))()

local Window = DarkraiX:Window("HUA Script", "您目前使用的注入器:"..identifyexecutor(), "", Enum.KeyCode.RightControl)

-- ========== 公告 ==========
local Announcement = Window:Tab("公告")
Announcement:Seperator("HUA Script欢迎您的使用，亲爱的"..game.Players.LocalPlayer.Name.."")
Announcement:Seperator("当前游戏ID为:" .. game.GameId .. ".")
Announcement:Seperator("本脚本将持续云端更新")
Announcement:Seperator("by 创想工作室")

-- ========== 玩家/通用 ==========
local Player = Window:Tab("玩家/通用")
Player:Slider("移动速度", 0, 500, game.Players.LocalPlayer.Character.Humanoid.WalkSpeed, function(Value)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
end)
Player:Slider("跳跃高度", 0, 500, game.Players.LocalPlayer.Character.Humanoid.JumpPower, function(Value)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
end)
Player:Slider("重力", 0, 500, game.Workspace.Gravity, function(Value)
    game.Workspace.Gravity = Value
end)
Player:Slider("最大血量", 0, 500, game.Workspace.Gravity, function(Value)
    game.Players.LocalPlayer.Character.Humanoid.MaxHealth = Value
end)
Player:Slider("当前血量", 0, 500, game.Workspace.Gravity, function(Value)
    game.Players.LocalPlayer.Character.Humanoid.Health = Value
end)
Player:Button("瞬间满血", function()
    game.Players.LocalPlayer.Character.Humanoid.Health = game.Players.LocalPlayer.Character.Humanoid.MaxHealth
end)
Player:Button("碰撞箱调整", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/f4tTRwFq", true))()
end)
Player:Button("美丽天空", function()
    local light = game.Lighting
    for i, v in pairs(light:GetChildren()) do v:Destroy() end
    local color = Instance.new("ColorCorrectionEffect", light)
    local bloom = Instance.new("BloomEffect", light)
    local sun = Instance.new("SunRaysEffect", light)
end)
Player:Button("光影", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/jHBfJYmS"))()
end)
Player:Toggle("夜视", false, function(Value)
    if Value then game.Lighting.Ambient = Color3.new(1, 1, 1)
    else game.Lighting.Ambient = Color3.new(0, 0, 0) end
end)
Player:Button("爬墙", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/zXk4Rq2r"))()
end)
Player:Button("加速能量条", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/cbhlyy/lyycbh/main/nengliangtiao"))()
end)
Player:Button("键盘脚本", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt", true))()
end)
Player:Button("飞行", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/U27yQRxS"))()
end)
Player:Button("跟踪玩家", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/F9PNLcXk"))()
end)
Player:Button("建筑工具", function()
    local Copy = Instance.new("HopperBin", game.Players.LocalPlayer.Backpack)
    Copy.BinType = 3
    local Delete = Instance.new("HopperBin", game.Players.LocalPlayer.Backpack)
    Delete.BinType = 4
end)
Player:Button("点击传送", function()
    local Tool = Instance.new("Tool", game.Players.LocalPlayer.Backpack)
    Tool.Name = "点击传送"
    Tool.RequiresHandle = false
    Tool.Activated:Connect(function()
        local Mouse = game.Players.LocalPlayer:GetMouse().Hit + Vector3.new(0, 2.5, 0)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(Mouse.X, Mouse.Y, Mouse.Z)
    end)
end)

-- ========== 伐木 ==========
local Lumber = Window:Tab("伐木")
Lumber:Button("HUA伐木V1.0", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pyahwhh/lalalalaooolalalalaooohmygod1145143334661967584/main/HUA%20LT%20V1.0"))()
end)
Lumber:Button("HUA伐木V2.0", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pyahwhh/lalalalaooolalalalaooohmygod1145143334661967584/main/HUA%20LT%20V2.0%20FORM%20BAI%20FOR%20LT%20USE"))()
end)
Lumber:Button("HUA伐木V3.0", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pyahwhh/lalalalaooolalalalaooohmygod1145143334661967584/main/HUA%20LT%20V3.0%20THANK%20FOR%20USE", true))()
end)
Lumber:Button("HUA伐木4.0", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pyahwhh/lalalalaooolalalalaooohmygod1145143334661967584/main/HUA%20LT%20V4.0%20FOR%20Fluxus%20USE", true))()
end)

-- ========== Doors ==========
local Doors = Window:Tab("Doors")
Doors:Seperator("脚本类")
Doors:Button("微山Doors", function()
    loadstring(game:HttpGet("\104\116\116\112\115\58\47\47\112\97\115\116\101\98\105\110\46\99\111\109\47\114\97\119\47\117\72\72\112\56\102\122\83"))()
end)
Doors:Button("King Hub", function()
    loadstring(game:HttpGet('https://pastebin.com/raw/R8QMbhzv'))()
end)
Doors:Button("POOPDOORS", function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zoophiliaphobic/POOPDOORS/main/script.lua'))()
end)
Doors:Button("Darkrai Doors", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/GamingScripter/Darkrai-X/main/Games/Doors"))()
end)
Doors:Button("低拉回穿墙", function()
    loadstring(game:HttpGet("https://github.com/DXuwu/OK/raw/main/clip"))()
end)
Doors:Button("不可能模式", function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Ukazix/impossible-mode/main/Protected_79.lua.txt'))()
end)
Doors:Button("速通", function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/MuhXd/DoorSuff/main/DoorsModes/DoorSpeedRun%20Mode'))()
end)
Doors:Button("支线任务:拯救耶稣", function()
    loadstring(game:HttpGet('https://pastebin.com/raw/WsEia2W0'))()
end)
Doors:Button("seek戴上帽子", function()
    loadstring(game:HttpGet('https://rentry.co/HUASEEK/raw'))()
end)
Doors:Button("让大厅成为快餐店", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/K0t1n/Public/main/MCDonalds"))()
end)
Doors:Seperator("物品类")
Doors:Button("骷髅钥匙", function()
    game:GetObjects("rbxassetid://11697889137")[1].Parent = game.Players.LocalPlayer.Backpack
end)
Doors:Button("物品复制枪", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/EverythingGunByNeRD.lua"))()
end)
Doors:Button("火箭筒", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/persopoiu/scripts/main/RocketLauncher/script.lua"))()
end)
Doors:Button("一个企鹅", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/K0t1n/Public/main/PenguinManiack%20Plushie"))()
end)
Doors:Button("物品大小控制枪", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/SizeChangerByNerd.lua"))()
end)
Doors:Button("手持臭猫", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/K0t1n/Public/main/Maxwell%20Plushie"))()
end)
Doors:Button("魔法书", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/K0t1n/Public/main/Magic%20Book"))()
end)
Doors:Button("步枪", function()
    loadstring(game:HttpGet('https://rentry.co/HUAGUN/raw'))()
end)
Doors:Button("宙斯雷电", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/K0t1n/Public/main/Zeus%20Lightning.lua"))()
end)
Doors:Button("seek枪", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/persopoiu/scripts/main/seekgun.lua"))()
end)
Doors:Button("磁铁", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/MagnetByNerd.lua"))()
end)
Doors:Button("夜视仪", function()
    _G.OnShop = true
    loadstring(game:HttpGet('https://raw.githubusercontent.com/DeividComSono/Scripts/main/Scanner.lua'))()
end)
Doors:Button("喷火枪", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/K0t1n/Public/main/Flamethrower"))()
end)
Doors:Button("枪", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/persopoiu/scripts/main/seekgun.lua"))()
end)

-- ========== 监狱人生 ==========
local Ple = Window:Tab("监狱人生")
Ple:Seperator("非传送类")
Ple:Button("循环杀戮", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/ngdnaZbf"))()
end)
Ple:Toggle("范围伤害", false, function(Value)
    _G.Aura = Value
    game.RunService.Stepped:Connect(function()
        if _G.Aura then
            for i, e in pairs(game.Players:GetChildren()) do
                if e ~= game.Players.LocalPlayer then
                    game.ReplicatedStorage.meleeEvent:FireServer(e)
                end
            end
        end
    end)
end)
Ple:Toggle("杀所有人", false, function(Value)
    _G.All = Value
    game.RunService.Stepped:Connect(function()
        if _G.All then
            for i, e in pairs(game.Players:GetChildren()) do
                if e ~= game.Players.LocalPlayer and e.Character and e.Character.Humanoid.Health ~= 0 then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = e.Character.HumanoidRootPart.CFrame
                    game.ReplicatedStorage.meleeEvent:FireServer(e)
                end
            end
        end
    end)
end)
Ple:Button("变身钢铁侠", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/7prijqYH"))()
end)
Ple:Button("手里剑", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/mSLiAZHk"))()
end)
Ple:Button("变车模型", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/zLe3e4BS"))()
end)
Ple:Button("无敌模式", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/LdTVujTA"))()
end)
Ple:Seperator("传送类")
Ple:Button("警卫室", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(847.7261352539062, 98.95999908447266, 2267.387451171875)
end)
Ple:Button("监狱内", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(919.2575073242188, 98.95999908447266, 2379.74169921875)
end)
Ple:Button("通缉犯复活点", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-937.5891723632812, 93.09876251220703, 2063.031982421875)
end)
Ple:Button("监狱院子", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(760.6033325195312, 96.96992492675781, 2475.405029296875)
end)

-- ========== 极速传奇 ==========
local Quick = Window:Tab("极速传奇")
Quick:Seperator("卡宠/刷经验")
Quick:Button("开启卡宠", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/uR6azdQQ"))()
end)
Quick:Button("自动重生刷等级", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/SiWNXXeC"))()
end)
Quick:Seperator("传送类")
Quick:Button("出生岛", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-9682.98828125, 58.87917709350586, 3099.033935546875)
end)
Quick:Button("白雪城", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-9676.138671875, 58.87917709350586, 3782.69384765625)
end)
Quick:Button("熔岩城", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-11054.96875, 216.83917236328125, 4898.62841796875)
end)
Quick:Button("传奇公路", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-13098.87109375, 216.83917236328125, 5907.6279296875)
end)

-- ========== 忍者传奇 ==========
local Lon = Window:Tab("忍者传奇")
Lon:Button("HUA忍者传奇", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pyahwhh/pyahwhh/main/HUA%20RENZHE%20CHUANQI", true))()
end)

-- ========== 力量传奇 ==========
local Los = Window:Tab("力量传奇")
Los:Seperator("脚本类")
Los:Button("自动功能（脚本）", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pyahwhh/lalalalaooolalalalaooohmygod1145143334661967584/main/HUA%20LL%20V1.0%20SO%20FAR%20AWAY"))()
end)
Los:Seperator("传送类")
Los:Button("肌肉之王健身房", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-8554, 22, -5642)
end)
Los:Button("幸运抽奖区", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2606, -2, 5753)
end)
Los:Button("安全岛", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-39, 10, 1838)
end)
Los:Button("传说健身房", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4676, 997, -3915)
end)
Los:Button("永恒健身房", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-6686, 13, -1284)
end)
Los:Button("神话健身房", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2177, 13, 1070)
end)
Los:Button("冰霜健身房", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2543, 13, -410)
end)
Los:Button("出生点", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(7, 3, 108)
end)

-- ========== 蜂群模拟器 ==========
local Bee = Window:Tab("蜂群模拟器")
Bee:Button("HUA蜂群", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/ScQuBBYM"))()
end)

-- ========== 幸运方块 ==========
local Lucky = Window:Tab("幸运方块")
Lucky:Button("HUA幸运方块", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/FEb81Bi2"))()
end)

-- ========== MM2 ==========
local Mmtwo = Window:Tab("MM2")
Mmtwo:Button("MM2", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/q8XVqUAy"))()
end)

-- ========== 自然灾害 ==========
local Nad = Window:Tab("自然灾害")
Nad:Seperator("传送类")
Nad:Button("游戏地图", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-115.828506, 65.4863434, 18.8461514)
end)
Nad:Button("休息室", function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-268.28476, 179.599991, 367.855896)
end)
Nad:Seperator("脚本类")
Nad:Button("HUA自然灾害V1.0", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/WzYNZk6N"))()
end)

-- ========== FE变身 ==========
local Fe = Window:Tab("FE变身")
Fe:Button("SANS", function() loadstring(game:HttpGet("https://pastebin.com/raw/i0yEjAry"))() end)
Fe:Button("Reaper", function() loadstring(game:HttpGet("https://pastebin.com/raw/5rVDct9n"))() end)
Fe:Button("死侍", function() loadstring(game:HttpGet("https://pastebin.com/raw/NVvdEySK"))() end)
Fe:Button("Knife", function() loadstring(game:HttpGet("https://pastebin.com/raw/uAnpMVZR"))() end)
Fe:Button("Void BOSS", function() loadstring(game:HttpGet("https://pastebin.com/raw/uP0MV6As"))() end)
Fe:Button("Giant AXE", function() loadstring(game:HttpGet('https://pastefy.ga/lrjtanrp/raw', true))() end)
Fe:Button("Saitama", function() loadstring(game:HttpGet("https://pastebin.com/raw/HgbE1e6E"))() end)
Fe:Button("giant eye", function() loadstring(game:HttpGet("https://pastebin.com/raw/nXEnZrdH"))() end)
Fe:Button("小刀", function() loadstring(game:HttpGet("https://pastebin.com/raw/PTQQGkYG"))() end)
Fe:Button("月亮之刃", function() loadstring(game:HttpGet("https://pastebin.com/raw/rTSxZGSQ"))() end)
Fe:Button("Among us", function() loadstring(game:HttpGet("https://pastebin.com/raw/f1LTmTPZ"))() end)

-- ========== 巴掌模拟器 ==========
local Sbl = Window:Tab("巴掌模拟器")
Sbl:Button("Slap Battles fanmode", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/C6wNFT0r"))()
end)
Sbl:Button("巴掌模拟器", function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Unknownkellymc1/Unknownscripts/main/slap-battles'))()
end)

-- ========== 超级大力士模拟器 ==========
local Dls = Window:Tab("超级大力士模拟器")
local dlsLocations = {
    "开始区域", 85.869, 11.752, -198.071,
    "健身区域", 93.607, 11.752, -10.266,
    "食物区域", 78.864, 11.752, 228.969,
    "街机区域", 88.999, 11.752, 502.910,
    "农场区域", 85.671, 11.752, 788.600,
    "城堡区域", 84.873, 11.842, 1139.751,
    "蒸汽朋克区域", 92.632, 11.842, 1692.789,
    "迪斯科区域", 98.696, 16.015, 2505.213,
    "太空区域", 88.429, 11.842, 3425.942,
    "糖果区域", 63.558, 11.842, 4340.699,
    "实验室区域", 78.009, 11.842, 5226.602,
    "热带区域", 80.261, 12.090, 6016.166,
    "恐龙区域", 38.475, 25.802, 6937.779,
    "复古区域", 99.819, 12.891, 7901.748,
    "冬季区域", 63.472, 11.842, 8983.811,
    "深海区域", 105.363, 26.448, 9970.085,
    "狂野西部区域", 68.694, 15.109, 10938.654,
    "豪华公寓区域", 86.751, 11.313, 12130.350,
    "宝剑战斗区域", 111.256, 11.409, 12945.574,
    "童话区域", 121.149, 11.313, 14034.504,
    "桃花区域", 108.214, 11.813, 15131.861,
    "厨房区域", 135.783, 21.763, 16204.976,
    "下水道区域", 47.361, 12.252, 17656.043,
}
for i = 1, #dlsLocations, 4 do
    local name, x, y, z = dlsLocations[i], dlsLocations[i+1], dlsLocations[i+2], dlsLocations[i+3]
    Dls:Button("传送到"..name, function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
    end)
end

-- ========== 其他各大脚本 ==========
local Script = Window:Tab("其他各大脚本")
Script:Button("HUA UI重制版", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/pyahwhh/HUA-VX/main/HUA-UI-2.0"))()
end)
Script:Button("鲨脚本", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/sharksharksharkshark/shark-shark-shark-shark-shark/main/shark-scriptlollol.txt", true))()
end)
Script:Button("脚本中心1.5", function()
    loadstring(game:HttpGet("\104\116\116\112\115\58\47\47\112\97\115\116\101\98\105\110\46\99\111\109\47\114\97\119\47\103\101\109\120\72\119\65\49"))()
end)
Script:Button("白灰脚本", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/XiaoYunCN/Xiao-Yun-UWU/main/%E7%99%BD%E7%81%B0%E8%84%9A%E6%9C%ACgui.lua"))()
end)
Script:Button("550W V3", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/tangxianchun/550W-3/main/550W_V3.txt"))()
end)
Script:Button("鸭脚本", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/QY1qpcsj"))()
end)

-- ========== 关于我们 ==========
local About = Window:Tab("关于我们")
About:Seperator("作者：三岁高材生")
About:Seperator("纳西妲［技术支持］")
About:Seperator("西瓜［帮忙测试脚本/赞助］")
About:Seperator("十八［提供功能源码］")
About:Seperator("某沙雕鸭子［提供部分脚本］")
About:Seperator("乜［帮忙添加白名单］")
About:Seperator("无敌魔怔哥长明［赞助］")

-- ========== 声明 ==========
local Statement = Window:Tab("声明")
Statement:Seperator("本脚本永远免费")
Statement:Seperator("请不要开源[有问题可以商量]")
Statement:Seperator("脚本中有借鉴其他脚本的地方")
Statement:Seperator("欢迎加入我们的群聊831780516")

-- ========== 反挂机 ==========
print("反挂机开启")
local vu = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:connect(function()
    vu:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    wait(1)
    vu:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

-- ========== 启动音效 ==========
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://1837879082"
sound.Parent = game.Workspace
sound:Play()
