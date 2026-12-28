SMODS.Joker {
    key = 'j014',
    atlas = 'jokersball',
    pos = {
        x = 3,
        y = 1
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = 'Infoqueue', key = 'ballof_joker_rates' }
        return {
            vars = {
                math.floor((G.GAME.common_mod * 0.7 / (G.GAME.common_mod * 0.7 + G.GAME.uncommon_mod * 0.25 + G.GAME.rare_mod * 0.05)) * 1000) / 10,
                math.floor((G.GAME.uncommon_mod * 0.25 / (G.GAME.common_mod * 0.7 + G.GAME.uncommon_mod * 0.25 + G.GAME.rare_mod * 0.05)) * 1000) / 10,
                (1000 - math.floor(((G.GAME.common_mod * 0.7 / (G.GAME.common_mod * 0.7 + G.GAME.uncommon_mod * 0.25 + G.GAME.rare_mod * 0.05)) * 1000) + math.floor((G.GAME.uncommon_mod * 0.25 / (G.GAME.common_mod * 0.7 + G.GAME.uncommon_mod * 0.25 + G.GAME.rare_mod * 0.05)) * 1000))) / 10
            }
        }
    end,
    blueprint_compat = false,
    rarity = 3,
    cost = 10,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.rare_mod = (G.GAME.rare_mod or 1) * 2
        G.GAME.common_mod = (G.GAME.common_mod or 1) * 0.5
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.rare_mod = (G.GAME.rare_mod or 1) * 0.5
        G.GAME.common_mod = (G.GAME.common_mod or 1) * 2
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