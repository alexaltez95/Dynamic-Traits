require "TimedActions/ISDrinkFluidAction"

local og_ISDrinkFluidAction_perform = ISDrinkFluidAction.perform
function ISDrinkFluidAction:perform()
    og_ISDrinkFluidAction_perform(self)
    --print("Percentage: " .. self.percentage)
    --print("Executing ISDrinkFluidAction_eat")
    local player = self.character
    local drink = self.item
    local fluidContainerProperties = drink:getFluidContainer():getProperties()
    local fluidHungerChange = math.abs(fluidContainerProperties:getHungerChange())
    local fluidThirstChange = math.abs(fluidContainerProperties:getThirstChange())
    local fluidAlcohol = math.floor(fluidContainerProperties:getAlcohol() * 100)
    --print("Hunger change for: " .. drink:getDisplayName() .. " is: " .. fluidHungerChange)
    --print("Thirst change for: " .. drink:getDisplayName() .. " is: " .. fluidThirstChange)
    --print("Alcohol for: " .. drink:getDisplayName() .. " is: " .. fluidAlcohol)
    if fluidAlcohol > 0 then
        --print("Drink has alcohol")
        -- OVERDOSE MECHANIC
        local overdoseIncrease = fluidAlcohol + (fluidHungerChange / 2) + (fluidThirstChange / 2)
        --print("Overdose total: " .. overdoseIncrease)
        DTEMoverdoseIncrease(player, overdoseIncrease)

        -- ALCOHOLIC TRAIT
        --print("DT Logger: DTalcoholicTrait value is " .. player:getModData().DTEMalcoholicTrait)
        --print("DT Logger: DTtimeSinceLastDrink value is " .. player:getModData().DTEMtimeSinceLastDrink)
        local alcoholicIncrease = (fluidHungerChange * 10) + (fluidThirstChange * 10) + (fluidAlcohol * 10)
        --print("Alcoholic increase: " .. alcoholicIncrease)
        player:getModData().DTEMalcoholicTrait = player:getModData().DTEMalcoholicTrait - alcoholicIncrease
        player:getModData().DTEMtimeSinceLastDrink = 0;
        --print("DT Logger: DTalcoholicTrait value is " .. player:getModData().DTEMalcoholicTrait);
        --print("DT Logger: DTtimeSinceLastDrink value is " .. player:getModData().DTEMtimeSinceLastDrink);
    end
    

end