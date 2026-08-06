Subtitle_Base_Table = Subtitle_Base_Table or {} -- don't touch

local CharacterName = {
	["schinese"] = "米蒂尔：",
	["default"] = "Mityl: ",
	--["japanese"] = "ヴェクター：",
}
local CharacterColor = Color(190,130,50)

Subtitle_Base_Table["vo/jp/mityl/alert1.wav"] = {
	Speaker = CharacterName,
	SpeakerColor = CharacterColor,
	Subtitle = {
		["schinese"] = "冲呀冲呀，不要停！",
		["default"] = "Rush rush! Don't stop!",
	},
}

Subtitle_Base_Table["vo/jp/mityl/alert2.wav"] = {
	Speaker = CharacterName,
	SpeakerColor = CharacterColor,
	Subtitle = {
		["schinese"] = "别挡路啦。",
		["default"] = "Get out the way.",
	},
}

Subtitle_Base_Table["vo/jp/mityl/die1.wav"] = {
	Speaker = CharacterName,
	SpeakerColor = CharacterColor,
	Subtitle = {
		["schinese"] = "啊呀……被摆了一道。",
	},
}

Subtitle_Base_Table["vo/jp/mityl/die2.wav"] = {
	Speaker = CharacterName,
	SpeakerColor = CharacterColor,
	Subtitle = {
		["schinese"] = "开溜开溜，下次再和他们打！",
	},
}

Subtitle_Base_Table["vo/jp/mityl/hit6.wav"] = {
	Speaker = CharacterName,
	SpeakerColor = CharacterColor,
	Subtitle = {
		["schinese"] = "接下来要小心了呢～",
	},
}

Subtitle_Base_Table["vo/jp/mityl/hit7.wav"] = {
	Speaker = CharacterName,
	SpeakerColor = CharacterColor,
	Subtitle = {
		["schinese"] = "破防了，我演的。",
	},
}
