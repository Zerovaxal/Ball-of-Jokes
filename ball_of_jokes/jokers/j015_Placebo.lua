SMODS.Joker {
    key = 'j015',
    atlas = 'jokersball',
    pos = {
        x = 4,
        y = 1
    },
    config = {
        extra = {
            chips = 100,
            min_chips = 30,
            max_chips = 90,
            min_good_chips = 50,
            balance_queue = {0},
            chip = 0,
            _do = false
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips,
                card.ability.extra.min_chips,
                card.ability.extra.max_chips,
                card.ability.extra.chip
            }
        }
    end,
    rarity = 1,
    cost = 5,
    add_to_deck = function(self, card, from_debuff)
        card.ability.extra.chip = pseudorandom('j_ballof_j015', card.ability.extra.min_chips, card.ability.extra.max_chips)
    end,
    remove_from_deck = function(self, card, from_debuff)
        local count = 0
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i].config.center.key == 'j_ballof_j003' then
                count = count + 1
            end
        end
        if count <= 1 then
            G.GAME.extra_joker_balance_ball_of_jokes = {}
        end
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            card.ability.extra._do = true
            G.GAME.extra_joker_balance_ball_of_jokes[#G.GAME.extra_joker_balance_ball_of_jokes + 1] = card.ability.extra.chips - card.ability.extra.chip
            card.ability.extra.balance_queue[1] = #G.GAME.extra_joker_balance_ball_of_jokes
            if card.ability.extra.chip >= card.ability.extra.min_good_chips then
                card.ability.extra.chip = pseudorandom('j_ballof_j015', card.ability.extra.min_chips, card.ability.extra.max_chips)
            else
                card.ability.extra.chip = pseudorandom('j_ballof_j015', card.ability.extra.min_good_chips, card.ability.extra.max_chips)
            end
            return {
                chips = card.ability.extra.chips
            }
        end
        if context.before then
            G.GAME.extra_joker_balance_ball_of_jokes = {}
        end
        if context.post_trigger and context.other_ret and context.other_ret.jokers then
            if context.other_ret.jokers.x_chips then
                G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] = G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] * context.other_ret.jokers.x_chips
            elseif context.other_ret.jokers.Xchip_mod then
                G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] = G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] * context.other_ret.jokers.Xchip_mod
            end
        end
        if context.after and card.ability.extra._do then
            card.ability.extra._do = false
            G.GAME.extra_joker_chips_ball_of_jokes = G.GAME.extra_joker_chips_ball_of_jokes + (G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]]) * SMODS.get_scoring_parameter('mult')
            G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] = G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] * SMODS.get_scoring_parameter('mult')
        end
        if context.balance then
            if card.ability.extra._do then
                card.ability.extra._do = false
                G.GAME.extra_joker_chips_ball_of_jokes = G.GAME.extra_joker_chips_ball_of_jokes + SMODS.get_scoring_parameter('mult') * SMODS.get_scoring_parameter('mult') - math.floor((SMODS.get_scoring_parameter('mult') + SMODS.get_scoring_parameter('chips') - G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]]) / 2) * math.floor((SMODS.get_scoring_parameter('mult') + SMODS.get_scoring_parameter('chips') - G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]]) / 2)
                G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] = math.floor(G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] * G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] / 4)
            else
                G.GAME.extra_joker_chips_ball_of_jokes = G.GAME.extra_joker_chips_ball_of_jokes + SMODS.get_scoring_parameter('mult') * SMODS.get_scoring_parameter('mult') - math.floor((SMODS.get_scoring_parameter('mult') + SMODS.get_scoring_parameter('chips') - G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]]) / 2) * math.floor((SMODS.get_scoring_parameter('mult') + SMODS.get_scoring_parameter('chips') - G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]]) / 2) - G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]]
                G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] = math.floor(G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] * G.GAME.extra_joker_balance_ball_of_jokes[card.ability.extra.balance_queue[1]] / 4)
            end
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}
function Game:update_hand_played(dt)
    if self.buttons then self.buttons:remove(); self.buttons = nil end
    if self.shop then self.shop:remove(); self.shop = nil end
    if not G.STATE_COMPLETE then
        G.STATE_COMPLETE = true
        G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
        if G.GAME.chips - G.GAME.blind.chips - G.GAME.extra_joker_chips_ball_of_jokes >= 0 or G.GAME.current_round.hands_left < 1 then
            if G.GAME.extra_joker_chips_ball_of_jokes ~= 0 then
                ease_chips(G.GAME.chips - G.GAME.extra_joker_chips_ball_of_jokes)
            end
            G.GAME.extra_joker_chips_ball_of_jokes = 0
            G.GAME.extra_joker_balance_ball_of_jokes = {}
            G.STATE = G.STATES.NEW_ROUND
        else
            G.STATE = G.STATES.DRAW_TO_HAND
        end
        G.STATE_COMPLETE = false
        return true
        end
        }))
    end
end