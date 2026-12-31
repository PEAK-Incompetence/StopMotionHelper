
MOD.Name = "Bone Template (don't enable)";
MOD.BoneEnds = {}
MOD.Default = false

local opt = SMH.Optimizations
local manipulateBonePosition = opt.EntityManipulateBonePosition
local manipulateBoneAngles = opt.EntityManipulateBoneAngles
local manipulateBoneScale = opt.EntityManipulateBoneScale
local getBoneCount = opt.EntityGetBoneCount

local lerpLinear = SMH.LerpLinear
local lerpLinearVector = SMH.LerpLinearVector
local lerpLinearAngle = SMH.LerpLinearAngle

-- Adapted from fingerposer.lua
-- https://github.com/Facepunch/garrysmod/blob/7eca8adacc38defdfb2c257fda040d44470abf10/garrysmod/gamemodes/sandbox/entities/weapons/gmod_tool/stools/finger.lua
local function networkFingerVariables(ent)
    if GetConVar("smh_disablenetworking"):GetInt() > 0 then return end

    if not ent.FingerIndex then return end

    --- Network all finger values over. The client will choose the correct hand
    local VarsOnHand = 30
	
    for i = 1, VarsOnHand do
		local bone = ent.FingerIndex[ i ]
		if ( bone ) then
			local Ang = ent:GetManipulateBoneAngles( bone )
			ent:SetNW2Angle( Format( "finger_%s", i-1), Ang )
		end

	end
end


--- @param entity Entity
--- @return table?
function MOD:Save(entity)

    local count = entity:GetPhysicsObjectCount();
    if count <= 0 then return nil; end

    local data = {};

    local origin = entity:GetPhysicsObjectNum(0)
    data.origin = {
        Pos = origin:GetPos(),
        Ang = origin:GetAngles()
    }

    local endBones = {}
    for _, boneName in ipairs(self.BoneEnds) do
        local index = entity:LookupBone(boneName)
        if index then
            table.insert(endBones, index)
        end
    end

    for _, boneIndex in ipairs(endBones) do
        local walk = boneIndex
        -- Record up to the physics bone, excluding it
        while walk ~= -1 and SMH.BoneToPhysBone(entity, walk) == -1 do
            local newWalk = entity:GetBoneParent(walk)
            if not data[walk] then
                local record = false
                -- We're a child bone
                if newWalk >= 0 then
                    record = true
                end
                if record then
                    data[walk] = {
                        Pos = entity:GetManipulateBonePosition(walk),
                        Ang = entity:GetManipulateBoneAngles(walk),
                        Scale = entity:GetManipulateBoneScale(walk),
                    }
                end

            end
            walk = newWalk
        end
    end

    return data;

end

function MOD:LoadGhost(entity, ghost, data)
    self:Load(ghost, data);
end

function MOD:LoadGhostBetween(entity, ghost, data1, data2, percentage)
    self:LoadBetween(ghost, data1, data2, percentage);
end

function MOD:Load(entity, data)

    if self:IsEffect(entity) then
        entity = entity.AttachedEntity;
    end

    local count = getBoneCount(entity);

    for b = 0, count - 1 do

        local d = data[b];
        if d then
            manipulateBonePosition(entity, b, d.Pos);
            manipulateBoneAngles(entity, b, d.Ang);
            manipulateBoneScale(entity, b, d.Scale);
        end

    end

    networkFingerVariables(entity)
end

function MOD:LoadBetween(entity, data1, data2, percentage)

    if self:IsEffect(entity) then
        entity = entity.AttachedEntity;
    end

    local count = getBoneCount(entity);

    for b = 0, count - 1 do

        local d1 = data1[b];
        local d2 = data2[b];

        if d1 and d2 then
            local Pos = lerpLinearVector(d1.Pos, d2.Pos, percentage);
            local Ang = lerpLinearAngle(d1.Ang, d2.Ang, percentage);
            local Scale = lerpLinear(d1.Scale, d2.Scale, percentage);
    
            manipulateBonePosition(entity, b, Pos);
            manipulateBoneAngles(entity, b, Ang);
            manipulateBoneScale(entity, b, Scale);
        end

    end

    networkFingerVariables(entity)
end

