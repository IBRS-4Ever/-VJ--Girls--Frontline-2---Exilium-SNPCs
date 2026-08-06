ENT.Base 			= "npc_vj_human_base"
ENT.Type 			= "ai"
ENT.PrintName 		= "GFL2 BASE"
ENT.Category		= "Girls' Frontline 2"
ENT.Author			= "IBRS"

ENT.SquadName		= "N/A"
ENT.BodyModel		= "N/A"

ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.AutomaticFrameAdvance = false

function ENT:GFL2_CustomOnDraw() end

function ENT:CustomOnDraw()
	if self:GetNWInt( "Shield" ) > 0 then
		if GetConVar("vj_gfl2_draw_shield"):GetBool() then
			render.SetMaterial( Material("models/props_combine/portalball001_sheet") )
			--render.SetMaterial( Material("models/wireframe") )
			--render.SetMaterial( Material("effect/vj_gfl2_camo") )
			local pos = self:GetBonePosition(0)
			render.DrawSphere( pos, 50, 30, 30, Color( 255, 255, 255, 100 ) )
		end

		if ( self:GetPos():Distance( EyePos() ) > 512 ) then return end
		local pos = self:GetBonePosition(self:LookupBone("ValveBiped.Bip01_Head1")) + Vector(0,0,20)
		local angle = ( pos - EyePos() ):GetNormalized():Angle()
		angle = Angle( 0, angle.y, 0 )
		angle:RotateAroundAxis( angle:Up(), -90 )
		angle:RotateAroundAxis( angle:Forward(), 90 )
		cam.Start3D2D( pos, angle, 0.1)
			local tW, tH = surface.GetTextSize( string.format(language.GetPhrase("vj_gfl2_snpcs.shield_count"), self:GetNWInt( "Shield" )) )
			local padX = 20
			local padY = 5
			surface.SetDrawColor( 0, 0, 0, 100 )
			surface.DrawRect( -tW / 2 - padX, -padY, tW + padX * 2, tH + padY * 2 )
			draw.SimpleText( string.format(language.GetPhrase("vj_gfl2_snpcs.shield_count"), self:GetNWInt( "Shield" )), "DermaLarge", -tW / 2, 0, color_white )
		cam.End3D2D()
	end
	self:GFL2_CustomOnDraw()
--[[ 	local Shadow = ClientsideModel( self:GetModel() )
	for i = 0, Shadow:GetBoneCount() do
		local Pos, Ang = self:GetBonePosition(i)
		if Pos then Shadow:ManipulateBonePosition(i,Pos) end
		if Ang then Shadow:ManipulateBoneAngles(i,Ang) end
		timer.Simple(0.1,function() 
			if IsValid(Shadow) then Shadow:Remove() end
		end)
	end ]]
end
function ENT:MatFootStepQCEvent(data) end