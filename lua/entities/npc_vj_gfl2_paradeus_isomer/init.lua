AddCSLuaFile("shared.lua")
include('shared.lua')
ENT.GFL2_Class_ELMO = false
ENT.GFL2_Class_Paradeus = true
local Name = "isomer"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/paradeus/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.Element = "acid"
ENT.Element_AcidTime = 3
