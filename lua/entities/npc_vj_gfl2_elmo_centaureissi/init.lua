AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "centaureissi"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.HealAllies = true 
ENT.HealAmount = 5

ENT.Element = "fire"
ENT.Element_FireIgniteTime = 5

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."hit6.wav",SndPrefix.."hit7.wav"}
