local calc_effect_ref = SMODS.calculate_individual_effect
local chip_keys = {
    chips = true,
    chips_mod = true
}
local mult_keys = {
    mult = true,
    mult_mod = true
}
local Xmult_keys = {
    xmult = true,
    Xmult = true,
    x_mult = true,
    Xmult_mod = true
}
function SMODS.calculate_individual_effect(effect, scored_card, key, amount, from_edition)
    local ret = calc_effect_ref(effect, scored_card, key, amount, from_edition)
    if chip_keys[key] and amount ~= 0 then
        SMODS.calculate_context({
            calc_chip_triggered = true,
            source_card = scored_card,
            amount = amount,
            editioned = from_edition
        })
    end
    if mult_keys[key] and amount ~= 0 then
        SMODS.calculate_context({
            calc_mult_triggered = true,
            source_card = scored_card,
            amount = amount,
            editioned = from_edition
        })
    end
    if Xmult_keys[key] and amount ~= 1 then
        SMODS.calculate_context({
            calc_Xmult_triggered = true,
            source_card = scored_card,
            amount = amount,
            editioned = from_edition
        })
    end
    return ret
end