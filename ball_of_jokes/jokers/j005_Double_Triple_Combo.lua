SMODS.Joker {
    key = 'j005',
    atlas = 'jokersball',
    blueprint_compat = false,
    pos = {
        x = 4,
        y = 0
    },
    config = {
        extra = {
            hands = 2,
            handsize = -2,
            antihandsize = 0,
            type = 'Full House'
        }
    },
    rarity = 3,
    cost = 6,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.hands,
                card.ability.extra.handsize,
                localize(card.ability.extra.type, 'poker_hands')
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main and not context.blueprint then
            if next(context.poker_hands[card.ability.extra.type]) then
                ease_hands_played(card.ability.extra.hands)
                return {
                    message = 'Combo!',
                    colour = G.C.BLUE
                }
            end
        end
        if context.scoring_name == card.ability.extra.type and context.joker_main and not context.blueprint then
            G.hand:change_size(card.ability.extra.handsize)
            card.ability.extra.antihandsize = card.ability.extra.antihandsize - card.ability.extra.handsize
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