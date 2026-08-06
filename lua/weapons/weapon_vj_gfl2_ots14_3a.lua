AddCSLuaFile()

if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base = "weapon_vj_gfl2_base"
SWEP.PrintName = "#weapon_vj_gfl2_ots14_3a"
SWEP.Category = "GFL2"
	-- Main Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.WorldModel = "models/weapons/w_ots-14_ots14_3a.mdl"
util.PrecacheModel(SWEP.WorldModel)
SWEP.HoldType = "smg"
	-- NPC Settings ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.NPC_NextPrimaryFire = 0.1
SWEP.NPC_ReloadSound = {"weapons/ar/reload.wav"}
SWEP.NPC_HasSecondaryFire = true
SWEP.NPC_SecondaryFireSound = {"weapons/grenade_launcher1.wav"}
SWEP.NPC_SecondaryFireChance = 4
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage = GetConVarNumber("vj_gfl2_ots14_3a_d")
SWEP.Primary.Force = 1
SWEP.Primary.ClipSize = 30
SWEP.Primary.Ammo = "SMG1"
SWEP.NPC_CustomSpread = 0.3
SWEP.Primary.Sound = "GFL2_SNPC.Weapon_OTs14_3A.Shot"
SWEP.Primary.DistantSound = "GFL2_SNPC.Weapon_OTs14_3A.Shot_Dist"
SWEP.PrimaryEffects_MuzzleAttachment = "muzzle"
SWEP.PrimaryEffects_ShellAttachment = "ejectbrass"
SWEP.PrimaryEffects_ShellType = "RifleShellEject"

SWEP.Secondary.Automatic = true
SWEP.Secondary.Ammo = "SMG1_Grenade"

SWEP.MagazineModel = "models/prop/gfl2_ots-14_ots14_gun_magazine.mdl"

sound.Add({
	name = "GFL2_SNPC.Weapon_OTs14_3A.Shot",
	channel = CHAN_WEAPON,
	volume = 1.0,
	level = 80,
	pitch = {90, 110},
	sound = {"weapons/ar/ots14/fire1.wav","weapons/ar/ots14/fire2.wav","weapons/ar/ots14/fire3.wav","weapons/ar/ots14/fire4.wav"}
})

sound.Add({
	name = "GFL2_SNPC.Weapon_OTs14_3A.Shot_Dist",
	channel = CHAN_AUTO,
	volume = 1.0,
	level = 140,
	pitch = {90, 110},
	sound = {"weapons/ar/ots14/fire_dist1.wav","weapons/ar/ots14/fire_dist2.wav","weapons/ar/ots14/fire_dist3.wav","weapons/ar/ots14/fire_dist4.wav","weapons/ar/ots14/fire_dist5.wav","weapons/ar/ots14/fire_dist6.wav","weapons/ar/ots14/fire_dist7.wav","weapons/ar/ots14/fire_dist8.wav"}
})