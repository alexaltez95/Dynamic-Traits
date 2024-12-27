-- MAIN FILE WHERE ALL THE DIFFERENT FUNCTIONS WILL BE CALLED BASED ON THE DIFFERENT EVENTS

-- OnPlayerUpdate Main Method to call others
function DTEMOnPlayerUpdateMain(player)
    -- INITIALIZATIONS FOR AN EXISTING CHARACTER
    DTEMBaseGameCharacterDetails.DoExistingCharacterInitializations(player);
end
Events.OnPlayerUpdate.Add(DTEMOnPlayerUpdateMain);

-- EveryOneMinutes Main Method to call others
function DTEMEveryOneMinuteMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        -- CALL TO OTHER METHODS THAT RUNS BASED ON THE EveryOneMinute EVENT

        -- MOODLE DISPLAY MANAGEMENT
        DTEMoverdoseMoodleUpdate(player);
        DTEMbloodlustMoodleUpdate(player);
        DTEMcaffeineMoodleUpdate(player);
        DTEMfoodAllergyMoodleUpdate(player);
        DTEMpillsAllergyMoodleUpdate(player);

        DTEMtraitsGainsByBodyConditions(player);
        DTEMtraitsByMoods(player);
        DTEMtraitsByRecipes(player);

        if not player:HasTrait("Dextrous") or not player:HasTrait("Organized") then
            DTEMtraitsByMovingObjects(player);
        end
        DTEMrainTraits(player);

        if player:HasTrait("Agoraphobic") or player:HasTrait("Claustophobic") then
            DTEMagoraphobicClaustrophobicTraits(player);
        end

        DTEMcatsEyes(player);
        DTEMoutdoorsmanTrait(player);
        DTEMalcoholicTrait(player);
        --[[ if getActivatedMods():contains("LeGourmetRevolution") then
            addictedToCaffeineTrait(player);
        end ]]
        DTEMaddictedToCaffeineTrait(player);

        DTEMexpandedMoodlesCheckStats(player);
        DTEMcheckReduceInfectionPower(player);
        DTFoodAllergy.allergyDecrease(player);
        DTFoodAllergy.allergyMoodleLv1(player);
        DTFoodAllergy.allergyMoodleLv2(player);
        DTFoodAllergy.allergyMoodleLv3(player);
        DTFoodAllergy.allergyMoodleLv4(player);

        DTDrugsAllergy.allergyDecrease(player);
        DTDrugsAllergy.allergyMoodleLv1(player);
        DTDrugsAllergy.allergyMoodleLv2(player);
        DTDrugsAllergy.allergyMoodleLv3(player);
        DTDrugsAllergy.allergyMoodleLv4(player);

        DTEMfracturesIfHeavyLoad(player);

        DTEMonPlayerMoving(player)
        
    end
end
Events.EveryOneMinute.Add(DTEMEveryOneMinuteMain);

-- EveryTenMinutes Main Method to call others
function DTEMEveryTenMinutesMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        -- CALL TO OTHER METHODS THAT RUNS BASED ON THE EveryTenMinutes EVENT
        if player:HasTrait("Agoraphobic") or player:HasTrait("Claustophobic") then
            DTEMluckyUnluckyEffectsForAgoraClaustroTraits(player);
        end
        if player:HasTrait("Anorexy") then
            DTEManorexyTraitHungerSymptoms(player);
        end
        DTEMactiveSedentaryTraits(player);
        DTEMnightmaresTrait(player);
           
        DTEMexpandedWetnessMoodle(player);
        DTEMexpandedHasAColdMoodle(player);
        DTEMexpandedSicknessMoodle(player);

        DTEMoverdoseMoodleLv2Effects(player);
        DTEMoverdoseMoodleLv3Effects(player);
        DTEMoverdoseMoodleLv4Effects(player);

        if player:HasTrait("Smoker") then
            DTEMsmokerCough(player);
        end

        if player:HasTrait("Bloodlust") then
            DTEMbloodlustTraitEffects(player);
        end
    end
end
Events.EveryTenMinutes.Add(DTEMEveryTenMinutesMain);

-- EveryHours Main Method to call others
function DTEMEveryHoursMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        -- CALL TO OTHER METHODS THAT RUNS BASED ON THE EveryHours EVENT
        if player:HasTrait("Smoker") then
            DTEMsmokerTrait(player);
        end

        DTEManorexyTrait(player);
        if player:HasTrait("Anorexy") then
            DTEManorexyTraitPassiveSymptoms(player);
        end

        if not getActivatedMods():contains("FWOFitnessWorkoutOverhaul") then
            DTEMexerciseMultiplierIfMaxRegularity(player);
        end

        if player:HasTrait("Bloodlust") then
            DTEMbloodlustTrait(player);
        end
        if player:getModData().DTEMisNervousWreckTrait == false or player:getModData().DTEMisMelancholicTrait == false then
            DTEMpillsTraitsDevelopment(player);
        end
        if player:getModData().DTEMisNervousWreckTrait == true then
            DTEMnervousWreckTrait(player);
        end
        if player:getModData().DTEMisMelancholicTrait == true then
            DTEMmelancholicTrait(player);
        end
        DTEMoverdoseDecrease(player);
    end
end
Events.EveryHours.Add(DTEMEveryHoursMain);

-- EveryDays Main Method to call others
function DTEMEveryDaysMain()
    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);

        -- CALL TO OTHER METHODS THAT RUNS BASED ON THE EveryDays EVENT
        DTEMemotionalIntelligenceRecipes(player);
    end
end
Events.EveryDays.Add(DTEMEveryDaysMain);

-- OnZombieDead Main Method to call others
function DTEMOnZombieDeadMain(zombie)

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        -- CALL TO OTHER METHODS THAT RUNS BASED ON THE OnZombieDead EVENT
        if not player:HasTrait("Bloodlust") then
            DTEMtraitsGainsByKills(player);
        end
        if player:HasTrait("Bloodlust") then
            DTEMbloodlustTraitOnZombieKill(player);
        end
    end
end
Events.OnZombieDead.Add(DTEMOnZombieDeadMain);

-- LevelPerk Main Method to call others
function DTEMLevelPerkMain(player, perk, perkLevel, addBuffer)

    -- CALL TO OTHER METHODS THAT RUNS BASED ON THE LevelPerk EVENT
    DTEMtraitsGainsByLevel(player, perk, perkLevel);
    --recipesByPerksLevel(player, perk, perkLevel);

end
Events.LevelPerk.Add(DTEMLevelPerkMain);

-- OnWeaponHitTree Main Method to call others
function DTEMOnWeaponHitTreeMain(player, weapon)

    -- CALL TO OTHER METHODS THAT RUNS BASED ON THE OnWeaponHitTree EVENT
    DTEMonHitTree(player, weapon);
end
Events.OnWeaponHitTree.Add(DTEMOnWeaponHitTreeMain);

-- OnWeaponSwingHitPoint Main Method to call others
function DTEMOnWeaponSwingHitPointMain(player, weapon)

    -- CALL TO OTHER METHODS THAT RUNS BASED ON THE OnWeaponSwingHitPoint EVENT
    DTEMonSwingWeapon(player, weapon);
end
Events.OnWeaponSwingHitPoint.Add(DTEMOnWeaponSwingHitPointMain);

-- OnWeaponHitCharacter Method to call others
function DTEMOnWeaponHitCharacterMain(player, target, weapon, damage)

    -- CALL TO OTHER METHODS THAT RUNS BASED ON THE DTEMonPlayerHittingAZombie EVENT
    DTEMonPlayerHittingAZombie(player, target, weapon, damage);
end
Events.OnWeaponHitCharacter.Add(DTEMOnWeaponHitCharacterMain);