SMODS.Joker {
    key = 'mj001',
    atlas = 'mjokersball',
    pos = {
        x = 0,
        y = 0
    },
    soul_pos = {
        x = 0,
        y = 1
    },
    config = {
        extra = {
            mcurrent = 0,
            ccurrent = 0,
            mult = 1,
            packs = {0},
            chips = 1,
            deck = {6}
        }
    },
    rarity = 'ballof_merged',
    cost = 20,
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.mcurrent,
                card.ability.extra.ccurrent,
                card.ability.extra.mult,
                card.ability.extra.chips,
                card.ability.extra.packs[1]
            }
        }
    end,
    calculate = function(self, card, context)
        if context.skipping_booster and not context.blueprint then
            card.ability.extra.packs[1] = card.ability.extra.packs[1] + 1
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.RED,
                delay = 0.45
            }
        end
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and card.ability.extra.packs[1] ~= 0 then
            card.ability.extra.packs[1] = 0
            return {
                message = localize('k_reset'),
                colour = G.C.RED
            }
        end
        if context.discard and not context.blueprint and context.other_card == context.full_hand[#context.full_hand] then
            local prev_mult = card.ability.extra.mcurrent
            local prev_chips = card.ability.extra.ccurrent
            card.ability.extra.mcurrent = math.max(0, card.ability.extra.mcurrent - card.ability.extra.mult * card.ability.extra.packs[1])
            card.ability.extra.ccurrent = math.max(0, card.ability.extra.ccurrent - math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1]))
            local mcheck = card.ability.extra.mcurrent ~= prev_mult and card.ability.extra.mult * card.ability.extra.packs[1] ~= 0
            local ccheck = card.ability.extra.ccurrent ~= prev_chips and math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1]) ~= 0
            if mcheck and ccheck then
                return {
                    message = localize { type = 'variable', key = 'a_mult_minus', vars = { card.ability.extra.mult * card.ability.extra.packs[1] } },
                    colour = G.C.RED,
                    extra = {
                        message = '-' .. tostring(math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1])) .. ' Chips',
                        colour = G.C.BLUE
                    }
                }
            elseif ccheck then
                return {
                    message = '-' .. tostring(math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1])) .. ' Chips',
                    colour = G.C.BLUE
                }
            elseif mcheck then
                return {
                    message = localize { type = 'variable', key = 'a_mult_minus', vars = { card.ability.extra.mult * card.ability.extra.packs[1] } },
                    colour = G.C.RED
                }
            end
        end
        if context.before and not context.blueprint then
            card.ability.extra.mcurrent = card.ability.extra.mcurrent + card.ability.extra.mult * card.ability.extra.packs[1]
            card.ability.extra.ccurrent = card.ability.extra.ccurrent + math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1])
            if math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1]) ~= 0 and card.ability.extra.mult * card.ability.extra.packs[1] ~= 0 then
                return {
                    message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.mult * card.ability.extra.packs[1] } },
                    colour = G.C.RED,
                    extra = {
                        message = '+' .. tostring(math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1])) .. ' Chips',
                        colour = G.C.BLUE
                    }
                }
            elseif math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1]) ~= 0 then
                return {
                    message = '+' .. tostring(math.floor(card.ability.extra.chips * #G.deck.cards / card.ability.extra.deck[1])) .. ' Chips',
                    colour = G.C.BLUE
                }
            elseif card.ability.extra.mult * card.ability.extra.packs[1] ~= 0 then
                return {
                    message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.mult * card.ability.extra.packs[1] } },
                    colour = G.C.RED
                }
            end
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mcurrent,
                chips = card.ability.extra.ccurrent
            }
        end
    end,
    in_pool = function(self, args)
        if not SMODS.Mods['ball_of_jokes'].config.enabled_merged then
            return false
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_merged
    end
}