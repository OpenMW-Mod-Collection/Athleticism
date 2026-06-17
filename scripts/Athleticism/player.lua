---@diagnostic disable: undefined-field, param-type-mismatch, need-check-nil
---@omw-context player
local self = require("openmw.self")
local storage = require("openmw.storage")
local async = require("openmw.async")
local types = require("openmw.types")

local settingsCache = require("scripts.Athleticism.utils.settingsCache")

local settings = settingsCache.new(storage.playerSection("SettingsAthleticism"), async)
local fatigue = types.Player.stats.dynamic.fatigue(self)
local athletics = types.Player.stats.skills.athletics(self)

local exhausted = false
local thresholdFields = {
    exhausted = {
        min = "exhaustedMin",
        max = "exhaustedMax",
        base = "exhaustedBase",
        athMod = "exhaustedAthMod",
    },
    rested = {
        min = "restedMin",
        max = "restedMax",
        base = "restedBase",
        athMod = "restedAthMod",
    },
}

local function getThreshold(fields)
    return math.max(
        settings[fields.min],
        math.min(
            settings[fields.max],
            settings[fields.base] - athletics.modified * settings[fields.athMod]
        )
    )
end

local function onFrame()
    if exhausted then
        if settings.stopRunning then
            self.controls.run = false
        end
        if settings.stopJumping then
            self.controls.jump = false
        end
        exhausted = fatigue.current < getThreshold(thresholdFields.rested)
    else
        exhausted = fatigue.current < getThreshold(thresholdFields.exhausted)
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

return {
    engineHandlers = {
        onFrame = onFrame,
        onSave = onSave,
        onLoad = onLoad,
    },
}
