function DTluckyUnluckyModifier(player, randomRange)
    --print("DT Logger: running DTluckyUnluckyModifier function");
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

function DTrandomNumberForKills(player, range)
    --print("DT Logger: running DTrandomNumberForKills function");
    local randNum = ZombRand(range - player:getZombieKills() - player:getHoursSurvived() + (DTluckyUnluckyModifier(player, (range / 10)) * -1));
    if randNum < 0 then
        randNum = 0;
    end
    return randNum;
end

function DTrandomNumberForKills2(player, range)
    --print("DT Logger: running DTrandomNumberForKills2 function");
    local randNum = ZombRand(range - player:getZombieKills() + DTluckyUnluckyModifier(player, (range / 10)));
    if randNum < 0 then
        randNum = 0;
    end
    return randNum;
end