require "MF_ISMoodle"
MF.createMoodle("dtemoverdose");
MF.createMoodle("dtembloodlust");
MF.createMoodle("dtemcaffeine");
MF.createMoodle("dtempillsallergy");
MF.createMoodle("dtemfoodallergy");

-- OVERDOSE MOODLE
function DTEMoverdoseMoodleUpdate(player)
    --print("Player overdose: " .. player:getModData().DTEMoverdose)
    if MF.getMoodle("dtemoverdose") ~= nil then
        if player:getModData().DTEMoverdose > 50 and player:getModData().DTEMoverdose <= 70 then
            MF.getMoodle("dtemoverdose"):setValue(0.3);
            --print("Moodle 2")
        elseif player:getModData().DTEMoverdose > 70 and player:getModData().DTEMoverdose <= 85 then
            MF.getMoodle("dtemoverdose"):setValue(0.2);
            --print("Moodle 3")
        elseif player:getModData().DTEMoverdose > 85 and player:getModData().DTEMoverdose <= 100 then
            MF.getMoodle("dtemoverdose"):setValue(0.1);
            --print("Moodle 4")
        else
            MF.getMoodle("dtemoverdose"):setValue(0.5);
            --print("No Moodle")
        end
    end
end

-- BLOODLUST MOODLE
function DTEMbloodlustMoodleUpdate(player)
    --print("Player bloodlust: " .. player:getModData().DTEMtimeSinceLastKill)
    if MF.getMoodle("dtembloodlust") ~= nil then
        if player:getModData().DTEMstressIntelligence == true and player:getModData().DTEMunhappynessIntelligence == true and
        player:getModData().DTEMboredomIntelligence == true and player:getModData().DTEMangerIntelligence == true then
            --print("All books")
            if player:getModData().DTEMtimeSinceLastKill >= 24 and player:getModData().DTEMtimeSinceLastKill <= 48 then
                MF.getMoodle("dtembloodlust"):setValue(0.4);
                --print("Moodle 1")
            elseif player:getModData().DTEMtimeSinceLastKill > 48 and player:getModData().DTEMtimeSinceLastKill <= 72 then
                MF.getMoodle("dtembloodlust"):setValue(0.3);
                --print("Moodle 2")
            elseif player:getModData().DTEMtimeSinceLastKill > 72 and player:getModData().DTEMtimeSinceLastKill <= 120 then
                MF.getMoodle("dtembloodlust"):setValue(0.2);
                --print("Moodle 3")
            elseif player:getModData().DTEMtimeSinceLastKill > 120 then
                MF.getMoodle("dtembloodlust"):setValue(0.1);
                --print("Moodle 4")
            else
                MF.getMoodle("dtembloodlust"):setValue(0.5);
                --print("No Moodle")
            end
        else
            --print("Not all books")
            if player:getModData().DTEMtimeSinceLastKill >= 12 and player:getModData().DTEMtimeSinceLastKill <= 24 then
                MF.getMoodle("dtembloodlust"):setValue(0.4);
                --print("Moodle 1")
            elseif player:getModData().DTEMtimeSinceLastKill > 24 and player:getModData().DTEMtimeSinceLastKill <= 48 then
                MF.getMoodle("dtembloodlust"):setValue(0.3);
                --print("Moodle 2")
            elseif player:getModData().DTEMtimeSinceLastKill > 48 and player:getModData().DTEMtimeSinceLastKill <= 72 then
                MF.getMoodle("dtembloodlust"):setValue(0.2);
                --print("Moodle 3")
            elseif player:getModData().DTEMtimeSinceLastKill > 72 then
                MF.getMoodle("dtembloodlust"):setValue(0.1);
                --print("Moodle 4")
            else
                MF.getMoodle("dtembloodlust"):setValue(0.5);
                --print("No Moodle")
            end
        end
    end
end

-- CAFFEINE MOODLE
function DTEMcaffeineMoodleUpdate(player)
    --print("Player caffeine: " .. player:getModData().DTEMcaffeineOnBody)
    --print("Player time since last caffeine: " .. player:getModData().DTEMtimeSinceLastCaffeine)
    if MF.getMoodle("dtemcaffeine") ~= nil then
        if player:getModData().DTEMcaffeineOnBody > 0 and player:HasTrait("AddictedToCaffeine") then
            MF.getMoodle("dtemcaffeine"):setValue(0.6);
            --print("Moodle 1 positive")
        elseif player:getModData().DTEMtimeSinceLastCaffeine > 1440 and player:HasTrait("AddictedToCaffeine") then
            MF.getMoodle("dtemcaffeine"):setValue(0.4);
            --print("Moodle 1 negative")
        else
            MF.getMoodle("dtemcaffeine"):setValue(0.5);
            --print("No Moodle")
        end
    end
end

-- FOOD ALLERGY MOODLE
function DTEMfoodAllergyMoodleUpdate(player)
    --print("Player food allergy: " .. player:getModData().DTEMfoodAllergy);
    if player:getModData().DTEMfoodAllergy > 20 and player:getModData().DTEMfoodAllergy <= 40 then
        MF.getMoodle("dtemfoodallergy"):setValue(0.4);
        --print("Moodle 1")
    elseif player:getModData().DTEMfoodAllergy > 40 and player:getModData().DTEMfoodAllergy <= 60 then
        MF.getMoodle("dtemfoodallergy"):setValue(0.3);
        --print("Moodle 2")
    elseif player:getModData().DTEMfoodAllergy > 60 and player:getModData().DTEMfoodAllergy <= 80 then
        MF.getMoodle("dtemfoodallergy"):setValue(0.2);
        --print("Moodle 3")
    elseif player:getModData().DTEMfoodAllergy > 80 and player:getModData().DTEMfoodAllergy <= 100 then
        MF.getMoodle("dtemfoodallergy"):setValue(0.1);
        --print("Moodle 4")
    else
        MF.getMoodle("dtemfoodallergy"):setValue(0.5);
        --print("No Moodle")
    end
end

-- PILLS ALLERGY MOODLE
function DTEMpillsAllergyMoodleUpdate(player)
    --print("Player pills allergy: " .. player:getModData().DTEMdrugsAllergy);
    if player:getModData().DTEMdrugsAllergy > 20 and player:getModData().DTEMdrugsAllergy <= 40 then
        MF.getMoodle("dtempillsallergy"):setValue(0.4);
        --print("Moodle 1")
    elseif player:getModData().DTEMdrugsAllergy > 40 and player:getModData().DTEMdrugsAllergy <= 60 then
        MF.getMoodle("dtempillsallergy"):setValue(0.3);
        --print("Moodle 2")
    elseif player:getModData().DTEMdrugsAllergy > 60 and player:getModData().DTEMdrugsAllergy <= 80 then
        MF.getMoodle("dtempillsallergy"):setValue(0.2);
        --print("Moodle 3")
    elseif player:getModData().DTEMdrugsAllergy > 80 and player:getModData().DTEMdrugsAllergy <= 100 then
        MF.getMoodle("dtempillsallergy"):setValue(0.1);
        --print("Moodle 4")
    else
        MF.getMoodle("dtempillsallergy"):setValue(0.5);
        --print("No Moodle")
    end
end