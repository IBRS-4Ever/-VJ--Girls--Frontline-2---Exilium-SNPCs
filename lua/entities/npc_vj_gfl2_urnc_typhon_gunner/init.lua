AddCSLuaFile("shared.lua")
include('shared.lua')
ENT.VJ_NPC_Class = {"CLASS_GIRLS_FRONTLINE_URNC"}
ENT.Model = "models/prop/gfl2_typhon_gunner.mdl"
util.PrecacheModel(ENT.Model)

ENT.Tank_TurningSpeed = 15

local BulletPos = Vector(120, 0, 100)
ENT.Tank_Shell_SpawnPos = BulletPos
ENT.Tank_Shell_VelocitySpeed = 3000
ENT.Tank_Shell_MuzzleFlashPos = BulletPos
ENT.Tank_Shell_ParticlePos = BulletPos

ENT.GFL2_DeepBlock = true

ENT.Tank_Shell_FireMin = 100
ENT.Tank_Shell_NextFireTime = 0
ENT.Tank_Shell_TimeUntilFire = 1.5