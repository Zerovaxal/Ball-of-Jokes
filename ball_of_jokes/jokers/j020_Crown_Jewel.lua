SMODS.Joker {
    key = 'j020',
    atlas = 'jokersball',
    pos = {
        x = 9,
        y = 1
    },
    config = {
        extra = {
            dollar_mult = 1.5,
            lim = 30
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.dollar_mult,
                card.ability.extra.lim
            }
        }
    end,
    rarity = 3,
    cost = 10,
    calculate = function(self, card, context)
        if context.joker_main then
            if context.scoring_name == 'Flush' then
                for _, scored in ipairs (context.scoring_hand) do
                    if not scored:is_suit('Diamonds') then
                        return nil
                    end
                end
                local dollar = math.floor((G.GAME.dollars + G.GAME.dollar_buffer) * (card.ability.extra.dollar_mult - 1))
                if dollar > 0 then
                    if dollar <= card.ability.extra.lim then
                        ease_dollars(dollar)
                        return {
                            message = 'X' .. tostring(card.ability.extra.dollar_mult) .. '$',
                            colour = G.C.ATTENTION
                        }
                    else
                        ease_dollars(card.ability.extra.lim)
                        return {
                            message = 'X' .. tostring(card.ability.extra.dollar_mult) .. '$',
                            colour = G.C.ATTENTION
                        }
                    end
                end
            end
        end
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