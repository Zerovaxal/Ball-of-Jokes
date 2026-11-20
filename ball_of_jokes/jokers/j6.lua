SMODS.Joker {
    key = 'j6',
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
    cost = 8,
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
    end
}