-- =============================================================================
-- TrailerModels.lua  -  Chicken Breeds Pack for RLRM
-- Chickens of the pack's breeds in the livestock trailer wear their breed's plumage.
--
-- The trailer loads each animal's visualAnimal.filenamePosed. The pack's model config
-- (models/chicken/animals.xml) names its trailer models next to itself, as the game reads
-- the pen models, but RLRM resolves the config's paths from the mod's TOP folder, so the
-- trailer would ask for FS25_ChickenBreedsRLRM/chickenBreedHen_posed.i3d, find nothing and show
-- an empty slot. Before each trailer fills its slots, such a path is pointed at the file
-- in models/chicken. The trailer models are the base game's posed birds on the pack's breed
-- atlases, and the game gives them the visual's first coat tile.
-- =============================================================================

ChickenBreedsTrailer = {}

local MOD_DIR = g_currentModDirectory
local function normalise(path) return string.lower((string.gsub(path, "\\", "/"))) end
local PACK_DIR = type(MOD_DIR) == "string" and normalise(MOD_DIR) or nil
local MODEL_DIR = type(MOD_DIR) == "string" and MOD_DIR .. "models/chicken/" or nil
local known = {}   -- filenamePosed -> the file in models/chicken it means, or false


--- The pack's model file a filenamePosed means when it names a missing file in the mod's top folder; nil otherwise.
function ChickenBreedsTrailer.modelFile(file)
    if type(file) ~= "string" or PACK_DIR == nil then return nil end
    local found = known[file]
    if found ~= nil then return found or nil end

    found = false
    if string.sub(normalise(file), 1, #PACK_DIR) == PACK_DIR and not fileExists(file) then
        local inModels = MODEL_DIR .. string.sub(file, #PACK_DIR + 1)
        if fileExists(inModels) then found = inModels end
    end
    known[file] = found
    return found or nil
end


function ChickenBreedsTrailer.onUpdateAnimals(trailer)
    local spec = trailer.spec_livestockTrailer
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if spec == nil or spec.clusterSystem == nil or animalSystem == nil then return end
    for _, cluster in ipairs(spec.clusterSystem:getClusters()) do
        local visual = animalSystem:getVisualByAge(cluster:getSubTypeIndex(), cluster:getAge())
        local visualAnimal = visual ~= nil and visual.visualAnimal or nil
        local file = visualAnimal ~= nil and ChickenBreedsTrailer.modelFile(visualAnimal.filenamePosed) or nil
        if file ~= nil then visualAnimal.filenamePosed = file end
    end
end


if LivestockTrailer ~= nil and LivestockTrailer.updateAnimals ~= nil then
    LivestockTrailer.updateAnimals = Utils.prependedFunction(LivestockTrailer.updateAnimals, function(trailer)
        local ok, err = pcall(ChickenBreedsTrailer.onUpdateAnimals, trailer)
        if not ok then print("[ChickenBreedsRLRM] TrailerModels: " .. tostring(err)) end
    end)
end
