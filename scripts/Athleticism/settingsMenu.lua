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
    key = 'SettingsAthleticism_toggles',
    page = 'Athleticism',
    l10n = 'Athleticism',
    name = 'toggles_groupName',
    permanentStorage = true,
    order = 1,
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
    }
}

I.Settings.registerGroup {
    key = 'SettingsAthleticism_exhaustion',
    page = 'Athleticism',
    l10n = 'Athleticism',
    name = 'exhaustion_groupName',
    description = "exhaustion_groupDesc",
    permanentStorage = true,
    order = 10,
    settings = {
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
            key = 'exhaustedCurrent',
            name = 'exhaustedCurrent_name',
            description = 'exhaustedCurrent_desc',
            renderer = "number",
            default = -1,
            argument = {
                disabled = true,
            },
        },
        {
            key = 'exhaustedAt100',
            name = 'exhaustedAt100_name',
            renderer = "number",
            default = -1,
            argument = {
                disabled = true,
            },
        },
    }
}

I.Settings.registerGroup {
    key = 'SettingsAthleticism_resting',
    page = 'Athleticism',
    l10n = 'Athleticism',
    name = 'settings_groupName',
    description = "settings_groupDesc",
    permanentStorage = true,
    order = 10,
    settings = {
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
        {
            key = 'restedCurrent',
            name = 'restedCurrent_name',
            description = 'restedCurrent_desc',
            renderer = "number",
            default = -1,
            argument = {
                disabled = true,
            },
        },
        {
            key = 'restedAt100',
            name = 'restedAt100_name',
            renderer = "number",
            default = -1,
            argument = {
                disabled = true,
            },
        },
    }
}
