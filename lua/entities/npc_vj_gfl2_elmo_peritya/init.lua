AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "peritya"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.Element = "acid"
ENT.Element_AcidTime = 7

ENT.HasGrenadeAttack = true
ENT.GrenadeAttackEntity = "obj_gfl2_peritya_grenade"

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."hit9.wav",SndPrefix.."hit10.wav"}

--ENT.AnimationSpeed = 0.75
