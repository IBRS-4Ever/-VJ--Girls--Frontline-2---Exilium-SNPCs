AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "colphne"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.HealAllies = true 
ENT.HealDistance = 750
ENT.HealAmount = 3

ENT.Element = "water"

ENT.HasItemDropsOnDeath = true
ENT.ItemDropsOnDeathChance = 1
ENT.ItemDropsOnDeath_EntityList = {"sent_gfl2_colphne_healthkit","sent_gfl2_colphne_bandage","sent_gfl2_colphne_syringe"}

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."die2.wav",SndPrefix.."die3.wav"}

ENT.AnimationSpeed = 1.25
