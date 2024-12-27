-- Function to set OnEat parameter
local function DTEMsetItemParameter(itemName, parameter, value)
	local item = ScriptManager.instance:getItem(itemName)
	if item then
		item:DoParam(parameter .. " = " .. value)
	end
end

-- Change to fatigue decrease by Vitamins due to new Overdose mechanic
DTEMsetItemParameter("Base.PillsVitamins", "FatigueChange", "-7")

--[[ -- Adds OnEat function to handle effects when Alcoholic drinks are consumed
DTEMsetItemParameter("Base.BeerBottle", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.BeerCan", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.BeerImported", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Brandy", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Champagne", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Cider", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.CoffeeLiquer", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Curacao", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Gin", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Grenadine", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Port", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Rum", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Scotch", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Sherry", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Tequila", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Vermouth", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Vodka", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Whiskey", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Wine", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Wine2", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.WineOpen", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.Wine2Open", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.WineAged", "OnEat", "OnEat_Alcohol");
DTEMsetItemParameter("Base.WineScrewtop", "OnEat", "OnEat_Alcohol"); ]]

-- Adds OnEat function to handle effects when Mushrooms are consumed
DTEMsetItemParameter("Base.MushroomGeneric1", "OnEat", "OnEat_Mushroom");
DTEMsetItemParameter("Base.MushroomGeneric2", "OnEat", "OnEat_Mushroom");
DTEMsetItemParameter("Base.MushroomGeneric3", "OnEat", "OnEat_Mushroom");
DTEMsetItemParameter("Base.MushroomGeneric4", "OnEat", "OnEat_Mushroom");
DTEMsetItemParameter("Base.MushroomGeneric5", "OnEat", "OnEat_Mushroom");
DTEMsetItemParameter("Base.MushroomGeneric6", "OnEat", "OnEat_Mushroom");
DTEMsetItemParameter("Base.MushroomGeneric7", "OnEat", "OnEat_Mushroom");

-- Adds OnEat function to handle effects when Berries are consumed
DTEMsetItemParameter("Base.BerryGeneric1", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BerryGeneric2", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BerryGeneric3", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BerryGeneric4", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BerryGeneric5", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BerryBlack", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BerryBlue", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BerryPoisonIvy", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.BeautyBerry", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.HollyBerry", "OnEat", "OnEat_Berry");
DTEMsetItemParameter("Base.WinterBerry", "OnEat", "OnEat_Berry");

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



-- SALAD
local fruitSalad = ScriptManager.instance:getItem("Base.FruitSalad");
if fruitSalad then
	fruitSalad:DoParam("OnEat = OnEat_FruitSalad");
end

-- CAKE
local cakeRaw = ScriptManager.instance:getItem("Base.CakeRaw");
if cakeRaw then
	cakeRaw:DoParam("OnEat = OnEat_CakeRaw");
end

-- PANCAKES
local pancakes = ScriptManager.instance:getItem("Base.PancakesRecipe");
if pancakes then
	pancakes:DoParam("OnEat = OnEat_Pancakes");
end

-- WAFFLES
local waffles = ScriptManager.instance:getItem("Base.WafflesRecipe");
if waffles then
	waffles:DoParam("OnEat = OnEat_Waffles");
end

-- VIOLETS
local violets = ScriptManager.instance:getItem("Base.Violets");
if violets then
	violets:DoParam("OnEat = OnEat_Violets");
end

-- SUNFLOWERSEEDS
local sunflowerseeds = ScriptManager.instance:getItem("Base.SunflowerSeeds");
if sunflowerseeds then
	sunflowerseeds:DoParam("OnEat = OnEat_SunFlowerSeeds");
end

-- GRAPELEAVES
local grapeLeaves = ScriptManager.instance:getItem("Base.GrapeLeaves");
if grapeLeaves then
	grapeLeaves:DoParam("OnEat = OnEat_GrapeLeaves");
end

-- ROSEHIPS
local rosehips = ScriptManager.instance:getItem("Base.Rosehips");
if rosehips then
	rosehips:DoParam("OnEat = OnEat_Rosehips");
end

-- ACORN
local acorns = ScriptManager.instance:getItem("Base.Acorn");
if acorns then
	acorns:DoParam("OnEat = OnEat_Acorns");
end

-- DANDELIONS
local dandelions = ScriptManager.instance:getItem("Base.Dandelions");
if dandelions then
	dandelions:DoParam("OnEat = OnEat_Dandelions");
end

-- NETTLES
local nettles = ScriptManager.instance:getItem("Base.Nettles");
if nettles then
	nettles:DoParam("OnEat = OnEat_Nettles");
end

-- THISTLE
local thistle = ScriptManager.instance:getItem("Base.Thistle");
if thistle then
	thistle:DoParam("OnEat = OnEat_Thistle");
end

-- GUM
local gum = ScriptManager.instance:getItem("Base.Gum");
if gum then
	gum:DoParam("OnEat = OnEat_Gum");
end

if getActivatedMods():contains("LeGourmetRevolution") then
	print("DT Logger: LeGourmetRevolution detected, adding OnEat params for Addicted to caffeine trait")

	-- COFFEE
	local coffee = ScriptManager.instance:getItem("Base.Coffee2");
	if coffee then
		coffee:DoParam("OnEat = OnEat_Coffee");
	end

	-- HOTDRINK
	local hotdrink = ScriptManager.instance:getItem("Base.HotDrink");
	if hotdrink then
		hotdrink:DoParam("OnEat = OnEat_HotDrinks");
	end

	-- HOTDRINKWHITE
	local hotdrinkwhite = ScriptManager.instance:getItem("Base.HotDrinkWhite");
	if hotdrinkwhite then
		hotdrinkwhite:DoParam("OnEat = OnEat_HotDrinks");
	end

	-- HOTDRINKRED
	local hotdrinkred = ScriptManager.instance:getItem("Base.HotDrinkRed");
	if hotdrinkred then
		hotdrinkred:DoParam("OnEat = OnEat_HotDrinks");
	end

	-- HOTDRINKSPIFFO
	local hotdrinkspiffo = ScriptManager.instance:getItem("Base.HotDrinkSpiffo");
	if hotdrinkspiffo then
		hotdrinkspiffo:DoParam("OnEat = OnEat_HotDrinks");
	end

	-- HOTDRINKTEA
	local hotdrinktea = ScriptManager.instance:getItem("Base.HotDrinkTea");
	if hotdrinktea then
		hotdrinktea:DoParam("OnEat = OnEat_HotDrinks");
	end

	-- CHOCOLATECOVEREDCOFFEEBEANS
	local chocolatecoveredcoffeebeans = ScriptManager.instance:getItem("Base.ChocolateCoveredCoffeeBeans");
	if chocolatecoveredcoffeebeans then
		chocolatecoveredcoffeebeans:DoParam("OnEat = OnEat_ChocolateCoveredCoffeeBeans");
	end
end

