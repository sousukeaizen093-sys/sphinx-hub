if getgenv and getgenv().__SPHINX_HUB_LOADED then
	return
end
if getgenv then
	getgenv().__SPHINX_HUB_LOADED = true
end

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local DiscordInvite = "https://discord.gg/EQm5YhN2b"
local LogoURL = "https://i.imgur.com/wjtcxlk.png"
local FallbackAssetId = "rbxassetid://1234567890"

local KeyDatabase = {
	Free = {
		"free_key_1",
	},
	Premium = {
		"premium_key_1",
	},
}

-- Pemetaan warna role
local RoleCategories = {
	Citizen = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },
	Detective = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },
	Doctor = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },
	Vigilante = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },
	Detainer = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },
	Judge = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },
	Suppressor = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },
	Janitor = { Group = "Town", Color = Color3.fromRGB(75, 155, 255) },

	Mafia = { Group = "Mafia", Color = Color3.fromRGB(235, 65, 65) },
	Witch = { Group = "Mafia", Color = Color3.fromRGB(235, 65, 65) },

	Harbinger = { Group = "Neutral", Color = Color3.fromRGB(245, 200, 50) },
	Mirage = { Group = "Neutral", Color = Color3.fromRGB(245, 200, 50) },
	Poisoner = { Group = "Neutral", Color = Color3.fromRGB(245, 200, 50) },
	Saboteur = { Group = "Neutral", Color = Color3.fromRGB(245, 200, 50) },

	Jester = { Group = "Grey", Color = Color3.fromRGB(175, 180, 190) },
	Bodyguard = { Group = "Grey", Color = Color3.fromRGB(175, 180, 190) },
}

local ColorblindPalette = {
	Town = Color3.fromRGB(0, 114, 178),
	Mafia = Color3.fromRGB(213, 94, 0),
	Neutral = Color3.fromRGB(240, 228, 66),
	Grey = Color3.fromRGB(204, 121, 167),
	Unknown = Color3.fromRGB(220, 220, 220),
}

local State = {
	Tier = "none",
	Verified = false,
	Built = false,
	Window = nil,
	ESPEnabled = false,
	ColorblindEnabled = false,
	FullBrightEnabled = false,
	KnownRoles = {},
	ESPVisuals = {},
	Connections = {},
}

local function resolveLogoAsset(url: string, fallback: string): string
	local getAssetFn = getcustomasset or getsynasset
	if typeof(getAssetFn) ~= "function" or typeof(writefile) ~= "function" then
		return fallback
	end

	local ok, imageBytes = pcall(function()
		return game:HttpGet(url)
	end)

	if not ok or type(imageBytes) ~= "string" or #imageBytes < 100 then
		return fallback
	end

	local prefix = string.sub(imageBytes, 1, 128)
	if string.find(prefix, "<!DOCTYPE html>", 1, true) or string.find(prefix, "<html", 1, true) then
		return fallback
	end

	local tempFileName = "sphinx_logo_" .. HttpService:GenerateGUID(false) .. ".png"
	local writeOk = pcall(function()
		writefile(tempFileName, imageBytes)
	end)

	if not writeOk then
		return fallback
	end

	local assetOk, customAsset = pcall(function()
		return getAssetFn(tempFileName)
	end)

	task.defer(function()
		if typeof(delfile) == "function" then
			task.wait(3)
			pcall(delfile, tempFileName)
		end
	end)

	if assetOk and type(customAsset) == "string" and customAsset ~= "" then
		return customAsset
	end

	return fallback
end

local function trackConn(key, conn)
	if State.Connections[key] then
		pcall(function()
			State.Connections[key]:Disconnect()
		end)
	end
	State.Connections[key] = conn
end

local function clearESPVisualsForPlayer(plr)
	local entry = State.ESPVisuals[plr]
	if entry then
		if entry.Highlight then
			pcall(function()
				entry.Highlight:Destroy()
			end)
		end
		if entry.Billboard then
			pcall(function()
				entry.Billboard:Destroy()
			end)
		end
		State.ESPVisuals[plr] = nil
	end
end

local function clearAllESPVisuals()
	for plr in pairs(State.ESPVisuals) do
		clearESPVisualsForPlayer(plr)
	end
end

local function disconnectAll()
	for key, conn in pairs(State.Connections) do
		if conn then
			pcall(function()
				conn:Disconnect()
			end)
		end
		State.Connections[key] = nil
	end
	clearAllESPVisuals()
end

local function resetState()
	State.Tier = "none"
	State.Verified = false
	State.ESPEnabled = false
	State.ColorblindEnabled = false
	State.FullBrightEnabled = false
	table.clear(State.KnownRoles)
	disconnectAll()
end

local function clearSessionGuard()
	resetState()
	if getgenv then
		pcall(function()
			getgenv().__SPHINX_HUB_LOADED = nil
		end)
	end
end

local function copyDiscordLink()
	local clipboardFn = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set)
	if typeof(clipboardFn) == "function" then
		pcall(clipboardFn, DiscordInvite)
	end
end

Players.PlayerRemoving:Connect(function(player)
	if player == LocalPlayer then
		clearSessionGuard()
	else
		State.KnownRoles[player] = nil
		clearESPVisualsForPlayer(player)
	end
end)

local okLoad, WindUI = pcall(function()
	return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
end)

if not okLoad or not WindUI then
	clearSessionGuard()
	return
end

local ResolvedLogo = resolveLogoAsset(LogoURL, FallbackAssetId)

local function notifySafe(opts)
	if WindUI and typeof(WindUI.Notify) == "function" then
		pcall(WindUI.Notify, WindUI, opts)
	end
end

local function registerRoleFromPayload(payload)
	if typeof(payload) == "string" then
		local trimmed = string.match(payload, "^%s*(.-)%s*$")
		if trimmed and trimmed ~= "" then
			State.KnownRoles[LocalPlayer] = trimmed
		end
	elseif typeof(payload) == "table" then
		for k, v in pairs(payload) do
			if typeof(k) == "Instance" and k:IsA("Player") and typeof(v) == "string" then
				State.KnownRoles[k] = v
			elseif typeof(v) == "string" and RoleCategories[v] then
				State.KnownRoles[LocalPlayer] = v
			end
		end
	end
end

local function applyFullBrightStep()
	if not State.FullBrightEnabled then
		return
	end

	pcall(function()
		Lighting.Brightness = 2.5
		Lighting.ClockTime = 14
		Lighting.FogEnd = 100000
		Lighting.GlobalShadows = false
		Lighting.Ambient = Color3.fromRGB(200, 200, 200)
		Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("ColorCorrectionEffect") then
				child.Brightness = 0
				child.Contrast = 0
				child.TintColor = Color3.fromRGB(255, 255, 255)
			elseif child:IsA("Atmosphere") then
				child.Density = 0
				child.Haze = 0
			end
		end
	end)

	pcall(function()
		local serviceNetworks = ReplicatedStorage:FindFirstChild("ServiceNetworks")
		local flashlightService = serviceNetworks and serviceNetworks:FindFirstChild("flashlightService")
		local disabledRemote = flashlightService and flashlightService:FindFirstChild("flashlightsDisabled")
		if disabledRemote and typeof(getcallbackvalue) == "function" then
			local cb = getcallbackvalue(disabledRemote, "OnClientInvoke")
			if typeof(cb) == "function" then
				pcall(cb, false)
			end
		end
	end)
end

local function hookServiceNetworks()
	pcall(function()
		local serviceNetworks = ReplicatedStorage:FindFirstChild("ServiceNetworks")
		if not serviceNetworks then
			return
		end

		local roleService = serviceNetworks:FindFirstChild("roleService")
		local roleRemote = roleService and roleService:FindFirstChild("role")
		if roleRemote and typeof(getcallbackvalue) == "function" then
			local existingCb = getcallbackvalue(roleRemote, "OnClientInvoke")
			if typeof(existingCb) == "function" and roleRemote:IsA("RemoteFunction") then
				roleRemote.OnClientInvoke = function(...)
					local args = { ... }
					registerRoleFromPayload(args[1])
					return existingCb(...)
				end
			end
		end

		local flashlightService = serviceNetworks:FindFirstChild("flashlightService")
		local disabledRemote = flashlightService and flashlightService:FindFirstChild("flashlightsDisabled")
		if disabledRemote and typeof(getcallbackvalue) == "function" then
			local existingFlashCb = getcallbackvalue(disabledRemote, "OnClientInvoke")
			if typeof(existingFlashCb) == "function" and disabledRemote:IsA("RemoteFunction") then
				disabledRemote.OnClientInvoke = function(...)
					local args = { ... }
					if State.FullBrightEnabled and args[1] == true then
						return existingFlashCb(false)
					end
					return existingFlashCb(...)
				end
			end
		end
	end)
end

local function getPlayerDisplayInfo(plr)
	local roleName = State.KnownRoles[plr]
	local info = roleName and RoleCategories[roleName]
	local group = info and info.Group or "Unknown"
	local color

	if State.ColorblindEnabled then
		color = ColorblindPalette[group] or ColorblindPalette.Unknown
	else
		color = info and info.Color or Color3.fromRGB(220, 220, 220)
	end

	local labelText
	if roleName then
		labelText = string.format("%s [%s - %s]", plr.DisplayName, roleName, group)
	else
		labelText = string.format("%s [Role: ?]", plr.DisplayName)
	end

	return labelText, color
end

local function refreshPlayerESP(plr)
	if plr == LocalPlayer or not State.ESPEnabled then
		clearESPVisualsForPlayer(plr)
		return
	end

	local char = plr.Character
	local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head"))
	if not char or not root then
		clearESPVisualsForPlayer(plr)
		return
	end

	local labelText, color = getPlayerDisplayInfo(plr)
	local entry = State.ESPVisuals[plr]

	if not entry then
		local hl = Instance.new("Highlight")
		hl.Name = "SphinxHL"
		hl.FillTransparency = 0.55
		hl.OutlineTransparency = 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Adornee = char
		hl.Parent = char

		local bb = Instance.new("BillboardGui")
		bb.Name = "SphinxTag"
		bb.Size = UDim2.fromOffset(180, 32)
		bb.StudsOffset = Vector3.new(0, 3.2, 0)
		bb.AlwaysOnTop = true
		bb.Adornee = root
		bb.Parent = root

		local tl = Instance.new("TextLabel")
		tl.Size = UDim2.fromScale(1, 1)
		tl.BackgroundTransparency = 0.35
		tl.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
		tl.TextScaled = true
		tl.Font = Enum.Font.GothamBold
		tl.Parent = bb

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = tl

		entry = {
			Highlight = hl,
			Billboard = bb,
			Label = tl,
		}
		State.ESPVisuals[plr] = entry
	end

	pcall(function()
		entry.Highlight.Adornee = char
		entry.Highlight.FillColor = color
		entry.Highlight.OutlineColor = color
		entry.Billboard.Adornee = root
		entry.Label.Text = labelText
		entry.Label.TextColor3 = color
	end)
end

local function updateAllESP()
	if not State.ESPEnabled then
		clearAllESPVisuals()
		return
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		refreshPlayerESP(plr)
	end
end

local function setESPEnabled(enabled)
	State.ESPEnabled = enabled
	if enabled then
		hookServiceNetworks()
		updateAllESP()
		trackConn("ESP_LOOP", RunService.Heartbeat:Connect(function()
			if State.ESPEnabled then
				updateAllESP()
			end
		end))
	else
		if State.Connections.ESP_LOOP then
			pcall(function()
				State.Connections.ESP_LOOP:Disconnect()
			end)
			State.Connections.ESP_LOOP = nil
		end
		clearAllESPVisuals()
	end
end

local function setFullBrightEnabled(enabled)
	State.FullBrightEnabled = enabled
	if enabled then
		hookServiceNetworks()
		applyFullBrightStep()
		trackConn("FULLBRIGHT_LOOP", RunService.RenderStepped:Connect(function()
			if State.FullBrightEnabled then
				applyFullBrightStep()
			end
		end))
	else
		if State.Connections.FULLBRIGHT_LOOP then
			pcall(function()
				State.Connections.FULLBRIGHT_LOOP:Disconnect()
			end)
			State.Connections.FULLBRIGHT_LOOP = nil
		end
	end
end

local function doRejoin()
	pcall(function()
		TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
	end)
end

local function doServerHop()
	task.spawn(function()
		local cursor = ""
		local bestServerId = nil
		local lowestPlayers = math.huge

		for _ = 1, 3 do
			local url = string.format(
				"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100%s",
				game.PlaceId,
				cursor ~= "" and ("&cursor=" .. cursor) or ""
			)
			local ok, raw = pcall(function()
				return game:HttpGet(url)
			end)
			if not ok or not raw then
				break
			end
			local decodedOk, data = pcall(function()
				return HttpService:JSONDecode(raw)
			end)
			if not decodedOk or type(data) ~= "table" or type(data.data) ~= "table" then
				break
			end

			for _, srv in ipairs(data.data) do
				if type(srv) == "table" and srv.id ~= game.JobId and type(srv.playing) == "number" and type(srv.maxPlayers) == "number" then
					if srv.playing < srv.maxPlayers and srv.playing < lowestPlayers then
						lowestPlayers = srv.playing
						bestServerId = srv.id
					end
				end
			end

			if data.nextPageCursor then
				cursor = data.nextPageCursor
			else
				break
			end
		end

		if bestServerId then
			pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, bestServerId, LocalPlayer)
			end)
		else
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		end
	end)
end

local function addTab(container, opts)
	if container and typeof(container.Tab) == "function" then
		return container:Tab(opts)
	end
	return State.Window:Tab(opts)
end

local function buildHubTabs(win, notifyFn)
	if State.Built or not win or not State.Verified then
		return
	end
	State.Built = true

	local isPremium = (State.Tier == "premium")

	-- Tab Section: ESP
	local ESPTabSection = win:Section({
		Title = "ESP",
		Icon = "eye",
		Opened = true,
	})

	local ESPTab = addTab(ESPTabSection, {
		Title = "Mafia ESP",
		Icon = "eye",
	})

	ESPTab:Tag({
		Title = "V2.5.1",
		Icon = "star",
		Color = Color3.fromRGB(120, 200, 140),
	})

	ESPTab:Section({
		Title = "ESP & Visuals",
		Desc = "Toggle features below to activate",
		Icon = "settings",
		IconColor = Color3.fromRGB(100, 100, 255),
		TextSize = 19,
		TextXAlignment = "Left",
		Box = false,
		BoxBorder = false,
		Opened = true,
		FontWeight = Enum.FontWeight.SemiBold,
		DescFontWeight = Enum.FontWeight.Medium,
		TextTransparency = 0.05,
		DescTextTransparency = 0.4,
	})

	local ESPToggle = ESPTab:Toggle({
		Title = "ESP + Role Viewer",
		Desc = "Highlight players and view roles",
		Icon = "power",
		Value = false,
		Type = "Toggle",
		Locked = false,
		Flag = "esp_role_toggle",
		Callback = function(state)
			print("ESP + Role Viewer:", state)
			setESPEnabled(state)
		end,
	})

	local ColorblindToggle = ESPTab:Toggle({
		Title = "Colorblind ESP",
		Desc = "High-contrast colors for colorblind players",
		Icon = "power",
		Value = false,
		Type = "Toggle",
		Locked = false,
		Flag = "colorblind_esp_toggle",
		Callback = function(state)
			print("Colorblind ESP:", state)
			State.ColorblindEnabled = state
			if State.ESPEnabled then
				updateAllESP()
			end
		end,
	})

	local FullBrightToggle = ESPTab:Toggle({
		Title = "Full Bright",
		Desc = "Disable darkness when killed",
		Icon = "power",
		Value = false,
		Type = "Toggle",
		Locked = false,
		Flag = "full_bright_toggle",
		Callback = function(state)
			print("Full Bright:", state)
			setFullBrightEnabled(state)
		end,
	})

	-- Tab Section: Server
	local ServerTabSection = win:Section({
		Title = "Server",
		Icon = "server",
		Opened = true,
	})

	local ServerTab = addTab(ServerTabSection, {
		Title = "Server Hop & Rejoin",
		Icon = "server",
	})

	ServerTab:Tag({
		Title = "Premium",
		Icon = "star",
		Color = Color3.fromRGB(255, 200, 0),
	})

	ServerTab:Section({
		Title = "Server Actions",
		Desc = "Click buttons below to run server actions",
		Icon = "settings",
		IconColor = Color3.fromRGB(100, 100, 255),
		TextSize = 19,
		TextXAlignment = "Left",
		Box = false,
		BoxBorder = false,
		Opened = true,
		FontWeight = Enum.FontWeight.SemiBold,
		DescFontWeight = Enum.FontWeight.Medium,
		TextTransparency = 0.05,
		DescTextTransparency = 0.4,
	})

	local ServerHopButton = ServerTab:Button({
		Title = "Click Me",
		Desc = "Server Hop",
		Icon = "mouse-pointer-click",
		IconAlign = "Right",
		IconColor = Color3.fromHex("#30ff6a"),
		Color = Color3.fromRGB(100, 100, 255),
		Locked = not isPremium,
		LockedTitle = "Premium Only",
		Justify = "Between",
		Flag = "server_hop_button",
		Callback = function()
			print("Clicked Server Hop!")
			if not isPremium then
				notifySafe({
					Title = "Premium Only",
					Content = "Server Hop requires a Premium key.",
					Icon = "lock",
					Duration = 3,
				})
				return
			end
			doServerHop()
		end,
	})

	local RejoinButton = ServerTab:Button({
		Title = "Click Me",
		Desc = "Rejoin Server",
		Icon = "mouse-pointer-click",
		IconAlign = "Right",
		IconColor = Color3.fromHex("#30ff6a"),
		Color = Color3.fromRGB(100, 100, 255),
		Locked = not isPremium,
		LockedTitle = "Premium Only",
		Justify = "Between",
		Flag = "rejoin_button",
		Callback = function()
			print("Clicked Rejoin!")
			if not isPremium then
				notifySafe({
					Title = "Premium Only",
					Content = "Rejoin requires a Premium key.",
					Icon = "lock",
					Duration = 3,
				})
				return
			end
			doRejoin()
		end,
	})

	-- Tab Section: Info
	local InfoTabSection = win:Section({
		Title = "Info",
		Icon = "info",
		Opened = true,
	})

	local InfoTab = addTab(InfoTabSection, {
		Title = "Hub Info",
		Icon = "info",
	})

	InfoTab:Section({
		Title = "Session & Discord",
		Desc = "Current tier: " .. string.upper(State.Tier),
		Icon = "settings",
		IconColor = Color3.fromRGB(100, 100, 255),
		TextSize = 19,
		TextXAlignment = "Left",
		Box = false,
		BoxBorder = false,
		Opened = true,
		FontWeight = Enum.FontWeight.SemiBold,
		DescFontWeight = Enum.FontWeight.Medium,
		TextTransparency = 0.05,
		DescTextTransparency = 0.4,
	})

	local DiscordButton = InfoTab:Button({
		Title = "Click Me",
		Desc = "Copy Discord Invite",
		Icon = "mouse-pointer-click",
		IconAlign = "Right",
		IconColor = Color3.fromHex("#30ff6a"),
		Color = Color3.fromRGB(100, 100, 255),
		Locked = false,
		LockedTitle = "Locked",
		Justify = "Between",
		Flag = "discord_button",
		Callback = function()
			print("Clicked Discord!")
			copyDiscordLink()
			if typeof(notifyFn) == "function" then
				pcall(notifyFn, {
					Title = "Copied",
					Content = "Discord link copied to clipboard.",
					Icon = "check-circle",
					Duration = 3,
				})
			end
		end,
	})

	-- Keep references so unused local warnings never trigger
	local _ = { ESPToggle, ColorblindToggle, FullBrightToggle, ServerHopButton, RejoinButton, DiscordButton }
end

local function validateKeyInput(key)
	if typeof(key) ~= "string" then
		notifySafe({
			Title = "Invalid Key",
			Content = "Key format is invalid.",
			Icon = "x-circle",
			Duration = 3,
		})
		return false
	end

	local cleaned = string.match(key, "^%s*(.-)%s*$") or ""

	if table.find(KeyDatabase.Premium, cleaned) ~= nil then
		State.Tier = "premium"
		State.Verified = true
		copyDiscordLink()
		notifySafe({
			Title = "Success",
			Content = "Premium key verified! Discord invite copied.",
			Icon = "check-circle",
			Duration = 3,
		})
		task.defer(function()
			buildHubTabs(State.Window, function(o)
				notifySafe(o)
			end)
		end)
		return true
	end

	if table.find(KeyDatabase.Free, cleaned) ~= nil then
		State.Tier = "free"
		State.Verified = true
		copyDiscordLink()
		notifySafe({
			Title = "Success",
			Content = "Free key verified! Discord invite copied.",
			Icon = "check-circle",
			Duration = 3,
		})
		task.defer(function()
			buildHubTabs(State.Window, function(o)
				notifySafe(o)
			end)
		end)
		return true
	end

	resetState()
	notifySafe({
		Title = "Invalid Key",
		Content = "The key you entered is invalid.",
		Icon = "x-circle",
		Duration = 3,
	})
	return false
end

task.spawn(function()
	local okWin, win = pcall(function()
		return WindUI:CreateWindow({
			Title = "Sphinx Hub",
			Icon = ResolvedLogo,
			KeySystem = {
				Title = "Sphinx Hub | Verification",
				Note = "Enter a Free or Premium key to unlock the menu",
				KeyValidator = validateKeyInput,
				SaveKey = false,
				Thumbnail = {
					Image = ResolvedLogo,
					Title = "Sphinx Hub",
				},
			},
		})
	end)

	if okWin and win then
		State.Window = win
	else
		clearSessionGuard()
	end
end)
