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
            mult = 1.2
        }
    },
    rarity = 4,
    cost = 20,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = {key = 'tag_foil', set = 'Tag'}
        info_queue[#info_queue + 1] = {key = 'tag_holo', set = 'Tag'}
        info_queue[#info_queue + 1] = {key = 'tag_polychrome', set = 'Tag'}
        return {
            vars = {
                card.ability.extra.mult
            }
        }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval then
            local seed = pseudorandom('j_ballof_j103', 1, 6)
            if seed <= 3 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        add_tag({ key = 'tag_foil' })
                        play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                        play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                        return true
                    end
                }))
            elseif seed ~= 6 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        add_tag({ key = 'tag_holo' })
                        play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                        play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                        return true
                    end
                }))
            else
                G.E_MANAGER:add_event(Event({
                    func = function()
                        add_tag({ key = 'tag_polychrome' })
                        play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                        play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                        return true
                    end
                }))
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