AddCSLuaFile()
if (!file.Exists("autorun/vj_base_autorun.lua","LUA")) then return end

ENT.Type 			= "anim"
ENT.Base 			= "obj_vj_projectile_base"
ENT.PrintName		= "Deichgraf's Missile"
ENT.Category		= "Projectiles"

if (CLIENT) then
	local Name = "Deichgraf's Grenade"
	local LangName = "obj_gfl2_missile_grenade"
	language.Add(LangName, Name)
	killicon.Add(LangName,"HUD/killicons/default",Color(255,80,0,255))
	language.Add("#"..LangName, Name)
	killicon.Add("#"..LangName,"HUD/killicons/default",Color(255,80,0,255))
end
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
if !SERVER then return end

ENT.Model = "models/weapons/w_missile.mdl"
util.PrecacheModel(ENT.Model)
ENT.MoveCollideType = nil
ENT.CollisionGroupType = nil
ENT.SolidType = SOLID_VPHYSICS
ENT.DoesRadiusDamage = true 
ENT.RadiusDamageRadius = 250 
ENT.RadiusDamage = 125 
ENT.RadiusDamageUseRealisticRadius = true 
ENT.RadiusDamageType = bit.bor(DMG_BLAST,DMG_AIRBOAT)
ENT.RadiusDamageForce = 90 
ENT.DecalTbl_DeathDecals = {"Scorch"}
ENT.SoundTbl_OnCollide = {"sfx/cheeta_grenade_explode.wav"}

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomPhysicsObjectOnInitialize(phys)
	phys:Wake()
	phys:EnableGravity(true) -- 关闭重力
	phys:SetBuoyancyRatio(0)
	phys:EnableDrag(false)    -- 关闭空气阻力
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnInitialize()
	--util.SpriteTrail( self, 0, Color( 255, 255, 255), false, 32, 0, 1, 1 / ( 15 + 1 ) * 0.5, "trails/laser" )
	ParticleEffectAttach("Rocket_Smoke_Trail", PATTACH_ABSORIGIN_FOLLOW, self, 0) // "rocket_smoke"
	ParticleEffectAttach("vj_rocket_idle2", PATTACH_ABSORIGIN_FOLLOW, self, 0) // "smoke_burning_engine_01"
	self:EmitSound("sfx/grenade_throw_1.wav")

	self.Missile_Speed = 1500
	self.Missile_TurnSpeed = 45
	self.Missile_TurnSpeed_Player = 20
	self.Missile_Target = nil  
	self.NextTargetFindT = 0   
	self.Time_BeforeRocketActive = CurTime() + 1
	self.Time_BeforeRocketDeactive = self.Time_BeforeRocketActive + 5

	-- 初始锁定主人在发射导弹时的当前目标
	local Owner = self:GetOwner()
	if IsValid(Owner) then
		if IsValid(Owner:GetEnemy()) then
			self.Missile_Target = Owner:GetEnemy()
			self:EmitSound("buttons/blip1.wav", 75, 120, 0.4)
		end
	end
end

function ENT:FindNewTargetInCone()
	local owner = self:GetOwner()
	if !IsValid(owner) then return nil end

	local myPos = self:GetPos()
	local myForward = self:GetForward()
	local closestTarget = nil
	local closestDist = 999999 

	local coneEnts = ents.FindInCone(myPos, myForward, 2500, math.cos(math.rad(60)))

	for _, ent in pairs(coneEnts) do
		if IsValid(ent) and (ent:IsNPC() or ent:IsPlayer()) and ent:Health() > 0 and ent != self and ent != owner then
			if owner:Disposition(ent) == D_HT or owner:Disposition(ent) == D_FR then
				
				local entPos = ent:BodyTarget(myPos) or ent:GetPos()
				local tr = util.TraceLine({
					start = myPos,
					endpos = entPos,
					filter = {self, owner, ent},
					mask = MASK_SOLID
				})
				
				if !tr.Hit then
					local dist = myPos:DistToSqr(entPos)
					if dist < closestDist then
						closestDist = dist
						closestTarget = ent
					end
				end
			end
		end
	end

	return closestTarget
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CustomOnThink()
	if CurTime() < self.Time_BeforeRocketActive then return end
	if self:WaterLevel() == 3 then self:StopParticles() return end
	local phys = self:GetPhysicsObject()
	if !IsValid(phys) then return end

	if CurTime() > self.Time_BeforeRocketDeactive then
		self:StopParticles()
		ParticleEffectAttach("Rocket_Smoke_Trail", PATTACH_ABSORIGIN_FOLLOW, self, 0)
		phys:Wake()
		phys:EnableGravity(true) -- 关闭重力
		phys:SetBuoyancyRatio(0)
		phys:EnableDrag(true)    -- 关闭空气阻力
		return
	end

	local currentDir = self:GetForward()
	local targetDir = currentDir -- 默认缺省状态：保持当前方向直飞

	-- 1. 动态检查当前目标是否失效（断开、死亡、或无敌）
	if !IsValid(self.Missile_Target) or !self.Missile_Target:Alive() then
		
		self.Missile_Target = nil -- 彻底清除当前目标
		
		-- 2. 只有在没有初始目标（或初始目标已死）的情况下，才允许每 0.25 秒进行前方 60 度新目标检索
		if CurTime() > self.NextTargetFindT then
			if IsValid(self:GetOwner()) and self:GetOwner():GetEnemy() then
				self.Missile_Target = self:GetOwner():GetEnemy()
			end
			local newEnemy = self:FindNewTargetInCone()
			if IsValid(newEnemy) then
				self.Missile_Target = newEnemy
				self:EmitSound("buttons/blip1.wav", 75, 120, 0.4)
			end
			self.NextTargetFindT = CurTime() + 0.1
		end
	end

	-- 3. 轨迹运动学平滑修正
	if IsValid(self.Missile_Target) then
		-- 拥有有效目标（无论是死追的初始目标，还是新锁定的视野内敌人）
		local targetPos = self.Missile_Target:BodyTarget(self:GetPos()) or self.Missile_Target:GetPos()
		local desiredDir = (targetPos - self:GetPos()):GetNormalized()
		
		-- 使用 LerpVector 在当前方向与理想方向间平滑切入，模拟转弯角度限制
		if (self.Missile_Target:IsPlayer()) then
			targetDir = LerpVector(self.Missile_TurnSpeed_Player * FrameTime(), currentDir, desiredDir):GetNormalized()
		else
			targetDir = LerpVector(self.Missile_TurnSpeed * FrameTime(), currentDir, desiredDir):GetNormalized()
		end
		
	else
		-- 没有任何有效目标：targetDir 沿用当前的 currentDir，直线飞行直至碰撞
	end
	-- 4. 应用朝向与飞行速度
	self:SetAngles(targetDir:Angle())
	phys:SetVelocity(targetDir * self.Missile_Speed)
end

---------------------------------------------------------------------------------------------------------------------------------------------
local defAngle = Angle(0, 0, 0)
local vecZ4 = Vector(0, 0, 4)
local vezZ100 = Vector(0, 0, 100)

function ENT:DeathEffects(data,phys)
	local selfPos = self:GetPos()
	
	local effectData = EffectData()
	effectData:SetOrigin(self:GetPos())
	util.Effect("Explosion", effectData)
	
	local expLight = ents.Create("light_dynamic")
	expLight:SetKeyValue("brightness", "4")
	expLight:SetKeyValue("distance", "300")
	expLight:SetLocalPos(selfPos)
	expLight:SetLocalAngles(self:GetAngles())
	expLight:Fire("Color", "255 150 0")
	expLight:SetParent(self)
	expLight:Spawn()
	expLight:Activate()
	expLight:Fire("TurnOn", "", 0)
	self:DeleteOnRemove(expLight)
	util.ScreenShake(self:GetPos(), 100, 200, 1, 2500)

	self:SetLocalPos(selfPos + vecZ4) 
	local tr = util.TraceLine({
		start = self:GetPos(),
		endpos = self:GetPos() - vezZ100,
		filter = self
	})
	util.Decal(VJ_PICK(self.DecalTbl_DeathDecals), tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal)
	
	self:DoDamageCode()
	self:SetDeathVariablesTrue(nil, nil, false)
	self:Remove()
end
