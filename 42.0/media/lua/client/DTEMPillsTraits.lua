require "TimedActions/ISTakePillAction"

local DTtraitsByPills = {}
DTtraitsByPills.ISTakePillAction = {}

DTtraitsByPills.ISTakePillAction.perform = ISTakePillAction.perform
function ISTakePillAction:perform()
    DTtraitsByPills.ISTakePillAction.perform(self)
    --print("DT Logger: running ISTakePillAction:perform function");
    --print("DT Logger: Just took a " .. self.item:getType() .. " pill (getType)");
    local player = self.character;
    local pill = self.item;
    -- ANTIDEPRESSANTS
    if pill:getType() == "PillsAntiDep" and player:getModData().DTEMisMelancholicTrait == true then
        player:getModData().DTEMpillsAntidepressants = player:getModData().DTEMpillsAntidepressants - 48;
        if player:getModData().DTEMpillsAntidepressants < 0 then
            player:getModData().DTEMpillsAntidepressants = 0;
        end
        if player:getModData().DTEMpillsAntidepressants <= 48 and player:HasTrait("Melancholic") then
            player:getTraits():remove("Melancholic");
            HaloTextHelper.addTextWithArrow(player, getText("UI_trait_Melancholic"), false, HaloTextHelper.getColorGreen());
        end
    -- BETABLOCKERS
    elseif pill:getType() == "PillsBeta" and player:getModData().DTEMisNervousWreckTrait == true then
        player:getModData().DTEMpillsBetaBlockers = player:getModData().DTEMpillsBetaBlockers - 48;
        if player:getModData().DTEMpillsBetaBlockers < 0 then
            player:getModData().DTEMpillsBetaBlockers = 0;
        end
        if player:getModData().DTEMpillsBetaBlockers <= 48 and player:HasTrait("NervousWreck") then
            player:getTraits():remove("NervousWreck");
            HaloTextHelper.addTextWithArrow(player, getText("UI_trait_NervousWreck"), false, HaloTextHelper.getColorGreen());
        end
    --elseif pill:getType() == "Pills" then
    end
    -- If too many pills are taken together an overdose can occur
    if pill:getType() == "PillsVitamins" then
        DTEMoverdoseIncrease(player, 10);
        if player:HasTrait("PillsAllergy") then
            DTEMallergyIncrease(player, 15);
        end
        player:getModData().DTEMtimeSinceLastCaffeine = 0
        player:getModData().DTEMcaffeineOnBody = player:getModData().DTEMcaffeineOnBody + 50
        player:getModData().DTEMaddictedToCaffeineTrait = player:getModData().DTEMaddictedToCaffeineTrait - 100
        --print("DT Logger: DTtimeSinceLastCaffeine value is " .. player:getModData().DTEMtimeSinceLastCaffeine)
        --print("DT Logger: DTcaffeineOnBody value is " .. player:getModData().DTEMcaffeineOnBody)
        --print("DT Logger: DTaddictedToCaffeineTrait value is " .. player:getModData().DTEMaddictedToCaffeineTrait)
    else
        DTEMoverdoseIncrease(player, 12);
        if player:HasTrait("PillsAllergy") then
            DTEMallergyIncrease(player, 30);
        end
    end

    --print("DT Logger: DTEMoverdose value is " .. player:getModData().DTEMoverdose);
    --print("DT Logger: DTEMallergy value is " .. player:getModData().DTEMallergy);
end

function DTEMcheckReduceInfectionPower(player)
    --print("DT Logger: running DTEMcheckReduceInfectionPower function");
    if player:getReduceInfectionPower() > 0 and player:HasTrait("PillsAllergy") then
        if ZombRand(9) == 0 then
            DTEMallergyIncrease(player, (player:getReduceInfectionPower() / 4));
        end
    end
end

function DTEMnervousWreckTrait(player)
    --print("DT Logger: running DTEMnervousWreckTrait function");
    player:getModData().DTEMpillsBetaBlockers = player:getModData().DTEMpillsBetaBlockers + 1;
    if player:getModData().DTEMpillsBetaBlockers > 240 then
        player:getModData().DTEMpillsBetaBlockers = 240;
    end
    if player:getModData().DTEMpillsBetaBlockers > 48 and not player:HasTrait("NervousWreck") then
        player:getTraits():add("NervousWreck");
        HaloTextHelper.addTextWithArrow(player, getText("UI_trait_NervousWreck"), true, HaloTextHelper.getColorRed());
    end
    if player:HasTrait("NervousWreck") then
        DTEMincreaseStress(player, 0, 0.1);
    end
    --print("DT Logger: DTEMpillsBetaBlockers value is " .. player:getModData().DTEMpillsBetaBlockers);
end

function DTEMmelancholicTrait(player)
    --print("DT Logger: running DTEMmelancholicTrait function");
    player:getModData().DTEMpillsAntidepressants = player:getModData().DTEMpillsAntidepressants + 1;
    if player:getModData().DTEMpillsAntidepressants > 240 then
        player:getModData().DTEMpillsAntidepressants = 240;
    end
    if player:getModData().DTEMpillsAntidepressants > 48 and not player:HasTrait("Melancholic") then
        player:getTraits():add("Melancholic");
        HaloTextHelper.addTextWithArrow(player, getText("UI_trait_Melancholic"), true, HaloTextHelper.getColorRed());
    end
    if player:HasTrait("Melancholic") then
        DTEMincreaseUnhappiness(player, 0, 3);
    end
    --print("DT Logger: DTEMpillsAntidepressants value is " .. player:getModData().DTEMpillsAntidepressants);
end

function DTEMpillsTraitsDevelopment(player)
    --print("DT Logger: running DTEMpillsTraitsDevelopment function");
    if player:getHoursSurvived() > 168 then
        if player:getModData().DTEMisMelancholicTrait == false and player:getMoodles():getMoodleLevel(MoodleType.Unhappy) ~= 0 then
            local range = player:getHoursSurvived() / player:getMoodles():getMoodleLevel(MoodleType.Unhappy);
            --print("Hours survived: " .. player:getHoursSurvived());
            --print("Unhappy moodle level: " .. player:getMoodles():getMoodleLevel(MoodleType.Unhappy));
            --print("Range: " .. range);
            if ZombRand(range) == 0 then
                player:getModData().DTEMisMelancholicTrait = true;
            end
        end
        if player:getModData().DTEMisNervousWreckTrait == false and player:getMoodles():getMoodleLevel(MoodleType.Stress) ~= 0 then
            local range = player:getHoursSurvived() / player:getMoodles():getMoodleLevel(MoodleType.Stress);
            --print("Hours survived: " .. player:getHoursSurvived());
            --print("Stress moodle level: " .. player:getMoodles():getMoodleLevel(MoodleType.Stress));
            --print("Range: " .. range);
            if ZombRand(range) == 0 then
                player:getModData().DTEMisNervousWreckTrait = true;
            end
        end
    end
end