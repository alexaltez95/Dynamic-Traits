-- OVERDOSE FUNCTIONS
function DTEMoverdoseIncrease(player, overdose)
	--print("DT Logger: running DTEMoverdoseIncrease function");
	--print("overdose: " .. overdose)
	if player:HasTrait("IronGut") then
		player:getModData().DTEMoverdose = player:getModData().DTEMoverdose + (overdose * 0.7);
	elseif player:HasTrait("WeakStomach") then
		player:getModData().DTEMoverdose = player:getModData().DTEMoverdose + (overdose * 1.3);
	else
		player:getModData().DTEMoverdose = player:getModData().DTEMoverdose + overdose;
	end
	if player:getModData().DTEMoverdose > 100 then
		player:getModData().DTEMoverdose = 100;
	end
	--print("DT Logger: DTEMoverdose value is " .. player:getModData().DTEMoverdose)
end

function DTEMoverdoseDecrease(player)
	--print("DT Logger: running DTEMoverdoseDecrease function");
	if player:HasTrait("IronGut") then
		player:getModData().DTEMoverdose = player:getModData().DTEMoverdose + (-4 * 1.3);
	elseif player:HasTrait("WeakStomach") then
		player:getModData().DTEMoverdose = player:getModData().DTEMoverdose + (-4 * 0.7);
	else
		player:getModData().DTEMoverdose = player:getModData().DTEMoverdose + -4;
	end
	if player:getModData().DTEMoverdose < 0 then
		player:getModData().DTEMoverdose = 0;
	end
	--print("DT Logger: DTEMoverdose value is " .. player:getModData().DTEMoverdose)
end

function DTEMoverdoseMoodleLv2Effects(player)
	--print("DT Logger: running DTEMoverdoseMoodleLv2Effects function");
	if player:getModData().DTEMoverdose > 50 then
		DTEMincreaseStress(player, ZombRand(7), 0.10);
		DTEMincreaseWetness(player, ZombRand(7), 10);
	end
end

function DTEMoverdoseMoodleLv3Effects(player)
	--print("DT Logger: running DTEMoverdoseMoodleLv3Effects function");
	if player:getModData().DTEMoverdose > 70 then
		DTEMincreaseFatigue(player, ZombRand(5), 0.07);
	end
end

function DTEMoverdoseMoodleLv4Effects(player)
	--print("DT Logger: running DTEMoverdoseMoodleLv4Effects function");
	if player:getModData().DTEMoverdose > 85 then
		DTEMincreaseFoodSickness(player, ZombRand(5), (ZombRand(player:getModData().DTEMoverdose) / 2));
	end
end

