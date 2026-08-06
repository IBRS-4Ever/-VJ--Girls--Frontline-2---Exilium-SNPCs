AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "cheeta"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.HasGrenadeAttack = true
ENT.GrenadeAttackEntity = "obj_gfl2_cheeta_grenade"

ENT.HealAllies = true 
ENT.HealDistance = 500
ENT.HealAmount = 2

ENT.Element = "fire"
ENT.Element_FireIgniteTime = 3

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."die2.wav",SndPrefix.."die3.wav"}

ENT.AnimationSpeed = 1.5
