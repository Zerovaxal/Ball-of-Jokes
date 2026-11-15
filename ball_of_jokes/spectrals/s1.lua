SMODS.Consumable {
    key = 's1',
    atlas = 'spectralsball',
    set = 'Spectral',
    pos = {
        x = 0,
        y = 0
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ballof_e1
        return {
            vars = {
            }
        }
    end,
    hidden = true,
    soul_set = 'Playing Card',
    use = function(self, card, area, copier)
        local philosopher_stone = SMODS.create_card { set = "Base", enhancement = "m_ballof_e1", area = G.discard }
        G.playing_card = (G.playing_card and G.playing_card + 1) or 1
        philosopher_stone.playing_card = G.playing_card
        table.insert(G.playing_cards, philosopher_stone)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.deck:emplace(philosopher_stone)
                G.GAME.blind:debuff_card(philosopher_stone)
                G.deck:sort()
                SMODS.calculate_context({ playing_card_added = true, cards = { philosopher_stone } })
                save_run()
                return true
            end
        }))
    end,
    can_use = function(self, card)
        return true
    end
}