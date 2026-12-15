SMODS.Back {
    key = 'd1',
    atlas = 'decksball',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        number = 1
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
}
local start_run_ref = Game.start_run
function Game:start_run(args)
    start_run_ref(self, args)
    for _, center in ipairs(G.P_CENTER_POOLS.Booster) do
        for _, center in ipairs(G.P_CENTER_POOLS.Booster) do
            local weigh = center.get_weight
            if center.kind ~= 'Buffoon' then
                local base_weight = weigh and weigh(self) or self.weight
                center.get_weight = function(self)
                    if G.GAME.selected_back.effect.center.key == 'b_ballof_d1' then
                        return 0
                    end
                    return base_weight
                end
            end
        end
    end
end