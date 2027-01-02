SMODS.Joker {
    key = 'j103',
    atlas = 'jokersball',
    pos = {
        x = 2,
        y = 3
    },
    soul_pos = {
        x = 2,
        y = 4
    },
    config = {
        extra = {
            mult = 1.5
        }
    },
    unlocked = false,
    rarity = 4,
    cost = 20,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = 'e_foil', set = 'Edition', config = { extra = 50 } }
        info_queue[#info_queue + 1] = { key = 'e_holo', set = 'Edition', config = { extra = 10 } }
        info_queue[#info_queue + 1] = { key = 'e_polychrome', set = 'Edition', config = { extra = 1.5 } }
        return {
            vars = {
                card.ability.extra.mult
            }
        }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            local pos = 0
            local seed = pseudorandom('j_ballof_j103', 1, 6)
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    pos = i
                end
            end
            if seed <= 3 then
                if pos < #G.jokers.cards then
                    G.jokers.cards[pos + 1]:set_edition("e_foil", true)
                end
            elseif seed ~= 6 then
                if pos < #G.jokers.cards then
                    G.jokers.cards[pos + 1]:set_edition("e_holo", true)
                end
            else
                if pos < #G.jokers.cards then
                    G.jokers.cards[pos + 1]:set_edition("e_polychrome", true)
                end
            end
        end
        if context.other_consumeable and context.other_consumeable.edition ~= nil then
            return {
                xmult = card.ability.extra.mult
            }
        end
        if context.individual and context.other_card.edition ~= nil and not context.end_of_round then
            return {
                xmult = card.ability.extra.mult
            }
        end
        if context.other_joker and context.other_joker.ability.set == "Joker" and context.other_joker.edition ~= nil then
            return {
                xmult = card.ability.extra.mult
            }
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}