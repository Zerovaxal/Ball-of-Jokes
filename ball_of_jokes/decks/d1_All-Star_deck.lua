SMODS.Back {
    key = 'd1',
    atlas = 'decksball',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        number = -1
    },
    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.number
            }
        }
    end,
    apply = function(self, back)
        SMODS.change_booster_limit(self.config.number)
    end,
    calculate = function(self, back, context)
        if context.starting_shop then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local booster_pack = SMODS.add_booster_to_shop('p_buffoon_normal_1')
                    booster_pack.cost = 0
                    return true
                end
            }))
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}