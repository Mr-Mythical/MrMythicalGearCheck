--[[
SeasonData.lua - Patch-day constants for gear validation

Midnight (Interface 120100). EnchantmentsData still tags this season as expansion 11.
Update this file when a new season changes expansion tag, ilvl bands, embellishment caps,
or named-enchant primary-stat overrides.

Spec primary stats and inference helpers live in SpecData.lua.
See README "Patch-day data updates".
--]]

local MrMythicalGearCheck = MrMythicalGearCheck or {}
MrMythicalGearCheck.SeasonData = {}

local SeasonData = MrMythicalGearCheck.SeasonData

--- Must stay in sync with scripts/generate_enchantments_lua.js CURRENT_EXPANSION
--- and EnchantmentsData.CURRENT_EXPANSION after regenerating from enchantments.json.
SeasonData.EXPANSION = 11

--- Unique-Equipped: Embellished hard cap (game-enforced; we also warn if a check is enabled)
SeasonData.MAX_EMBELLISHMENTS = 2

--- Suggested average/per-piece ilvl dropdown values. 0 = gate off.
--- Midnight Season 2 Spark crafts: Champion 292-305, Hero 305-318, Myth 318-331.
SeasonData.ILVL_PRESETS = { 0, 290, 300, 310, 320, 330 }

--- Named Midnight enchants whose primary stat is not obvious from "Int"/"Agi"/"Str" in the title.
--- Worldsoul chest/weapon lines are adaptive primary and are intentionally omitted.
SeasonData.ENCHANT_NAME_PRIMARY = {
    nalorakk = "STR",
    rootwarden = "AGI",
    magister = "INT",
    halazzi = "STR",
}

--- @return number Expansion tag used by EnchantmentsData
function SeasonData:GetExpansion()
    return self.EXPANSION or 11
end

--- @param entry table EnchantmentsData row
--- @return string|nil
function SeasonData:InferEnchantPrimaryStat(entry)
    if not entry then
        return nil
    end
    local spec = MrMythicalGearCheck.SpecData
    if not spec or not spec.InferPrimaryStatFromText then
        return nil
    end
    return spec:InferPrimaryStatFromText(
        table.concat({ entry.displayName or "", entry.itemName or "", entry.tokenizedName or "" }, " "),
        self.ENCHANT_NAME_PRIMARY
    )
end

_G.MrMythicalGearCheck = MrMythicalGearCheck
