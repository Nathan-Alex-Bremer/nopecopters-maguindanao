--==========================================================================================================================	
-- Civilizations
--==========================================================================================================================				
INSERT INTO Civilizations 	
			(Type, 								Description, 							ShortDescription, 							Adjective,									Civilopedia, 							CivilopediaTag, 					DefaultPlayerColor, 			ArtDefineTag, ArtStyleType,	ArtStyleSuffix, ArtStylePrefix, IconAtlas,					 	PortraitIndex, 	AlphaIconAtlas, 				SoundtrackTag, 	MapImage, 				DawnOfManQuote, 						DawnOfManImage)
SELECT		('CIVILIZATION_NC_MAGUINDANAO'), 	('TXT_KEY_CIV_NC_MAGUINDANAO_DESC'), 	('TXT_KEY_CIV_NC_MAGUINDANAO_SHORT_DESC'),	('TXT_KEY_CIV_NC_MAGUINDANAO_ADJECTIVE'),	('TXT_KEY_CIV5_NC_MAGUINDANAO_TEXT_1'),	('TXT_KEY_CIV5_NC_MAGUINDANAO'),	('PLAYERCOLOR_NC_MAGUINDANAO'), ArtDefineTag, ArtStyleType,	ArtStyleSuffix,	ArtStylePrefix,	('NC_MAGUINDANAO_COLOR_ATLAS'), 0,				('NC_MAGUINDANAO_ALPHA_ATLAS'), SoundtrackTag, 	('Maguindanao.dds'), 	('TXT_KEY_CIV5_DOM_NC_KUDARAT_TEXT'), 	('KudaratDOM.dds')
FROM Civilizations WHERE (Type = 'CIVILIZATION_INDONESIA');

UPDATE Civilizations 
SET ArtStyleSuffix = (CASE WHEN EXISTS(SELECT ArtStyleSuffix FROM Civilizations WHERE ArtStyleSuffix = '_INDONESIA' )
	THEN '_INDONESIA'
	ELSE '_EURO' END) 
WHERE Type = 'CIVILIZATION_NC_MAGUINDANAO';
--==========================================================================================================================	
-- Civilization_CityNames
--==========================================================================================================================			
INSERT INTO Civilization_CityNames 
			(CivilizationType, 					CityName)
VALUES		('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_1'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_2'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_3'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_4'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_5'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_6'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_7'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_8'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_9'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_10'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_11'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_12'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_13'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_14'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_15'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_16'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_17'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_18'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_19'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_20'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_21'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_22'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_23'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_24'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_25'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_26'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_27'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_28'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_29'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_CITY_NAME_NC_MAGUINDANAO_30');
--==========================================================================================================================	
-- Civilization_FreeBuildingClasses
--==========================================================================================================================			
INSERT INTO Civilization_FreeBuildingClasses 
			(CivilizationType, 					BuildingClassType)
SELECT		('CIVILIZATION_NC_MAGUINDANAO'), 	BuildingClassType
FROM Civilization_FreeBuildingClasses WHERE (CivilizationType = 'CIVILIZATION_INDONESIA');
--==========================================================================================================================	
-- Civilization_FreeTechs
--==========================================================================================================================		
INSERT INTO Civilization_FreeTechs 
			(CivilizationType, 					TechType)
SELECT		('CIVILIZATION_NC_MAGUINDANAO'), 	TechType
FROM Civilization_FreeTechs WHERE (CivilizationType = 'CIVILIZATION_INDONESIA');
--==========================================================================================================================	
-- Civilization_FreeUnits
--==========================================================================================================================		
INSERT INTO Civilization_FreeUnits 
			(CivilizationType, 					UnitClassType, Count, UnitAIType)
SELECT		('CIVILIZATION_NC_MAGUINDANAO'), 	UnitClassType, Count, UnitAIType
FROM Civilization_FreeUnits WHERE (CivilizationType = 'CIVILIZATION_INDONESIA');
--==========================================================================================================================	
-- Civilization_Leaders
--==========================================================================================================================			
INSERT INTO Civilization_Leaders 
			(CivilizationType, 				LeaderheadType)
VALUES		('CIVILIZATION_NC_MAGUINDANAO', 'LEADER_NC_KUDARAT');	
--==========================================================================================================================	
-- Civilization_UnitClassOverrides 
--==========================================================================================================================		
INSERT INTO Civilization_UnitClassOverrides 
			(CivilizationType, 				UnitClassType, 			UnitType)
VALUES		('CIVILIZATION_NC_MAGUINDANAO', 'UNITCLASS_PRIVATEER',	'UNIT_NC_KARAKOA');
--==========================================================================================================================	
-- Civilization_BuildingClassOverrides
--==========================================================================================================================		
INSERT INTO Civilization_BuildingClassOverrides 
			(CivilizationType, 				BuildingClassType, 		BuildingType)
VALUES		('CIVILIZATION_NC_MAGUINDANAO', 'BUILDINGCLASS_CASTLE',	'BUILDING_NC_KUTA');
--==========================================================================================================================	
-- Civilization_Religions
--==========================================================================================================================		
INSERT INTO Civilization_Religions 
			(CivilizationType, 					ReligionType)
VALUES		('CIVILIZATION_NC_MAGUINDANAO',		'RELIGION_ISLAM');
--==========================================================================================================================
-- Civilization_Start_Along_Ocean 
--==========================================================================================================================
INSERT INTO Civilization_Start_Along_Ocean 
		(CivilizationType, 					StartAlongOcean)
VALUES	('CIVILIZATION_NC_MAGUINDANAO', 	1);
--==========================================================================================================================
-- Civilization_Start_Place_First_Along_Ocean
--==========================================================================================================================
INSERT INTO Civilization_Start_Place_First_Along_Ocean 
		(CivilizationType, 					PlaceFirst)
VALUES	('CIVILIZATION_NC_MAGUINDANAO', 	1);
--==========================================================================================================================	
-- Civilization_SpyNames
--==========================================================================================================================		
INSERT INTO Civilization_SpyNames 
			(CivilizationType, 					SpyName)
VALUES		('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_0'),	
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_1'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_2'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_3'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_4'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_5'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_6'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_7'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_8'),
			('CIVILIZATION_NC_MAGUINDANAO', 	'TXT_KEY_SPY_NAME_NC_MAGUINDANAO_9');
--==========================================================================================================================	
-- Colors
--==========================================================================================================================			
INSERT INTO Colors 
			(Type, 										Red, 	Green, 	Blue, 	Alpha)
VALUES		('COLOR_PLAYER_NC_MAGUINDANAO_ICON', 		0.286,	0.063,	0.188,	1),
			('COLOR_PLAYER_NC_MAGUINDANAO_BACKGROUND',	0.996,	0.725,	0.322,	1);
--==========================================================================================================================	
-- PlayerColors
--==========================================================================================================================				
INSERT INTO PlayerColors 
			(Type, 							PrimaryColor, 						SecondaryColor, 							TextColor)
VALUES		('PLAYERCOLOR_NC_MAGUINDANAO',	'COLOR_PLAYER_NC_MAGUINDANAO_ICON',	'COLOR_PLAYER_NC_MAGUINDANAO_BACKGROUND',	'COLOR_PLAYER_WHITE_TEXT');
--==========================================================================================================================	
-- Leaders
--==========================================================================================================================			
INSERT INTO Leaders 
			(Type, 					Description, 					Civilopedia, 						CivilopediaTag, 							ArtDefineTag, 			VictoryCompetitiveness, WonderCompetitiveness, 	MinorCivCompetitiveness, 	Boldness, 	DiploBalance, 	WarmongerHate, 	DenounceWillingness, 	DoFWillingness, Loyalty, 	Neediness, 	Forgiveness, 	Chattiness, Meanness, 	IconAtlas, 						PortraitIndex)
VALUES		('LEADER_NC_KUDARAT', 	'TXT_KEY_LEADER_NC_KUDARAT', 	'TXT_KEY_LEADER_NC_KUDARAT_PEDIA',	'TXT_KEY_CIVILOPEDIA_LEADERS_NC_KUDARAT', 	'KudaratLS.xml',		6, 						3, 						9, 							10, 		6, 				4, 				8, 						7, 				9, 			3, 			2, 				5, 			5, 			'NC_MAGUINDANAO_COLOR_ATLAS', 	1);
--==========================================================================================================================	
-- Leader_MajorCivApproachBiases
--==========================================================================================================================						
INSERT INTO Leader_MajorCivApproachBiases 
			(LeaderType, 				MajorCivApproachType, 				Bias)
VALUES		('LEADER_NC_KUDARAT', 		'MAJOR_CIV_APPROACH_WAR', 			6),
			('LEADER_NC_KUDARAT', 		'MAJOR_CIV_APPROACH_HOSTILE', 		4),
			('LEADER_NC_KUDARAT', 		'MAJOR_CIV_APPROACH_DECEPTIVE', 	2),
			('LEADER_NC_KUDARAT', 		'MAJOR_CIV_APPROACH_GUARDED', 		6),
			('LEADER_NC_KUDARAT', 		'MAJOR_CIV_APPROACH_AFRAID', 		2),
			('LEADER_NC_KUDARAT', 		'MAJOR_CIV_APPROACH_FRIENDLY', 		8),
			('LEADER_NC_KUDARAT', 		'MAJOR_CIV_APPROACH_NEUTRAL', 		5);
--==========================================================================================================================	
-- Leader_MajorCivApproachBiases
--==========================================================================================================================						
INSERT INTO Leader_MinorCivApproachBiases 
			(LeaderType, 			MinorCivApproachType, 				Bias)
VALUES		('LEADER_NC_KUDARAT', 	'MINOR_CIV_APPROACH_IGNORE', 		2),
			('LEADER_NC_KUDARAT', 	'MINOR_CIV_APPROACH_FRIENDLY', 		6),
			('LEADER_NC_KUDARAT', 	'MINOR_CIV_APPROACH_PROTECTIVE', 	8),
			('LEADER_NC_KUDARAT', 	'MINOR_CIV_APPROACH_CONQUEST', 		2),
			('LEADER_NC_KUDARAT', 	'MINOR_CIV_APPROACH_BULLY', 		6);
--==========================================================================================================================	
-- Leader_Flavors
--==========================================================================================================================						
INSERT INTO Leader_Flavors 
			(LeaderType, 			FlavorType, 						Flavor)
VALUES		('LEADER_NC_KUDARAT', 	'FLAVOR_OFFENSE', 					9),
			('LEADER_NC_KUDARAT', 	'FLAVOR_DEFENSE', 					6),
			('LEADER_NC_KUDARAT', 	'FLAVOR_CITY_DEFENSE', 				7),
			('LEADER_NC_KUDARAT', 	'FLAVOR_MILITARY_TRAINING', 		6),
			('LEADER_NC_KUDARAT', 	'FLAVOR_RECON', 					4),
			('LEADER_NC_KUDARAT', 	'FLAVOR_RANGED', 					3),
			('LEADER_NC_KUDARAT', 	'FLAVOR_MOBILE', 					2),
			('LEADER_NC_KUDARAT', 	'FLAVOR_NAVAL', 					10),
			('LEADER_NC_KUDARAT', 	'FLAVOR_NAVAL_RECON', 				7),
			('LEADER_NC_KUDARAT', 	'FLAVOR_NAVAL_GROWTH', 				6),
			('LEADER_NC_KUDARAT', 	'FLAVOR_NAVAL_TILE_IMPROVEMENT', 	5),
			('LEADER_NC_KUDARAT', 	'FLAVOR_AIR', 						3),
			('LEADER_NC_KUDARAT', 	'FLAVOR_EXPANSION', 				7),
			('LEADER_NC_KUDARAT', 	'FLAVOR_GROWTH', 					5),
			('LEADER_NC_KUDARAT', 	'FLAVOR_TILE_IMPROVEMENT', 			3),
			('LEADER_NC_KUDARAT', 	'FLAVOR_INFRASTRUCTURE', 			5),
			('LEADER_NC_KUDARAT', 	'FLAVOR_PRODUCTION', 				6),
			('LEADER_NC_KUDARAT', 	'FLAVOR_GOLD', 						6),
			('LEADER_NC_KUDARAT', 	'FLAVOR_SCIENCE', 					4),
			('LEADER_NC_KUDARAT', 	'FLAVOR_CULTURE', 					3),
			('LEADER_NC_KUDARAT', 	'FLAVOR_HAPPINESS', 				3),
			('LEADER_NC_KUDARAT', 	'FLAVOR_GREAT_PEOPLE', 				4),
			('LEADER_NC_KUDARAT', 	'FLAVOR_WONDER', 					3),
			('LEADER_NC_KUDARAT', 	'FLAVOR_RELIGION', 					9),
			('LEADER_NC_KUDARAT', 	'FLAVOR_DIPLOMACY', 				7),
			('LEADER_NC_KUDARAT', 	'FLAVOR_SPACESHIP', 				3),
			('LEADER_NC_KUDARAT', 	'FLAVOR_WATER_CONNECTION', 			6),
			('LEADER_NC_KUDARAT', 	'FLAVOR_NUKE', 						4),
			('LEADER_NC_KUDARAT', 	'FLAVOR_USE_NUKE', 					5),
			('LEADER_NC_KUDARAT', 	'FLAVOR_ESPIONAGE', 				5),
			('LEADER_NC_KUDARAT', 	'FLAVOR_AIRLIFT', 					4),
			('LEADER_NC_KUDARAT', 	'FLAVOR_I_TRADE_DESTINATION', 		7),
			('LEADER_NC_KUDARAT', 	'FLAVOR_I_TRADE_ORIGIN', 			7),
			('LEADER_NC_KUDARAT', 	'FLAVOR_I_SEA_TRADE_ROUTE', 		8),
			('LEADER_NC_KUDARAT', 	'FLAVOR_I_LAND_TRADE_ROUTE', 		5),
			('LEADER_NC_KUDARAT', 	'FLAVOR_ARCHAEOLOGY', 				5),
			('LEADER_NC_KUDARAT', 	'FLAVOR_AIR_CARRIER', 				5);
--==========================================================================================================================	
-- Leader_Traits
--==========================================================================================================================						
INSERT INTO Leader_Traits 
			(LeaderType, 			TraitType)
VALUES		('LEADER_NC_KUDARAT',	'TRAIT_NC_MAGUINDANAO');
--==========================================================================================================================	
-- Traits
--==========================================================================================================================						
INSERT INTO Traits
			(Type,						Description,					ShortDescription)
VALUES		('TRAIT_NC_MAGUINDANAO',	'TXT_KEY_TRAIT_NC_MAGUINDANAO',	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT');
--==========================================================================================================================	
-- BuildingClasses
--==========================================================================================================================	
INSERT INTO BuildingClasses 	
			(Type, 						 						DefaultBuilding,							Description)
VALUES		('BUILDINGCLASS_NC_MAGUINDANAO', 					'BUILDING_NC_MAGUINDANAO_XP_DUMMY',			'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_0', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_0', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_1', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_1', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_2', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_2', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_3', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_3', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_4', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_4', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_5', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_5', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_6', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_6', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_7', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_7', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_8', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_8', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_9', 		'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_9', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_10', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_10', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_11', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_11', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_12', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_12', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_13', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_13', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_14', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_14', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_15', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_15', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_16', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_16', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_17', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_17', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_18', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_18', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_19', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_19', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_20', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_20', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_21', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_21', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_22', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_22', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_23', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_23', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_24', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_24', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_25', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_25', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_26', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_26', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_27', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_27', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_28', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_28', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_29', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_29', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_30', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_30', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_31', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_31', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_32', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_32', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_33', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_33', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_34', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_34', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_35', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_35', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_36', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_36', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_37', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_37', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_38', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_38', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_39', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_39', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_40', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_40', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_41', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_41', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_42', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_42', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_43', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_43', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_44', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_44', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_45', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_45', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_46', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_46', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_47', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_47', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_48', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_48', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_49', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_49', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_50', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_50', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_51', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_51', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_52', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_52', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_53', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_53', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_54', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_54', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_55', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_55', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_56', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_56', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_57', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_57', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_58', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_58', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_59', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_59', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_60', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_60', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_61', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_61', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_62', 	'BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_62', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_1', 	'BUILDING_NC_MAG_FAITH_GAIN_TURN_1', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_2', 	'BUILDING_NC_MAG_FAITH_GAIN_TURN_2', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_3', 	'BUILDING_NC_MAG_FAITH_GAIN_TURN_3', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_4', 	'BUILDING_NC_MAG_FAITH_GAIN_TURN_4', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_5', 	'BUILDING_NC_MAG_FAITH_GAIN_TURN_5', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_1', 	'BUILDING_NC_MAG_FAITH_LOSS_TURN_1', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_2', 	'BUILDING_NC_MAG_FAITH_LOSS_TURN_2', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_3', 	'BUILDING_NC_MAG_FAITH_LOSS_TURN_3', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_4', 	'BUILDING_NC_MAG_FAITH_LOSS_TURN_4', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT'),
			('BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_5', 	'BUILDING_NC_MAG_FAITH_LOSS_TURN_5', 	'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT');
--==========================================================================================================================	
-- Buildings
--==========================================================================================================================	
INSERT INTO Buildings 	
			(Type, 					BuildingClass,	PrereqTech,	Cost, GoldMaintenance, FreeStartEra, MinAreaSize, DisplayPosition, GreatWorkCount, GreatWorkSlotType, ArtInfoEraVariation, NeverCapture, 	TradeRouteTargetBonus,	TradeRouteRecipientBonus,	SpecialistType,	SpecialistCount,	Description, 					Civilopedia, 					Help, 								Strategy,								ArtDefineTag, PortraitIndex, 	IconAtlas)
SELECT		('BUILDING_NC_KUTA'),	BuildingClass,	PrereqTech,	Cost, GoldMaintenance, FreeStartEra, MinAreaSize, DisplayPosition, GreatWorkCount, GreatWorkSlotType, ArtInfoEraVariation, 1, 				TradeRouteTargetBonus,	TradeRouteRecipientBonus,	SpecialistType,	SpecialistCount,	('TXT_KEY_BUILDING_NC_KUTA'),	('TXT_KEY_CIV5_NC_KUTA_TEXT'),	('TXT_KEY_BUILDING_NC_KUTA_HELP'),	('TXT_KEY_BUILDING_NC_KUTA_STRATEGY'),	ArtDefineTag, 3,				('NC_MAGUINDANAO_COLOR_ATLAS')
FROM Buildings WHERE Type = 'BUILDING_CASTLE';

INSERT INTO Buildings
			(Type,									BuildingClass,					Cost,	FaithCost,	GreatWorkCount,	Description,							ArtDefineTag,				NukeImmune,	HurryCostModifier,	MinAreaSize)
VALUES		('BUILDING_NC_MAGUINDANAO_XP_DUMMY',	'BUILDINGCLASS_NC_MAGUINDANAO',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1);

-- AHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH FUCK WHY DOESNT SQL HAVE A BASIC FOR LOOP THAT ACTUALLY WORKS
INSERT INTO Buildings
        (TYPE,                              		BuildingClass,									Cost,  FaithCost, GreatWorkCount,   NeverCapture,  NumTradeRouteBonus,	Description, 							NukeImmune, HurryCostModifier, 	MinAreaSize)
VALUES  ('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_0',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_0',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_1',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_1',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_2',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_2',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_3',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_3',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_4',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_4',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_5',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_5',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_6',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_6',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_7',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_7',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_8',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_8',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_9',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_9',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_10',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_10',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_11',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_11',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_12',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_12',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_13',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_13',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_14',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_14',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_15',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_15',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_16',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_16',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_17',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_17',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_18',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_18',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_19',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_19',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_20',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_20',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_21',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_21',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_22',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_22',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_23',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_23',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_24',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_24',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_25',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_25',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_26',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_26',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_27',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_27',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_28',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_28',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_29',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_29',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_30',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_30',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_31',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_31',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_32',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_32',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_33',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_33',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_34',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_34',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_35',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_35',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_36',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_36',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_37',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_37',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_38',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_38',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_39',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_39',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_40',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_40',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_41',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_41',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_42',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_42',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_43',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_43',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_44',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_44',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_45',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_45',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_46',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_46',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_47',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_47',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_48',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_48',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_49',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_49',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_50',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_50',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_51',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_51',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_52',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_52',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_53',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_53',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_54',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_54',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_55',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_55',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_56',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_56',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_57',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_57',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_58',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_58',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_59',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_59',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_60',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_60',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_61',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_61',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1),
		('BUILDING_NC_MAGUINDANAO_TRADE_DUMMY_62',	'BUILDINGCLASS_NC_MAGUINDANAO_TRADE_DUMMY_62',	-1,    -1,        -1,               1,             1,					'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	1,			-1,					-1);

INSERT INTO Buildings
			(Type,									BuildingClass,								Cost,	FaithCost,	GreatWorkCount,	Description,							ArtDefineTag,				NukeImmune,	HurryCostModifier,	MinAreaSize)
VALUES		('BUILDING_NC_MAG_FAITH_GAIN_TURN_1',	'BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_1',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_2',	'BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_2',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_3',	'BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_3',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_4',	'BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_4',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_5',	'BUILDINGCLASS_NC_MAG_FAITH_GAIN_TURN_5',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_LOSS_TURN_1',	'BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_1',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_LOSS_TURN_2',	'BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_2',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_LOSS_TURN_3',	'BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_3',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_LOSS_TURN_4',	'BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_4',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1),
			('BUILDING_NC_MAG_FAITH_LOSS_TURN_5',	'BUILDINGCLASS_NC_MAG_FAITH_LOSS_TURN_5',	-1,		-1,			-1,				'TXT_KEY_TRAIT_NC_MAGUINDANAO_SHORT',	'ART_DEF_BUILDING_GARDEN',	1,			-1,					-1);
INSERT INTO Building_YieldChanges 	
			(BuildingType, 							YieldType, 		Yield)
VALUES		('BUILDING_NC_MAG_FAITH_GAIN_TURN_1',	'YIELD_FAITH', 	2),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_2',	'YIELD_FAITH', 	2),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_3',	'YIELD_FAITH', 	2),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_4',	'YIELD_FAITH', 	2),
			('BUILDING_NC_MAG_FAITH_GAIN_TURN_5',	'YIELD_FAITH', 	2);
--==========================================================================================================================	
-- Building_ClassesNeededInCity
--==========================================================================================================================	
INSERT INTO Building_ClassesNeededInCity 	
			(BuildingType, 			BuildingClassType)
SELECT		('BUILDING_NC_KUTA'),	BuildingClassType
FROM Building_ClassesNeededInCity WHERE BuildingType = 'BUILDING_CASTLE';
--==========================================================================================================================	
-- Building_DomainFreeExperiences
--==========================================================================================================================				
INSERT INTO Building_DomainFreeExperiences
		(BuildingType,							DomainType,			Experience)
VALUES	('BUILDING_NC_MAGUINDANAO_XP_DUMMY',	'DOMAIN_LAND',		5),
		('BUILDING_NC_MAGUINDANAO_XP_DUMMY',	'DOMAIN_SEA',		5),
		('BUILDING_NC_MAGUINDANAO_XP_DUMMY',	'DOMAIN_AIR',		5);
--==========================================================================================================================	
-- Building_YieldChanges
--==========================================================================================================================	
INSERT INTO Building_YieldChanges 	
			(BuildingType, 			YieldType, 	Yield)
SELECT		('BUILDING_NC_KUTA'),	YieldType,	Yield
FROM Building_YieldChanges WHERE BuildingType = 'BUILDING_CASTLE';
--==========================================================================================================================	
-- Building_YieldModifiers
--==========================================================================================================================	
INSERT INTO Building_YieldModifiers 	
			(BuildingType, 			YieldType, 	Yield)
SELECT		('BUILDING_NC_KUTA'),	YieldType,	Yield
FROM Building_YieldModifiers WHERE BuildingType = 'BUILDING_CASTLE';
--==========================================================================================================================	
-- Building_Flavors
--==========================================================================================================================	
INSERT INTO Building_Flavors 	
			(BuildingType, 			FlavorType, Flavor)
SELECT		('BUILDING_NC_KUTA'),	FlavorType, Flavor
FROM Building_Flavors WHERE BuildingType = 'BUILDING_CASTLE';
--==========================================================================================================================
-- Units
--==========================================================================================================================
INSERT INTO Units
			(Type, 					Class, Cost, PrereqTech,	Combat, Moves, FaithCost, RequiresFaithPurchaseEnabled, CombatClass, MilitarySupport, MilitaryProduction, Domain, Pillage, IgnoreBuildingDefense, ObsoleteTech, GoodyHutUpgradeUnitClass, XPValueAttack, XPValueDefense, Conscription,  DefaultUnitAI, Description, 				Civilopedia, 						Help, 								Strategy,								AdvancedStartCost,	UnitArtInfo, 					UnitFlagIconOffset,	UnitFlagAtlas,					PortraitIndex, 	IconAtlas)
SELECT		('UNIT_NC_KARAKOA'),	Class, Cost, PrereqTech,	Combat, Moves, FaithCost, RequiresFaithPurchaseEnabled, CombatClass, MilitarySupport, MilitaryProduction, Domain, Pillage, IgnoreBuildingDefense, ObsoleteTech, GoodyHutUpgradeUnitClass, XPValueAttack, XPValueDefense, Conscription,  DefaultUnitAI, ('TXT_KEY_UNIT_NC_KARAKOA'),	('TXT_KEY_CIV5_NC_KARAKOA_TEXT'), 	('TXT_KEY_UNIT_NC_KARAKOA_HELP'), 	('TXT_KEY_UNIT_NC_KARAKOA_STRATEGY'),	AdvancedStartCost, 	('ART_DEF_UNIT_NC_KARAKOA'),	0,					('UNIT_FLAG_NC_KARAKOA_ATLAS'),	2,				('NC_MAGUINDANAO_COLOR_ATLAS')
FROM Units WHERE (Type = 'UNIT_PRIVATEER');
--==========================================================================================================================
-- UnitGameplay2DScripts
--==========================================================================================================================
INSERT INTO UnitGameplay2DScripts
			(UnitType, 				SelectionSound, FirstSelectionSound)
SELECT		('UNIT_NC_KARAKOA'), 	SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE (UnitType = 'UNIT_PRIVATEER');
--==========================================================================================================================
-- Unit_AITypes
--==========================================================================================================================
INSERT INTO Unit_AITypes
			(UnitType, 				UnitAIType)
SELECT		('UNIT_NC_KARAKOA'), 	UnitAIType
FROM Unit_AITypes WHERE (UnitType = 'UNIT_PRIVATEER');
--==========================================================================================================================
-- Unit_ClassUpgrades
--==========================================================================================================================
INSERT INTO Unit_ClassUpgrades
			(UnitType, 				UnitClassType)
SELECT		('UNIT_NC_KARAKOA'), 	UnitClassType
FROM Unit_ClassUpgrades WHERE (UnitType = 'UNIT_PRIVATEER');
--------------------------------------------------------------------------------------------------------------------------
-- UnitPromotions
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO UnitPromotions 
		(Type, 						Description, 						Help, 									Sound, 			 	CannotBeChosen, PortraitIndex,  IconAtlas, 			PediaType, 			PediaEntry)
VALUES	('PROMOTION_NC_KARAKOA',	'TXT_KEY_PROMOTION_NC_KARAKOA',		'TXT_KEY_PROMOTION_NC_KARAKOA_HELP',	'AS2D_IF_LEVELUP',  1, 			  	59, 			'ABILITY_ATLAS', 	'PEDIA_ATTRIBUTES', 'TXT_KEY_PROMOTION_NC_KARAKOA');
--==========================================================================================================================
-- Unit_FreePromotions
--==========================================================================================================================
INSERT INTO Unit_FreePromotions 	
		(UnitType, 			PromotionType)
SELECT	'UNIT_NC_KARAKOA',	PromotionType
FROM Unit_FreePromotions WHERE UnitType = 'UNIT_PRIVATEER';

INSERT INTO Unit_FreePromotions 		
		(UnitType, 			PromotionType)
VALUES	('UNIT_NC_KARAKOA',	'PROMOTION_NC_KARAKOA');
--==========================================================================================================================
-- Unit_Flavors
--==========================================================================================================================
INSERT INTO Unit_Flavors
			(UnitType,				FlavorType, Flavor)
SELECT		('UNIT_NC_KARAKOA'), 	FlavorType, Flavor
FROM Unit_Flavors WHERE (UnitType = 'UNIT_PRIVATEER');
--==========================================================================================================================	
-- Diplomacy_Responses
--==========================================================================================================================	
INSERT INTO Diplomacy_Responses
		(LeaderType,			ResponseType,								Response,													Bias)
VALUES  ('LEADER_NC_KUDARAT',	'RESPONSE_AI_DOF_BACKSTAB',					'TXT_KEY_LEADER_NC_KUDARAT_DENOUNCE_FRIEND%',				500),
        ('LEADER_NC_KUDARAT',	'RESPONSE_ATTACKED_HOSTILE',				'TXT_KEY_LEADER_NC_KUDARAT_ATTACKED_HOSTILE%',				500),
        ('LEADER_NC_KUDARAT',	'RESPONSE_DEFEATED',						'TXT_KEY_LEADER_NC_KUDARAT_DEFEATED%',						500),
        ('LEADER_NC_KUDARAT',	'RESPONSE_DOW_GENERIC',						'TXT_KEY_LEADER_NC_KUDARAT_DOW_GENERIC%',					500),
        ('LEADER_NC_KUDARAT',	'RESPONSE_FIRST_GREETING',					'TXT_KEY_LEADER_NC_KUDARAT_FIRSTGREETING%',					500),
        ('LEADER_NC_KUDARAT',	'RESPONSE_RESPONSE_TO_BEING_DENOUNCED',		'TXT_KEY_LEADER_NC_KUDARAT_RESPONSE_TO_BEING_DENOUNCED%',	500),
        ('LEADER_NC_KUDARAT',	'RESPONSE_WORK_AGAINST_SOMEONE',			'TXT_KEY_LEADER_NC_KUDARAT_DENOUNCE%',						500),
        ('LEADER_NC_KUDARAT',	'RESPONSE_WORK_WITH_US',					'TXT_KEY_LEADER_NC_KUDARAT_DEC_FRIENDSHIP%',				500);
