AddCSLuaFile("shared.lua")
include('shared.lua')
ENT.VJ_NPC_Class = {"CLASS_GIRLS_FRONTLINE_URNC"}
ENT.Model = "models/gf2/urnc/typhon_body.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = 500

ENT.Tank_GunnerENT = "npc_vj_gf2_typhon_gunner"
ENT.Tank_CollisionBoundSize = 100
ENT.Tank_CollisionBoundUp = 160

ENT.GF2_DeepBlock = true

ENT.Tank_TurningSpeed = 3
ENT.Tank_DrivingSpeed = 300
