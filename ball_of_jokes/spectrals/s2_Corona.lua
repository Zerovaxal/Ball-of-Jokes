SMODS.Consumable {
    key = 's2',
    atlas = 'spectralsball',
    set = 'Spectral',
    pos = {
        x = 1,
        y = 0
    },
    config = {
        extra = {
            seal = 'ballof_c1'
        },
        max_highlighted = 1
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = 'Other', key = 'ballof_c1_seal' }
        return {
            vars = {
                card.ability.max_highlighted
            }
        }
    end,
    use = function(self, card, area, copier)
        local conv_card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                conv_card:set_seal(card.ability.extra.seal, nil, true)
                return true
            end
        }))
        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted == card.ability.max_highlighted and #G.hand.highlighted > 0
    end,
    in_pool = function(self)
        return SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}