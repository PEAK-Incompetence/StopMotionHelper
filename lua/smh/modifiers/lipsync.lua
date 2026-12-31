include("smh/modifiers/flextemplate.lua")

local modName = "lipsync"
local refreshBody
do
    local directory = Format("smh_%s/", modName)
    function refreshBody()
        local files = file.Find(Format("%s/*.txt", directory), "DATA")
        for _, f in ipairs(files) do 
            local list = file.Read(Format("%s/%s", directory, f), "DATA")
            if list then
                for _, item in ipairs(string.Split(list, '\n')) do
                    MOD.Flexes[string.TrimRight(item)] = true
                end
            end
        end
    end
    refreshBody()

    local default = [[DS
MB
P
ER
RR
SH
EEE
WQU
FFF
AIY
AH
ST
LTH
UH
OH
GK
N
EE
T
TH
PP
WQ
OO
Y
FV
AE
AW
AE2
AH2
IH
left_FoldLipLo
right_FoldLipLo
left_FoldLipUp
right_FoldLipUp
left_LipCnrTwst
right_LipCnrTwst
left_LipLoV
right_LipLoV
left_LipStick
right_LipStick
left_LipUpV
right_LipUpV
left_LipsV
right_LipsV
left_PuckerLipLo
right_PuckerLipLo
left_PuckerLipUp
right_PuckerLipUp
left_PuffLipLo
right_PuffLipLo
left_PuffLipUp
right_PuffLipUp
JawD
JawH
JawV
TongueD
TongueH
TongueV
left_Platysmus
right_Platysmus
left_upper_raiser
right_upper_raiser
chin_raiser
left_part
right_part
left_mouth_drop
right_mouth_drop
left_puckerer
right_puckerer
left_funneler
right_funneler
left_stretcher
right_stretcher
bite
presser
tightener
jaw_clencher
jaw_drop
TongueCurl
TongueWidth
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

MOD.Name = "Lip Sync"
MOD.Default = false