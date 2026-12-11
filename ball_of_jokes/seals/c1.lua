SMODS.Seal {
    key = 'c1',
    atlas = 'sealsball',
    pos = {
        x = 0,
        y = 0
    },
    badge_colour = G.C.GREEN,
    calculate = function(self, card, context)
        if G.GAME.current_round.hands_played == 0 and context.main_scoring and context.cardarea == G.play then
            local allow = false
            local affected = 0
            for i = 1, #context.scoring_hand do
                if context.scoring_hand[i] == card then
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
                        context.scoring_hand[affected]:flip()
                        context.scoring_hand[affected]:juice_up(0.3, 0.3)
                        return true
                    end
                }))
                delay(0.2)
                local right = card
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.1,
                    func = function()
                        SMODS.copy_card(right, { new_card = context.scoring_hand[affected] })
                        context.scoring_hand[affected]:set_seal(nil, true, true)
                        context.scoring_hand[affected]:flip()
                        return true
                    end
                }))
            end
        end
    end
}