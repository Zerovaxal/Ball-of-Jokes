SMODS.current_mod.set_debuff = function(card)
    if SMODS.has_enhancement(card, 'm_ballof_e1') and next(find_joker('j_ballof_j003')) then
        return 'prevent_debuff'
    end
    return false
end