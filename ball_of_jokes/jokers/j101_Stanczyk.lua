SMODS.Joker {
    key = 'j101',
    atlas = 'jokersball',
    pos = {
        x = 0,
        y = 3
    },
    soul_pos = {
        x = 0,
        y = 4
    },
    config = {
        extra = {
            multiplier = 1,
            scaling = 1,
            flat = 1
        }
    },
    rarity = 4,
    cost = 20,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = 'Infoqueue', key = 'ballof_reduced_payout' }
        return {
            vars = {
                card.ability.extra.multiplier,
                card.ability.extra.scaling,
                card.ability.extra.flat
            }
        }
    end,
    add_to_deck = function(self, card, from_debuff)
        if G.STATE == G.STATES.ROUND_EVAL then
            G.GAME.extra_r_ball_of_jokes = true
        end
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and not context.blueprint and G.GAME.extra_r_ball_of_jokes and not context.game_over and G.GAME.extra_r_blind_ball_of_jokes.boss ~= nil then
            card.ability.extra.multiplier = card.ability.extra.multiplier + card.ability.extra.scaling
            return {
                message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.multiplier } },
                colour = G.C.RED
            }
        end
        if context.joker_main then
            return {
                xmult = card.ability.extra.multiplier
            }
        end
        if context.end_of_round and context.game_over and context.main_eval then
            if G.GAME.extra_r_ball_of_jokes and G.GAME.extra_r_blind_ball_of_jokes.boss ~= nil then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand_text_area.blind_chips:juice_up()
                        G.hand_text_area.game_chips:juice_up()
                        play_sound('tarot1')
                        return true
                    end
                }))
                if card.ability.extra.multiplier - card.ability.extra.scaling >= card.ability.extra.flat then
                    card.ability.extra.multiplier = card.ability.extra.multiplier
                    return {
                        message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.multiplier } },
                        colour = G.C.RED
                    }
                elseif card.ability.extra.multiplier > card.ability.extra.flat then
                    card.ability.extra.multiplier = card.ability.extra.flat
                    return {
                        message = localize { type = 'variable', key = 'a_xmult', vars = { card.ability.extra.multiplier } },
                        colour = G.C.RED
                    }
                end
            end
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}
if SMODS.Mods['ball_of_jokes'].config.enabled_basic then
    local can_sell_card_ref = Card.can_sell_card
    function Card:can_sell_card(context)
        if self.ability and self.ability.name == 'j_ballof_j101' and G.STATE == G.STATES.ROUND_EVAL and not G.GAME.extra_r_ball_of_jokes and G.GAME.extra_r_blind_ball_of_jokes.boss ~= nil then
            return false
        end
        return can_sell_card_ref(self, context)
    end
    local blindle_fin = end_round
    function end_round()
        G.GAME.extra_r_blind_ball_of_jokes = G.P_BLINDS[G.GAME.blind.config.blind.key]
        if next(find_joker('j_ballof_j101')) and not G.GAME.extra_r_ball_of_jokes and G.GAME.extra_r_blind_ball_of_jokes.boss ~= nil then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                local game_over = true
                local game_won = false
                G.RESET_BLIND_STATES = true
                G.RESET_JIGGLES = true
                    if G.GAME.chips - G.GAME.blind.chips >= 0 then
                        game_over = false
                    end
                    for i = 1, #G.jokers.cards do
                        local eval = nil
                        eval = G.jokers.cards[i]:calculate_joker({end_of_round = true, game_over = game_over})
                        if eval then
                            if eval.saved then
                                game_over = false
                            end
                            card_eval_status_text(G.jokers.cards[i], 'jokers', nil, nil, nil, eval)
                        end
                        G.jokers.cards[i]:calculate_rental()
                        G.jokers.cards[i]:calculate_perishable()
                    end
                    if game_over then
                        G.STATE = G.STATES.GAME_OVER
                        if not G.GAME.won and not G.GAME.seeded and not G.GAME.challenge then 
                            G.PROFILES[G.SETTINGS.profile].high_scores.current_streak.amt = 0
                        end
                        G:save_settings()
                        G.FILE_HANDLER.force = true
                        G.STATE_COMPLETE = false
                    else
                        G.GAME.unused_discards = (G.GAME.unused_discards or 0) + G.GAME.current_round.discards_left
                        if G.GAME.blind and G.GAME.blind.config.blind then
                            discover_card(G.GAME.blind.config.blind)
                        end
                        if G.GAME.current_round.hands_played == 1 then
                            inc_career_stat('c_single_hand_round_streak', 1)
                        else
                            if not G.GAME.seeded and not G.GAME.challenge  then
                                G.PROFILES[G.SETTINGS.profile].career_stats.c_single_hand_round_streak = 0
                                G:save_settings()
                            end
                        end
                        if game_won and not G.GAME.win_notified then
                            G.GAME.win_notified = true
                            G.E_MANAGER:add_event(Event({
                                trigger = 'immediate',
                                blocking = false,
                                blockable = false,
                                func = (function()
                                    if G.STATE == G.STATES.ROUND_EVAL then 
                                        win_game()
                                        G.GAME.won = true
                                        return true
                                    end
                                end)
                            }))
                        end
                        for i=1, #G.hand.cards do
                            local reps = {1}
                            local j = 1
                            while j <= #reps do
                                local percent = (i-0.999)/(#G.hand.cards-0.998) + (j-1)*0.1
                                if reps[j] ~= 1 then card_eval_status_text((reps[j].jokers or reps[j].seals).card, 'jokers', nil, nil, nil, (reps[j].jokers or reps[j].seals)) end
                                local effects = {G.hand.cards[i]:get_end_of_round_effect()}
                                for k=1, #G.jokers.cards do
                                    local eval = G.jokers.cards[k]:calculate_joker({cardarea = G.hand, other_card = G.hand.cards[i], individual = true, end_of_round = true})
                                    if eval then 
                                        table.insert(effects, eval)
                                    end
                                end
                                if reps[j] == 1 then
                                    local eval = eval_card(G.hand.cards[i], {end_of_round = true,cardarea = G.hand, repetition = true, repetition_only = true})
                                    if next(eval) and (next(effects[1]) or #effects > 1)  then 
                                        for h = 1, eval.seals.repetitions do
                                            reps[#reps+1] = eval
                                        end
                                    end
                                    for j=1, #G.jokers.cards do
                                        local eval = eval_card(G.jokers.cards[j], {cardarea = G.hand, other_card = G.hand.cards[i], repetition = true, end_of_round = true, card_effects = effects})
                                        if next(eval) then 
                                            for h  = 1, eval.jokers.repetitions do
                                                reps[#reps+1] = eval
                                            end
                                        end
                                    end
                                end
                                for ii = 1, #effects do
                                    if effects[ii].card then
                                        G.E_MANAGER:add_event(Event({
                                            trigger = 'immediate',
                                            func = (function() effects[ii].card:juice_up(0.7);return true end)
                                        }))
                                    end
                                    if effects[ii].h_dollars then 
                                        ease_dollars(effects[ii].h_dollars)
                                        card_eval_status_text(G.hand.cards[i], 'dollars', effects[ii].h_dollars, percent)
                                    end
                                    if effects[ii].extra then
                                        card_eval_status_text(G.hand.cards[i], 'extra', nil, percent, nil, effects[ii].extra)
                                    end
                                end
                                j = j + 1
                            end
                        end
                        delay(0.3)
                        G.FUNCS.draw_from_hand_to_discard()
                        G.FUNCS.draw_from_discard_to_deck()
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.3,
                            func = function()
                                G.STATE = G.STATES.ROUND_EVAL
                                G.STATE_COMPLETE = false
                                if G.GAME.round_resets.temp_handsize then G.hand:change_size(-G.GAME.round_resets.temp_handsize); G.GAME.round_resets.temp_handsize = nil end
                                if G.GAME.round_resets.temp_reroll_cost then G.GAME.round_resets.temp_reroll_cost = nil; calculate_reroll_cost(true) end
                                for k, v in ipairs(G.playing_cards) do
                                    v.ability.discarded = nil
                                    v.ability.forced_selection = nil
                                end
                            return true
                            end
                        }))
                    end
                return true
            end
            }))
        else
            return blindle_fin()
        end
    end
    local cash_out_ref = G.FUNCS.cash_out
    G.FUNCS.cash_out = function(e)
        if next(find_joker('j_ballof_j101')) and not G.GAME.extra_r_ball_of_jokes and G.GAME.extra_r_blind_ball_of_jokes.boss ~= nil then
            ease_dollars(G.GAME.current_round.dollars)
            G.GAME.extra_r_ball_of_jokes = true
            G.deck:shuffle('cashout'..G.GAME.round_resets.ante)
            G.deck:hard_set_T()
            G.E_MANAGER:add_event(Event({
                trigger = 'immediate',
                func = function()
                    if G.round_eval then
                        G.round_eval.alignment.offset.y = G.ROOM.T.y + 15
                        G.round_eval:remove()
                        G.round_eval = nil
                    end
                    G.GAME.extra_r_blind_ball_of_jokes = G.P_BLINDS[get_new_boss()]
                    G.GAME.blind:set_blind(G.GAME.extra_r_blind_ball_of_jokes)
                    G.GAME.chips = 0
                    G.GAME.blind.defeated = false
                    G.STATE = G.STATES.DRAW_TO_HAND
                    G.STATE_COMPLETE = false
                    if G.GAME.current_round.hands_played > 0 then
                        ease_hands_played(G.GAME.current_round.hands_played)
                    end
                    if G.GAME.current_round.discards_used > 0 then
                        ease_discard(G.GAME.current_round.discards_used)
                    end
                    return true
                end
            }))
        else
            cash_out_ref(e)
        end
    end
    local round_eval = G.FUNCS.evaluate_round
    G.FUNCS.evaluate_round = function()
        if G.GAME.extra_r_ball_of_jokes and G.GAME.extra_r_blind_ball_of_jokes.boss ~= nil then
            local pitch = 0.95
            local dollars = 0
            if G.GAME.chips - G.GAME.blind.chips >= 0 then
                add_round_eval_row({dollars = 0, name='blind1', pitch = pitch})
                pitch = pitch + 0.06
            else
                add_round_eval_row({dollars = 0, name='blind1', pitch = pitch, saved = true})
                pitch = pitch + 0.06
            end
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 1.3*math.min(G.GAME.blind.dollars+2, 7)/2*0.15 + 0.5,
                func = function()
                G.GAME.blind:defeat()
                return true
                end
            }))
            delay(0.2)
            G.E_MANAGER:add_event(Event({
                func = function()
                    ease_background_colour_blind(G.STATES.ROUND_EVAL, '')
                    return true
                end
            }))
            G.GAME.selected_back:trigger_effect({context = 'eval'})
            if G.GAME.current_round.hands_left > 0 and not G.GAME.modifiers.no_extra_hand_money then
                add_round_eval_row({dollars = G.GAME.current_round.hands_left*(G.GAME.modifiers.money_per_hand or 1), disp = G.GAME.current_round.hands_left, bonus = true, name='hands', pitch = pitch})
                pitch = pitch + 0.06
                dollars = dollars + G.GAME.current_round.hands_left*(G.GAME.modifiers.money_per_hand or 1)
            end
            if G.GAME.current_round.discards_left > 0 and G.GAME.modifiers.money_per_discard then
                add_round_eval_row({dollars = G.GAME.current_round.discards_left*(G.GAME.modifiers.money_per_discard), disp = G.GAME.current_round.discards_left, bonus = true, name='discards', pitch = pitch})
                pitch = pitch + 0.06
                dollars = dollars +  G.GAME.current_round.discards_left*(G.GAME.modifiers.money_per_discard)
            end
            for i = 1, #G.GAME.tags do
                local ret = G.GAME.tags[i]:apply_to_run({type = 'eval'})
                if ret then
                    add_round_eval_row({dollars = ret.dollars, bonus = true, name='tag'..i, pitch = pitch, condition = ret.condition, pos = ret.pos, tag = ret.tag})
                    pitch = pitch + 0.06
                    dollars = dollars + ret.dollars
                end
            end
            pitch = pitch + 0.06
            add_round_eval_row({name = 'bottom', dollars = dollars})
        else
            round_eval()
        end
    end
    local blind_selection = G.FUNCS.select_blind
    G.FUNCS.select_blind = function(e)
        G.GAME.extra_r_ball_of_jokes = false
        blind_selection(e)
    end
end