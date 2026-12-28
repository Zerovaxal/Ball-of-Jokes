SMODS.Joker {
    key = 'j007',
    atlas = 'jokersball',
    pos = {
        x = 6,
        y = 0
    },
    config = {
        extra = {
            discards = 1,
            odds = 2
        }
    },
    rarity = 2,
    cost = 6,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'ballof_j7')
        return {
            vars = {
                card.ability.extra.discards,
                numerator,
                denominator
            }
        }
    end,
    calculate = function(self, card, context)
        if context.discard and not context.other_card.debuff and SMODS.has_enhancement(context.other_card, 'm_wild') and SMODS.pseudorandom_probability(card, 'ballof_j7', 1, card.ability.extra.odds) then
            ease_discard(card.ability.extra.discards)
            return {
                message = 'Flush!',
                colour = G.C.ATTENTION
            }
        end
    end,
    in_pool = function(self, args)
        if not SMODS.Mods['ball_of_jokes'].config.enabled_basic then
            return false
        end
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_wild') then
                return true
            end
        end
        return false
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}