
list.Set("ContentCategoryIcons", "Girls Frontline 2: Exilium", "icon16/gfl2.png")

util.PrecacheModel("models/ump9/ump9_cutout.mdl")
util.PrecacheSound("npc/roller/mine/rmine_blip3.wav")

list.Set("SpawnableEntities", "ump9_dummy", {
    PrintName = "UMP9 Training Dummy",
    ClassName = "ump9_dummy",
    Category = "Girls Frontline 2: Exilium"
})

local ENT = {}
ENT.Type = "ai"
ENT.Base = "base_ai"
ENT.PrintName = "UMP9 Training Dummy"
ENT.Author = "CosmoNoon"
ENT.Category = "Girls Frontline 2: Exilium"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.PhysicsSolidMask = CONTENTS_SOLID
ENT.Information = "A training dummy of UMP9 from Girls Frontline 2: Exilium"

if SERVER then

    function ENT:Initialize()
        self:SetModel("models/ump9/ump9_cutout.mdl")
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetCollisionGroup(COLLISION_GROUP_NPC)

        self:SetPos(self:GetPos() - Vector(0, 0, 10))
        self:SetNoDraw(true)

        timer.Simple(0.1, function()
            if not IsValid(self) then return end 

            self:EmitSound("doors/metal_stop1.wav", 100, 100, 1, CHAN_AUTO)

            self:SetNoDraw(false) 

            self:SetPos(self:GetPos() - Vector(0, 0, 90))

            timer.Create("STANDUP_" .. self:EntIndex(), 0, 9, function() 
                if not IsValid(self) then return end   

                self:SetPos(self:GetPos() + Vector(0, 0, 7.7))
            end)
        end)

        local phys = self:GetPhysicsObject()
        if phys:IsValid() then
            phys:Wake()
            phys:EnableMotion(false)
        end

        self:SetUseType(SIMPLE_USE)
    end

end

scripted_ents.Register(ENT, "ump9_dummy")
