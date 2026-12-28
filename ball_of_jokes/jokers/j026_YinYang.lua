SMODS.Joker {
    key = 'j026',
    atlas = 'jokersball',
    pos = {
        x = 5,
        y = 2
    },
    config = {
        extra = {
            bonus = 10,
            mult = 2
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_bonus
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        local bonus_tally = 0
        if G.playing_cards then
            for _, playing_card in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(playing_card, 'm_bonus') then bonus_tally = bonus_tally + 1 end
            end
        end
        local mult_tally = 0
        if G.playing_cards then
            for _, playing_card in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(playing_card, 'm_mult') then mult_tally = mult_tally + 1 end
            end
        end
        return {
            vars = {
                card.ability.extra.bonus,
                card.ability.extra.bonus * bonus_tally,
                card.ability.extra.mult,
                card.ability.extra.mult * mult_tally
            }
        }
    end,
    rarity = 2,
    cost = 6,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if SMODS.has_enhancement(context.other_card, 'm_mult') then
                local bonus_tally = 0
                if G.playing_cards then
                    for _, playing_card in ipairs(G.playing_cards) do
                        if SMODS.has_enhancement(playing_card, 'm_bonus') then bonus_tally = bonus_tally + 1 end
                    end
                end
                if card.ability.extra.bonus * bonus_tally ~= 0 then
                    return {
                        chips = card.ability.extra.bonus * bonus_tally
                    }
                end
            end
            if SMODS.has_enhancement(context.other_card, 'm_bonus') then
                local mult_tally = 0
                if G.playing_cards then
                    for _, playing_card in ipairs(G.playing_cards) do
                        if SMODS.has_enhancement(playing_card, 'm_mult') then mult_tally = mult_tally + 1 end
                    end
                end
                if card.ability.extra.mult * mult_tally then
                    return {
                        mult = card.ability.extra.mult * mult_tally
                    }
                end
            end
        end
    end,
    in_pool = function(self, args)
        if not SMODS.Mods['ball_of_jokes'].config.enabled_basic then
            return false
        end
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(playing_card, 'm_bonus') or SMODS.has_enhancement(playing_card, 'm_mult') then
                return true
            end
        end
        return false
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}