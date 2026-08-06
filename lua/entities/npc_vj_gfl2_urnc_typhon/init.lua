AddCSLuaFile("shared.lua")
include('shared.lua')
ENT.VJ_NPC_Class = {"CLASS_GIRLS_FRONTLINE_URNC"}
ENT.Model = "models/prop/gfl2_typhon_body.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = 500

ENT.Tank_GunnerENT = "npc_vj_gfl2_urnc_typhon_gunner"
ENT.Tank_CollisionBoundSize = 100
ENT.Tank_CollisionBoundUp = 160

ENT.GFL2_DeepBlock = true

ENT.Tank_TurningSpeed = 3
ENT.Tank_DrivingSpeed = 300
