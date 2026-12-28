SMODS.Joker {
    key = 'j002',
    atlas = 'jokersball',
    blueprint_compat = false,
    pos = {
        x = 1,
        y = 0
    },
    config = {
        extra = {
            hands = -1
        }
    },
    rarity = 3,
    cost = 7,
    eternal_compat = false,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.j_ballof_j003
        return {
            vars = {
                card.ability.extra.hands
            }
        }
    end,
    calculate = function(self, card, context)
        if context.selling_self then
            if G.hand and #G.hand.cards >= 1 then
                local destroyed_cards = {}
                local temp_hand = {}
                for _, c in ipairs(G.hand.cards or {}) do
                    temp_hand[#temp_hand + 1] = c end; pseudoshuffle(temp_hand, pseudoseed('destroy_cards'))
                    for i = 1, #G.hand.cards do
                        if temp_hand[i] then destroyed_cards[#destroyed_cards + 1] = temp_hand[i]
                    end
                end
                if #destroyed_cards > 0 then SMODS.destroy_cards(destroyed_cards) 
                end
                G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.extra.hands
                if G.GAME.round_resets.hands >= 1 then
                    ease_hands_played(card.ability.extra.hands)
                end
                local all = 0
                for _, card1 in ipairs(G.hand.cards or {}) do
                    if SMODS.has_enhancement(card1, 'm_ballof_e1') then
                        all = all + 1
                    end
                end
                SMODS.draw_cards(#G.hand.cards-all)
                local philosopher_stone = SMODS.create_card { set = "Base", enhancement = "m_ballof_e1"}
                philosopher_stone.states.visible = nil
                G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                philosopher_stone.playing_card = G.playing_card
                table.insert(G.playing_cards, philosopher_stone)
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand:emplace(philosopher_stone)
                        philosopher_stone:start_materialize()
                        G.GAME.blind:debuff_card(philosopher_stone)
                        G.hand:sort()
                        if context.blueprint_card then
                            context.blueprint_card:juice_up()
                        else
                            card:juice_up()
                        end
                        SMODS.calculate_context({ playing_card_added = true, cards = { philosopher_stone } })
                        save_run()
                        return true
                    end
                }))
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        SMODS.add_card{ set = "Joker", key = "j_ballof_j003" }
                        return true
                    end
                }))
                return {
                    message = localize("ball_sacrafice"),
                    colour = G.C.RED,
                }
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