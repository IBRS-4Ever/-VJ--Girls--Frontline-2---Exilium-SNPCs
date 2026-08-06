AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.GFL2_Class_ELMO = false
ENT.GFL2_Class_URNC = true

local Name = "surtr"
--ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/urnc/"..Name..".mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.HullType = HULL_MEDIUM_TALL

ENT.Element = "fire"
ENT.Element_FireIgniteTime = 3

--ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."die2.wav",SndPrefix.."die3.wav",SndPrefix.."hit6.wav"}

function ENT:GFL2_CustomOnTakeDamage_AfterDamage(dmginfo, hitgroup) 
	dmginfo:ScaleDamage(0.25)
end
