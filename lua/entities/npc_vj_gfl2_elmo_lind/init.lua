AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "lind"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.Bleeds = true
ENT.BloodColor = VJ.BLOOD_COLOR_RED
ENT.HasBloodParticle = true
ENT.HasBloodPool = true
ENT.HasBloodDecal = true

ENT.Weapon_FindCoverOnReload = true

ENT.GFL2CannotBeHecked = true

ENT.CanFlinch = true

ENT.Element = "acid"
ENT.Element_AcidTime = 3

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."die2.wav",SndPrefix.."die3.wav"}

function ENT:GFL2_CustomOnTakeDamage_BeforeDamage(dmginfo, hitgroup)
	dmginfo:ScaleDamage(0.75)
	return true
end