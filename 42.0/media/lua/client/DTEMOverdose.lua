-- OVERDOSE FUNCTIONS
function DTEMoverdoseIncrease(player, overdose)
	--print("DT Logger: running overdoseIncrease function");
	--print("overdose: " .. overdose)
	if player:HasTrait("IronGut") then
		player:getModData().DTOverdose = player:getModData().DTOverdose + (overdose * 0.7);
	elseif player:HasTrait("WeakStomach") then
		player:getModData().DTOverdose = player:getModData().DTOverdose + (overdose * 1.3);
	else
		player:getModData().DTOverdose = player:getModData().DTOverdose + overdose;
	end
	if player:getModData().DTOverdose > 100 then
		player:getModData().DTOverdose = 100;
	end
	--print("DT Logger: DTOverdose value is " .. player:getModData().DTOverdose)
end

function DTEMoverdoseDecrease(player)
	--print("DT Logger: running pillsOverdoseDecrease function");
	if player:HasTrait("IronGut") then
		player:getModData().DTOverdose = player:getModData().DTOverdose + (-4 * 1.3);
	elseif player:HasTrait("WeakStomach") then
		player:getModData().DTOverdose = player:getModData().DTOverdose + (-4 * 0.7);
	else
		player:getModData().DTOverdose = player:getModData().DTOverdose + -4;
	end
	if player:getModData().DTOverdose < 0 then
		player:getModData().DTOverdose = 0;
	end
	--print("DT Logger: DTOverdose value is " .. player:getModData().DTOverdose)
end

function DTEMoverdoseMoodleLv2Effects(player)
	--print("DT Logger: running overdoseMoodleLv2 function");
	if player:getModData().DTOverdose > 50 then
		DTincreaseStress(player, ZombRand(7), 0.10);
		DTincreaseWetness(player, ZombRand(7), 10);
	end
end

function DTEMoverdoseMoodleLv3Effects(player)
	--print("DT Logger: running overdoseMoodleLv3 function");
	if player:getModData().DTOverdose > 70 then
		DTincreaseFatigue(player, ZombRand(5), 0.07);
	end
end

function DTEMoverdoseMoodleLv4Effects(player)
	--print("DT Logger: running overdoseMoodleLv4 function");
	if player:getModData().DTOverdose > 85 then
		DTincreaseSickness(player, ZombRand(5), (ZombRand(player:getModData().DTOverdose) / 2));
	end
end

