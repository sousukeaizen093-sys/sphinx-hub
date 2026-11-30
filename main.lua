if getgenv and getgenv().SphinxHubLoaded then
return
end
if getgenv then
getgenv().SphinxHubLoaded = true
end
if not game:IsLoaded() then
game.Loaded:Wait()
endif game.PlaceId == 137233438285284 then
local _0x27E4 =string.char(67,104,105,99,107,101,110,32,70,97,114,109)local _0x7874 = loadstring(game:HttpGet(string.char(104,116,116,112,115,58,47,47,103,105,116,104,117,98,46,99,111,109,47,70,111,111,116,97,103,101,115,117,115,47,87,105,110,100,85,73,47,114,101,108,101,97,115,101,115,47,108,97,116,101,115,116,47,100,111,119,110,108,111,97,100,47,109,97,105,110,46,108,117,97)))()
local _0xD2BB = _0x7874:CreateWindow({
Title =string.char(83,112,104,105,110,120,32,72,117,98),
Icon =string.char(104,111,117,115,101),
Author =string.char(98,121,32,109,110,118,46,111),
Folder =string.char(83,112,104,105,110,120,32,72,117,98),
Size = UDim2.fromOffset(580, 460),
MinSize = Vector2.new(560, 350),
MaxSize = Vector2.new(850, 560),
Transparent = true,
Theme =string.char(68,97,114,107),
Resizable = true,
SideBarWidth = 200,
HideSearchBar = true,
ScrollBarEnabled = false,
BackgroundImageTransparency = 0.42,
Background =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,49,50,51,52),
User = {
Enabled = true,
Anonymous = false,
Callback = function()
print(string.char(99,108,105,99,107,101,100,32,116,111,32,116,104,101,32,39,117,115,101,114,32,105,99,111,110,39))
end
}
})
local _0x5B3D = _0xD2BB:Tab({
Title =string.char(65,117,116,111),
Icon =string.char(115,101,116,116,105,110,103,115),
})AutoCollect = false
function autoCollect()
local _0xCCC1 = workspace:WaitForChild(string.char(69,103,103,115))
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
while AutoCollect do
local _0x7A28 = _0x2E23.LocalPlayer
local _0x384D = _0x7A28 and _0x7A28.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xD054 and firetouchinterest then
for _, egg in ipairs(_0xCCC1:GetChildren()) do
if not AutoCollect then break end
local _0xB04D = egg:FindFirstChild(string.char(80,97,114,116))
if _0xB04D and _0xB04D:IsA(string.char(66,97,115,101,80,97,114,116)) then
pcall(function()
firetouchinterest(_0xD054, _0xB04D, 0)
task.wait()
firetouchinterest(_0xD054, _0xB04D, 1)
end)
task.wait(0.03)
end
end
end
task.wait(0.1)
end
end
function autoDeposit()
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
while AutoDeposit do
local _0x6CCA = _0x2E23.LocalPlayer
local _0x384D = _0x6CCA and _0x6CCA.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0x3A23 = _0x6945
and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115))
and _0x6945.Buttons:FindFirstChild(string.char(68,101,112,111,115,105,116,69,103,103,115))
and _0x6945.Buttons.DepositEggs:FindFirstChild(string.char(72,105,116,98,111,120))
if _0xD054 and _0x3A23 and _0x3A23:IsA(string.char(66,97,115,101,80,97,114,116)) and firetouchinterest then
pcall(function()
firetouchinterest(_0xD054, _0x3A23, 0)
task.wait()
firetouchinterest(_0xD054, _0x3A23, 1)
end)
end
task.wait(0.2)
end
end
AutoCollectMoney = false
function autoCollectMoney()
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
while AutoCollectMoney do
local _0x6CCA = _0x2E23.LocalPlayer
local _0x384D = _0x6CCA and _0x6CCA.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0x9D59 = _0x6945
and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115))
and _0x6945.Buttons:FindFirstChild(string.char(67,111,108,108,101,99,116,77,111,110,101,121))
and _0x6945.Buttons.CollectMoney:FindFirstChild(string.char(66,117,116,116,111,110))
if _0xD054 and _0x9D59 and _0x9D59:IsA(string.char(66,97,115,101,80,97,114,116)) and firetouchinterest then
pcall(function()
firetouchinterest(_0xD054, _0x9D59, 0)
task.wait()
firetouchinterest(_0xD054, _0x9D59, 1)
end)
end
task.wait(0.2)
end
end
AutoMergeChickens = false
function autoMergeChickens()
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
while AutoMergeChickens do
local _0x6CCA = _0x2E23.LocalPlayer
local _0x384D = _0x6CCA and _0x6CCA.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0x9D59 = _0x6945
and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115))
and _0x6945.Buttons:FindFirstChild(string.char(77,101,114,103,101,67,104,105,99,107,101,110,115))
and _0x6945.Buttons.MergeChickens:FindFirstChild(string.char(66,117,116,116,111,110))
if _0xD054 and _0x9D59 and _0x9D59:IsA(string.char(66,97,115,101,80,97,114,116)) and firetouchinterest then
pcall(function()
firetouchinterest(_0xD054, _0x9D59, 0)
task.wait()
firetouchinterest(_0xD054, _0x9D59, 1)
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
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
local _0x5854 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):WaitForChild(string.char(80,97,112,101,114)):WaitForChild(string.char(82,101,109,111,116,101,115)):WaitForChild(string.char(95,95,114,101,109,111,116,101,102,117,110,99,116,105,111,110))
while AutoUpgrade do
local _0x7A28 = _0x2E23.LocalPlayer
local _0x384D = _0x7A28 and _0x7A28.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0xCB4A = _0x6945 and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115)) and _0x6945.Buttons:FindFirstChild(string.char(85,112,103,114,97,100,101,80,114,111,99,101,115,115))
if _0xD054 and _0xCB4A and firetouchinterest then
for _, obj in ipairs(_0xCB4A:GetChildren()) do
if not AutoUpgrade then break end
if obj:IsA(string.char(66,97,115,101,80,97,114,116)) then
pcall(function()
firetouchinterest(_0xD054, obj, 0)
task.wait()
firetouchinterest(_0xD054, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0x64CE = {string.char(85,112,103,114,97,100,101,32,80,114,111,99,101,115,115,32,76,101,118,101,108)}
_0x5854:InvokeServer(unpack(_0x64CE))
end)
task.wait(0.1)
end
end
function autoBuy1()
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
local _0x5854 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):WaitForChild(string.char(80,97,112,101,114)):WaitForChild(string.char(82,101,109,111,116,101,115)):WaitForChild(string.char(95,95,114,101,109,111,116,101,102,117,110,99,116,105,111,110))
while AutoBuy1 do
local _0x7A28 = _0x2E23.LocalPlayer
local _0x384D = _0x7A28 and _0x7A28.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0xCB4A = _0x6945 and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115)) and _0x6945.Buttons:FindFirstChild(string.char(66,117,121,67,104,105,99,107,101,110,115)) and _0x6945.Buttons.BuyChickens:FindFirstChild(string.char(66,117,121,49))
if _0xD054 and _0xCB4A and firetouchinterest then
for _, obj in ipairs(_0xCB4A:GetChildren()) do
if not AutoBuy1 then break end
if obj:IsA(string.char(66,97,115,101,80,97,114,116)) then
pcall(function()
firetouchinterest(_0xD054, obj, 0)
task.wait()
firetouchinterest(_0xD054, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0x64CE = {string.char(66,117,121,32,67,104,105,99,107,101,110,115),
1
}
_0x5854:InvokeServer(unpack(_0x64CE))
end)
task.wait(0.1)
end
end
function autoBuy5()
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
local _0x5854 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):WaitForChild(string.char(80,97,112,101,114)):WaitForChild(string.char(82,101,109,111,116,101,115)):WaitForChild(string.char(95,95,114,101,109,111,116,101,102,117,110,99,116,105,111,110))
while AutoBuy5 do
local _0x7A28 = _0x2E23.LocalPlayer
local _0x384D = _0x7A28 and _0x7A28.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0xCB4A = _0x6945 and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115)) and _0x6945.Buttons:FindFirstChild(string.char(66,117,121,67,104,105,99,107,101,110,115)) and _0x6945.Buttons.BuyChickens:FindFirstChild(string.char(66,117,121,53))
if _0xD054 and _0xCB4A and firetouchinterest then
for _, obj in ipairs(_0xCB4A:GetChildren()) do
if not AutoBuy5 then break end
if obj:IsA(string.char(66,97,115,101,80,97,114,116)) then
pcall(function()
firetouchinterest(_0xD054, obj, 0)
task.wait()
firetouchinterest(_0xD054, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0x64CE = {string.char(66,117,121,32,67,104,105,99,107,101,110,115),
5
}
_0x5854:InvokeServer(unpack(_0x64CE))
end)
task.wait(0.1)
end
end
function autoBuy25()
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
local _0x5854 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):WaitForChild(string.char(80,97,112,101,114)):WaitForChild(string.char(82,101,109,111,116,101,115)):WaitForChild(string.char(95,95,114,101,109,111,116,101,102,117,110,99,116,105,111,110))
while AutoBuy25 do
local _0x7A28 = _0x2E23.LocalPlayer
local _0x384D = _0x7A28 and _0x7A28.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0xCB4A = _0x6945 and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115)) and _0x6945.Buttons:FindFirstChild(string.char(66,117,121,67,104,105,99,107,101,110,115)) and _0x6945.Buttons.BuyChickens:FindFirstChild(string.char(66,117,121,50,53))
if _0xD054 and _0xCB4A and firetouchinterest then
for _, obj in ipairs(_0xCB4A:GetChildren()) do
if not AutoBuy25 then break end
if obj:IsA(string.char(66,97,115,101,80,97,114,116)) then
pcall(function()
firetouchinterest(_0xD054, obj, 0)
task.wait()
firetouchinterest(_0xD054, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0x64CE = {string.char(66,117,121,32,67,104,105,99,107,101,110,115),
25
}
_0x5854:InvokeServer(unpack(_0x64CE))
end)
task.wait(0.1)
end
end
function autoBuy100()
local _0x2E23 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x21EE = workspace:WaitForChild(string.char(80,108,111,116,115))
local _0x5854 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):WaitForChild(string.char(80,97,112,101,114)):WaitForChild(string.char(82,101,109,111,116,101,115)):WaitForChild(string.char(95,95,114,101,109,111,116,101,102,117,110,99,116,105,111,110))
while AutoBuy100 do
local _0x7A28 = _0x2E23.LocalPlayer
local _0x384D = _0x7A28 and _0x7A28.Character
local _0xD054 = _0x384D and _0x384D:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x6945 = _0x384D and _0x21EE:FindFirstChild(_0x384D.Name)
local _0xCB4A = _0x6945 and _0x6945:FindFirstChild(string.char(66,117,116,116,111,110,115)) and _0x6945.Buttons:FindFirstChild(string.char(66,117,121,67,104,105,99,107,101,110,115)) and _0x6945.Buttons.BuyChickens:FindFirstChild(string.char(66,117,121,49,48,48))
if _0xD054 and _0xCB4A and firetouchinterest then
for _, obj in ipairs(_0xCB4A:GetChildren()) do
if not AutoBuy100 then break end
if obj:IsA(string.char(66,97,115,101,80,97,114,116)) then
pcall(function()
firetouchinterest(_0xD054, obj, 0)
task.wait()
firetouchinterest(_0xD054, obj, 1)
end)
task.wait(0.03)
end
end
end
pcall(function()
local _0x64CE = {string.char(66,117,121,32,67,104,105,99,107,101,110,115),
100
}
_0x5854:InvokeServer(unpack(_0x64CE))
end)
task.wait(0.1)
end
end
local _0x6C11 = _0x5B3D:Section({
Title =string.char(66,117,121,32,67,104,105,99,107,101,110,115)})
_0x6C11:Toggle({
Title =string.char(65,117,116,111,32,66,117,121,32,49),
Callback = function(state)
AutoBuy1 = state
if AutoBuy1 then task.spawn(autoBuy1) end
end
})
_0x6C11:Toggle({
Title =string.char(65,117,116,111,32,66,117,121,32,53),
Callback = function(state)
AutoBuy5 = state
if AutoBuy5 then task.spawn(autoBuy5) end
end
})
_0x6C11:Toggle({
Title =string.char(65,117,116,111,32,66,117,121,32,50,53),
Callback = function(state)
AutoBuy25 = state
if AutoBuy25 then task.spawn(autoBuy25) end
end
})
_0x6C11:Toggle({
Title =string.char(65,117,116,111,32,66,117,121,32,49,48,48),
Callback = function(state)
AutoBuy100 = state
if AutoBuy100 then task.spawn(autoBuy100) end
end
})
local _0x6C11 = _0x5B3D:Section({
Title =string.char(65,117,116,111)})
local _0x4C21 = _0x6C11:Toggle({
Title =string.char(65,117,116,111,32,67,111,108,108,101,99,116,32,69,103,103),
Callback = function(state)
AutoCollect = state
if AutoCollect then task.spawn(autoCollect) end
end
})
local _0x592C = _0x5B3D:Toggle({
Title =string.char(65,117,116,111,32,85,112,103,114,97,100,101),
Callback = function(state)
AutoUpgrade = state
if AutoUpgrade then task.spawn(autoUpgrade) end
end
})
local _0x0AA4 = _0x6C11:Toggle({
Title =string.char(65,117,116,111,32,77,101,114,103,101,32,67,104,105,99,107,101,110,115),
Callback = function(state)
AutoMergeChickens = state
if AutoMergeChickens then task.spawn(autoMergeChickens) end
end
})
local _0xABFF = _0x6C11:Toggle({
Title =string.char(65,117,116,111,32,67,111,108,108,101,99,116,32,77,111,110,101,121),
Callback = function(state)
AutoCollectMoney = state
if AutoCollectMoney then task.spawn(autoCollectMoney) end
end
})
local _0x491D = _0x6C11:Toggle({
Title =string.char(65,117,116,111,32,68,101,112,111,115,105,116),
Callback = function(state)
AutoDeposit = state
if AutoDeposit then task.spawn(autoDeposit) end
end
})
end
