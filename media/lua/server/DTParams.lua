-- Change to fatigue decrease by Vitamins due to new Overdose mechanic
local vitamins = ScriptManager.instance:getItem("Base.PillsVitamins");
if vitamins then
	vitamins:DoParam("FatigueChange = -7");
end
-- Adds OnEat to Alcoholic drinks
if not getActivatedMods():contains("LeGourmetRevolution") then
	local wine = ScriptManager.instance:getItem("Base.Wine");
	if wine then
		wine:DoParam("OnEat = OnEat_Alcohol");
	end
	local wine2 = ScriptManager.instance:getItem("Base.Wine2");
	if wine2 then
		wine2:DoParam("OnEat = OnEat_Alcohol");
	end
end
local whiskey = ScriptManager.instance:getItem("Base.WhiskeyFull");
if whiskey then
	whiskey:DoParam("OnEat = OnEat_Alcohol");
end
local beerBottle = ScriptManager.instance:getItem("Base.BeerBottle");
if beerBottle then
	beerBottle:DoParam("OnEat = OnEat_Alcohol");
end
local beerCan = ScriptManager.instance:getItem("Base.BeerCan");
if beerCan then
	beerCan:DoParam("OnEat = OnEat_Alcohol");
end

-- Add OnEat to preparations that can contain Mushrooms
-- MUSHROOMS (NO RECIPES)
local mushroom1 = ScriptManager.instance:getItem("Base.MushroomGeneric1");
if mushroom1 then
	mushroom1:DoParam("OnEat = OnEat_Mushroom");
end
local mushroom2 = ScriptManager.instance:getItem("Base.MushroomGeneric2");
if mushroom2 then
	mushroom2:DoParam("OnEat = OnEat_Mushroom");
end
local mushroom3 = ScriptManager.instance:getItem("Base.MushroomGeneric3");
if mushroom3 then
	mushroom3:DoParam("OnEat = OnEat_Mushroom");
end
local mushroom4 = ScriptManager.instance:getItem("Base.MushroomGeneric4");
if mushroom4 then
	mushroom4:DoParam("OnEat = OnEat_Mushroom");
end
local mushroom5 = ScriptManager.instance:getItem("Base.MushroomGeneric5");
if mushroom5 then
	mushroom5:DoParam("OnEat = OnEat_Mushroom");
end
local mushroom6 = ScriptManager.instance:getItem("Base.MushroomGeneric6");
if mushroom6 then
	mushroom6:DoParam("OnEat = OnEat_Mushroom");
end
local mushroom7 = ScriptManager.instance:getItem("Base.MushroomGeneric7");
if mushroom7 then
	mushroom7:DoParam("OnEat = OnEat_Mushroom");
end

-- SALADS
local salad = ScriptManager.instance:getItem("farming.Salad");
if salad then
	salad:DoParam("OnEat = OnEat_Salad");
end

-- STEWS
local potOfStew = ScriptManager.instance:getItem("Base.PotOfStew");
if potOfStew then
	potOfStew:DoParam("OnEat = OnEat_PotOfStew");
end

-- SOUPS
local potOfSoup = ScriptManager.instance:getItem("Base.PotOfSoupRecipe");
if potOfSoup then
	potOfSoup:DoParam("OnEat = OnEat_PotOfSoup");
end

-- STIR FRIES 
local stirFry = ScriptManager.instance:getItem("Base.PanFriedVegetables");
if stirFry then
	stirFry:DoParam("OnEat = OnEat_StirFry");
end
local stirFry2 = ScriptManager.instance:getItem("Base.GriddlePanFriedVegetables");
if stirFry2 then
	stirFry2:DoParam("OnEat = OnEat_StirFry2");
end

-- PASTA
local pastaPot = ScriptManager.instance:getItem("Base.PastaPot");
if pastaPot then
	pastaPot:DoParam("OnEat = OnEat_PastaPot");
end
local pastaPan = ScriptManager.instance:getItem("Base.PastaPan");
if pastaPan then
	pastaPan:DoParam("OnEat = OnEat_PastaPan");
end

-- RICE
local ricePot = ScriptManager.instance:getItem("Base.RicePot");
if ricePot then
	ricePot:DoParam("OnEat = OnEat_RicePot");
end
local ricePan = ScriptManager.instance:getItem("Base.RicePan");
if ricePan then
	ricePan:DoParam("OnEat = OnEat_RicePan");
end

-- ROASTED VEGETABLES
local roastedVegetables = ScriptManager.instance:getItem("Base.PanFriedVegetables2");
if roastedVegetables then
	roastedVegetables:DoParam("OnEat = OnEat_RoastedVegetables");
end

-- OMELETTE
local omelette = ScriptManager.instance:getItem("Base.OmeletteRecipe");
if omelette then
	omelette:DoParam("OnEat = OnEat_OmeletteRecipe");
end

-- SANDWICH
local sandwich = ScriptManager.instance:getItem("Base.Sandwich");
if sandwich then
	sandwich:DoParam("OnEat = OnEat_Sandwich");
end

-- BURGER
local burger = ScriptManager.instance:getItem("Base.BurgerRecipe");
if burger then
	burger:DoParam("OnEat = OnEat_BurgerRecipe");
end

-- PIE 
local pie = ScriptManager.instance:getItem("Base.PieWholeRaw");
if pie then
	pie:DoParam("OnEat = OnEat_PieWholeRaw");
end

-- Add OnEat to preparations that can contain Berries
local fruitSalad = ScriptManager.instance:getItem("Base.FruitSalad");
if fruitSalad then
	fruitSalad:DoParam("OnEat = OnEat_FruitSalad");
end