local modName = "Last Judgement Boss Icons"
LJBossIcons = RegisterMod(modName, 1)

-- #region check of required mods being installed
--#region Last Judgement
if not LastJudgement then
    print("[" .. modName .. "] This mod requires Last Judgement!")
    Isaac.DebugString("[" .. modName .. "] This mod requires Last Judgement!")
    return
end
--#endregion
--#region Enhanced Boss Bars
if not HPBars then
    print("[" .. modName .. "] This mod requires Enhanced Boss Bars!")
    Isaac.DebugString("[" .. modName .. "] This mod requires Enhanced Boss Bars!")
    return
end
--#endregion
-- #endregion

-- Hacky way to makes Mother have dedicated barStyle depending on the floor she's in
local function isMortisStage()
    local isMortisStage = StageAPI.GetCurrentStageDisplayName() == "Mortis I"
        or StageAPI.GetCurrentStageDisplayName() == "Mortis II"
        or StageAPI.GetCurrentStageDisplayName() == "Mortis XL"
    if isMortisStage == true then
        HPBars.BossDefinitions["912.0"].barStyle = "Mortis Mother"
        HPBars.BossDefinitions["912.10"].barStyle = "Mortis Mother"
    else
        HPBars.BossDefinitions["912.0"].barStyle = "Mother"
        HPBars.BossDefinitions["912.10"].barStyle = "Mother"
    end
    return isMortisStage
end

function LJBossIcons:getMotherBarStyle()
    local motherBarStyleName = 'Mother'
    if isMortisStage == true then
        motherBarStyleName = "Mortis Mother"
    end
    return motherBarStyleName
end

-- #region replaceHPBarIcon
if HPBars then
    HPBars.BarStyles["Mortis Mother"] = {
        sprite = "gfx/ui/bosshp_bars/bosses/bossbar_mortis_mother.png",
        overlayAnm2 = "gfx/ui/bosshp_bars/default_overlay.anm2",
        overlaySprite = "gfx/ui/bosshp_bars/bosses/bossbar_overlay_mortis_mother.png",
        idleColoring = HPBars.BarColorings.none,
    }

    HPBars.BarStyles["Haemotoxia"] = {
        sprite = "gfx/ui/bosshp_bars/bosses/bossbar_haemotoxia.png",
        verticalSprite = "gfx/ui/bosshp_bars/bosses/bossbar_haemotoxia_vertical.png",
        barAnm2 = "gfx/ui/bosshp_bars/bosses/haemotoxia_bosshp.anm2",
        barAnimationType = "Animated",
        idleColoring = HPBars.BarColorings.none,
        hitColoring = HPBars.BarColorings.white,
    }

    HPBars.Conditions["isMortisStage"] = isMortisStage

    --#region Mama Plum
    HPBars.BossDefinitions["908.743"] = {
        sprite = "gfx/ui/bosshp_icons/minibosses/mamaplum/mamaplum.png",
        offset = Vector(-10, 0)
    }
    --#endregion
    --#region AIDS
    HPBars.BossDefinitions["744.2"] = {
        sprite = "gfx/ui/bosshp_icons/minibosses/aids/aids.png",
        offset = Vector(-10, 0)
    }
    --#endregion
    --#region Cadavra
    HPBars.BossDefinitions["743.1000"] = {
        sprite = "gfx/ui/bosshp_icons/mortis/cadavra/cadavra.png",
        forceSegmentation = true,
        offset = Vector(-8, 0)
    }
    --#endregion
    --#region Chubs
    HPBars.BossDefinitions["743.1001"] = {
        sprite = "gfx/ui/bosshp_icons/mortis/cadavra/chubs.png",
        offset = Vector(-8, 0)
    }
    --#endregion
    --#region Nibs
    HPBars.BossDefinitions["743.1002"] = {
        sprite = "gfx/ui/bosshp_icons/mortis/cadavra/nibs.png",
        offset = Vector(-4, 0)
    }
    --#endregion
    --#region Pinky
    HPBars.BossDefinitions["743.1010"] = {
        sprite = "gfx/ui/bosshp_icons/mortis/pinky/pinky.png",
        offset = Vector(-10, 0)
    }
    --#endregion
    --#region Haemotoxia
    HPBars.BossDefinitions["743.1020"] = {
        sprite = "gfx/ui/bosshp_icons/mortis/haemotoxia/haemotoxia.png",
        conditionalSprites = {
            { "isHPSmallerPercent", "gfx/ui/bosshp_icons/mortis/haemotoxia/haemotoxia_phase2.png", { 50 } }
        },
        barStyle = "Haemotoxia",
        offset = Vector(-7, 0)
    }
    --#endregion
    --#region Mother (phase 1)
    HPBars.BossDefinitions["912.0"] = {
        sprite = "gfx/ui/bosshp_icons/final/mother/mother.png",
        conditionalSprites = {
            { "isMortisStage", "gfx/ui/bosshp_icons/final/mother/mortis_mother.png" },
        },
        barStyle = LJBossIcons:getMotherBarStyle(),
        offset = Vector(-8, 0)
    }
    --#endregion
    --#region Mother (phase 2)
    HPBars.BossDefinitions["912.10"] = {
        sprite = "gfx/ui/bosshp_icons/final/mother/mother_phase2.png",
        conditionalSprites = {
            { "isMortisStage", "gfx/ui/bosshp_icons/final/mother/mortis_mother_phase2.png" },
        },
        barStyle = LJBossIcons:getMotherBarStyle(),
        offset = Vector(-8, 0)
    }
    --#endregion
end
--#endregion
