SMODS.Joker {
    key = 'j003',
    atlas = 'jokersball',
    blueprint_compat = false,
    pos = {
        x = 2,
        y = 0
    },
    config = {
        extra = {
            check_j3 = false,
            check3_j3 = 0,
            tally_j3 = 0,
            tally1_j3 = 0
        }
    },
    rarity = 3,
    cost = 5,
    eternal_compat = false,
    perishable_compat = false,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ballof_e1
        return {
            vars = {
            }
        }
    end,
    add_to_deck = function(self, card, from_debuff)
        for _, playing_card in ipairs(G.playing_cards) do
            if SMODS.has_enhancement(playing_card, 'm_ballof_e1') then
                card.ability.extra.tally_j3 = card.ability.extra.tally_j3 + 1
            end
        end
    end,
    calculate = function(self, card, context)
        if context.setting_ability and not context.blueprint then
            local allow = true
            card.ability.extra.tally1_j3 = 0
			for _, playing_card in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(playing_card, 'm_ballof_e1') then
                    card.ability.extra.tally1_j3 = card.ability.extra.tally1_j3 + 1
                end
            end
            if card.ability.extra.tally1_j3 < card.ability.extra.tally_j3 and allow and not (G.hand and #G.hand.cards >= 1) then
                local check2 = 0
                pseudoshuffle(G.playing_cards, 'j_ballof_j003')
                for _, playing_card in ipairs(G.playing_cards) do
                    if card.ability.extra.tally1_j3 >= card.ability.extra.tally_j3 then
                        check2 = 1
                        break
                    end
                    if not SMODS.has_enhancement(playing_card, 'm_ballof_e1') then
                        card.ability.extra.tally1_j3 = card.ability.extra.tally1_j3 + 1
                        playing_card:set_ability('m_ballof_e1', nil, true)
                    end
                end
                if check2 == 1 and allow then
                    if card.ability.extra.tally1_j3 > card.ability.extra.tally_j3 then
                        card.ability.extra.tally_j3 = card.ability.extra.tally1_j3
                    end
                    return {
                        message = localize("ball_sacrafice"),
                        colour = G.C.RED,
                    }
                end
            elseif card.ability.extra.tally1_j3 < card.ability.extra.tally_j3 and allow then
                local check2 = 0
                pseudoshuffle(G.deck.cards, 'j_ballof_j003')
                for _, playing_card in ipairs(G.deck.cards) do
                    if card.ability.extra.tally1_j3 >= card.ability.extra.tally_j3 then
                        check2 = 1
                        break
                    end
                    if not SMODS.has_enhancement(playing_card, 'm_ballof_e1') then
                        card.ability.extra.tally1_j3 = card.ability.extra.tally1_j3 + 1
                        playing_card:set_ability('m_ballof_e1', nil, true)
                    end
                end
                if check2 == 1 and allow then
                    if card.ability.extra.tally1_j3 > card.ability.extra.tally_j3 then
                        card.ability.extra.tally_j3 = card.ability.extra.tally1_j3
                    end
                    return {
                        message = localize("ball_sacrafice"),
                        colour = G.C.RED,
                    }
                end
            end
            if card.ability.extra.tally1_j3 > card.ability.extra.tally_j3 then
                card.ability.extra.tally_j3 = card.ability.extra.tally1_j3
            end
        end
        if context.add_playing_cards and not context.blueprint then
            card.ability.extra.tally1_j3 = 0
            for _, playing_card in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(playing_card, 'm_ballof_e1') then
                    card.ability.extra.tally1_j3 = card.ability.extra.tally1_j3 + 1
                end
            end
            if card.ability.extra.tally1_j3 > card.ability.extra.tally_j3 then
                card.ability.extra.tally_j3 = card.ability.extra.tally1_j3
            end
        end
        if context.remove_playing_cards and not context.blueprint and card.ability.extra.check_j3 == false and G.hand and #G.hand.cards >= 1 then
            local my_pos
            for i, joker in ipairs(G.jokers.cards) do
                if joker == card then
                    my_pos = i
                    break
                end
            end
            if my_pos then
                for i = my_pos + 1, #G.jokers.cards do
                    if G.jokers.cards[i].config.center.key == 'j_ballof_j003' then
                        return true
                    end
                end
            end
            local cards = 0
            for _, removed_card in ipairs(context.removed) do
                if SMODS.has_enhancement(removed_card, 'm_ballof_e1') then cards = cards + 1 end
            end
            for i = 1, cards do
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
            end
            card.ability.extra.tally1_j3 = 0
            for _, playing_card in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(playing_card, 'm_ballof_e1') then
                    card.ability.extra.tally1_j3 = card.ability.extra.tally1_j3 + 1
                end
            end
            if card.ability.extra.tally1_j3 > card.ability.extra.tally_j3 then
                card.ability.extra.tally_j3 = card.ability.extra.tally1_j3
            end
            if cards > 0 then
                return {
                    message = localize("ball_sacrafice"),
                    colour = G.C.RED,
                }
            end
        elseif context.remove_playing_cards and not context.blueprint and card.ability.extra.check_j3 == false then
            local my_pos
            for i, joker in ipairs(G.jokers.cards) do
                if joker == card then
                    my_pos = i
                    break
                end
            end
            if my_pos then
                for i = my_pos + 1, #G.jokers.cards do
                    if G.jokers.cards[i].config.center.key == 'j_ballof_j003' then
                        return true
                    end
                end
            end
            if allow then
                local cards = 0
                for _, removed_card in ipairs(context.removed) do
                    if SMODS.has_enhancement(removed_card, 'm_ballof_e1') then cards = cards + 1 end
                end
                for i = 1, cards do
                    local philospher_stone_card = SMODS.create_card { set = "Base", enhancement = "m_ballof_e1", area = G.discard }
                    G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                    philospher_stone_card.playing_card = G.playing_card
                    table.insert(G.playing_cards, philospher_stone_card)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            philospher_stone_card:start_materialize({ G.C.RED })
                            G.play:emplace(philospher_stone_card)
                            return true
                        end
                    }))
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.deck.config.card_limit = G.deck.config.card_limit + 1
                            return true
                        end
                    }))
                    draw_card(G.play, G.deck, 90, 'up')
                    SMODS.calculate_context({ playing_card_added = true, cards = { philospher_stone_card } })
                end
                if cards > 0 then
                    return {
                        message = localize("ball_sacrafice"),
                        colour = G.C.RED,
                    }
                end
            end
        end
        if context.selling_self and not context.blueprint then
            local count = 0
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i].config.center.key == 'j_ballof_j003' then
                    count = count + 1
                end
            end
            if count > 1 then
                return true
            end
            card.ability.extra.check_j3 = true
            local destroyed_cards = {}
            local temp_hand = {}
            for _, c in ipairs(G.playing_cards or {}) do
                temp_hand[#temp_hand + 1] = c end; pseudoshuffle(temp_hand, pseudoseed('destroy_cards'))
                for i = 1, #G.playing_cards do
                    if temp_hand[i] and SMODS.has_enhancement(temp_hand[i], 'm_ballof_e1') then destroyed_cards[#destroyed_cards + 1] = temp_hand[i]
                end
            end
            if #destroyed_cards > 0 then SMODS.destroy_cards(destroyed_cards)
            end
        end
    end,
    in_pool = function(self, args)
        return false
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}
