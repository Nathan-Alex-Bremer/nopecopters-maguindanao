--==========================================================================================================================
-- ArtDefine_StrategicView
--==========================================================================================================================	
INSERT INTO ArtDefine_StrategicView
		(StrategicViewType,			TileType,	Asset)
VALUES	('ART_DEF_UNIT_NC_KARAKOA',	'Unit',		'MagUnitFlagSV.dds');
------------------------------
-- ArtDefine_UnitInfos
------------------------------			
INSERT INTO ArtDefine_UnitInfos 
		(Type, 								DamageStates,	Formation)
SELECT	'ART_DEF_UNIT_NC_KARAKOA',			DamageStates, 	Formation
FROM ArtDefine_UnitInfos WHERE Type = 'ART_DEF_UNIT_FRIGATE';

------------------------------
-- ArtDefine_UnitInfoMemberInfos
------------------------------
INSERT INTO ArtDefine_UnitInfoMemberInfos 	
		(UnitInfoType,						UnitMemberInfoType,					NumMembers)
SELECT	'ART_DEF_UNIT_NC_KARAKOA', 			'ART_DEF_UNIT_MEMBER_NC_KARAKOA',	NumMembers
FROM ArtDefine_UnitInfoMemberInfos WHERE UnitInfoType = 'ART_DEF_UNIT_FRIGATE';
------------------------
-- ArtDefine_UnitMemberCombats
------------------------
INSERT INTO ArtDefine_UnitMemberCombats 
		(UnitMemberType,					EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation)
SELECT	'ART_DEF_UNIT_MEMBER_NC_KARAKOA',	EnableActions, DisableActions, MoveRadius, ShortMoveRadius, ChargeRadius, AttackRadius, RangedAttackRadius, MoveRate, ShortMoveRate, TurnRateMin, TurnRateMax, TurnFacingRateMin, TurnFacingRateMax, RollRateMin, RollRateMax, PitchRateMin, PitchRateMax, LOSRadiusScale, TargetRadius, TargetHeight, HasShortRangedAttack, HasLongRangedAttack, HasLeftRightAttack, HasStationaryMelee, HasStationaryRangedAttack, HasRefaceAfterCombat, ReformBeforeCombat, HasIndependentWeaponFacing, HasOpponentTracking, HasCollisionAttack, AttackAltitude, AltitudeDecelerationDistance, OnlyTurnInMovementActions, RushAttackFormation
FROM ArtDefine_UnitMemberCombats WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_FRIGATE';
------------------------
-- ArtDefine_UnitMemberInfos
------------------------
INSERT INTO ArtDefine_UnitMemberInfos 	
		(Type, 								Scale,		ZOffset, Domain, Model, 			MaterialTypeTag, MaterialTypeSoundOverrideTag)
SELECT	'ART_DEF_UNIT_MEMBER_NC_KARAKOA',	Scale*0.8,	ZOffset, Domain, 'karakoa.fxsxml',	MaterialTypeTag, MaterialTypeSoundOverrideTag
FROM ArtDefine_UnitMemberInfos WHERE Type = 'ART_DEF_UNIT_MEMBER_FRIGATE';
--==========================================================================================================================
-- IconTextureAtlases
--==========================================================================================================================
INSERT INTO IconTextureAtlases 
			(Atlas, 							IconSize, 	Filename, 						IconsPerRow, 	IconsPerColumn)
VALUES		('NC_MAGUINDANAO_COLOR_ATLAS', 		256, 		'MaguindanaoAtlas_256.dds',		2, 				2),
			('NC_MAGUINDANAO_COLOR_ATLAS', 		128, 		'MaguindanaoAtlas_128.dds',		2, 				2),
			('NC_MAGUINDANAO_COLOR_ATLAS', 		80, 		'MaguindanaoAtlas_80.dds',		2, 				2),
			('NC_MAGUINDANAO_COLOR_ATLAS', 		64, 		'MaguindanaoAtlas_64.dds',		2, 				2),
			('NC_MAGUINDANAO_COLOR_ATLAS', 		45, 		'MaguindanaoAtlas_45.dds',		2, 				2),
			('NC_MAGUINDANAO_COLOR_ATLAS', 		32, 		'MaguindanaoAtlas_32.dds',		2, 				2),
			('NC_MAGUINDANAO_ALPHA_ATLAS', 		64, 		'MaguindanaoAlphaAtlas64.dds',	1, 				1),
			('NC_MAGUINDANAO_ALPHA_ATLAS', 		48, 		'MaguindanaoAlphaAtlas48.dds',	1, 				1),
			('NC_MAGUINDANAO_ALPHA_ATLAS', 		32, 		'MaguindanaoAlphaAtlas32.dds',	1, 				1),
			('NC_MAGUINDANAO_ALPHA_ATLAS', 		24, 		'MaguindanaoAlphaAtlas24.dds',	1, 				1),
			('UNIT_FLAG_NC_KARAKOA_ATLAS',		32, 		'MagUnitFlag32.dds',			1, 				1);