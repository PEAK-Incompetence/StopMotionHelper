
MOD.Name = "Face Template (don't enable)";
MOD.Flexes = {}
MOD.Default = false

local opt = SMH.Optimizations
local setFlexScale = opt.EntitySetFlexScale
local setFlexWeight = opt.EntitySetFlexWeight
local setNW2Float = opt.EntitySetNW2Float
local getFlexNum = opt.EntityGetFlexNum

local lerpLinear = SMH.LerpLinear

local function networkFlex(entity, index, weight)
    if GetConVar("smh_disablenetworking"):GetInt() > 0 then return end

    setNW2Float(entity, "faceposer_flex" .. index, weight)
end

--- @param entity Entity
--- @return table?
function MOD:Save(entity)

    local count = entity:GetFlexNum();
    if count <= 0 then return nil; end

    local data = {};

    data.Weights = {};

    for i = 0, count - 1 do
        if self.Flexes[entity:GetFlexName(i)] then
            data.Weights[i] = entity:GetFlexWeight(i);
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

    local count = getFlexNum(entity);
    if count <= 0 then return; end --Shouldn't happen, but meh

    for i, f in pairs(data.Weights) do
        setFlexWeight(entity, i, f);
        networkFlex(entity, i, f)
    end

end

function MOD:LoadBetween(entity, data1, data2, percentage)

    if self:IsEffect(entity) then
        entity = entity.AttachedEntity;
    end

    local count = getFlexNum(entity);
    if count <= 0 then return; end --Shouldn't happen, but meh

    for i = 0, count - 1 do

        local w1 = data1.Weights[i];
        local w2 = data2.Weights[i];
        if w1 and w2 then
            local w = lerpLinear(w1, w2, percentage);
    
            setFlexWeight(entity, i, w);
            networkFlex(entity, i, w)
        end
    end

end
