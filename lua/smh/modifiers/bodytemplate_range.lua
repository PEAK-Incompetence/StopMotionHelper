
MOD.Name = "Body Template Range (don't enable)";
MOD.BodyEnds = {}
MOD.SetRoot = true
MOD.Ghost = true
MOD.Default = false

local opt = SMH.Optimizations
local setPos = opt.PhysObjSetPos
local setAngles = opt.PhysObjSetAngles
local enableMotion = opt.PhysObjEnableMotion
local wake = opt.PhysObjWake
local getPhysicsObjectCount = opt.EntityGetPhysicsObjectCount
local getPhysicsObjectNum = opt.EntityGetPhysicsObjectNum
local BoneToPhysBone = SMH.BoneToPhysBone
local GetPhysBoneParent = SMH.GetPhysBoneParent

local lerpLinearVector = SMH.LerpLinearVector
local lerpLinearAngle = SMH.LerpLinearAngle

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

function MOD:Load(entity, data, settings)

    if settings and settings.IgnorePhysBones then
        return;
    end

    local count = entity:GetPhysicsObjectCount();
    local freezeAll = settings and settings.FreezeAll

    for i = 0, count - 1 do

        local pb = getPhysicsObjectNum(entity, i);

        local d = data[i];

        if not d or not pb then continue end

		setPos(pb, d.Pos, true);
		setAngles(pb, d.Ang);

        if freezeAll then
            enableMotion(pb, false);
        else
            enableMotion(pb, d.Moveable);
        end

        wake(pb);

    end

end

function MOD:LoadBetween(entity, data1, data2, percentage, settings)

    if settings and settings.IgnorePhysBones then
        return;
    end

    local count = entity:GetPhysicsObjectCount();
    local freezeAll = settings and settings.FreezeAll

    for i = 0, count - 1 do
        local pb = getPhysicsObjectNum(entity, i);

        local d1 = data1[i];
        local d2 = data2[i];

        if not d1 or not d2 or not pb then continue end

        local Pos = lerpLinearVector(d1.Pos, d2.Pos, percentage);
        local Ang = lerpLinearAngle(d1.Ang, d2.Ang, percentage);

        if freezeAll then
            enableMotion(pb, false);
        else
            enableMotion(pb, d1.Moveable);
        end
        setPos(pb, Pos, true);
        setAngles(pb, Ang);

        wake(pb);
    end

end

local ghostSettings = {
    FreezeAll = true
}

function MOD:LoadGhost(entity, ghost, data)
    return self:Load(ghost, data, ghostSettings)
end

function MOD:LoadGhostBetween(entity, ghost, data1, data2, percentage)
    return self:LoadBetween(ghost, data1, data2, percentage)
end

function MOD:Offset(data, origindata, worldvector, worldangle, hitpos)

    if not hitpos then
        hitpos = origindata.origin.Pos;
    end

    local newdata = {};

    for id, kdata in pairs(data) do

        local d = {};
        local Pos, Ang = WorldToLocal(kdata.Pos, kdata.Ang, origindata.origin.Pos, Angle(0, 0, 0));
        d.Pos, d.Ang = LocalToWorld(Pos, Ang, worldvector, worldangle);
        d.Pos = d.Pos + hitpos;

        if kdata.LocalPos and kdata.LocalAng then -- those shouldn't change
            d.LocalPos, d.LocalAng = kdata.LocalPos, kdata.LocalAng;
        end

        d.Moveable = kdata.Moveable;

        newdata[id] = d;
    end

    return newdata;

end

function MOD:OffsetDupe(entity, data, origindata)

    local pb = getPhysicsObjectNum(entity, 0);
    if not IsValid(pb) then return nil end

    local entPos, entAng = pb:GetPos(), pb:GetAngles();
    local newdata = {};

    for id, kdata in pairs(data) do

        local d = {};
        d.Pos, d.Ang = WorldToLocal(kdata.Pos, kdata.Ang, origindata.origin.Pos, origindata.origin.Ang);
        d.Pos, d.Ang = LocalToWorld(d.Pos, d.Ang, entPos, entAng);

        if kdata.LocalPos and kdata.LocalAng then -- those shouldn't change
            d.LocalPos, d.LocalAng = kdata.LocalPos, kdata.LocalAng;
        end

        d.Moveable = kdata.Moveable;

        newdata[id] = d;
    end

    return newdata;

end
