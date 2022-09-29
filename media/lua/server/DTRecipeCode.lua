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

-- On_Eat function for to detect if there are mushrooms on it
-- MUSHROOMS (NO RECIPE)
function OnEat_Mushroom(food, player)
	print("DT Logger: running OnEat_Mushroom function")

end

-- SALADS
function OnEat_Salad(food, player)
	print("DT Logger: running OnEat_Salad function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
            print("DT Logger: Salad had a mushroom: " .. ingredients:get(i))
        end
	end
end

-- STEWS
function OnEat_PotOfStew(food, player)
	print("DT Logger: running OnEat_PotOfStew function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Pot of Stew had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- SOUPS
function OnEat_PotOfSoup(food, player)
	print("DT Logger: running OnEat_PotOfSoup function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Pot of Soup had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- STIR FRIES
function OnEat_StirFry(food, player)
	print("DT Logger: running OnEat_StirFry function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Stir Fry had a mushroom: " .. ingredients:get(i))
		end
	end
end
function OnEat_StirFry2(food, player)
	print("DT Logger: running OnEat_StirFry2 function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Stir Fry had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- PASTA
function OnEat_PastaPot(food, player)
	print("DT Logger: running OnEat_PastaPot function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Pasta Pot had a mushroom: " .. ingredients:get(i))
		end
	end
end
function OnEat_PastaPan(food, player)
	print("DT Logger: running OnEat_PastaPan function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Pasta Pan had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- RICE
function OnEat_RicePot(food, player)
	print("DT Logger: running OnEat_RicePot function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Rice Pot had a mushroom: " .. ingredients:get(i))
		end
	end
end
function OnEat_RicePan(food, player)
	print("DT Logger: running OnEat_RicePan function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Rice Pan had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- ROASTED VEGETABLES 
function OnEat_RoastedVegetables(food, player)
	print("DT Logger: running OnEat_RoastedVegetables function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Roasted Vegetables had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- OMELETTE
function OnEat_OmeletteRecipe(food, player)
	print("DT Logger: running OnEat_OmeletteRecipe function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Omelette had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- SANDWICH
function OnEat_Sandwich(food, player)
	print("DT Logger: running OnEat_Sandwich function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Sandwich had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- BURGER
function OnEat_Burger(food, player)
	print("DT Logger: running OnEat_Burger function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "MushroomGeneric") then
			print("DT Logger: Burger had a mushroom: " .. ingredients:get(i))
		end
	end
end

-- On_Eat function for to detect if there are berries on it
function OnEat_FruitSalad(food, player)
	print("DT Logger: running OnEat_FruitSalad function")
	local ingredients = food:getExtraItems();
	print(ingredients)
	for i=0, ingredients:size()-1 do
		if string.find(ingredients:get(i), "Berry") then
			print("DT Logger: Fruit salad had a berry: " .. ingredients:get(i))
		end
	end
end