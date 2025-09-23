-- rubber/data-final-fixes.lua

-- Ensure transport-belt uses 1x rubber-tread and outputs 4 belts in all difficulty variants
local recipe = data.raw.recipe["transport-belt"]
if recipe then
  local function ensure_results(tbl)
    if not tbl then return end
    tbl.result = nil
    tbl.result_count = nil
    tbl.results = {
      { type = "item", name = "transport-belt", amount = 4 }
    }
  end

  local function add_rubber_tread(tbl)
    if not tbl then return end
    tbl.ingredients = tbl.ingredients or {}
    local has = false
    for _, ing in pairs(tbl.ingredients) do
      local name = ing.name or ing[1]
      if name == "rubber-tread" then
        has = true
        break
      end
    end
    if not has then
      table.insert(tbl.ingredients, { type = "item", name = "rubber-tread", amount = 1 })
    end
  end

  if recipe.normal or recipe.expensive then
    add_rubber_tread(recipe.normal)
    add_rubber_tread(recipe.expensive)
    ensure_results(recipe.normal)
    ensure_results(recipe.expensive)
  else
    add_rubber_tread(recipe)
    ensure_results(recipe)
  end
end

-- Ensure fast-transport-belt (red) uses 1x rubber-tread and outputs 3 belts in all difficulty variants
local fast_recipe = data.raw.recipe["fast-transport-belt"]
if fast_recipe then
  local function ensure_fast_results(tbl)
    if not tbl then return end
    tbl.result = nil
    tbl.result_count = nil
    tbl.results = {
      { type = "item", name = "fast-transport-belt", amount = 3 }
    }
  end

  local function add_red_tread(tbl)
    if not tbl then return end
    tbl.ingredients = tbl.ingredients or {}
    local has = false
    for _, ing in pairs(tbl.ingredients) do
      local name = ing.name or ing[1]
      if name == "rubber-tread" then
        has = true
        break
      end
    end
    if not has then
      table.insert(tbl.ingredients, { type = "item", name = "rubber-tread", amount = 1 })
    end
  end

  if fast_recipe.normal or fast_recipe.expensive then
    add_red_tread(fast_recipe.normal)
    add_red_tread(fast_recipe.expensive)
    ensure_fast_results(fast_recipe.normal)
    ensure_fast_results(fast_recipe.expensive)
  else
    add_red_tread(fast_recipe)
    ensure_fast_results(fast_recipe)
  end
end

-- Ensure express-transport-belt (blue) uses 1x advanced-rubber-tread and outputs 3 belts in all difficulty variants
local express_recipe = data.raw.recipe["express-transport-belt"]
if express_recipe then
  local function ensure_express_results(tbl)
    if not tbl then return end
    tbl.result = nil
    tbl.result_count = nil
    tbl.results = {
      { type = "item", name = "express-transport-belt", amount = 3 }
    }
  end

  local function add_blue_tread(tbl)
    if not tbl then return end
    tbl.ingredients = tbl.ingredients or {}
    local has = false
    for _, ing in pairs(tbl.ingredients) do
      local name = ing.name or ing[1]
      if name == "advanced-rubber-tread" then
        has = true
        break
      end
    end
    if not has then
      table.insert(tbl.ingredients, { type = "item", name = "advanced-rubber-tread", amount = 1 })
    end
  end

  if express_recipe.normal or express_recipe.expensive then
    add_blue_tread(express_recipe.normal)
    add_blue_tread(express_recipe.expensive)
    ensure_express_results(express_recipe.normal)
    ensure_express_results(express_recipe.expensive)
  else
    add_blue_tread(express_recipe)
    ensure_express_results(express_recipe)
  end
end

-- Ensure technology prerequisites: Rubber Processing before Logistics 2 and 3, and Advanced Rubber Processing before Logistics 3
local function ensure_prereq(tech_name, prereq)
  local tech = data.raw.technology[tech_name]
  if not tech then return end
  tech.prerequisites = tech.prerequisites or {}
  for _, p in pairs(tech.prerequisites) do
    if p == prereq then return end
  end
  table.insert(tech.prerequisites, prereq)
end

ensure_prereq("logistics-2", "rubber-processing")
ensure_prereq("logistics-3", "rubber-processing")
ensure_prereq("logistics-3", "advanced-rubber-processing")
