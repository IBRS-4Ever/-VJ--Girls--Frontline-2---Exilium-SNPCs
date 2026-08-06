AddCSLuaFile()

if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base = "weapon_vj_gfl2_base"
SWEP.PrintName = "#weapon_vj_gfl2_m1895_revolver"
SWEP.Category = "GFL2"
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.WorldModel = "models/weapons/w_nagant_m1895_revolver.mdl"
util.PrecacheModel(SWEP.WorldModel)
SWEP.HoldType = "revolver"
	-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_NextPrimaryFire = 1
SWEP.NPC_ReloadSound = {"Weapon_SMG1.NPC_Reload"}
SWEP.NPC_HasSecondaryFire = false
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage = GetConVarNumber("vj_gfl2_m1895_revolver_d")
SWEP.Primary.Force = 1
SWEP.Primary.ClipSize = 7
SWEP.Primary.Ammo = "357"
SWEP.NPC_CustomSpread = 0
SWEP.Primary.Sound = "GFL2_SNPC.Weapon_M1895.Shot"
SWEP.Primary.DistantSound = "GFL2_SNPC.Weapon_M1895.Shot_Dist"
SWEP.PrimaryEffects_MuzzleAttachment = "muzzle"

SWEP.PrimaryEffects_SpawnShells = false

sound.Add({
	name = "GFL2_SNPC.Weapon_M1895.Shot",
	channel = CHAN_WEAPON,
	volume = 1.0,
	level = 80,
	pitch = {90, 110},
	sound = {"weapons/hg/m1895_revolver/fire1.wav","weapons/hg/m1895_revolver/fire2.wav","weapons/hg/m1895_revolver/fire3.wav","weapons/hg/m1895_revolver/fire4.wav","weapons/hg/m1895_revolver/fire5.wav"}
})

sound.Add({
	name = "GFL2_SNPC.Weapon_M1895.Shot_Dist",
	channel = CHAN_AUTO,
	volume = 1.0,
	level = 140,
	pitch = {90, 110},
	sound = {"weapons/hg/m1895_revolver/fire_dist1.wav","weapons/hg/m1895_revolver/fire_dist2.wav","weapons/hg/m1895_revolver/fire_dist3.wav","weapons/hg/m1895_revolver/fire_dist4.wav","weapons/hg/m1895_revolver/fire_dist5.wav"}
})