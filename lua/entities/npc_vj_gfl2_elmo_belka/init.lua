AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "belka"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."die2.wav",SndPrefix.."hit5.wav",SndPrefix.."hit6.wav"}

ENT.Element = "electric"
ENT.Element_ElectricRadius = 225
ENT.Element_ElectricDamage = 10
