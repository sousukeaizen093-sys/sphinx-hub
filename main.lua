if getgenv and getgenv().SphinxHubLoaded then
return
end
if getgenv then
getgenv().SphinxHubLoaded = true
end
if not game:IsLoaded() then
game.Loaded:Wait()
endif game.PlaceId == 137233438285284 then
local _0x9A82 ="Chicken Farm"local _0x7BB1 = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local _0x21AB = _0x7BB1:CreateWindow({
Title ="Sphinx Hub",
Icon ="house",
Author ="by mnv.o",
Folder ="Sphinx Hub",
Size = UDim2.fromOffset(580, 460),
MinSize = Vector2.new(560, 350),
MaxSize = Vector2.new(850, 560),
Transparent = true,
Theme ="Dark",
Resizable = true,
SideBarWidth = 200,
HideSearchBar = true,
ScrollBarEnabled = false,
BackgroundImageTransparency = 0.42,
Background ="rbxassetid://1234",
User = {
Enabled = true,
Anonymous = false,
Callback = function()
print("clicked to the 'user icon'")
end
}
})
local _0x88F5 = _0x21AB:Tab({
Title ="Auto",
Icon ="settings",
})AutoCollect = false
function autoCollect()
local _0xA837 = workspace:WaitForChild("Eggs")
local _0xDB34 = game:GetService("Players")
while AutoCollect do
local _0x581F = _0xDB34.LocalPlayer
local _0x128F = _0x581F and _0x581F.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
if _0xFB40 and firetouchinterest then
for _, egg in ipairs(_0xA837:GetChildren()) do
if not AutoCollect then break end
local _0x6167 = egg:FindFirstChild("Part")
if _0x6167 and _0x6167:IsA("BasePart") then
pcall(function()
firetouchinterest(_0xFB40, _0x6167, 0)
task.wait()
firetouchinterest(_0xFB40, _0x6167, 1)
end)
task.wait(0.03)
end
end
end
task.wait(0.1)
end
end
function autoDeposit()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
while AutoDeposit do
local _0x3CBC = _0xDB34.LocalPlayer
local _0x128F = _0x3CBC and _0x3CBC.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0x62A0 = _0x8624
and _0x8624:FindFirstChild("Buttons")
and _0x8624.Buttons:FindFirstChild("DepositEggs")
and _0x8624.Buttons.DepositEggs:FindFirstChild("Hitbox")
if _0xFB40 and _0x62A0 and _0x62A0:IsA("BasePart") and firetouchinterest then
pcall(function()
firetouchinterest(_0xFB40, _0x62A0, 0)
task.wait()
firetouchinterest(_0xFB40, _0x62A0, 1)
end)
end
task.wait(0.2)
end
end
AutoCollectMoney = false
function autoCollectMoney()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
while AutoCollectMoney do
local _0x3CBC = _0xDB34.LocalPlayer
local _0x128F = _0x3CBC and _0x3CBC.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0xB212 = _0x8624
and _0x8624:FindFirstChild("Buttons")
and _0x8624.Buttons:FindFirstChild("CollectMoney")
and _0x8624.Buttons.CollectMoney:FindFirstChild("Button")
if _0xFB40 and _0xB212 and _0xB212:IsA("BasePart") and firetouchinterest then
pcall(function()
firetouchinterest(_0xFB40, _0xB212, 0)
task.wait()
firetouchinterest(_0xFB40, _0xB212, 1)
end)
end
task.wait(0.2)
end
end
AutoMergeChickens = false
function autoMergeChickens()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
while AutoMergeChickens do
local _0x3CBC = _0xDB34.LocalPlayer
local _0x128F = _0x3CBC and _0x3CBC.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0xB212 = _0x8624
and _0x8624:FindFirstChild("Buttons")
and _0x8624.Buttons:FindFirstChild("MergeChickens")
and _0x8624.Buttons.MergeChickens:FindFirstChild("Button")
if _0xFB40 and _0xB212 and _0xB212:IsA("BasePart") and firetouchinterest then
pcall(function()
firetouchinterest(_0xFB40, _0xB212, 0)
task.wait()
firetouchinterest(_0xFB40, _0xB212, 1)
end)
end
task.wait(0.2)
end
endAutoUpgrade = false
AutoBuy1 = false
AutoBuy5 = false
AutoBuy25 = false
AutoBuy100 = false
function autoUpgrade()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
local _0xB321 = game:GetService("ReplicatedStorage"):WaitForChild("Paper"):WaitForChild("Remotes"):WaitForChild("__remotefunction")
while AutoUpgrade do
local _0x581F = _0xDB34.LocalPlayer
local _0x128F = _0x581F and _0x581F.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0xC82B = _0x8624 and _0x8624:FindFirstChild("Buttons") and _0x8624.Buttons:FindFirstChild("UpgradeProcess")
if _0xFB40 and _0xC82B and firetouchinterest then
for _, obj in ipairs(_0xC82B:GetChildren()) do
if not AutoUpgrade then break end
if obj:IsA("BasePart") then
pcall(function()
firetouchinterest(_0xFB40, obj, 0)
task.wait()
firetouchinterest(_0xFB40, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0xA646 = {"Upgrade Process Level"}
_0xB321:InvokeServer(unpack(_0xA646))
end)
task.wait(0.1)
end
end
function autoBuy1()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
local _0xB321 = game:GetService("ReplicatedStorage"):WaitForChild("Paper"):WaitForChild("Remotes"):WaitForChild("__remotefunction")
while AutoBuy1 do
local _0x581F = _0xDB34.LocalPlayer
local _0x128F = _0x581F and _0x581F.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0xC82B = _0x8624 and _0x8624:FindFirstChild("Buttons") and _0x8624.Buttons:FindFirstChild("BuyChickens") and _0x8624.Buttons.BuyChickens:FindFirstChild("Buy1")
if _0xFB40 and _0xC82B and firetouchinterest then
for _, obj in ipairs(_0xC82B:GetChildren()) do
if not AutoBuy1 then break end
if obj:IsA("BasePart") then
pcall(function()
firetouchinterest(_0xFB40, obj, 0)
task.wait()
firetouchinterest(_0xFB40, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0xA646 = {"Buy Chickens",
1
}
_0xB321:InvokeServer(unpack(_0xA646))
end)
task.wait(0.1)
end
end
function autoBuy5()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
local _0xB321 = game:GetService("ReplicatedStorage"):WaitForChild("Paper"):WaitForChild("Remotes"):WaitForChild("__remotefunction")
while AutoBuy5 do
local _0x581F = _0xDB34.LocalPlayer
local _0x128F = _0x581F and _0x581F.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0xC82B = _0x8624 and _0x8624:FindFirstChild("Buttons") and _0x8624.Buttons:FindFirstChild("BuyChickens") and _0x8624.Buttons.BuyChickens:FindFirstChild("Buy5")
if _0xFB40 and _0xC82B and firetouchinterest then
for _, obj in ipairs(_0xC82B:GetChildren()) do
if not AutoBuy5 then break end
if obj:IsA("BasePart") then
pcall(function()
firetouchinterest(_0xFB40, obj, 0)
task.wait()
firetouchinterest(_0xFB40, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0xA646 = {"Buy Chickens",
5
}
_0xB321:InvokeServer(unpack(_0xA646))
end)
task.wait(0.1)
end
end
function autoBuy25()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
local _0xB321 = game:GetService("ReplicatedStorage"):WaitForChild("Paper"):WaitForChild("Remotes"):WaitForChild("__remotefunction")
while AutoBuy25 do
local _0x581F = _0xDB34.LocalPlayer
local _0x128F = _0x581F and _0x581F.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0xC82B = _0x8624 and _0x8624:FindFirstChild("Buttons") and _0x8624.Buttons:FindFirstChild("BuyChickens") and _0x8624.Buttons.BuyChickens:FindFirstChild("Buy25")
if _0xFB40 and _0xC82B and firetouchinterest then
for _, obj in ipairs(_0xC82B:GetChildren()) do
if not AutoBuy25 then break end
if obj:IsA("BasePart") then
pcall(function()
firetouchinterest(_0xFB40, obj, 0)
task.wait()
firetouchinterest(_0xFB40, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0xA646 = {"Buy Chickens",
25
}
_0xB321:InvokeServer(unpack(_0xA646))
end)
task.wait(0.1)
end
end
function autoBuy100()
local _0xDB34 = game:GetService("Players")
local _0xFDD2 = workspace:WaitForChild("Plots")
local _0xB321 = game:GetService("ReplicatedStorage"):WaitForChild("Paper"):WaitForChild("Remotes"):WaitForChild("__remotefunction")
while AutoBuy100 do
local _0x581F = _0xDB34.LocalPlayer
local _0x128F = _0x581F and _0x581F.Character
local _0xFB40 = _0x128F and _0x128F:FindFirstChild("HumanoidRootPart")
local _0x8624 = _0x128F and _0xFDD2:FindFirstChild(_0x128F.Name)
local _0xC82B = _0x8624 and _0x8624:FindFirstChild("Buttons") and _0x8624.Buttons:FindFirstChild("BuyChickens") and _0x8624.Buttons.BuyChickens:FindFirstChild("Buy100")
if _0xFB40 and _0xC82B and firetouchinterest then
for _, obj in ipairs(_0xC82B:GetChildren()) do
if not AutoBuy100 then break end
if obj:IsA("BasePart") then
pcall(function()
firetouchinterest(_0xFB40, obj, 0)
task.wait()
firetouchinterest(_0xFB40, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0xA646 = {"Buy Chickens",
100
}
_0xB321:InvokeServer(unpack(_0xA646))
end)
task.wait(0.1)
end
end
local _0xEC8E = _0x88F5:Section({
Title ="Buy Chickens"})
_0xEC8E:Toggle({
Title ="Auto Buy 1",
Callback = function(state)
AutoBuy1 = state
if AutoBuy1 then task.spawn(autoBuy1) end
end
})
_0xEC8E:Toggle({
Title ="Auto Buy 5",
Callback = function(state)
AutoBuy5 = state
if AutoBuy5 then task.spawn(autoBuy5) end
end
})
_0xEC8E:Toggle({
Title ="Auto Buy 25",
Callback = function(state)
AutoBuy25 = state
if AutoBuy25 then task.spawn(autoBuy25) end
end
})
_0xEC8E:Toggle({
Title ="Auto Buy 100",
Callback = function(state)
AutoBuy100 = state
if AutoBuy100 then task.spawn(autoBuy100) end
end
})
local _0xEC8E = _0x88F5:Section({
Title ="Auto"})
local _0x5E43 = _0xEC8E:Toggle({
Title ="Auto Collect Egg",
Callback = function(state)
AutoCollect = state
if AutoCollect then task.spawn(autoCollect) end
end
})
local _0x119C = _0x88F5:Toggle({
Title ="Auto Upgrade",
Callback = function(state)
AutoUpgrade = state
if AutoUpgrade then task.spawn(autoUpgrade) end
end
})
local _0x26C3 = _0xEC8E:Toggle({
Title ="Auto Merge Chickens",
Callback = function(state)
AutoMergeChickens = state
if AutoMergeChickens then task.spawn(autoMergeChickens) end
end
})
local _0xE9AB = _0xEC8E:Toggle({
Title ="Auto Collect Money",
Callback = function(state)
AutoCollectMoney = state
if AutoCollectMoney then task.spawn(autoCollectMoney) end
end
})
local _0xBD33 = _0xEC8E:Toggle({
Title ="Auto Deposit",
Callback = function(state)
AutoDeposit = state
if AutoDeposit then task.spawn(autoDeposit) end
end
})
  end
