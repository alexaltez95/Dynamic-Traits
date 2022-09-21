function OnEat_Alcohol(food, player)
    --print("DT Logger: running OnEat_Alcohol");
    if player:HasTrait("IronGut") then
		player:getModData().DTOverdose = player:getModData().DTOverdose + (25 * 0.7);
	elseif player:HasTrait("WeakStomach") then
		player:getModData().DTOverdose = player:getModData().DTOverdose + (25 * 1.3);
	else
		player:getModData().DTOverdose = player:getModData().DTOverdose + 25;
	end
    if player:getModData().DTOverdose > 100 then
		player:getModData().DTOverdose = 100;
	end
    --print("DT Logger: DTOverdose value is " .. player:getModData().DTOverdose);
end

--[[ function OnEat_Salad(food, player)
	print("DT Logger: running OnEat_Salad function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
            print("DT Logger: salad had a mushroom: " .. ingredients:get(i))
        end
	end
end

function OnEat_FruitSalad(food, player)
	print("DT Logger: running OnEat_FruitSalad function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "Berry") then
            print("DT Logger: salad had a berry: " .. ingredients:get(i))
        end
	end
end ]]