-- =============================================================================
-- Clutch.lua  -  Chicken Breeds Pack for RLRM
-- Hatch size (chicks a clutch) per breed.
--
-- RLRM draws a hatch in AnimalReproduction.generateRandomOffspring(mother) from the
-- animal TYPE's pregnancy data (every chicken breed: average 5, most 12). For a hen of one
-- of the pack's breeds, the draw is made from that breed's own data instead
-- (ChickenBreedsData.clutches, built with RLRM's own RLMapBridge.buildPregnancyData, so the
-- spread is RLRM's: most hatches are the average, a few are smaller or larger). The
-- type's data is put back straight after, so every other animal is drawn as before.
--
-- RLRM's tables live in RLRM's own mod environment, FS25_RealisticLivestockRM: another
-- mod doesn't see them as globals (the Pig Breeds pack's lesson: looked up as globals, its
-- hook never went in in the game). Mods load in name order, this one before RLRM, so the
-- hook goes in at loadMap; at source time only when RLRM is already there.
-- =============================================================================

ChickenBreedsClutch = {
    installed = false,
    pregnancies = {},   -- subtype name -> pregnancy data
}

local TAG = "[ChickenBreedsRLRM] Clutch:"


-- RLRM's AnimalReproduction and RLMapBridge: in RLRM's mod environment in the game, globals in the sim
local function rlrmTables()
    local env = FS25_RealisticLivestockRM
    local reproduction = env ~= nil and env.AnimalReproduction or AnimalReproduction
    local bridge = env ~= nil and env.RLMapBridge or RLMapBridge
    return reproduction, bridge
end


-- the breed's pregnancy data for this hen, or nil when she isn't one of the pack's hens
function ChickenBreedsClutch.pregnancyFor(animal)
    if animal == nil or animal.subTypeIndex == nil or g_currentMission == nil then return nil end
    local animalSystem = g_currentMission.animalSystem
    local subType = animalSystem ~= nil and animalSystem:getSubTypeByIndex(animal.subTypeIndex) or nil
    local name = subType ~= nil and subType.name or nil
    local clutch = name ~= nil and ChickenBreedsData.clutches[name] or nil
    if clutch == nil then return nil end

    local pregnancy = ChickenBreedsClutch.pregnancies[name]
    if pregnancy == nil then
        pregnancy = ChickenBreedsClutch.bridge.buildPregnancyData(clutch[1], clutch[2])
        ChickenBreedsClutch.pregnancies[name] = pregnancy
    end
    return pregnancy
end


function ChickenBreedsClutch.install()
    if ChickenBreedsClutch.installed then return true end
    local reproduction, bridge = rlrmTables()
    if reproduction == nil or reproduction.generateRandomOffspring == nil or bridge == nil
        or bridge.buildPregnancyData == nil then
        return false
    end
    ChickenBreedsClutch.bridge = bridge

    -- RLRM's Animal:generateRandomOffspring looks this up on every draw, so replacing it here is enough
    local original = reproduction.generateRandomOffspring
    reproduction.generateRandomOffspring = function(animal, ...)
        local found, pregnancy = pcall(ChickenBreedsClutch.pregnancyFor, animal)
        if not found or pregnancy == nil then
            return original(animal, ...)
        end

        local animalType = g_currentMission.animalSystem:getTypeByIndex(animal.animalTypeIndex)
        if animalType == nil then
            return original(animal, ...)
        end

        local typePregnancy = animalType.pregnancy
        animalType.pregnancy = pregnancy
        local ok, children = pcall(original, animal, ...)
        animalType.pregnancy = typePregnancy
        if not ok then
            error(children, 0)
        end
        return children
    end

    ChickenBreedsClutch.installed = true
    print(TAG .. " hatch sizes per breed installed")
    return true
end


ChickenBreedsClutch.install()

addModEventListener({
    loadMap = function()
        if not ChickenBreedsClutch.install() then
            print(TAG .. " RLRM's AnimalReproduction not found: hatches stay RLRM's")
        end
    end,
})
