SMODS.Joker {
    key = 'j009',
    atlas = 'jokersball',
    pos = {
        x = 8,
        y = 0
    },
    config = {
        extra = {
            list = {},
            multiplier = 1.3,
            order = 0
        }
    },
    rarity = 3,
    cost = 7,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.multiplier
            }
        }
    end,
    calculate = function(self, card, context)
        if context.before then
            card.ability.extra.list = {}
            card.ability.extra.order = 0
        end
        if context.individual and context.cardarea == G.play and context.other_card ~= context.scoring_hand[card.ability.extra.order] then
            local card_id = context.other_card:get_id()
            card.ability.extra.order = card.ability.extra.order + 1
            if #card.ability.extra.list == 0 then
                card.ability.extra.list[1] = card_id
                card.ability.extra.list[2] = 1
            else
                local new = true
                for i = 1, #card.ability.extra.list - 1, 2 do
                    if card.ability.extra.list[i] == card_id then
                        new = false
                        card.ability.extra.list[i + 1] = card.ability.extra.list[i + 1] + 1
                    end
                end
                if new then
                    card.ability.extra.list[#card.ability.extra.list + 1] = card_id
                    card.ability.extra.list[#card.ability.extra.list + 1] = 1
                end
            end
        end
        if context.individual and context.cardarea == G.play then
            local card_id = context.other_card:get_id()
            for i = 1, #card.ability.extra.list - 1, 2 do
                if card.ability.extra.list[i] == card_id and card.ability.extra.list[i + 1] > 1 then
                    return {
                        Xmult = card.ability.extra.multiplier ^ (card.ability.extra.list[i + 1] - 1)
                    }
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