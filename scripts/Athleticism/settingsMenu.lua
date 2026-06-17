---@diagnostic disable: missing-fields
---@omw-context menu
local I = require('openmw.interfaces')

I.Settings.registerPage {
    key = 'Athleticism',
    l10n = 'Athleticism',
    name = 'page_name',
    description = 'page_description',
}

I.Settings.registerGroup {
    key = 'SettingsAthleticism',
    page = 'Athleticism',
    l10n = 'Athleticism',
    name = 'settings_groupName',
    description = "settings_groupDesc",
    permanentStorage = true,
    order = 10,
    settings = {
        {
            key = 'stopRunning',
            name = 'stopRunning_name',
            renderer = "checkbox",
            default = true,
        },
        {
            key = 'stopJumping',
            name = 'stopJumping_name',
            renderer = "checkbox",
            default = true,
        },
        {
            key = 'exhaustedBase',
            name = 'exhaustedBase_name',
            renderer = "SuperSlider4",
            default = 20,
            argument = {
                min = -1,
                max = 100,
                default = 20,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
        {
            key = 'exhaustedAthMod',
            name = 'exhaustedAthMod_name',
            renderer = "SuperSlider4",
            default = .1,
            argument = {
                min = 0,
                max = 5,
                step = .01,
                default = .1,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
        {
            key = 'exhaustedMin',
            name = 'exhaustedMin_name',
            renderer = "SuperSlider4",
            default = 0,
            argument = {
                min = -1,
                max = 100,
                default = 0,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
        {
            key = 'exhaustedMax',
            name = 'exhaustedMax_name',
            renderer = "SuperSlider4",
            default = 50,
            argument = {
                min = -1,
                max = 100,
                default = 50,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
        {
            key = 'restedBase',
            name = 'restedBase_name',
            renderer = "SuperSlider4",
            default = 100,
            argument = {
                min = -1,
                max = 300,
                default = 100,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
        {
            key = 'restedAthMod',
            name = 'restedAthMod_name',
            renderer = "SuperSlider4",
            default = .75,
            argument = {
                min = 0,
                max = 5,
                step = .01,
                default = .75,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
        {
            key = 'restedMin',
            name = 'restedMin_name',
            renderer = "SuperSlider4",
            default = 25,
            argument = {
                min = 0,
                max = 300,
                default = 25,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
        {
            key = 'restedMax',
            name = 'restedMax_name',
            renderer = "SuperSlider4",
            default = 100,
            argument = {
                min = 0,
                max = 300,
                default = 100,
                showDefaultMark = true,
                showResetButton = true,
                bottomRow = true,
            }
        },
    }
}
