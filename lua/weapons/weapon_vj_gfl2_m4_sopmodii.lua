AddCSLuaFile()

if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base = "weapon_vj_gfl2_base"
SWEP.PrintName = "#weapon_vj_gfl2_m4_sopmodii"
SWEP.Category = "GFL2"
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.WorldModel = "models/weapons/w_soppo_m4_sopmodii.mdl"
util.PrecacheModel(SWEP.WorldModel)
SWEP.HoldType = "ar2"
	-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_NextPrimaryFire = 0.1
SWEP.NPC_ReloadSound = {"weapons/ar/reload.wav"}
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage = GetConVarNumber("vj_gfl2_m4_sopmodii_d")
SWEP.Primary.Force = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.Ammo = "SMG1"
SWEP.NPC_CustomSpread = 0.3
SWEP.Primary.Sound = "GFL2_SNPC.Weapon_M4_SOPMODII.Shot"
SWEP.Primary.DistantSound = "GFL2_SNPC.Weapon_M4_SOPMODII.Shot_Dist"
SWEP.PrimaryEffects_MuzzleAttachment = "muzzle"
SWEP.PrimaryEffects_ShellAttachment = "ejectbrass"
SWEP.PrimaryEffects_ShellType = "RifleShellEject"

SWEP.MagazineModel = "models/prop/gfl2_soppo_m4_sopmodii_magazine.mdl"

sound.Add({
	name = "GFL2_SNPC.Weapon_M4_SOPMODII.Shot",
	channel = CHAN_WEAPON,
	volume = 1.0,
	level = 80,
	pitch = {90, 110},
	sound = {"weapons/ar/hk416/fire1.wav","weapons/ar/hk416/fire2.wav","weapons/ar/hk416/fire3.wav","weapons/ar/hk416/fire4.wav","weapons/ar/hk416/fire5.wav","weapons/ar/hk416/fire6.wav"}
})

sound.Add({
	name = "GFL2_SNPC.Weapon_M4_SOPMODII.Shot_Dist",
	channel = CHAN_AUTO,
	volume = 1.0,
	level = 140,
	pitch = {90, 110},
	sound = {"weapons/ar/hk416/fire_dist1.wav","weapons/ar/hk416/fire_dist2.wav","weapons/ar/hk416/fire_dist3.wav","weapons/ar/hk416/fire_dist4.wav","weapons/ar/hk416/fire_dist5.wav","weapons/ar/hk416/fire_dist6.wav"}
})