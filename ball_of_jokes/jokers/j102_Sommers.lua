SMODS.Joker {
    key = 'j102',
    atlas = 'jokersball',
    pos = {
        x = 1,
        y = 3
    },
    soul_pos = {
        x = 1,
        y = 4
    },
    config = {
        extra = {
            mult = 5,
            chips = 15,
            X_mult = 1.5
        }
    },
    unlocked = false,
    rarity = 4,
    cost = 20,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult,
                card.ability.extra.chips,
                card.ability.extra.X_mult
            }
        }
    end,
    calculate = function(self, card, context)
        if context.after then
            G.GAME.extra_repeat_key_ball_of_jokes = {}
        end
        if context.before and not context.blueprint then
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    G.GAME.extra_repeat_key_ball_of_jokes[#G.GAME.extra_repeat_key_ball_of_jokes + 1] = i
                    break
                end
            end
        elseif context.before and context.blueprint then
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == context.blueprint_card then
                    G.GAME.extra_repeat_key_ball_of_jokes[#G.GAME.extra_repeat_key_ball_of_jokes + 1] = i
                    break
                end
            end
        end
        if context.calc_chip_triggered or context.calc_mult_triggered or context.calc_Xmult_triggered then
            if context.source_card.ability.set == 'Joker' and not context.editioned then
                local trigger = 0
                for i = 1, #G.jokers.cards do
                    if G.jokers.cards[i] == context.source_card then
                        trigger = i
                        break
                    end
                end
                for i = 1, #G.GAME.extra_repeat_key_ball_of_jokes do
                    if G.GAME.extra_repeat_key_ball_of_jokes[i] == trigger then
                        return nil
                    end
                end
            end
            if context.calc_chip_triggered and context.calc_mult_triggered and context.calc_Xmult_triggered then
                return {
                    chips = card.ability.extra.chips,
                    mult = card.ability.extra.mult,
                    Xmult = card.ability.extra.X_mult
                }
            elseif context.calc_chip_triggered and context.calc_mult_triggered then
                return {
                    chips = card.ability.extra.chips,
                    mult = card.ability.extra.mult
                }
            elseif context.calc_chip_triggered and context.calc_Xmult_triggered then
                return {
                    chips = card.ability.extra.chips,
                    Xmult = card.ability.extra.X_mult
                }
            elseif context.calc_mult_triggered and context.calc_Xmult_triggered then
                return {
                    mult = card.ability.extra.mult,
                    Xmult = card.ability.extra.X_mult
                }
            elseif context.calc_chip_triggered then
                return {
                    chips = card.ability.extra.chips
                }
            elseif context.calc_chip_triggered then
                return {
                    chips = card.ability.extra.chips
                }
            elseif context.calc_mult_triggered then
                return {
                    mult = card.ability.extra.mult
                }
            elseif context.calc_Xmult_triggered then
                return {
                    Xmult = card.ability.extra.X_mult
                }
            end
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}