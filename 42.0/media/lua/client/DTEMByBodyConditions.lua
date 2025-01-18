-- Table containing the XP required for each level
-- DTEMXPPerLevel[1] = XP required for level 1
-- DTEMXPPerLevel[2] = XP required for level 2, and so on

-- Function to save the current XP level for Strength
-- @param player - the player object whose Strength XP level is to be saved
-- The function calculates the XP required to reach the current level and stores it in the player's mod data

-- Function to save the current XP level for Fitness
-- @param player - the player object whose Fitness XP level is to be saved
-- The function calculates the XP required to reach the current level and stores it in the player's mod data
local DTEMXPPerLevel = {
    1500,
    3000,
    6000,
    9000,
    18000,
    30000,
    60000,
    90000,
    120000,
    150000
}

-- Save current XP level for Strength
local function DTEMsaveCurrentStrXPLevel(player)
    local currentLevel = player:getPerkLevel(Perks.Strength)
    local currentTotalXP = player:getXp():getXP(Perks.Strength)
    local currentLevelXP = currentTotalXP
    for i = 1, currentLevel do
        currentLevelXP = currentLevelXP - DTEMXPPerLevel[i]
    end
    player:getModData().DTEMcurrentStrXPLevel = currentLevelXP
end

-- Save current XP level for Fitness
local function DTEMsaveCurrentFitXPLevel(player)
    local currentLevel = player:getPerkLevel(Perks.Fitness)
    local currentTotalXP = player:getXp():getXP(Perks.Fitness)
    local currentLevelXP = currentTotalXP
    for i = 1, currentLevel do
        currentLevelXP = currentLevelXP - DTEMXPPerLevel[i]
    end
    player:getModData().DTEMcurrentFitXPLevel = currentLevelXP
end

--[[
    Adds a trait to the player if they do not already have it, and performs specific actions based on the trait added.
    
    @param player The player object to which the trait will be added.
    @param trait The trait to be added to the player.
    @param text The text to be displayed when the trait is added.
    @param color The color of the text to be displayed.
    
    Specific trait actions:
    - "Flimsy": Saves the current Strength XP level, reduces the player's Strength level by 1, and restores the saved XP level.
    - "Frail": Saves the current Strength XP level, reduces the player's Strength level by 2, and restores the saved XP level.
    - "Flabby": Saves the current Fitness XP level, reduces the player's Fitness level by 1, and restores the saved XP level.
    - "BrittleKnees": Saves the current Fitness XP level, reduces the player's Fitness level by 2, and restores the saved XP level.
    
    Helper functions used:
    - DTEMsaveCurrentStrXPLevel(player): Saves the player's current Strength XP level.
    - DTEMsaveCurrentFitXPLevel(player): Saves the player's current Fitness XP level.
    - HaloTextHelper.addTextWithArrow(player, text, arrowUp, color): Displays a text with an arrow for the player.
    - getText(text): Retrieves the localized text for the given key.
]]
-- Helper functions to add and remove traits
local function DTEMaddTrait(player, trait, text, color)
    if not player:HasTrait(trait) then
        player:getTraits():add(trait)
        HaloTextHelper.addTextWithArrow(player, getText(text), true, color)
        if trait == "Flimsy" then
            if player:getModData().DTEMcurrentStrXPLevel == 0 then
                DTEMsaveCurrentStrXPLevel(player)
            end
            player:LoseLevel(Perks.Strength)
            player:getXp():setXPToLevel(Perks.Strength, player:getPerkLevel(Perks.Strength))
            player:getXp():AddXP(Perks.Strength, player:getModData().DTEMcurrentStrXPLevel)
            player:getModData().DTEMcurrentStrXPLevel = 0
        elseif trait == "Frail" then 
            if player:getModData().DTEMcurrentStrXPLevel == 0 then
                DTEMsaveCurrentStrXPLevel(player)
            end
            player:LoseLevel(Perks.Strength)
            player:getXp():setXPToLevel(Perks.Strength, player:getPerkLevel(Perks.Strength))
            player:LoseLevel(Perks.Strength)
            player:getXp():setXPToLevel(Perks.Strength, player:getPerkLevel(Perks.Strength))
            player:getXp():AddXP(Perks.Strength, player:getModData().DTEMcurrentStrXPLevel)
            player:getModData().DTEMcurrentStrXPLevel = 0
        elseif trait == "Flabby" then 
            if player:getModData().DTEMcurrentFitXPLevel == 0 then
                DTEMsaveCurrentFitXPLevel(player)
            end
            player:LoseLevel(Perks.Fitness)
            player:getXp():setXPToLevel(Perks.Fitness, player:getPerkLevel(Perks.Fitness))
            player:getXp():AddXP(Perks.Fitness, player:getModData().DTEMcurrentFitXPLevel)
            player:getModData().DTEMcurrentFitXPLevel = 0
        elseif trait == "BrittleKnees" then 
            if player:getModData().DTEMcurrentFitXPLevel == 0 then
                DTEMsaveCurrentFitXPLevel(player)
            end
            player:LoseLevel(Perks.Fitness)
            player:getXp():setXPToLevel(Perks.Fitness, player:getPerkLevel(Perks.Fitness))
            player:LoseLevel(Perks.Fitness)
            player:getXp():setXPToLevel(Perks.Fitness, player:getPerkLevel(Perks.Fitness))
            player:getXp():AddXP(Perks.Fitness, player:getModData().DTEMcurrentFitXPLevel)
            player:getModData().DTEMcurrentFitXPLevel = 0
        end
    end
end

--[[
    Removes a specified trait from the player and updates their perks accordingly.
    
    @param player The player object from which the trait will be removed.
    @param trait The trait to be removed from the player.
    @param text The text to be displayed when the trait is removed.
    @param color The color of the text to be displayed.
    
    If the trait is "Flimsy" or "Frail", the player's Strength perk will be leveled up.
    If the trait is "Flabby" or "BrittleKnees", the player's Fitness perk will be leveled up.
    The function also ensures that the player's current Strength or Fitness XP level is saved before leveling up.
]]
local function DTEMremoveTrait(player, trait, text, color)
    if player:HasTrait(trait) then
        player:getTraits():remove(trait)
        HaloTextHelper.addTextWithArrow(player, getText(text), false, color)
        if trait == "Flimsy" or trait == "Frail" then
            if player:getModData().DTEMcurrentStrXPLevel == 0 then
                DTEMsaveCurrentStrXPLevel(player)
            end
            player:LevelPerk(Perks.Strength)
            player:getXp():setXPToLevel(Perks.Strength, player:getPerkLevel(Perks.Strength))
        elseif trait == "Flabby" or trait == "BrittleKnees" then
            if player:getModData().DTEMcurrentFitXPLevel == 0 then
                DTEMsaveCurrentFitXPLevel(player)
            end
            player:LevelPerk(Perks.Fitness)
            player:getXp():setXPToLevel(Perks.Fitness, player:getPerkLevel(Perks.Fitness))
        end
    end
end

-- Handle traits for Emaciated condition
local function DTEMhandleEmaciatedTraits(player)
    -- Add your logic here
end

--[[
    Handles the traits for a player with the Very Underweight condition.

    This function modifies the player's traits based on their current traits and moodles.
    It removes or adds specific traits to reflect the Very Underweight condition.

    @param player The player object whose traits are being handled.

    Traits handled:
    - Removes "Flimsy" and adds "Frail".
    - If the player has the "Athletic" trait, removes "Asthmatic". Otherwise, adds "Asthmatic".
    - If the player has the "Strong" or "Stout" trait, removes "LightEater". Otherwise, adds "LightEater" if the player does not already have it and their stress and unhappiness moodles are below level 3.
    - If the player has the "Athletic" or "Fit" trait, removes "LowThirst". Otherwise, adds "LowThirst".
    - Adds "Thinskinned", "ProneToIllness", and "SlowHealer".

    @see DTEMremoveTrait
    @see DTEMaddTrait
]]
-- Handle traits for Very Underweight condition
local function DTEMhandleVeryUnderweightTraits(player)
    DTEMremoveTrait(player, "Flimsy", "UI_trait_Flimsy", HaloTextHelper.getColorGreen())
    DTEMaddTrait(player, "Frail", "UI_trait_Frail", HaloTextHelper.getColorRed())

    if player:HasTrait("Athletic") then
        DTEMremoveTrait(player, "Asthmatic", "UI_trait_Asthmatic", HaloTextHelper.getColorGreen())
    else
        DTEMaddTrait(player, "Asthmatic", "UI_trait_Asthmatic", HaloTextHelper.getColorRed())
    end

    if player:HasTrait("Strong") or player:HasTrait("Stout") then
        DTEMremoveTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorRed())
    else
        if not player:HasTrait("LightEater") and player:getMoodles():getMoodleLevel(MoodleType.Stress) < 3 and
        player:getMoodles():getMoodleLevel(MoodleType.Unhappy) < 3 then
            DTEMaddTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorRed())
        end
    end

    if player:HasTrait("Athletic") or player:HasTrait("Fit") then
        DTEMremoveTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorRed())
    else
        DTEMaddTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorRed())
    end

    DTEMaddTrait(player, "Thinskinned", "UI_trait_ThinSkinned", HaloTextHelper.getColorRed())
    DTEMaddTrait(player, "ProneToIllness", "UI_trait_pronetoillness", HaloTextHelper.getColorRed())
    DTEMaddTrait(player, "SlowHealer", "UI_trait_SlowHealer", HaloTextHelper.getColorRed())
end
--[[
    Function: DTEMhandleUnderweightTraits
    Description: Handles the traits for a player with the Underweight condition. This function removes and adds specific traits based on the player's current traits and moodles.
    Parameters:
    player (IsoPlayer): The player object whose traits are being managed.
    
    Trait Handling:
    - Removes the "Frail" trait.
    - If the player has the "HeartyAppitite" trait and their Stress and Unhappy moodles are less than level 3, removes the "HeartyAppitite" trait.
    - Removes the "HighThirst", "Asthmatic", "Thinskinned", and "ThickSkinned" traits.
    - Adds the "Flimsy" trait.
    - If the player has the "Strong" or "Stout" trait, removes the "LightEater" trait. Otherwise, if the player does not have the "LightEater" trait and their Stress and Unhappy moodles are less than level 3, adds the "LightEater" trait.
    - If the player has the "Athletic" or "Fit" trait, removes the "LowThirst" trait. Otherwise, adds the "LowThirst" trait.
    - If the player has the "Athletic" or "Fit" trait, removes the "SlowHealer" and "FastHealer" traits. Otherwise, adds the "SlowHealer" trait.
    - If the player has the "Athletic" trait, removes the "ProneToIllness" and "Resilient" traits. Otherwise, adds the "ProneToIllness" trait.
]]
-- Handle traits for Underweight condition
local function DTEMhandleUnderweightTraits(player)
    DTEMremoveTrait(player, "Frail", "UI_trait_Frail", HaloTextHelper.getColorGreen())

    if player:HasTrait("HeartyAppitite") and player:getMoodles():getMoodleLevel(MoodleType.Stress) < 3 and
    player:getMoodles():getMoodleLevel(MoodleType.Unhappy) < 3 then
        DTEMremoveTrait(player, "HeartyAppitite", "UI_trait_heartyappetite", HaloTextHelper.getColorGreen())
    end

    DTEMremoveTrait(player, "HighThirst", "UI_trait_HighThirst", HaloTextHelper.getColorGreen())
    DTEMremoveTrait(player, "Asthmatic", "UI_trait_Asthmatic", HaloTextHelper.getColorGreen())
    DTEMremoveTrait(player, "Thinskinned", "UI_trait_ThinSkinned", HaloTextHelper.getColorGreen())
    DTEMremoveTrait(player, "ThickSkinned", "UI_trait_thickskinned", HaloTextHelper.getColorRed())

    DTEMaddTrait(player, "Flimsy", "UI_trait_Flimsy", HaloTextHelper.getColorRed())
    

    if player:HasTrait("Strong") or player:HasTrait("Stout") then
        DTEMremoveTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorRed())
    else
        if not player:HasTrait("LightEater") and player:getMoodles():getMoodleLevel(MoodleType.Stress) < 3 and
        player:getMoodles():getMoodleLevel(MoodleType.Unhappy) < 3 then
            DTEMaddTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorGreen())
        end
    end

    if player:HasTrait("Athletic") or player:HasTrait("Fit") then
        DTEMremoveTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorRed())
    else
        DTEMaddTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorGreen())
    end

    if player:HasTrait("Athletic") or player:HasTrait("Fit") then
        DTEMremoveTrait(player, "SlowHealer", "UI_trait_SlowHealer", HaloTextHelper.getColorRed())
        DTEMremoveTrait(player, "FastHealer", "UI_trait_FastHealer", HaloTextHelper.getColorRed())
    else
        DTEMaddTrait(player, "SlowHealer", "UI_trait_SlowHealer", HaloTextHelper.getColorRed())
    end

    if player:HasTrait("Athletic") then
        DTEMremoveTrait(player, "ProneToIllness", "UI_trait_pronetoillness", HaloTextHelper.getColorRed())
        DTEMremoveTrait(player, "Resilient", "UI_trait_resilient", HaloTextHelper.getColorRed())
    else
        DTEMaddTrait(player, "ProneToIllness", "UI_trait_pronetoillness", HaloTextHelper.getColorRed())
    end
end
--[[
    Function: DTEMhandleHealthyCharacterTraits
    Description: Handles the dynamic traits for a healthy character based on their current traits and moodles.
    Parameters:
    player (IsoPlayer): The player character whose traits are being managed.
    -- 
    The function performs the following actions:
    1. Removes the traits "Flimsy", "Flabby", "ProneToIllness", and "SlowHealer" from the player.
    2. If the player has the "Weak" or "Feeble" trait and does not have the "LightEater" trait, and their stress and unhappiness moodles are below level 3:
        - Removes the "HeartyAppitite" trait.
        - Adds the "LightEater" trait.
    3. If the player has the "Strong" trait and does not have the "HeartyAppitite" trait:
        - Removes the "LightEater" trait.
        - Adds the "HeartyAppitite" trait.
    4. If the player does not have the "Weak", "Feeble", or "Strong" traits:
        - Removes the "LightEater" trait.
        - If the player has the "HeartyAppitite" trait and their stress and unhappiness moodles are below level 3, removes the "HeartyAppitite" trait.
    5. If the player has the "Unfit" or "Out of Shape" trait and does not have the "LowThirst" trait:
        - Removes the "HighThirst" trait.
        - Adds the "LowThirst" trait.
    6. If the player has the "Athletic" trait and does not have the "HighThirst" trait:
        - Removes the "LowThirst" trait.
        - Adds the "HighThirst" trait.
    7. If the player does not have the "Unfit", "Out of Shape", or "Athletic" traits:
        - Removes the "LowThirst" and "HighThirst" traits.
    8. If the player has the "Strong" trait:
        - Adds the "ThickSkinned" trait.
        - Otherwise, removes the "ThickSkinned" trait.
    9. If the player has the "Athletic" trait:
        - Adds the "Resilient" trait.
        - Otherwise, removes the "Resilient" trait.
    10. If the player has the "Athletic" or "Fit" trait:
        - Adds the "FastHealer" trait.
        - Otherwise, removes the "FastHealer" trait.
]]
-- Handle traits for a healthy character
local function DTEMhandleHealthyCharacterTraits(player)
    DTEMremoveTrait(player, "Flimsy", "UI_trait_Flimsy", HaloTextHelper.getColorGreen())
    DTEMremoveTrait(player, "Flabby", "UI_trait_Flabby", HaloTextHelper.getColorGreen())
    DTEMremoveTrait(player, "ProneToIllness", "UI_trait_pronetoillness", HaloTextHelper.getColorGreen())
    DTEMremoveTrait(player, "SlowHealer", "UI_trait_SlowHealer", HaloTextHelper.getColorGreen())

    if player:HasTrait("Weak") or player:HasTrait("Feeble") then
        if not player:HasTrait("LightEater") and player:getMoodles():getMoodleLevel(MoodleType.Stress) < 3 and
        player:getMoodles():getMoodleLevel(MoodleType.Unhappy) < 3 then
            DTEMremoveTrait(player, "HeartyAppitite", "UI_trait_heartyappetite", HaloTextHelper.getColorGreen())
            DTEMaddTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorGreen())
        end
    elseif player:HasTrait("Strong") then
        if not player:HasTrait("HeartyAppitite") then
            DTEMremoveTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorGreen())
            DTEMaddTrait(player, "HeartyAppitite", "UI_trait_heartyappetite", HaloTextHelper.getColorRed())
        end
    else
        DTEMremoveTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorRed())
        if player:HasTrait("HeartyAppitite") and player:getMoodles():getMoodleLevel(MoodleType.Stress) < 3 and
        player:getMoodles():getMoodleLevel(MoodleType.Unhappy) < 3 then
            DTEMremoveTrait(player, "HeartyAppitite", "UI_trait_heartyappetite", HaloTextHelper.getColorGreen())
        end
    end

    if player:HasTrait("Unfit") or player:HasTrait("Out of Shape") then
        if not player:HasTrait("LowThirst") then
            DTEMremoveTrait(player, "HighThirst", "UI_trait_HighThirst", HaloTextHelper.getColorGreen())
            DTEMaddTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorGreen())
        end
    elseif player:HasTrait("Athletic") then
        if not player:HasTrait("HighThirst") then
            DTEMremoveTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorGreen())
            DTEMaddTrait(player, "HighThirst", "UI_trait_HighThirst", HaloTextHelper.getColorRed())
        end
    else
        DTEMremoveTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorRed())
        DTEMremoveTrait(player, "HighThirst", "UI_trait_HighThirst", HaloTextHelper.getColorGreen())
    end

    if player:HasTrait("Strong") then
        DTEMaddTrait(player, "ThickSkinned", "UI_trait_thickskinned", HaloTextHelper.getColorGreen())
    else
        DTEMremoveTrait(player, "ThickSkinned", "UI_trait_thickskinned", HaloTextHelper.getColorRed())
    end

    if player:HasTrait("Athletic") then
        DTEMaddTrait(player, "Resilient", "UI_trait_resilient", HaloTextHelper.getColorGreen())
    else
        DTEMremoveTrait(player, "Resilient", "UI_trait_resilient", HaloTextHelper.getColorRed())
    end

    if player:HasTrait("Athletic") or player:HasTrait("Fit") then
        DTEMaddTrait(player, "FastHealer", "UI_trait_FastHealer", HaloTextHelper.getColorGreen())
    else
        DTEMremoveTrait(player, "FastHealer", "UI_trait_FastHealer", HaloTextHelper.getColorRed())
    end
end

--[[
    Handles the traits for a player with the Overweight condition.
    
    This function adjusts the player's traits based on their current traits and the Overweight condition.
    
    @param player The player object whose traits are being managed.
    
    The function performs the following actions:
    - Removes the "BrittleKnees" trait.
    - Removes the "LightEater" trait.
    - Removes the "LowThirst" trait.
    - Removes the "Asthmatic" trait.
    - Adds the "Flabby" trait.
    - Adds the "HeartyAppitite" trait.
    - Adds the "HighThirst" trait.
    
    Additionally, it checks for specific traits and adjusts accordingly:
    - If the player has the "Athletic" or "Fit" trait:
        - Removes the "SlowHealer" trait.
        - Removes the "FastHealer" trait.
    - Otherwise:
        - Adds the "SlowHealer" trait.
    
    - If the player has the "Athletic" trait:
        - Removes the "ProneToIllness" trait.
        - Removes the "Resilient" trait.
    - Otherwise:
        - Adds the "ProneToIllness" trait.
    
    - If the player has the "Strong" trait:
        - Adds the "ThickSkinned" trait.
    - Otherwise:
        - Removes the "ThickSkinned" trait.
]]
-- Handle traits for Overweight condition
local function DTEMhandleOverweightTraits(player)
    DTEMremoveTrait(player, "BrittleKnees", "UI_trait_BrittleKnees", HaloTextHelper.getColorGreen())
    

    DTEMremoveTrait(player, "LightEater", "UI_trait_lighteater", HaloTextHelper.getColorRed())
    DTEMremoveTrait(player, "LowThirst", "UI_trait_LowThirst", HaloTextHelper.getColorRed())
    DTEMremoveTrait(player, "Asthmatic", "UI_trait_Asthmatic", HaloTextHelper.getColorGreen())

    DTEMaddTrait(player, "Flabby", "UI_trait_Flabby", HaloTextHelper.getColorRed())
    

    DTEMaddTrait(player, "HeartyAppitite", "UI_trait_heartyappetite", HaloTextHelper.getColorRed())
    DTEMaddTrait(player, "HighThirst", "UI_trait_HighThirst", HaloTextHelper.getColorRed())

    if player:HasTrait("Athletic") or player:HasTrait("Fit") then
        DTEMremoveTrait(player, "SlowHealer", "UI_trait_SlowHealer", HaloTextHelper.getColorRed())
        DTEMremoveTrait(player, "FastHealer", "UI_trait_FastHealer", HaloTextHelper.getColorRed())
    else
        DTEMaddTrait(player, "SlowHealer", "UI_trait_SlowHealer", HaloTextHelper.getColorRed())
    end

    if player:HasTrait("Athletic") then
        DTEMremoveTrait(player, "ProneToIllness", "UI_trait_pronetoillness", HaloTextHelper.getColorRed())
        DTEMremoveTrait(player, "Resilient", "UI_trait_resilient", HaloTextHelper.getColorRed())
    else
        DTEMaddTrait(player, "ProneToIllness", "UI_trait_pronetoillness", HaloTextHelper.getColorRed())
    end

    if player:HasTrait("Strong") then
        DTEMaddTrait(player, "ThickSkinned", "UI_trait_thickskinned", HaloTextHelper.getColorGreen())
    else
        DTEMremoveTrait(player, "ThickSkinned", "UI_trait_thickskinned", HaloTextHelper.getColorRed())
    end
end

--[[
    Handles the traits for a player with the Obese condition.
    
    This function performs the following actions:
    - Removes the "Flabby" trait from the player.
    - Adds the "BrittleKnees" trait to the player.
    - Adds the "HeartyAppitite" trait to the player.
    - Adds the "HighThirst" trait to the player.
    - Adds the "ProneToIllness" trait to the player.
    - Adds the "SlowHealer" trait to the player.
    - If the player has the "Athletic" trait, removes the "Asthmatic" trait; otherwise, adds the "Asthmatic" trait.
    - If the player has the "Strong" trait, adds the "ThickSkinned" trait; otherwise, removes the "ThickSkinned" trait.
    
    @param player The player object whose traits are being handled.
]]
-- Handle traits for Obese condition
local function DTEMhandleObeseTraits(player)
    DTEMremoveTrait(player, "Flabby", "UI_trait_Flabby", HaloTextHelper.getColorGreen())
    

    DTEMaddTrait(player, "BrittleKnees", "UI_trait_BrittleKnees", HaloTextHelper.getColorRed())
    

    DTEMaddTrait(player, "HeartyAppitite", "UI_trait_heartyappetite", HaloTextHelper.getColorRed())
    DTEMaddTrait(player, "HighThirst", "UI_trait_HighThirst", HaloTextHelper.getColorRed())
    DTEMaddTrait(player, "ProneToIllness", "UI_trait_pronetoillness", HaloTextHelper.getColorRed())
    DTEMaddTrait(player, "SlowHealer", "UI_trait_SlowHealer", HaloTextHelper.getColorRed())

    if player:HasTrait("Athletic") then
        DTEMremoveTrait(player, "Asthmatic", "UI_trait_Asthmatic", HaloTextHelper.getColorGreen())
    else
        DTEMaddTrait(player, "Asthmatic", "UI_trait_Asthmatic", HaloTextHelper.getColorRed())
    end

    if player:HasTrait("Strong") then
        DTEMaddTrait(player, "ThickSkinned", "UI_trait_thickskinned", HaloTextHelper.getColorGreen())
    else
        DTEMremoveTrait(player, "ThickSkinned", "UI_trait_thickskinned", HaloTextHelper.getColorRed())
    end
end

--[[
    Function: DTEMtraitsGainsByBodyConditions
    Description: This function handles the trait gains for a player based on their body conditions.
                 It checks for specific traits such as "Emaciated", "Very Underweight", "Underweight",
                 "Overweight", and "Obese", and calls the corresponding handler functions for each trait.
                 If the player does not have any of these traits, it calls the handler for healthy character traits.
    Parameters:
        player - The player object whose traits are being evaluated.
    Returns: None
--]]
function DTEMtraitsGainsByBodyConditions(player)
    if player:HasTrait("Emaciated") then
        DTEMhandleEmaciatedTraits(player)
    elseif player:HasTrait("Very Underweight") then
        DTEMhandleVeryUnderweightTraits(player)
    elseif player:HasTrait("Underweight") then
        DTEMhandleUnderweightTraits(player)
    elseif not player:HasTrait("Emaciated") and not player:HasTrait("Very Underweight") and
           not player:HasTrait("Underweight") and not player:HasTrait("Overweight") and
           not player:HasTrait("Obese") then
        DTEMhandleHealthyCharacterTraits(player)
    elseif player:HasTrait("Overweight") then
        DTEMhandleOverweightTraits(player)
    elseif player:HasTrait("Obese") then
        DTEMhandleObeseTraits(player)
    end
end









