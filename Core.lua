local addonName, Artificer = ...;

local L = Artificer.L;

local LDB = LibStub("LibDataBroker-1.1")
local LDBIcon = LibStub("LibDBIcon-1.0")

local build = select(4, GetBuildInfo());

local IsForever = WOW_PROJECT_ID == WOW_PROJECT_CAMELOT;
Artificer.IsForever = IsForever;

Artificer.Widgets = {};

local Defaults = {
	-- example test settings
	--ShowMinimapIcon = true,
	--uiScale = 1.0,
	--logLevel = 2,
	
	-- Widgets
	Widgets = {
		FishReelIn = true,
		ChromieTimeIcon = true,
		HideMacroText = false,
		ArrowKeyEditbox = true,
		OutfitIcon = true,
		ServerNotifications = true,
		BlockGuildInvites = 1,
		PetBattleMapFilter = 1, -- changed from false
		CooldownManagerEnabled = 1, -- changed from false
		PartySync = true,
		HideCraftingResults = false,
		MovableCurrencyTransfer = false,
		AddonCompartmentMover = false,
		CollapseBuffs = false,
		NameplateTargetIndicator = false,
		MinimapRightClick = "outfitsound",
		MinimapSound = true,
		HideTutorials = false,
		PreyBarEnabled = true,
		BlockTrades = true,
		MapAmbience = 25,
		OutfitLinkOnClose = true,
		DamageMeter = 1,
		DamageWipe = 1,
		HideScreenshotText = false,
		ChatTooltipVisibility = 2,
		DeleteConfirm = false,
		BlueprintHider = true,
		CampfireNearby = true,
		AutoCollapseTracker = {
			rested = false,
			mythicplus = false,
			raid = false,
			scenario = false,
			arena = false,
			bg = false,
			petbattle = false,
		},
		FilteredOverlays = {},
		NameplateStatusIndicator = false,
		AccountIgnoresWindow = true,
		LFDBackground = true,
		ProfessionsBook = true,
		BnetToasts = 1,
		ObjectSelectionCircleFilters = {
			self = true,
			friendlyPlayer = true,
			friendlyNPC = true,
			enemyPlayer = true,
			enemyNPC = true,
			pet = true,
			interactable = true,
			attackable = true,
			hideWithUI = true,
		},
		FindYourself = {
			openworld = true,
			bg = true,
			arena = true,
			party = true,
			mythicplus = true,
			raid = true,
			scenario = true,
			housing = true,
			combat = false,
		},
	},

	NameplateTargetPos = {
		point = "RIGHT",
		relativePoint = "LEFT",
		x = 0,
		y = 0,
	},

	NameplateStatusPos = {
		point = "CENTER",
		relativePoint = "CENTER",
		x = 0,
		y = 40,
	},
	NameplateStatusGrowthDir = "CENTER",
	NameplateStatusTypes = {
		connection = true,
		chromie = true,
		group = true,
		guild = true,
		friend = true,
		ignored = true,
		muted = true,
	},
	NameplateStatusColors = {
		connection_away = { r=1, g=1, b=1, a=1, desat = false, },
		connection_dnd = { r=1, g=1, b=1, a=1, desat = false, },
		connection_DCd = { r=1, g=1, b=1, a=1, desat = false, },

		chromie = { r=1, g=1, b=1, a=1, desat = false, },

		group_member = { r=1, g=1, b=0, a=1, desat = false, },
		group_assist = { r=1, g=1, b=0, a=1, desat = false, },
		group_leader = { r=1, g=1, b=0, a=1, desat = false, },

		guild_member = { r=0, g=1, b=0, a=1, desat = false, },

		friend_character = { r=1, g=1, b=1, a=1, desat = false, },
		friend_account = { r=1, g=1, b=1, a=1, desat = false, },
		friend_bnet = { r=1, g=1, b=1, a=1, desat = false, },

		ignored_character = { r=1, g=1, b=1, a=1, desat = false, },
		ignored_account = { r=1, g=1, b=1, a=1, desat = false, },
		ignored_muted = { r=1, g=1, b=1, a=1, desat = false, },
	};
	NameplateStatusSize = 30,

	OutfitSwapSounds = {
		impact = true,
		A = true,
		B = true,
		C = true,
		D = true,
	},

	PreyBar = {
		PreyBarStyle = "statusbar",
		PreyBarPosition = "bottom",
		HideBlizzWidget = true,
		HideBlizzWidgetAlways = false,
		HideInCombat = true,
	},

	ProfessionToasts = {
		enabled = false,
		bgStyle = "mobileicon",
		width = 330,
		height = 50,
		fontSize = 24,
		textColor = { r = .93, g = .76, b = 0, a = 1 },
		bgColor = { r = 1, g = 1, b = 1, a = 1 },
		borderColor = { r = 1, g = 1, b = 1, a = 1 },
		borderDesat = false,
		bgDesat = false,
		showProfBg = true,
		singleLine = false,
		borderStyle = "questtracker",
		playSound = true,
		disabledToasts = {},
		seenSkills = {},
	},
	
	ProfessionsBook = {
		showGearSlots = true,
		autoOpenBook = true,
		showTimer = true,
		iconStyle = "icon",
		hideCustomIcons = false,
		hideDefaultIcons = true,
		Colors = {
			Bg = { r = 0.3, g = 0.15, b = 0.05, a = 0.3, desat = false },
			Name = { r = 0.427, g = 0.22, b = 0, a = 0.8 },
			Rank = { r = 0.427, g = 0.22, b = 0, a = 0.8 },
			Bar = { r = 1, g = 1, b = 1, a = 1, desat = false },
			BarText = { r = 1, g = 1, b = 1, a = 1 },
			BookLeft = { r = 1, g = 1, b = 1, a = 1, desat = false },
			Ribbon = { r = 1, g = 1, b = 1, a = 1, desat = false },
		},
	},
};

Artificer.Defaults = Defaults;

Artificer.CVars = {
	{
		name = "minimapTrackingShowAll",
		settings = "checkbox",
		default = "0",
		label = L["CVar_minimapTrackingShowAll"],
		description = L["CVar_minimapTrackingShowAllTT"],
	},
	{
		name = "weatherDensity",
		settings = "slider",
		default = "2",
		min = "0",
		max = "3",
		label = L["CVar_weatherDensity"],
		description = L["CVar_weatherDensityTT"],
	},
	{
		name = "SkyCloudLOD",
		settings = "slider",
		default = "0",
		min = "0",
		max = "3",
		label = L["CVar_SkyCloudLOD"],
		description = L["CVar_SkyCloudLODTT"],
	},
	{
		name = "AutoPushSpellToActionBar",
		settings = "checkbox",
		default = "1",
		label = L["CVar_AutoPushSpellToActionBar"],
		description = L["CVar_AutoPushSpellToActionBarTT"],
	},
	{
		name = "minimapTrackingClosestOnly",
		settings = "checkbox",
		default = "1",
		label = L["CVar_minimapTrackingClosestOnly"],
		description = L["CVar_minimapTrackingClosestOnlyTT"]
	},
	{
		name = "autoDismount",
		settings = "checkbox",
		default = "1",
		label = L["CVar_autoDismount"],
		description = L["CVar_autoDismountTT"]
	},
	{
		name = "violenceLevel",
		settings = "slider",
		default = "2",
		min = "0",
		max = "5",
		label = L["CVar_violenceLevel"],
		description = L["CVar_violenceLevelTT"],
	},
	{
		name = "groundEffectDensity",
		settings = "slider",
		default = "16",
		min = "16",
		max = "256",
		label = L["CVar_groundEffectDensity"],
		description = L["CVar_groundEffectDensityTT"],
	},
	{
		name = "groundEffectDist",
		settings = "slider",
		default = "70",
		min = "40",
		max = "500",
		label = L["CVar_groundEffectDist"],
		description = L["CVar_groundEffectDistTT"],
	},
	{
		name = "groundEffectFade",
		settings = "slider",
		default = "70",
		min = "5",
		max = "500",
		label = L["CVar_groundEffectFade"],
		description = L["CVar_groundEffectFadeTT"],
	},
	{
		name = "RAIDgroundEffectDensity",
		settings = "slider",
		default = "16",
		min = "16",
		max = "256",
		label = L["CVar_RAIDgroundEffectDensity"],
		description = L["CVar_RAIDgroundEffectDensityTT"],
	},
	{
		name = "RAIDgroundEffectDist",
		settings = "slider",
		default = "70",
		min = "40",
		max = "500",
		label = L["CVar_RAIDgroundEffectDist"],
		description = L["CVar_RAIDgroundEffectDistTT"],
	},
	{
		name = "RAIDgroundEffectFade",
		settings = "slider",
		default = "70",
		min = "5",
		max = "500",
		label = L["CVar_RAIDgroundEffectFade"],
		description = L["CVar_RAIDgroundEffectFadeTT"],
	},
};

--[[ -- other CVars to look at?
	"titleBarShortName",
	"titleBarShowAccountName",
	"titleBarShowBuildInfo",
	"titleBarShowCharacterName",
	"titleBarShowConfigName",
	"titleBarShowGxInfo",
	"titleBarShowPID",
	"titleBarShowRealmName",
	"consoleShowSpamMessages",
	"consoleShowDebugMessages",
	"lfgDebug",
	"EnableAirlockLogging",
	"Errors",
	"ErrorFileLog",
	"persistMoveLogOnTransfer",
	"PraiseTheSun",
	"nameplateShowOnlyNameForFriendlyPlayerUnits"

	--these ones seem to be "removed" - handled in Find Yourself options
	"findYourselfInBG"
	"findYourselfInBGOnlyInCombat"
	"findYourselfInRaid"
	"findYourselfInRaidOnlyInCombat"
]]

local function Print(text)
	local textColor = CreateColor(.93, .65, .37):GenerateHexColor();
	local addonNameColored = WrapTextInColorCode(L["TOC_Title"], textColor);
	local addonNameJoiner = string.join(": ", addonNameColored, "%s");
	local text = string.format(addonNameJoiner, text);
	
	return DEFAULT_CHAT_FRAME:AddMessage(text, 1, 1, 1);
end

Artificer.Print = Print;

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("PLAYER_LOGOUT")

function Artificer.GetPlayerKey()
	local firstName, secondArg = UnitName("player");
	if not firstName or firstName == "" then
		return "UnknownPlayer";
	end

	if IsForever then
		local fullName = (GetUnitName and GetUnitName("player")) or firstName;
		if (not GetUnitName or fullName == firstName) and secondArg and secondArg ~= "" then
			fullName = firstName .. " " .. secondArg;
		end
		return fullName;
	end

	local realm = (secondArg and secondArg ~= "" and secondArg) or GetRealmName() or "";
	if realm ~= "" then
		return firstName .. " - " .. realm;
	end
	return firstName;
end

local function StoreCVar(cvarName)
	if not Artificer_DB.StoredCVars then Artificer_DB.StoredCVars = {} end
	
	if Artificer_DB.StoredCVars[cvarName] == nil then
		local currentVal = C_CVar.GetCVar(cvarName);
		Artificer_DB.StoredCVars[cvarName] = currentVal;
	end
end

Artificer.StoreCVar = StoreCVar;

local function RestoreCVars()
	if not Artificer_DB or not Artificer_DB.StoredCVars then return end
	
	for cvar, val in pairs(Artificer_DB.StoredCVars) do
		C_CVar.SetCVar(cvar, val);
	end
	
	Artificer_DB.StoredCVars = nil;
end

local settingLabelTT = {
	["cancelaura"] = L["CancelAuraManager"],
	["outfitsound"] = L["OutfitSoundManager"],
	["abandonquest"] = L["AbandonQuestManager"],
	["none"] = L["None"],
};

function Artificer_OnAddonCompartmentClick(addonName, buttonName, menuButtonFrame)
	if buttonName == "RightButton" then
		Artificer:MinimapRightClickAction();
	else
		Artificer:ToggleSettings();
	end
end

function Artificer_OnAddonCompartmentEnter(addonName, menuButtonFrame)
	local setting = Artificer_DB and Artificer_DB.Widgets and Artificer_DB.Widgets.MinimapRightClick or "outfitsound";
	GameTooltip:SetOwner(menuButtonFrame, "ANCHOR_LEFT");
	GameTooltip:AddLine(L["TOC_Title"]);
	GameTooltip:AddLine(string.format(L["LeftClick"], L["OpenSettings"]), .93, .65, .37);
	if setting then
		local settingAction = settingLabelTT[setting]
		GameTooltip:AddLine(string.format(L["RightClick"], settingAction), .93, .65, .37);
	end
	GameTooltip:Show();
end

function Artificer_OnAddonCompartmentLeave(addonName, menuButtonFrame)
	GameTooltip:Hide();
end

function Artificer:MinimapRightClickAction()
	local setting = Artificer_DB and Artificer_DB.Widgets and Artificer_DB.Widgets.MinimapRightClick or "outfitsound";
	if setting == "cancelaura" then
		if Artificer.ToggleCancelAuraUI then Artificer:ToggleCancelAuraUI(); end
	elseif setting == "outfitsound" then
		if Artificer.ToggleOutfitSoundUI then Artificer:ToggleOutfitSoundUI(); end
	elseif setting == "abandonquest" then
		if Artificer.ToggleAbandonQuestUI then Artificer:ToggleAbandonQuestUI(); end
	end
end

local function AreRestrictionsActive()
	local CVars = {
		"ChallengeMode",
		"Chat",
		"Combat",
		"Encounter",
		"Map",
		"PvPMatch",
	};
	for _, v in ipairs(CVars) do
		local val = C_CVar.GetCVar("addon" .. v .. "RestrictionsForced");
		if val == "1" or val == 1 then
			return true;
		end
	end
	return false;
end

f:SetScript("OnEvent", function(self, event, ...)
	if event == "ADDON_LOADED" and ... == addonName then
		if not Artificer_DB then Artificer_DB = {}; end
		if not Artificer_DB.MinimapIcon then 
			Artificer_DB.MinimapIcon = { hide = false };
		end
		if not Artificer_DB.StoredCVars then Artificer_DB.StoredCVars = {}; end

		if Artificer_DB.Widgets then
			local legacyKeys = {"AutoLoot", "PetBattleMapFilter", "CooldownManagerEnabled"}
			for _, key in ipairs(legacyKeys) do
				if type(Artificer_DB.Widgets[key]) == "boolean" then
					Artificer_DB.Widgets[key] = Artificer_DB.Widgets[key] and 2 or 1;
				end
			end
		end

		for k, v in pairs(Defaults) do
			if k == "Widgets" then
				if not Artificer_DB.Widgets then Artificer_DB.Widgets = {}; end
				for widgetKey, widgetValue in pairs(v) do
					if Artificer_DB.Widgets[widgetKey] == nil then
						Artificer_DB.Widgets[widgetKey] = widgetValue;
					end
				end
			elseif k == "OutfitSwapSounds" then
				if not Artificer_DB.OutfitSwapSounds then Artificer_DB.OutfitSwapSounds = {}; end
				for soundKey, soundValue in pairs(v) do
					if Artificer_DB.OutfitSwapSounds[soundKey] == nil then
						Artificer_DB.OutfitSwapSounds[soundKey] = soundValue;
					end
				end
			elseif k == "PreyBar" then
				if not Artificer_DB.PreyBar then Artificer_DB.PreyBar = {}; end
				for pbKey, pbValue in pairs(v) do
					if Artificer_DB.PreyBar[pbKey] == nil then
						Artificer_DB.PreyBar[pbKey] = pbValue;
					end
				end
			elseif k == "ProfessionToasts" then
				if not Artificer_DB.ProfessionToasts then Artificer_DB.ProfessionToasts = {}; end
				for ptKey, ptValue in pairs(v) do
					if Artificer_DB.ProfessionToasts[ptKey] == nil then
						Artificer_DB.ProfessionToasts[ptKey] = (type(ptValue) == "table") and CopyTable(ptValue) or ptValue;
					end
				end
			elseif Artificer_DB[k] == nil then
				Artificer_DB[k] = v;
			end
		end

		local artificerLDB = LDB:NewDataObject("Artificer", {
			type = "launcher",
			text = L["TOC_Title"],
			icon = "Interface\\AddOns\\Artificer\\Textures\\ArtificerIcon_Small",
			OnClick = function(clickedFrame, button)
				if button == "RightButton" then
					Artificer:MinimapRightClickAction();
				else
					Artificer:ToggleSettings();
				end
			end,
			OnTooltipShow = function(tooltip)
				local setting = Artificer_DB and Artificer_DB.Widgets and Artificer_DB.Widgets.MinimapRightClick or "outfitsound";
				tooltip:AddLine(L["TOC_Title"]);
				tooltip:AddLine(string.format(L["LeftClick"], L["OpenSettings"]), .93, .65, .37);
				if setting then
					local settingAction = settingLabelTT[setting];
					tooltip:AddLine(string.format(L["RightClick"], settingAction), .93, .65, .37);
				end
			end,
		})

		LDBIcon:Register("Artificer", artificerLDB, Artificer_DB.MinimapIcon);
		
		Artificer.MinimapIconLib = LDBIcon;

		if Artificer.CVars then
			for _, data in ipairs(Artificer.CVars) do
				local cvarName = data.name;
				StoreCVar(cvarName);

				if Artificer_DB[cvarName] == nil then
					local currentVal = GetCVar(cvarName);
					if currentVal == nil then currentVal = data.default; end
					
					if data.settings == "checkbox" then
						Artificer_DB[cvarName] = (currentVal == "1");
					else
						Artificer_DB[cvarName] = currentVal;
					end
				end

				local valToApply = Artificer_DB[cvarName];
				if data.settings == "checkbox" then
					valToApply = valToApply and "1" or "0";
				end
				C_CVar.SetCVar(cvarName, valToApply);
			end
		end

		if not Artificer_DB.Characters then Artificer_DB.Characters = {}; end

		local charKey = Artificer.GetPlayerKey();
		Artificer.CharKey = charKey;

		if not Artificer_DB.Characters[charKey] then
			Artificer_DB.Characters[charKey] = {};
		end

		Artificer.GetCharDB = function()
			return Artificer_DB.Characters[Artificer.CharKey];
		end

		local charDB = Artificer.GetCharDB();

	elseif event == "PLAYER_LOGIN" then
		SLASH_ARTIFICER1 = L["SLASH_ARTI1"]
		SLASH_ARTIFICER2 = L["SLASH_ARTI2"]
		SLASH_ARTIFICER3 = L["SLASH_ARTI3"]
		SLASH_ARTIFICER4 = L["SLASH_ARTI4"]
		SlashCmdList["ARTIFICER"] = function(msg)
			msg = msg and strtrim(msg) or "";
			local subCmd, valStr = strsplit(" ", msg, 2);
			subCmd = subCmd and strlower(subCmd) or "";

			if subCmd == "secrets" then
				local value = tonumber(valStr);
				if value == 0 or value == 1 then
					local CVars = {
						"ChallengeMode",
						"Chat",
						"Combat",
						"Encounter",
						"Map",
						"PvPMatch",
					};
					for _, v in ipairs(CVars) do
						C_CVar.SetCVar("addon" .. v .. "RestrictionsForced", value);
					end
					Print(string.format("Secrets restrictions forced set to %d.", value));
				else
					Print("/artificer secrets 1 or /artificer secrets 0");
				end
			else
				Artificer:ToggleSettings();
			end
		end

		if AreRestrictionsActive() then
			local warningText = "Secret Restrictions testing is active!\n\"/artificer secrets 0\" to disable";
			Print(warningText);
			RaidNotice_AddMessage(
				RaidWarningFrame,
				warningText,
				ChatTypeInfo["RAID_WARNING"]
			);
			PlaySound(SOUNDKIT.RAID_WARNING, "Master");
		end
	elseif event == "PLAYER_LOGOUT" then
		RestoreCVars();
	end
end)

Artificer_API = Artificer_API or {};