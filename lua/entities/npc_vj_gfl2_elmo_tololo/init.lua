AddCSLuaFile("shared.lua")
include('shared.lua')
local Name = "tololo"
ENT.Character = Name
local SndPrefix = "vo/jp/"..Name.."/"
ENT.Model = "models/gfl2/elmo/"..Name.."_combat.mdl"
util.PrecacheModel(ENT.Model)
ENT.StartHealth = GetConVarNumber("vj_gfl2_"..Name.."_h")
ENT.MeleeAttackDamage = GetConVarNumber("vj_gfl2_"..Name.."_d")

ENT.Element = "water"

ENT.SoundTbl_Death = {SndPrefix.."die1.wav",SndPrefix.."hit6.wav",SndPrefix.."hit7.wav"}

ENT.Drone = NULL

function ENT:GFL2_CustomInitialize() 
	local Drone = ents.Create("npc_vj_gfl2_elmo_tololo_uav")
	Drone:SetPos(self:GetPos() + self:GetUp() * 75)
	Drone:SetAngles(self:GetAngles())
	Drone:SetOwner(self)
	Drone.Owner = self
	Drone:Spawn()
	self.Drone = Drone
end

function ENT:GFL2_CustomOnRemove()
	if IsValid(self.Drone) then
		if !self.Dead then
			self.Drone:Remove()
		else
			self.Drone:TakeDamage(99999)
		end
	end
end