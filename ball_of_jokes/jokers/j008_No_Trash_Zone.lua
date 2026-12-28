SMODS.Joker {
    key = 'j008',
    atlas = 'jokersball',
    pos = {
        x = 7,
        y = 0
    },
    config = {
        extra = {
            current = 0,
            scale = 6,
            antiscale = -6
        }
    },
    rarity = 1,
    cost = 5,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.current,
                card.ability.extra.scale,
                card.ability.extra.antiscale
            }
        }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            if #context.scoring_hand == #context.full_hand then
                card.ability.extra.current = card.ability.extra.current + card.ability.extra.scale
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.CHIPS
                }
            else
                if card.ability.extra.current >= card.ability.extra.antiscale then
                    card.ability.extra.current = card.ability.extra.current + card.ability.extra.antiscale
                    return {
                        message = localize("downgrade"),
                        colour = G.C.CHIPS,
                    }
                elseif card.ability.extra.current >= 1 then
                    card.ability.extra.current = 0
                    return {
                        message = localize("downgrade"),
                        colour = G.C.CHIPS,
                    }
                end
            end
        end
        if context.joker_main then
            return {
                chips = card.ability.extra.current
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