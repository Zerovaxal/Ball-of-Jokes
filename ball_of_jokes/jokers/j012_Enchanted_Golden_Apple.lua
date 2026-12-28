SMODS.Joker {
    key = 'j012',
    atlas = 'jokersball',
    pos = {
        x = 1,
        y = 1
    },
    config = {
        extra = {
            dollars = 2,
            mult = 0.1,
            destroy = false
        }
    },
    eternal_compat = false,
    rarity = 1,
    cost = 7,
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.mult,
                card.ability.extra.dollars,
                card.ability.extra.mult * math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars) + 1
            }
        }
    end,
    calculate = function(self, card, context)
        if G.GAME.dollars < 0 and not card.ability.extra.destroy then
            card.ability.extra.destroy = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.destroy_cards(card, nil, nil, true)
                    return true
                end
            }))
            return {
                message = localize('he_ate_them2'),
                colour = G.C.ATTENTION,
            }
        end
        if context.joker_main then
            return {
                Xmult = card.ability.extra.mult * math.floor(((G.GAME.dollars or 0) + (G.GAME.dollar_buffer or 0)) / card.ability.extra.dollars) + 1
            }
        end
    end,
    in_pool = function(self, args)
        if not SMODS.Mods['ball_of_jokes'].config.enabled_basic then
            return false
        end
        return G.GAME.extra_apple_eaten_ball_of_jokes
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}