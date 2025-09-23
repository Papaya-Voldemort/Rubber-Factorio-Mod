# Rubber (Factorio Mod)

A lightweight add-on that introduces Rubber as a new material and weaves it into transport belt progression. The mod adds new items and recipes, a small tech line, and tweaks vanilla belt recipes and logistics tech prerequisites for a more coherent progression.

Note: This repository also contains the bobgreenhouse dependency as a subfolder for development. The Rubber mod itself lives under the `rubber/` directory.

## Requirements
- Factorio 2.0.66+
- Dependencies (as per `rubber/info.json`):
  - base >= 2.0.66
  - boblibrary >= 2.0.0
  - bobgreenhouse >= 2.0.1

## Overview
- Grow and process Rubber via the Greenhouse.
- Craft Rubber Treads that are consumed in belt recipes.
- Progress to Strengthened Rubber and Advanced Rubber Treads for higher-tier belts.
- Small tech chain: Rubber Processing ➜ Advanced Rubber Processing.
- Vanilla changes: belt recipes now require treads and give adjusted outputs; logistics techs require rubber techs.

## Items
- Rubber (`rubber`)
- Rubber Tread (`rubber-tread`)
- Strengthened Rubber (`strengthened-rubber`)
- Advanced Rubber Tread (`advanced-rubber-tread`)

## Recipes
All recipes are disabled by default and are unlocked via technologies as listed below.

1) Rubber (`rubber`) — Greenhouse
   - Category: bob-greenhouse
   - Time: 3s
   - Ingredients: 10x Water, 1x Bob Seedling (`bob-seedling`), 2x Wood
   - Results: 3x Rubber

2) Rubber Tread (`rubber-tread`)
   - Category: crafting
   - Time: 5s
   - Ingredients: 6x Rubber, 3x Stone
   - Results: 1x Rubber Tread

3) Strengthened Rubber (`strengthened-rubber`)
   - Category: chemistry
   - Time: 6s
   - Ingredients: 1x Plastic Bar, 20x Petroleum Gas, 5x Sulfuric Acid
   - Results: 3x Strengthened Rubber

4) Advanced Rubber Tread (`advanced-rubber-tread`)
   - Category: crafting
   - Time: 8s
   - Ingredients: 5x Strengthened Rubber, 2x Stone, 4x Iron Plate
   - Results: 1x Advanced Rubber Tread

Planned/intentional (present in code but not currently registered via data:extend in recipes.lua):
- Enhanced Rubber (`enhanced-rubber`) — chemistry; uses Rubber + small amounts of Petroleum Gas and Sulfuric Acid to produce Strengthened Rubber (3). This appears intended to be an alternative Strengthened Rubber recipe.

## Technologies
1) Rubber Processing (`rubber-processing`)
   - Prerequisites: Bob Greenhouse (`bob-greenhouse`)
   - Unlocks: Rubber, Rubber Tread
   - Science: 25 packs, 1x Automation + 1x Logistic each, 15s

2) Advanced Rubber Processing (`advanced-rubber-processing`)
   - Prerequisites: Rubber Processing, Advanced Material Processing
   - Unlocks: Advanced Rubber Tread, Strengthened Rubber
   - Science: 50 packs, 1x Automation + 1x Logistic + 1x Chemical each, 30s
   - Note: The technology file also lists an `enhanced-rubber` unlock, suggesting a planned additional recipe path.

## Main Game Changes (data-final-fixes)
Transport belt recipes are adjusted to incorporate treads and normalize outputs across difficulties:
- Yellow Transport Belt (`transport-belt`)
  - Adds ingredient: 1x Rubber Tread
  - Output set to: 4x Transport Belt
- Red Fast Transport Belt (`fast-transport-belt`)
  - Adds ingredient: 1x Rubber Tread
  - Output set to: 3x Fast Transport Belt
- Blue Express Transport Belt (`express-transport-belt`)
  - Adds ingredient: 1x Advanced Rubber Tread
  - Output set to: 3x Express Transport Belt

Technology prerequisites are also adjusted to weave Rubber into belt progression:
- Logistics 2 requires Rubber Processing
- Logistics 3 requires Rubber Processing and Advanced Rubber Processing

## Localization
English names are provided for all added items and technologies under `rubber/locale/en/rubber.cfg`.

## Notes and Compatibility
- This mod integrates with Bob's Greenhouse (required) for early Rubber production.
- If you use other overhauls that change belt recipes, load order may affect which recipe set wins. The adjustments are applied in `data-final-fixes` for better compatibility, but other mods may override them afterward.

## Installation
- Place the `rubber` folder into Factorio's mods directory (packaged as a zip for normal use). Ensure the listed dependencies are present and enabled.

## Art and Images
This mod ships a few simple sprites and technology icons. Below is a quick reference of the image files and where they are used in-game.

- rubber/graphics/icons/rubber.png
  - Used as the icon for the item: rubber (prototypes/items.lua)
  - Used as the icon for the recipe: rubber (prototypes/recipes.lua)

- rubber/graphics/icons/rubber-tread.png
  - Used as the icon for the item: rubber-tread (prototypes/items.lua)
  - Used as the icon for the recipe: rubber-tread (prototypes/recipes.lua)

- rubber/graphics/icons/strengthened-rubber.png
  - Used as the icon for the item: strengthened-rubber (prototypes/items.lua)
  - Used as the icon for the recipe: strengthened-rubber (prototypes/recipes.lua)
  - Also used as the icon for the planned/alternative recipe: enhanced-rubber (defined but not added via data:extend in prototypes/recipes.lua)

- rubber/graphics/icons/advanced-rubber-tread.png
  - Used as the icon for the item: advanced-rubber-tread (prototypes/items.lua)
  - Used as the icon for the recipe: advanced-rubber-tread (prototypes/recipes.lua)

- rubber/graphics/technology/rubber-processing.png
  - Used as the icon for the technology: rubber-processing (prototypes/technology.lua)

- rubber/graphics/technology/advanced-rubber-processing.png
  - Used as the icon for the technology: advanced-rubber-processing (prototypes/technology.lua)

Notes:
- No custom entity sprites are included in this mod; it only adds items, recipes, and technologies.
- The bobgreenhouse assets present in the repository belong to that dependency and are used by its own mod. They are not redistributed by Rubber; they’re only present here for local development/testing.

## Credits
- Author: SandersonFan
- Dependencies: Bob's Mods (boblibrary, bobgreenhouse)
