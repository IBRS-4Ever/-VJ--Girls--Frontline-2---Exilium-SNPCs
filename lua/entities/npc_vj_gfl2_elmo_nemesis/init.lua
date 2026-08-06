AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "nemesis"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.Element = "acid"
ENT.Element_AcidTime = 10

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."hit3.wav",SndPrefix.."hit5.wav",SndPrefix.."hit6.wav"}

--ENT.AnimationSpeed = 0.5
