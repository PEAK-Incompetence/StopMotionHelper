include("smh/modifiers/bonetemplate.lua")

local modName = "fingers"
local refreshBody
do
    local directory = Format("smh_%s/", modName)
    function refreshBody()
        local files = file.Find(Format("%s/*.txt", directory), "DATA")
        for _, f in ipairs(files) do 
            local list = file.Read(Format("%s/%s", directory, f), "DATA")
            if list then
                for _, item in ipairs(string.Split(list, '\n')) do
                    table.insert(MOD.BoneEnds, string.TrimRight(item))
                end
            end
        end
    end
    refreshBody()

    -- Includes the fingers from the fingerposer by default
    -- This should only include the finger tips, but including
    -- all the fingers here works as well
    local default = [[ValveBiped.Bip01_L_Finger0
ValveBiped.Bip01_L_Finger01
ValveBiped.Bip01_L_Finger02
ValveBiped.Bip01_L_Finger1
ValveBiped.Bip01_L_Finger11
ValveBiped.Bip01_L_Finger12
ValveBiped.Bip01_L_Finger2
ValveBiped.Bip01_L_Finger21
ValveBiped.Bip01_L_Finger22
ValveBiped.Bip01_L_Finger3
ValveBiped.Bip01_L_Finger31
ValveBiped.Bip01_L_Finger32
ValveBiped.Bip01_L_Finger4
ValveBiped.Bip01_L_Finger41
ValveBiped.Bip01_L_Finger42
ValveBiped.Bip01_R_Finger0
ValveBiped.Bip01_R_Finger01
ValveBiped.Bip01_R_Finger02
ValveBiped.Bip01_R_Finger1
ValveBiped.Bip01_R_Finger11
ValveBiped.Bip01_R_Finger12
ValveBiped.Bip01_R_Finger2
ValveBiped.Bip01_R_Finger21
ValveBiped.Bip01_R_Finger22
ValveBiped.Bip01_R_Finger3
ValveBiped.Bip01_R_Finger31
ValveBiped.Bip01_R_Finger32
ValveBiped.Bip01_R_Finger4
ValveBiped.Bip01_R_Finger41
ValveBiped.Bip01_R_Finger42
bip_thumb_0_L
bip_thumb_1_L
bip_thumb_2_L
bip_index_0_L
bip_index_1_L
bip_index_2_L
bip_middle_0_L
bip_middle_1_L
bip_middle_2_L
bip_ring_0_L
bip_ring_1_L
bip_ring_2_L
bip_pinky_0_L
bip_pinky_1_L
bip_pinky_2_L
bip_thumb_0_R
bip_thumb_1_R
bip_thumb_2_R
bip_index_0_R
bip_index_1_R
bip_index_2_R
bip_middle_0_R
bip_middle_1_R
bip_middle_2_R
bip_ring_0_R
bip_ring_1_R
bip_ring_2_R
bip_pinky_0_R
bip_pinky_1_R
bip_pinky_2_R
Bip01_L_Finger0
Bip01_L_Finger01
Bip01_L_Finger02
Bip01_L_Finger1
Bip01_L_Finger11
Bip01_L_Finger12
Bip01_L_Finger2
Bip01_L_Finger21
Bip01_L_Finger22
Bip01_L_Finger3
Bip01_L_Finger31
Bip01_L_Finger32
Bip01_L_Finger4
Bip01_L_Finger41
Bip01_L_Finger42
Bip01_R_Finger0
Bip01_R_Finger01
Bip01_R_Finger02
Bip01_R_Finger1
Bip01_R_Finger11
Bip01_R_Finger12
Bip01_R_Finger2
Bip01_R_Finger21
Bip01_R_Finger22
Bip01_R_Finger3
Bip01_R_Finger31
Bip01_R_Finger32
Bip01_R_Finger4
Bip01_R_Finger41
Bip01_R_Finger42
Bip01 L Finger0
Bip01 L Finger01
Bip01 L Finger02
Bip01 L Finger1
Bip01 L Finger11
Bip01 L Finger12
Bip01 L Finger2
Bip01 L Finger21
Bip01 L Finger22
Bip01 L Finger3
Bip01 L Finger31
Bip01 L Finger32
Bip01 L Finger4
Bip01 L Finger41
Bip01 L Finger42
Bip01 R Finger0
Bip01 R Finger01
Bip01 R Finger02
Bip01 R Finger1
Bip01 R Finger11
Bip01 R Finger12
Bip01 R Finger2
Bip01 R Finger21
Bip01 R Finger22
Bip01 R Finger3
Bip01 R Finger31
Bip01 R Finger32
Bip01 R Finger4
Bip01 R Finger41
Bip01 R Finger42
L Finger0
L Finger01
L Finger02
L Finger1
L Finger11
L Finger12
L Finger2
L Finger21
L Finger22
L Finger3
L Finger31
L Finger32
L Finger4
L Finger41
L Finger42
R Finger0
R Finger01
R Finger02
R Finger1
R Finger11
R Finger12
R Finger2
R Finger21
R Finger22
R Finger3
R Finger31
R Finger32
R Finger4
R Finger41
R Finger42
thumb_base_L
thumb_mid_L
thumb_end_L
index_base_L
index_mid_L
index_end_L
mid_base_L
mid_mid_L
mid_end_L
ring_base_L
ring_mid_L
ring_end_L
pinky_base_L
pinky_mid_L
pinky_end_L
thumb_base_R
thumb_mid_R
thumb_end_R
index_base_R
index_mid_R
index_end_R
mid_base_R
mid_mid_R
mid_end_R
ring_base_R
ring_mid_R
ring_end_R
pinky_base_R
pinky_mid_R
pinky_end_R
thumb2_0_A_L
thumb2_1_A_L
thumb2_2_A_L
index2_0_A_L
index2_1_A_L
index2_2_A_L
mid2_0_A_L
mid2_1_A_L
mid2_2_A_L
thumb3_0_A_R
thumb3_1_A_R
thumb3_2_A_R
index3_0_A_R
index3_1_A_R
index3_2_A_R
mid3_0_A_R
mid3_1_A_R
mid3_2_A_R
thumb_0_L
thumb_1_L
thumb_2_L
index_0_L
index_1_L
index_2_L
mid_0_L
mid_1_L
mid_2_L
ring_0_L
ring_1_L
ring_2_L
thumb_0_R
thumb_1_R
thumb_2_R
index_0_R
index_1_R
index_2_R
mid_0_R
mid_1_R
mid_2_R
ring_0_R
ring_1_R
ring_2_R
pinky_0_R
pinky_1_R
pinky_2_R
pinky_0_L
pinky_1_L
pinky_2_L
Dog_Model.Thumb1_L
Dog_Model.Thumb2_L
Dog_Model.Index1_L
Dog_Model.Index2_L
Dog_Model.Index3_L
Dog_Model.Pinky1_L
Dog_Model.Pinky2_L
Dog_Model.Pinky3_L
Dog_Model.Thumb1_R
Dog_Model.Thumb2_R
Dog_Model.Thumb3_R
Dog_Model.Index1_R
Dog_Model.Index2_R
Dog_Model.Index3_R
Dog_Model.Pinky1_R
Dog_Model.Pinky2_R
Dog_Model.Pinky3_R
ValveBiped.index1_L
ValveBiped.index2_L
ValveBiped.index3_L
ValveBiped.pinky1_L
ValveBiped.pinky2_L
ValveBiped.pinky3_L
ValveBiped.index1_R
ValveBiped.index2_R
ValveBiped.index3_R
ValveBiped.pinky1_R
ValveBiped.pinky2_R
ValveBiped.pinky3_R
]]


    local function initializeDirectory(check)
        if not file.IsDir(directory, "DATA") then
            file.CreateDir(directory)
        end
        local path = Format("%s/%s", directory, "valve.txt")
        if check or not file.Read(path) then
            local s = default
            file.Write(path, s)
        end
    end
    concommand.Add(Format("smh_%s_refresh", modName), function (ply, cmd, args, argStr)
        initializeDirectory(true) 
    end)
    initializeDirectory(false)
end

MOD.Name = "Fingers"
MOD.Default = false