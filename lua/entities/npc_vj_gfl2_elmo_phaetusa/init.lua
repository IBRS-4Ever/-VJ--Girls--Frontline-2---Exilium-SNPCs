AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "phaetusa"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.Element = "acid"
ENT.Element_AcidTime = 3

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."die2.wav",SndPrefix.."die3.wav"}

ENT.AnimationSpeed = 3

ENT.TimeUntilMeleeAttackDamage = 0.1
ENT.NextMeleeAttackTime = 0.1
ENT.NextAnyAttackTime_Melee = 0.1

function ENT:GFL2_CustomOnTakeDamage_AfterDamage(dmginfo, hitgroup) 
	dmginfo:ScaleDamage(0.25)
end
