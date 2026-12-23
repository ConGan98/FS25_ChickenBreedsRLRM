-- =============================================================================
-- Insemination.lua  -  Chicken Breeds Pack for RLRM
-- A straw keeps to the pack's breeding groups.
--
-- RLRM's semen dealer stocks CHICKEN straws from every male subtype of the type, so it sells
-- drakes, ganders and toms next to the roosters, and its insemination check
-- (AnimalReproduction.getCanBeInseminatedByAnimal) asks only that the straw is of the bird's
-- animal type: a rooster's straw would go into a duck. Natural breeding already keeps to the
-- breeding groups in animals.xml (RLMapBridge.isBreedingCompatible); here a straw does too: a
-- duck takes only a drake's straw, a goose a gander's, a turkey a tom's, and a hen none of
-- theirs. RLRM's own reasons are asked first; a straw from another group is then refused with
-- RLRM's own "same species" text.
--
-- RLRM's tables live in its own mod environment, FS25_RealisticLivestockRM, so the hook goes
-- in at loadMap, as Clutch.lua's does.
-- =============================================================================

ChickenBreedsInsemination = {
    installed = false,
}

local TAG = "[ChickenBreedsRLRM] Insemination:"
local RLRM_MOD = "FS25_RealisticLivestockRM"
local REFUSAL_KEY = "rl_insemination_animalType"   -- RLRM's: "Animal must be of the same species as the father"


-- RLRM's AnimalReproduction and RLMapBridge: in RLRM's mod environment in the game, globals in the sim
local function rlrmTables()
    local env = FS25_RealisticLivestockRM
    local reproduction = env ~= nil and env.AnimalReproduction or AnimalReproduction
    local bridge = env ~= nil and env.RLMapBridge or RLMapBridge
    return reproduction, bridge
end


local function subTypeName(animalSystem, subTypeIndex)
    local subType = subTypeIndex ~= nil and animalSystem:getSubTypeByIndex(subTypeIndex) or nil
    return subType ~= nil and subType.name or nil
end


-- the refusal text when the straw's male is of another breeding group than the bird, nil otherwise
function ChickenBreedsInsemination.refusal(animal, straw)
    if animal == nil or straw == nil or g_currentMission == nil or g_currentMission.animalSystem == nil then
        return nil
    end
    local animalSystem = g_currentMission.animalSystem
    local male = subTypeName(animalSystem, straw.subTypeIndex)
    local female = subTypeName(animalSystem, animal.subTypeIndex)
    if male == nil or female == nil then return nil end

    -- nil: neither is in a group (RLRM's own rules), true: the same group
    if ChickenBreedsInsemination.bridge.isBreedingCompatible(male, female) ~= false then return nil end
    return g_i18n:getText(REFUSAL_KEY, RLRM_MOD)
end


function ChickenBreedsInsemination.install()
    if ChickenBreedsInsemination.installed then return true end
    local reproduction, bridge = rlrmTables()
    if reproduction == nil or reproduction.getCanBeInseminatedByAnimal == nil or bridge == nil
        or bridge.isBreedingCompatible == nil then
        return false
    end
    ChickenBreedsInsemination.bridge = bridge

    -- RLRM's Animal:getCanBeInseminatedByAnimal looks this up on every check, so replacing it here is enough
    local original = reproduction.getCanBeInseminatedByAnimal
    local warned = false
    reproduction.getCanBeInseminatedByAnimal = function(animal, straw, ...)
        local canInseminate, reason = original(animal, straw, ...)
        if not canInseminate then return canInseminate, reason end

        local ok, refusal = pcall(ChickenBreedsInsemination.refusal, animal, straw)
        if not ok then
            if not warned then
                warned = true
                print(TAG .. " " .. tostring(refusal))
            end
        elseif refusal ~= nil then
            return false, refusal
        end
        return canInseminate, reason
    end

    ChickenBreedsInsemination.installed = true
    print(TAG .. " straws keep to the breeding groups")
    return true
end


ChickenBreedsInsemination.install()

addModEventListener({
    loadMap = function()
        if not ChickenBreedsInsemination.install() then
            print(TAG .. " RLRM's AnimalReproduction not found: straws stay RLRM's")
        end
    end,
})
