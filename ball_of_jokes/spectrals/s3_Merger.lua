SMODS.Consumable {
    key = 's3',
    atlas = 'spectralsball',
    set = 'Spectral',
    pos = {
        x = 2,
        y = 0
    },
    config = {
        setmerg = {'j_ballof_mj001', },
        set1 = {'j_green_joker', 'j_blue_joker', 'j_red_card'},
        setmult = {'j_green_joker', 'j_red_card'}
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
            }
        }
    end,
    use = function(self, card, area, copier)
        local set_set = {card.ability.set1}
        for x = 1, #set_set do
            local set = set_set[x]
            for i = 1, #set do
                local save_mult = 0
                for I = 1, #G.jokers.cards do
                    if G.jokers.cards[I].config.center.key == set[i] then
                        for i = 1, #set do
                            local allow = false
                            for I = 1, #G.jokers.cards do
                                if G.jokers.cards[I].config.center.key == set[i] then
                                    allow = true
                                    break
                                end
                            end
                            if not allow then
                                break
                            elseif allow and i == #set then
                                for a = 1, #set do
                                    for A = 1, #G.jokers.cards do
                                        if G.jokers.cards[A].config.center.key == set[a] then
                                            local allow3 = true
                                            if G.jokers.cards[A].edition and G.jokers.cards[A].edition.negative then
                                                for I1 = 1, #G.jokers.cards do
                                                    if G.jokers.cards[I1].config.center.key == set[i] and G.jokers.cards[I1].edition and not G.jokers.cards[I1].edition.negative then
                                                        for m = 1, #card.ability.setmult do
                                                            if G.jokers.cards[I1].config.center.key == card.ability.setmult[m] then
                                                                save_mult = save_mult + G.jokers.cards[I1].ability.mult
                                                                break
                                                            end
                                                        end
                                                        SMODS.destroy_cards(G.jokers.cards[I1], {
                                                            bypass_eternal = true
                                                        })
                                                        allow3 = false
                                                        break
                                                    elseif G.jokers.cards[I1].config.center.key == set[i] and G.jokers.cards[I1].edition == nil then
                                                        for m = 1, #card.ability.setmult do
                                                            if G.jokers.cards[I1].config.center.key == card.ability.setmult[m] then
                                                                save_mult = save_mult + G.jokers.cards[I1].ability.mult
                                                                break
                                                            end
                                                        end
                                                        SMODS.destroy_cards(G.jokers.cards[I1], {
                                                            bypass_eternal = true
                                                        })
                                                        allow3 = false
                                                        break
                                                    end
                                                end
                                            end
                                            if allow3 then
                                                for m = 1, #card.ability.setmult do
                                                    if G.jokers.cards[A].config.center.key == card.ability.setmult[m] then
                                                        save_mult = save_mult + G.jokers.cards[A].ability.mult
                                                        break
                                                    end
                                                end
                                                SMODS.destroy_cards(G.jokers.cards[A], {
                                                    bypass_eternal = true
                                                })
                                                break
                                            end
                                        end
                                    end
                                end
                                G.E_MANAGER:add_event(Event({
                                    trigger = 'after',
                                    delay = 0.4,
                                    func = function()
                                        play_sound('timpani')
                                        local k = SMODS.add_card({ set = 'Joker', key = card.ability.setmerg[x] })
                                        if k.ability.extra.mcurrent ~= nil then
                                            k.ability.extra.mcurrent = save_mult
                                        end
                                        card:juice_up(0.3, 0.5)
                                        return true
                                    end
                                }))
                                return true
                            end
                        end
                    end
                end
            end
        end
    end,
    can_use = function(self, card)
        local neg_check = 0
        local set_set = {card.ability.set1}
        for n = 1, #set_set do
            local set = set_set[n]
            for i = 1, #set do
                local allow = false
                for I = 1, #G.jokers.cards do
                    if G.jokers.cards[I].config.center.key == set[i] then
                        if G.jokers.cards[I].edition and G.jokers.cards[I].edition.negative then
                            local allow2 = true
                            for I1 = 1, #G.jokers.cards do
                                if G.jokers.cards[I1].config.center.key == set[i] and G.jokers.cards[I1].edition and not G.jokers.cards[I1].edition.negative then
                                    allow2 = false
                                elseif G.jokers.cards[I1].config.center.key == set[i] and G.jokers.cards[I1].edition == nil then
                                    allow2 = false
                                end
                            end
                            if allow2 then
                                neg_check = neg_check + 1
                            end
                        end
                        allow = true
                        break
                    end
                end
                if not allow then
                    break
                elseif allow and i == #set then
                    if #G.jokers.cards + neg_check - #set + 1 > G.jokers.config.card_limit then
                        return false
                    end
                    return true
                end
            end
        end
        return false
    end,
    in_pool = function(self)
        return false
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_merged
    end
}