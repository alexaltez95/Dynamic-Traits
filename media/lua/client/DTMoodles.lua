local MoodleAPI = require("MoodleAPI/MoodleAPIClient");

-- OVERDOSE MOODLE
local function getDTOverdoseMoodleValue2()
    local player = getPlayer();
    if player:getModData().DTOverdose > 50 and player:getModData().DTOverdose <= 70 then
        return 2;
    end
    return 0;
end
local function getDTOverdoseMoodleValue3()
    local player = getPlayer();
    if player:getModData().DTOverdose > 70 and player:getModData().DTOverdose <= 85 then
        return 3;
    end
    return 0;
end
local function getDTOverdoseMoodleValue4()
    local player = getPlayer();
    if player:getModData().DTOverdose > 85 and player:getModData().DTOverdose <= 100 then
        return 4;
    end
    return 0;
end

MoodleAPI.AddMoodle("DTOverdose2", "media/ui/moodles/dtoverdose.png", "BAD", getDTOverdoseMoodleValue2);
MoodleAPI.AddMoodle("DTOverdose3", "media/ui/moodles/dtoverdose.png", "BAD", getDTOverdoseMoodleValue3);
MoodleAPI.AddMoodle("DTOverdose4", "media/ui/moodles/dtoverdose.png", "BAD", getDTOverdoseMoodleValue4);

-- ALLERGY MOODLE / SHARED WITH SNAKE'S MODPACK
local function getDTLGAllergyMoodleValue1()
    local player = getPlayer();
    if player:getModData().DTLGAllergy > 20 and player:getModData().DTLGAllergy <= 40 then
        return 1;
    end
    return 0;
end
local function getDTLGAllergyMoodleValue2()
    local player = getPlayer();
    if player:getModData().DTLGAllergy > 40 and player:getModData().DTLGAllergy <= 60 then
        return 2;
    end
    return 0;
end
local function getDTLGAllergyMoodleValue3()
    local player = getPlayer();
    if player:getModData().DTLGAllergy > 60 and player:getModData().DTLGAllergy <= 80 then
        return 3;
    end
    return 0;
end
local function getDTLGAllergyMoodleValue4()
    local player = getPlayer();
    if player:getModData().DTLGAllergy > 80 and player:getModData().DTLGAllergy <= 100 then
        return 4;
    end
    return 0;
end

MoodleAPI.AddMoodle("DTLGAllergy1", "media/ui/moodles/dtlgallergy.png", "BAD", getDTLGAllergyMoodleValue1);
MoodleAPI.AddMoodle("DTLGAllergy2", "media/ui/moodles/dtlgallergy.png", "BAD", getDTLGAllergyMoodleValue2);
MoodleAPI.AddMoodle("DTLGAllergy3", "media/ui/moodles/dtlgallergy.png", "BAD", getDTLGAllergyMoodleValue3);
MoodleAPI.AddMoodle("DTLGAllergy4", "media/ui/moodles/dtlgallergy.png", "BAD", getDTLGAllergyMoodleValue4);


local function getBloodlustMoodleValue2()
    local player = getPlayer();
    if player:getModData().DTstressIntelligence == true and player:getModData().DTunhappynessIntelligence == true and
            player:getModData().DTboredomIntelligence == true and player:getModData().DTangerIntelligence == true then
        if player:getModData().DTtimesinceLastKill >= 36 and player:getModData().DTtimesinceLastKill <= 72 then
            return 2;
        end
        return 0;
    else
        if player:getModData().DTtimesinceLastKill >= 12 and player:getModData().DTtimesinceLastKill <= 24 then
            return 2;
        end
        return 0;
    end
end

local function getBloodlustMoodleValue3()
    local player = getPlayer();
    if player:getModData().DTstressIntelligence == true and player:getModData().DTunhappynessIntelligence == true and
            player:getModData().DTboredomIntelligence == true and player:getModData().DTangerIntelligence == true then
        if player:getModData().DTtimesinceLastKill > 72 and player:getModData().DTtimesinceLastKill <= 120 then
            return 3;
        end
        return 0;
    else
        if player:getModData().DTtimesinceLastKill > 24 and player:getModData().DTtimesinceLastKill <= 48 then
            return 3;
        end
        return 0;
    end
end

local function getBloodlustMoodleValue4()
    local player = getPlayer();
    if player:getModData().DTstressIntelligence == true and player:getModData().DTunhappynessIntelligence == true and
            player:getModData().DTboredomIntelligence == true and player:getModData().DTangerIntelligence == true then
        if player:getModData().DTtimesinceLastKill > 120 then
            return 4;
        end
        return 0;
    else
        if player:getModData().DTtimesinceLastKill > 48 then
            return 4;
        end
        return 0;
    end
end

MoodleAPI.AddMoodle("DTBloodlust2", "media/ui/moodles/dtbloodlust.png", "BAD", getBloodlustMoodleValue2);
MoodleAPI.AddMoodle("DTBloodlust3", "media/ui/moodles/dtbloodlust.png", "BAD", getBloodlustMoodleValue3);
MoodleAPI.AddMoodle("DTBloodlust4", "media/ui/moodles/dtbloodlust.png", "BAD", getBloodlustMoodleValue4);