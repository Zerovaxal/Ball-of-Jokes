SMODS.Joker {
    key = 'j006',
    atlas = 'jokersball',
    blueprint_compat = false,
    pos = {
        x = 5,
        y = 0
    },
    config = {
        extra = {
            handsize = 2,
            antihandsize = 0,
            type = 'Straight'
        }
    },
    rarity = 2,
    cost = 5,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.handsize,
                localize(card.ability.extra.type, 'poker_hands')
            }
        }
    end,
    calculate = function(self, card, context)
        if context.debuffed_hand and not context.blueprint then
            if not next(context.poker_hands[card.ability.extra.type]) then
                G.hand:change_size(card.ability.extra.handsize)
                card.ability.extra.antihandsize = card.ability.extra.antihandsize - card.ability.extra.handsize
                return {
                    message = 'Close!',
                    colour = G.C.ATTENTION
                }
            end
        end
        if context.debuff_hand then
            if not next(context.poker_hands[card.ability.extra.type]) then
                return {
                    debuff = true
                }
            end
        end
        if ((context.end_of_round and context.game_over == false) or context.selling_self) and context.main_eval and not context.blueprint then
            G.hand:change_size(card.ability.extra.antihandsize)
            card.ability.extra.antihandsize = 0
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