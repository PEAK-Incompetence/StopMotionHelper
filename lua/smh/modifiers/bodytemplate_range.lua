include("smh/modifiers/bodytemplate.lua")

MOD.Name = "Body Template Range (don't enable)";

local opt = SMH.Optimizations
local getPhysicsObjectNum = opt.EntityGetPhysicsObjectNum
local BoneToPhysBone = SMH.BoneToPhysBone
local GetPhysBoneParent = SMH.GetPhysBoneParent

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
    for _, boneNamePair in ipairs(self.BodyEnds) do
        local boneIdEnd, boneIdStart = entity:LookupBone(boneNamePair[1]), entity:LookupBone(boneNamePair[2])
        if boneIdEnd and boneIdStart then
            local physIndexEnd = BoneToPhysBone(entity, boneIdEnd)
            local physIndexStart = BoneToPhysBone(entity, boneIdStart)
            if boneIdEnd and physIndexEnd ~= -1 and boneIdStart and physIndexStart ~= -1 then
                table.insert(endBones, {physIndexEnd, physIndexStart})
            end
        end
    end

    for _, physIndexPair in ipairs(endBones) do
        local walk = physIndexPair[1]
        while walk ~= -1 do
            local newWalk = GetPhysBoneParent(entity, walk)
            if not data[walk] then
                local pb = getPhysicsObjectNum(entity, walk)
                local record = false
                if self.SetRoot then
                    record = true
                else
                    -- We're a child bone
                    if newWalk >= 0 then
                        record = true
                    end
                end
                if record then
                    data[walk] = {
                        Pos = pb:GetPos(),
                        Ang = pb:GetAngles(),
                        Moveable = pb:IsMoveable(),
                    }
                end

            end
            -- First, record the start index, and then break off
            if physIndexPair[2] == walk then
                break
            end
            walk = newWalk
        end
    end

    return data;

end