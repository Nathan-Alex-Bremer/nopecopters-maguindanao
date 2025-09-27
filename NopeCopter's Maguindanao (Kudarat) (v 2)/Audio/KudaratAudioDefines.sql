--==========================================================================================================================	
-- Audio_Sounds
--==========================================================================================================================		
INSERT INTO Audio_Sounds 
			(SoundID, 								Filename, 				LoadType)
VALUES		('SND_LEADER_MUSIC_NC_KUDARAT_PEACE',	'Maguindanao_Peace',	'DynamicResident'),
			('SND_LEADER_MUSIC_NC_KUDARAT_WAR',		'Maguindanao_War', 		'DynamicResident');			
--==========================================================================================================================	
-- Audio_2DSounds
--==========================================================================================================================		
INSERT INTO Audio_2DSounds 
			(ScriptID, 										SoundID, 								SoundType,		TaperSoundtrackVolume,	MinVolume, 	MaxVolume,  IsMusic, Looping)
VALUES		('AS2D_LEADER_MUSIC_NC_KUDARAT_PEACE',		'SND_LEADER_MUSIC_NC_KUDARAT_PEACE',	'GAME_MUSIC', 	-1.0,					80, 		80, 		1, 		 0),
			('AS2D_LEADER_MUSIC_NC_KUDARAT_WAR', 		'SND_LEADER_MUSIC_NC_KUDARAT_WAR',	'GAME_MUSIC', 	-1.0,					70, 		70, 		1,		 0)
			('AS2D_AMBIENCE_LEADER_NC_KUDARAT_AMBIENCE',	'SND_AMBIENCE_ASKIA_AMBIENCE', 			'GAME_SFX', 	0.0,					50, 		50, 		0, 		 1)