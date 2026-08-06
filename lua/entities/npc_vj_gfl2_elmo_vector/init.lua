AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "vector"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.Element = "fire"
ENT.Element_FireIgniteTime = 3

ENT.HasGrenadeAttack = true
ENT.GrenadeAttackEntity = "obj_gfl2_vector_incendiary_grenade"

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."hit6.wav",SndPrefix.."hit7.wav"}

ENT.AnimationSpeed = 1.5
