--==========================================================================================================================
-- GLOBALS
--==========================================================================================================================
----------------------------------------------------------------------------------------------------------------------------
				
local Players 			= Players
-- local HexToWorld 		= HexToWorld
-- local ToHexFromGrid 	= ToHexFromGrid
local Teams 			= Teams

local activePlayerID	= Game.GetActivePlayer()
local activePlayer		= Players[activePlayerID]
local activeTeamID		= activePlayer:GetTeam()
local activeTeam		= Teams[activeTeamID]

local defineMaxMajorCivs = GameDefines["MAX_MAJOR_CIVS"]
local defineMaxMinorCivs = GameDefines["MAX_MINOR_CIVS"]

include("FLuaVector.lua")
include("IconSupport.lua")
include("PlotIterators.lua")

------------------------------------------------------------------------------------------------------------------------
-- CORE UTILITIES
------------------------------------------------------------------------------------------------------------------------
--HasTrait -- This is only used for IsTraitActive
function HasTrait(player, traitID)
	if Player.HasTrait then 
		return player:HasTrait(traitID)
	else
		local leaderType = GameInfo.Leaders[player:GetLeaderType()].Type
		local traitType  = GameInfo.Traits[traitID].Type
		for row in GameInfo.Leader_Traits("LeaderType = '" .. leaderType .. "' AND TraitType = '" .. traitType .. "'") do
			return true
		end
	end
	return false
end

--------------------------------------------------------------------------------------------------------------------------
-- UNIQUE UTILS
--------------------------------------------------------------------------------------------------------------------------
--JFD_IsInCityStateBorders
function JFD_IsInCityStateBorders(unit)
	local plot = unit:GetPlot()
	if plot:GetOwner() > -1 then
		return Players[plot:GetOwner()]:IsMinorCiv()
	end
	return false
end
----------------------------------------------------------------------------------------------------------------------------
--IsTraitActive -- Am I using this?
local slotComputerID = SlotStatus["SS_COMPUTER"]
local slotTakenID = SlotStatus["SS_TAKEN"]
function IsTraitActive(traitID)
	for slotID = 0, defineMaxMajorCivs-1, 1 do
		local slotPlayer = Players[slotID]
		local slotStatus = PreGame.GetSlotStatus(slotID)
		if (slotStatus == slotTakenID or slotStatus == slotComputerID) then
			if HasTrait(slotPlayer, traitID) then
				return true
			end
		end
	end
	return false
end
-- JFD_IsCivilisationActive
function JFD_IsCivilisationActive(civilisationID)
	--print("Maguindanao is civ active")
	for iSlot = 0, defineMaxMajorCivs-1, 1 do
		local slotStatus = PreGame.GetSlotStatus(iSlot)
		if (slotStatus == SlotStatus["SS_TAKEN"] or slotStatus == SlotStatus["SS_COMPUTER"]) then
			if PreGame.GetCivilization(iSlot) == civilisationID then
				--print("jfd is true")
				return true
			end
		end
	end
	return false
end
-- JFD_GetRandom -- I don't think this is getting used
function JFD_GetRandom(lower, upper)
    return Game.Rand((upper + 1) - lower, "") + lower
end

--==========================================================================================================================
-- GLOBALS
--==========================================================================================================================
local civilizationID			= GameInfoTypes["CIVILIZATION_NC_MAGUINDANAO"]
local unitKarakoaID				= GameInfoTypes["UNIT_NC_MAGUINDANAO_KARAKOA"] -- I don't think I'm using this?
local buildingKutaID			= GameInfoTypes["BUILDING_NC_MAGUINDANAO_KUTA"] -- I don't think I'm using this?
local traitKudaratID				= GameInfoTypes["TRAIT_NC_MAGUINDANAO"]
local isKudaratActive			= JFD_IsCivilisationActive(civilizationID)
local isKudaratActivePlayer		= activePlayer:GetCivilizationType() == civilizationID

local iInfluenceChangeAmount = -2

--
-- USEFUL THINGS
--

function Neirai_GetNearestCity(pPlayer, pPlot)
    local distance = 9999
    local cNearestCity = nil
    for cCity in pPlayer:Cities() do
        local pCityPlot = cCity:Plot()
        local between = Map.PlotDistance(pCityPlot:GetX(), pCityPlot:GetY(), pPlot:GetX(), pPlot:GetY())
        if between < distance then
            distance = between
            cNearestCity = cCity
        end
    end
    return cNearestCity
end



-- ================================== --
-- UA: COMBAT STRENGTH BASED ON FAITH GAIN --
-- ================================== --

function Nope_Maguindanao_UA1_PlayerDoTurn(playerID) -- Begins the function, grabs the player's ID
	local pPlayer = Players[playerID] -- Defines a local variable equal to the ID of the current player. human specifically?
	local bHuman = pPlayer:IsHuman() -- Might not be using this
	
	local magFaithValue = 0
	if pPlayer:GetCivilizationType() ~= civilizationID then return end

	local domainSeaID = GameInfoTypes["DOMAIN_SEA"]
	
	local magFaithValue = pPlayer:GetFaithPerTurnFromCities() + pPlayer:GetFaithPerTurnFromMinorCivs() + pPlayer:GetFaithPerTurnFromReligion()
	
	--print("magFaithValue:" .. magFaithValue)
	-- Calcaulates the necessary combat bonus by percentage
	local finalValue = 0 -- This all just whips up a fancy value for the percent bonus you should get based on the value of your faith
	if magFaithValue > 0 then -- Checks whether the value of faith is above 0
		if magFaithValue > 400 then
			finalValue = 0.3
		elseif magFaithValue > 100 then
			finalValue = (0.15 + ((magFaithValue - 100) / 20) / 100)
		elseif magFaithValue > 50 then
			finalValue = (0.1 + ((magFaithValue - 50) / 10) / 100)
		elseif magFaithValue > 0 then -- Could just be an else but whatever
			finalValue = ((magFaithValue / 5) / 100)
		end
	end
	
	--print("finalValue: " .. finalValue)	
		
	for unit in pPlayer:Units() do -- Should reset each unit's strength, then add the Faith bonus to their strength
		unit:SetBaseCombatStrength(GameInfo.Units[unit:GetUnitType()].Combat) -- TODO: Does this reset combat strength to normal??? If not, how do that
		local plot = unit:GetPlot()
		if unit:IsCombatUnit() and unit:GetDomainType() == domainSeaID then -- Adds a combat strength bonus if it's a naval unit
			unit:SetBaseCombatStrength(unit:GetBaseCombatStrength() + (unit:GetBaseCombatStrength() * finalValue))
			--print("Nope_Maguindanao_UA1_PlayerDoTurn: combat strength changed to " .. unit:GetBaseCombatStrength())
		end
	end
	
end

if JFD_IsCivilisationActive(civilizationID) then
	GameEvents.PlayerDoTurn.Add(Nope_Maguindanao_UA1_PlayerDoTurn) -- Adds the above function to the PlayerDoTurn event
end


-- ================================== --
-- UA: TRADE ROUTES FOR CONVERTING CAPITALS AND ENHANCING --
-- ================================== --

--local buildingMagTradeID = GameInfoTypes["BUILDING_NC_MAGUINDANAO_TRADE_DUMMY"]
local iCargo = GameInfoTypes["UNIT_CARGO_SHIP"]
local iCaravan = GameInfoTypes["UNIT_CARAVAN"]
local iPracticalNumCivs = (GameDefines.MAX_MAJOR_CIVS - 1)

local tReligions = {}
function TabulateReligionsAtGameStart() -- Stolen from TopHat to set up religions
	for i = 0, iPracticalNumCivs, 1 do
		local pPlayer = Players[i]
		if pPlayer:HasCreatedReligion() then
			local iReligion = pPlayer:GetReligionCreatedByPlayer()
			tReligions[iReligion] = pPlayer
		end
	end
end

function AddNewReligionToTable(playerID, cityID, religionID) -- Stolen from TopHat to set up religions
	local pPlayer = Players[playerID]
	tReligions[religionID] = pPlayer
end

--local tTradeDummies = DB.Query("SELECT ID, Type FROM Buildings WHERE BuildingClass = 'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY' AND Capital = 1")

function Nope_Maguindanao_UA2_OnConversion(playerID, religionID, iX, iY)
	local pPlayerOwner = Players[playerID]
	local pReligionOwner = tReligions[religionID]
	local cCity = Map.GetPlot(iX, iY):GetPlotCity()
	if pReligionOwner and pReligionOwner:GetCivilizationType() == civilizationID then
		if not cCity:GetReligiousMajority() == religionID then return end
		local cKudaratCap = pReligionOwner:GetCapitalCity()
		local cCityOwner = cCity:GetOwner()
		if (cKudaratCap) and (cKudaratCap ~= cCity) then -- If Kudarat has a capital and it isn't the city that was just converted...
			--print("Looking for building: ".."BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_"..tostring(playerID))
			local buildingMagTradeID = GameInfoTypes["BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_"..tostring(playerID)]
			if (cKudaratCap:GetNumRealBuilding(buildingMagTradeID) > 0) then print ("Found ".."BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_"..tostring(playerID)) end
			if (cCity:IsCapital() and not pPlayerOwner:IsMinorCiv()) and not (cKudaratCap:GetNumRealBuilding(buildingMagTradeID) > 0) then -- If the city that was just converted is a capital and hasn't been converted yet...
				cKudaratCap:SetNumRealBuilding(buildingMagTradeID, 1)
				local pPlayer = Players[cKudaratCap:GetOwner()]
				if cKudaratCap:CanTrain(iCargo) then -- If the capital can train a Cargo Ship, give it one of those, or else give it a Caravan
					pPlayer:InitUnit(iCargo, cKudaratCap:GetX(), cKudaratCap:GetY())
					--print("Mag Gained Cargo Ship!")	
				else
					pPlayer:InitUnit(iCaravan, cKudaratCap:GetX(), cKudaratCap:GetY())
					--print("Mag Gained Caravan!")	
				end
				if pReligionOwner:IsHuman() then -- Message
					Events.AddPopupTextEvent(HexToWorld(ToHexFromGrid(Vector2(iX, iY))), "Converted for a free Trade Unit", 1)
				end
			end
		end
	end
end

-- Not touching the enhance beliefs thing yet, I might not even include it
-- function Nope_Maguindanao_UA2_ReligionEnhanced(playerID, religionID) -- What the hell do I do for the other 

if JFD_IsCivilisationActive(civilizationID) then
	Events.SequenceGameInitComplete.Add(TabulateReligionsAtGameStart)
	GameEvents.ReligionFounded.Add(AddNewReligionToTable)
	GameEvents.CityConvertsReligion.Add(Nope_Maguindanao_UA2_OnConversion)
end

-- ============================ --
-- UU: FOOD IN NEAREST CITY FROM PILLAGING --
-- ============================ --

-- All of this is taken straight from TopHat's Gaels aside from a bit of the DoButtonEffect

local iPillageMission = GameInfoTypes["MISSION_PILLAGE"]
local iPillager = GameInfoTypes["UNIT_NC_KARAKOA"]
local iPillagerClass = GameInfoTypes["UNITCLASS_PRIVATEER"]
local pActivePlayer = Players[Game.GetActivePlayer()]

function IsButtonPossible(pUnit)
	if pUnit:GetUnitType() == iPillager then
		local pPlot = pUnit:GetPlot()
		local pPlotOwner = -1
		local pUnitOwner = Players[pUnit:GetOwner()]
		if pPlot:IsOwned() then
			pPlotOwner = Players[pPlot:GetOwner()]
		end
		if pUnitOwner ~= pPlotOwner then
			if pPlot:GetImprovementType() > -1 and not pPlot:IsImprovementPillaged() then
				if pPlot:IsOwned() then
					local pUnitTeam = Teams[pUnitOwner:GetTeam()]
					local iOtherTeam = pPlotOwner:GetTeam()
					if pUnitTeam:IsAtWar(iOtherTeam) then
						return true
					end
				else
					return true
				end
			end
		end
	end
	return false
end

function Karakoa_DoButtonEffect(pPlayer, pUnit)
	local pPlot = pUnit:GetPlot()
	pPlot:SetImprovementPillaged(true)
	pUnit:ChangeMoves(-120)
	if pUnit:MovesLeft() < 0 then pUnit:SetMoves(0) end
	pUnit:ChangeDamage(-25)
	pPlayer:ChangeGold(20)
	if pPlayer:IsHuman() then
		local iX = pUnit:GetX()
		local iY = pUnit:GetY()
		local sMessage = "[COLOR_YIELD_GOLD]+20 [ICON_GOLD][ENDCOLOR]"
		Events.AddPopupTextEvent(HexToWorld(ToHexFromGrid(Vector2(iX, iY))), sMessage, 0)
	end

	pNearestCity = Neirai_GetNearestCity(pPlayer, pUnit:GetPlot()) -- This just grabs the nearest city, right?
	pNearestCity:SetFood(pNearestCity:GetFood() + 15)
	--print("Mag has pillaged!")	
end

function Karakoa_UnitActionButton()
	local pUnit = UI.GetHeadSelectedUnit();
	Karakoa_DoButtonEffect(pActivePlayer, pUnit)
end

function Karakoa_SerialEventUnitInfoDirty()
	local pUnit = UI.GetHeadSelectedUnit();
	if (not pUnit) then return end
	if IsButtonPossible(pUnit) then
		Controls.UnitActionButton:SetHide(false)
	else
		Controls.UnitActionButton:SetHide(true)
	end
	
	local buildCityButtonActive = pUnit:IsFound();
				
	local primaryStack = ContextPtr:LookUpControl("/InGame/WorldView/UnitPanel/PrimaryStack")
	local primaryStretchy = ContextPtr:LookUpControl("/InGame/WorldView/UnitPanel/PrimaryStretchy")
	primaryStack:CalculateSize();
	primaryStack:ReprocessAnchoring();

	local stackSize = primaryStack:GetSize();
	local stretchySize = primaryStretchy:GetSize();
	local buildCityButtonSize = 0
	if buildCityButtonActive then
		if OptionsManager.GetSmallUIAssets() and not UI.IsTouchScreenEnabled() then
			buildCityButtonSize = 36;
		else
			buildCityButtonSize = 60;
		end
	end
	primaryStretchy:SetSizeVal( stretchySize.x, stackSize.y + buildCityButtonSize + 348 );
end

local function Karakoa_UpdateUnitInfoPanel()
	if (not OptionsManager.GetSmallUIAssets()) then
		Controls.UnitActionButton:SetSizeVal(50,50)
		Controls.UnitActionIcon:SetSizeVal(64,64)
		Controls.UnitActionIcon:SetTexture("UnitActions360.dds")
	else
		Controls.UnitActionButton:SetSizeVal(36,36)
		Controls.UnitActionIcon:SetSizeVal(45,45)
		Controls.UnitActionIcon:SetTexture("UnitActions360.dds")
	end
	Controls.UnitActionIcon:LocalizeAndSetToolTip("TXT_KEY_THP_Karakoa_PILLAGE_HELP")
	Controls.UnitActionButton:ChangeParent(ContextPtr:LookUpControl("/InGame/WorldView/UnitPanel/PrimaryStack"))
end

function Karakoa_CheckIfCanPillage(playerID, unitID, missionID)
	-- thanks to chrisy for reminding me that CanStartMission exists
	if missionID == iPillageMission then
		local pPlayer = Players[playerID]
		local pUnit = pPlayer:GetUnitByID(unitID)
		if pUnit:GetUnitType() == iPillager then
			return false
		end
	end
	return true
end

function Karakoa_AI_Pillage(playerID)
	local pPlayer = Players[playerID]
	if (pPlayer:GetCivilizationType() == civilizationID) and pPlayer:HasUnitOfClassType(iPillagerClass) then
		if not pPlayer:IsHuman() then
			for pUnit in pPlayer:Units() do
				if IsButtonPossible(pUnit) then
					local iRandomSeed = JFD_GetRandom(1, 3)
					local iCheckAgainst = 3

					local pPlot = pUnit:GetPlot()
					if pPlot:GetResourceType() > -1 then
						iCheckAgainst = iCheckAgainst - 1
					end
					if pUnit:GetDamage() >= 50 then
						iCheckAgainst = iCheckAgainst - 1
					end

					if iRandomSeed >= iCheckAgainst then
						Karakoa_DoButtonEffect(pPlayer, pUnit)
					end
				end
			end
		end
	end
end

local function Initialize()	
	Events.LoadScreenClose.Add(Karakoa_UpdateUnitInfoPanel);
	Events.SerialEventUnitInfoDirty.Add(Karakoa_SerialEventUnitInfoDirty);
end

if JFD_IsCivilisationActive(civilizationID) then
--if bIsActive then
	Controls.UnitActionButton:RegisterCallback(Mouse.eLClick, Karakoa_UnitActionButton);
	IconHookup(37, 45, "UNIT_ACTION_ATLAS", Controls.UnitActionIcon)
	GameEvents.CanStartMission.Add(Karakoa_CheckIfCanPillage)
	GameEvents.PlayerDoTurn.Add(Karakoa_AI_Pillage)
	Initialize();
end


-- ============================ --
-- UU: EXTRA MOVEMENT WHEN ADJACENT TO ENEMY SHIPS --
-- ============================ --

-- All of this is stolen from JFD's Malta, except I modified the range and move count in ways that I'm not sure are correct

local domainSeaID = GameInfoTypes["DOMAIN_SEA"]
local promotionKarakoaID = GameInfoTypes["PROMOTION_NC_KARAKOA"]
local function Nope_Maguindanao_UU2_PlayerDoTurn(playerID)
	local player = Players[playerID]
	local playerTeamID = player:GetTeam()
	local playerTeam = Teams[playerTeamID]
	if (not player:IsAlive()) then return end
	
	local playerCapital = player:GetCapitalCity()
	if (not playerCapital) then return end
	
	for unit in player:Units() do
		if unit:IsHasPromotion(promotionKarakoaID) then
			local plot = unit:GetPlot()
			local numMoves = 0
			isNearbyEnemyShip = false
			for adjacentPlot in PlotRingIterator(plot, 1, SECTOR_NORTH, DIRECTION_CLOCKWISE, DIRECTION_OUTWARDS, CENTRE_EXCLUDE) do
				for i = 0, adjacentPlot:GetNumUnits() - 1, 1 do
					local otherUnit = adjacentPlot:GetUnit(i)
					local otherUnitOwnerID = otherUnit:GetOwner()
					local otherUnitOwner = Players[otherUnitOwnerID]
					local otherUnitOwnerTeam = Teams[otherUnitOwner:GetTeam()]
					if otherUnit and otherUnitOwnerID ~= playerID and otherUnitOwnerTeam:IsAtWar(playerTeamID) and otherUnit:GetDomainType() == domainSeaID then
						isNearbyEnemyShip = true
						break
					end
				end
				if isNearbyEnemyShip then
					numMoves = 60 -- TODO: Play with this value, see what it does - the goal is one extra tile of movement
					break
				end
			end
			if numMoves > 0 then
				unit:ChangeMoves(numMoves)
				--print("Mag unit has an extra move!")	
			end
		end
	end
	
end

if JFD_IsCivilisationActive(civilizationID) then
	GameEvents.PlayerDoTurn.Add(Nope_Maguindanao_UU2_PlayerDoTurn)
end


-- ======================================== --
-- UB: EXTRA XP FOR TRADING WITH RELIGIOUS PALS --
-- ======================================== --

local buildingMagXPID = GameInfoTypes["BUILDING_NC_MAGUINDANAO_XP_DUMMY"]

function Maguindanao_GetMainReligion(pPlayer)
	if pPlayer:HasCreatedReligion() then
		return pPlayer:GetReligionCreatedByPlayer()
	end
	if pPlayer:GetCapitalCity() then
		return pPlayer:GetCapitalCity():GetReligiousMajority()
	end
	return -1
end

function Nope_Maguindanao_UB1_PlayerDoTurn(playerID)
	local pPlayer = Players[playerID]
	for pCity in pPlayer:Cities() do
		if (pCity:GetNumRealBuilding(buildingMagXPID) > 0) then -- This SHOULD set the number of XP dummies in every city to zero so we can add the correct number
			pCity:SetNumRealBuilding(buildingMagXPID, 0)
			--print("A city has had its dummy XP buildings reset!")	
		end
	end
	if pPlayer:GetCivilizationType() == civilizationID then
		local iGoldGain = 0
		for k, v in pairs(pPlayer:GetTradeRoutes()) do -- For every trade route the player has, if they're the receiver or the giver but not both, they get an XP dummy in that city
			if (v.ToID ~= playerID) then -- From-player version
				local iReligion = Maguindanao_GetMainReligion(pPlayer)
				if (iReligion > 0) and (v.ToCity:GetReligiousMajority() == iReligion) then
					v.FromCity:SetNumRealBuilding(buildingMagXPID, v.FromCity:GetNumRealBuilding(buildingMagXPID) + 1)
					--print("Mag has gained extra XP this turn!")	
					if pPlayer:IsHuman() then
						local iX = v.FromCity:GetX()
						local iY = v.FromCity:GetY()
						local sMessage = "+5 Unit XP" -- Mostly just here for bug testing since it was already here
						Events.AddPopupTextEvent(HexToWorld(ToHexFromGrid(Vector2(iX, iY))), sMessage, 0)
					end
				end
			elseif (v.FromID ~= playerID) then -- To-player version
				local iReligion = Maguindanao_GetMainReligion(pPlayer)
				if (iReligion > 0) and (v.FromCity:GetReligiousMajority() == iReligion) then
					v.ToCity:SetNumRealBuilding(buildingMagXPID, v.ToCity.GetNumRealBuilding(buildingMagXPID) + 1)
					--print("Mag has gained extra XP this turn!")	
					if pPlayer:IsHuman() then
						local iX = v.ToCity:GetX()
						local iY = v.ToCity:GetY()
						local sMessage = "+5 Unit XP"
						Events.AddPopupTextEvent(HexToWorld(ToHexFromGrid(Vector2(iX, iY))), sMessage, 0)
					end
				end
			end
		end
	end
end

if JFD_IsCivilisationActive(civilizationID) then
	GameEvents.PlayerDoTurn.Add(Nope_Maguindanao_UB1_PlayerDoTurn)
end



-- ============================ --
-- UB: SIPHON FAITH --
-- ============================ --

local iKuta = GameInfoTypes["BUILDING_NC_KUTA"]

local iFaithPenalty = 2

local tFaithGainDummies = {}
for i = 1, 5, 1 do
	tFaithGainDummies[i] = GameInfoTypes["BUILDING_NC_MAG_FAITH_GAIN_TURN_" .. i]
end
local tFaithLossDummies = {}
for i = 1, 5, 1 do
	tFaithLossDummies[i] = GameInfoTypes["BUILDING_NC_MAG_FAITH_LOSS_TURN_" .. i]
end

function ChangeNumBuilding(pCity, buildingType, iNum)
	local iCurrentNum = pCity:GetNumBuilding(buildingType)
	pCity:SetNumRealBuilding(buildingType, iNum + iCurrentNum)
end

function Maguindanao_HasAnyGainDummies(pPlayer)
	for k, v in pairs(tFaithGainDummies) do
		if pPlayer:CountNumBuildings(v) > 0 then return true end
	end
	return false
end

function Maguindanao_HasAnyLossDummies(pPlayer)
	for k, v in pairs(tFaithLossDummies) do
		if pPlayer:CountNumBuildings(v) > 0 then return true end
	end
	return false
end

function Maguindanao_KutaPrekill(playerID, unitID, unitType, iX, iY, bDelay, killerID)
	if not bDelay then return end
	local pPlot = Map.GetPlot(iX, iY)
	if pPlot and pPlot:IsOwned() then
		-- is city valid to gain faith?
		local pCity = pPlot:GetWorkingCity()
		if not pCity:IsHasBuilding(iKuta) then return end
		if killerID ~= pCity:GetOwner() then return end
		
		-- is other player valid to lose faith?
		local pDeadUnitPlayer = Players[playerID]
		local pDeadCap = pDeadUnitPlayer:GetCapitalCity()
		if not pDeadCap then return end
		
		-- if everything is valid, assign dummies
		ChangeNumBuilding(pCity, tFaithGainDummies[0], 1)
		ChangeNumBuilding(pDeadCap, tFaithLossDummies[0], 1)
	end
end
GameEvents.UnitPrekill.Add(Maguindanao_KutaPrekill)

function Maguindanao_UpdateKutaDummies(playerID)
	local pPlayer = Players[playerID]
	local bHasAnyGainDummy = Maguindanao_HasAnyGainDummies(pPlayer)
	local bHasAnyLossDummy = Maguindanao_HasAnyLossDummies(pPlayer)
	if bHasAnyGainDummy or bHasAnyLossDummy then
		local iTotalNumLossDummies = 0
		for pCity in pPlayer:Cities() do
			-- update faith gain dummies
			if bHasAnyGainDummy then
				local tLocalGainDummies = {}
				for k, v in pairs(tFaithGainDummies) do
					tLocalGainDummies[k] = pCity:GetNumBuilding(v)
				end
				for k, v in pairs(tLocalGainDummies) do
					ChangeNumBuilding(pCity, tFaithGainDummies[k], -v)
					if k < 5 then
						ChangeNumBuilding(pCity, tFaithGainDummies[k+1], v)
					end
				end
			end
			
			-- update faith siphoning markers
			if bHasAnyLossDummy then
				iTotalNumLossDummies = iTotalNumLossDummies + 1
				local tLocalLossDummies = {}
				for k, v in pairs(tFaithLossDummies) do
					tLocalLossDummies[k] = pCity:GetNumBuilding(v)
				end
				for k, v in pairs(tLocalGainDummies) do
					ChangeNumBuilding(pCity, tFaithLossDummies[k], -v)
					if k < 5 then
						ChangeNumBuilding(pCity, tFaithLossDummies[k+1], v)
					end
				end
			end
		end
		if iTotalNumLossDummies > 0 then
			pPlayer:ChangeFaith(iTotalNumLossDummies * iFaithPenalty * -1)
		end
	end
end

if JFD_IsCivilisationActive(civilizationID) then
	GameEvents.PlayerDoTurn.Add(Maguindanao_UpdateKutaDummies)
end

print("MaguindanaoFunctions.lua loaded successfully!")