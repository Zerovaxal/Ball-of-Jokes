SMODS.Joker {
    key = 'j024',
    atlas = 'jokersball',
    pos = {
        x = 3,
        y = 2
    },
    config = {
        extra = {
            mult = 15,
            dollar = 1,
            pinned = false
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = 'Infoqueue', key = 'ballof_pinned' }
        return {
            vars = {
                card.ability.extra.mult,
                card.ability.extra.dollar
            }
        }
    end,
    rarity = 1,
    cost = 6,
    calculate = function(self, card, context)
        if context.joker_main then
            if G.jokers.cards[1] == card and not context.blueprint then
                card:add_sticker('pinned', true)
                card.ability.extra.pinned = true
                return {
                    mult = card.ability.extra.mult
                }
            elseif G.jokers.cards[1] == card then
                return {
                    mult = card.ability.extra.mult
                }
            else
                ease_dollars(card.ability.extra.dollar)
                return {
                    message = '+' .. tostring(card.ability.extra.dollar) .. '$',
                    colour = G.C.MONEY
                }
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and card.ability.extra.pinned then
            card:remove_sticker('pinned')
            card.ability.extra.pinned = false
            return {
                message = localize('jailbreak'),
                colour = G.C.GREEN
            }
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