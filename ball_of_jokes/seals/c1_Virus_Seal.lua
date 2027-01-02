SMODS.Seal {
    key = 'c1',
    atlas = 'sealsball',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            extra = false
        }
    },
    badge_colour = G.C.GREEN,
    calculate = function(self, card, context)
        if G.GAME.current_round.hands_played == 0 and context.before and context.cardarea == G.play then
            card.ability.seal.extra.extra = false
        end
        if G.GAME.current_round.hands_played == 0 and context.main_scoring and context.cardarea == G.play and not card.ability.seal.extra.extra then
            card.ability.seal.extra.extra = true
            local allow = false
            local affected = 0
            for i = 1, #context.full_hand do
                if context.full_hand[i] == card then
                    if i ~= 1 then
                        allow = true
                        affected = i - 1
                        break
                    else
                        allow = false
                        break
                    end
                end
            end
            if allow then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.15,
                    func = function()
                        context.full_hand[affected]:flip()
                        context.full_hand[affected]:juice_up(0.3, 0.3)
                        return true
                    end
                }))
                delay(0.2)
                local right = card
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = function()
                        SMODS.copy_card(right, { new_card = context.full_hand[affected] })
                        context.full_hand[affected]:set_seal(nil, true, true)
                        context.full_hand[affected]:flip()
                        return true
                    end
                }))
            end
        end
    end,
    in_pool = function(self)
        return SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}