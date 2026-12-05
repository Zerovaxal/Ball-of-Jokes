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
        if card.ability.extra.check then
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
    end
}