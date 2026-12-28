SMODS.Joker {
    key = 'j011',
    atlas = 'jokersball',
    pos = {
        x = 0,
        y = 1
    },
    config = {
        extra = {
            dollars = 6,
            antiscale = 1,
            check = false
        }
    },
    blueprint_compat = false,
    eternal_compat = false,
    rarity = 1,
    cost = 7,
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.dollars,
                card.ability.extra.antiscale
            }
        }
    end,
    calculate = function(self, card, context)
        if card.edition and card.edition.polychrome and not context.blueprint and context.end_of_round then
            card.edition = nil
            card.ability.extra_value = 0
            card:set_cost()
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    card:juice_up(0.8, 0.8)
                    card:set_ability(G.P_CENTERS.j_ballof_j012)
                    return true
                end
            }))
            return {
                message = localize('he_ate_them3'),
                colour = G.C.ATTENTION
            }
        end
        if card.ability.extra.check and not context.blueprint then
            card.ability.extra.check = false
            if card.ability.extra.dollars > 0 then
                return {
                    message = localize('he_ate_them'),
                    colour = G.C.ATTENTION,
                }
            else
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.destroy_cards(card, nil, nil, true)
                        G.GAME.extra_apple_eaten_ball_of_jokes = true
                        return true
                    end
                }))
                return {
                    message = localize('he_ate_them2'),
                    colour = G.C.ATTENTION,
                }
            end
        end
    end,
    calc_dollar_bonus = function(self, card)
        local dollars = card.ability.extra.dollars
        card.ability.extra.dollars = card.ability.extra.dollars - card.ability.extra.antiscale
        card.ability.extra.check = true
        return dollars
    end,
    in_pool = function(self, args)
        if not SMODS.Mods['ball_of_jokes'].config.enabled_basic then
            return false
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}