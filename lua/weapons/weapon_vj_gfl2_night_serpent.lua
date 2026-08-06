AddCSLuaFile()

if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end
---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Base = "weapon_vj_gfl2_base"
SWEP.PrintName = "#weapon_vj_gfl2_night_serpent"
SWEP.MadeForNPCsOnly = true
SWEP.WorldModel = "models/weapons/w_sextans_night_serpent.mdl"
util.PrecacheModel(SWEP.WorldModel)
SWEP.HoldType = "melee"
	-- Primary Fire ---------------------------------------------------------------------------------------------------------------------------------------------
SWEP.Primary.Damage = 250 -- Damage
SWEP.IsMeleeWeapon = true -- Should this weapon be a melee weapon?
