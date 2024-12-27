function DTEMluckyUnluckyModifier(player, randomRange)
    --print("DT Logger: running DTEMluckyUnluckyModifier function");
    if player:HasTrait("Lucky") then
        print("Player has Lucky")
        return ZombRand(randomRange)
    elseif player:HasTrait("Unlucky") then
        print("Player has Unlucky")
        return (ZombRand(randomRange) * -1)
    else
        return 0
    end
end

function DTEMrandomNumberForKills(player, range)
    --print("DT Logger: running DTEMrandomNumberForKills function");
    local randNum = ZombRand(range - player:getZombieKills() - player:getHoursSurvived() + (DTEMluckyUnluckyModifier(player, (range / 10)) * -1));
    if randNum < 0 then
        randNum = 0;
    end
    return randNum;
end

function DTEMrandomNumberForKills2(player, range)
    --print("DT Logger: running DTEMrandomNumberForKills2 function");
    local randNum = ZombRand(range - player:getZombieKills() + DTEMluckyUnluckyModifier(player, (range / 10)));
    if randNum < 0 then
        randNum = 0;
    end
    return randNum;
end