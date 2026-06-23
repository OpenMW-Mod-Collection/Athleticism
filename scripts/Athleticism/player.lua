---@diagnostic disable: undefined-field, param-type-mismatch, need-check-nil, lowercase-global
---@omw-context player
local self = require("openmw.self")
local storage = require("openmw.storage")
local async = require("openmw.async")
local types = require("openmw.types")

local settingsCache = require("scripts.Athleticism.utils.settingsCache")

local fatigue = types.Player.stats.dynamic.fatigue(self)
local athletics = types.Player.stats.skills.athletics(self)
local settingsToggles = settingsCache.new(storage.playerSection("SettingsAthleticism_toggles"), async)
local sectionExhaustion = storage.playerSection("SettingsAthleticism_exhaustion")
local sectionResting = storage.playerSection("SettingsAthleticism_resting")
local thresholdFields = {
    exhausted = {
        min = "exhaustedMin",
        max = "exhaustedMax",
        base = "exhaustedBase",
        athMod = "exhaustedAthMod",
        displayCurr = "exhaustedCurrent",
        display100 = "exhaustedAt100",
    },
    rested = {
        min = "restedMin",
        max = "restedMax",
        base = "restedBase",
        athMod = "restedAthMod",
        displayCurr = "restedCurrent",
        display100 = "restedAt100",
    },
}

local exhausted = false

local function getThreshold(settings, fields, ath)
    return math.max(
        settings[fields.min],
        math.min(
            settings[fields.max],
            settings[fields.base] - ath * settings[fields.athMod]
        )
    )
end

local function setDisplaySettings(settings, fields)
    self:sendEvent("Athleticism_sectionSet", {
        isExhaustion = fields.min:find("^exhausted"),
        key = fields.displayCurr,
        value = getThreshold(settings, fields, athletics.modified)
    })
    self:sendEvent("Athleticism_sectionSet", {
        isExhaustion = fields.min:find("^exhausted"),
        key = fields.display100,
        value = getThreshold(settings, fields, 100)
    })
end

local function onSettingsUpdate(key, settings, fields)
    if key == fields.displayCurr or key == fields.display100 then
        return
    end
    setDisplaySettings(settings, fields)
end

settingsExhausted = settingsCache.new(
    sectionExhaustion,
    async,
    function(key)
        onSettingsUpdate(
            key,
            settingsExhausted,
            thresholdFields.exhausted
        )
    end
)
settingsResting = settingsCache.new(
    sectionResting,
    async,
    function(key)
        onSettingsUpdate(
            key,
            settingsResting,
            thresholdFields.rested
        )
    end
)

local function onFrame()
    if exhausted then
        if settingsToggles.stopRunning then
            self.controls.run = false
        end
        if settingsToggles.stopJumping then
            self.controls.jump = false
        end
        local threshold = getThreshold(
            settingsResting,
            thresholdFields.rested,
            athletics.modified
        )
        exhausted = fatigue.current < threshold
    else
        local threshold = getThreshold(
            settingsExhausted,
            thresholdFields.exhausted,
            athletics.modified
        )
        exhausted = fatigue.current < threshold
    end
end

local function onSave()
    return {
        exhausted = exhausted,
    }
end

local function onLoad(data)
    if not data then return end
    exhausted = data.exhausted or exhausted
end

-- init the display numbers
onSettingsUpdate(
    "",
    settingsExhausted,
    thresholdFields.exhausted
)
onSettingsUpdate(
    "",
    settingsResting,
    thresholdFields.rested
)

return {
    engineHandlers = {
        onFrame = onFrame,
        onSave = onSave,
        onLoad = onLoad,
    },
    eventHandlers = {
        Athleticism_sectionSet = function(data)
            local section = data.isExhaustion
                and sectionExhaustion
                or sectionResting
            section:set(data.key, data.value)
        end
    }
}
