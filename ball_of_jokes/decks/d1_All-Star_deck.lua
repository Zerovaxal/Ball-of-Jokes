SMODS.Back {
    key = 'd1',
    atlas = 'decksball',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        number = 1,
        X = 4
    },
    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.number,
                self.config.X
            }
        }
    end,
    apply = function(self, back)
        SMODS.change_booster_limit(self.config.number)
        local old_neg_weight = G.P_CENTERS.e_negative.get_weight
        local X = self.config.X
        G.P_CENTERS.e_negative.get_weight = function(self)
            if G.GAME.selected_back.effect.center.key and G.GAME.selected_back.effect.center.key == 'b_ballof_d1' then
                return (old_neg_weight and old_neg_weight(self) or self.weight) * X
            else
                return (old_neg_weight and old_neg_weight(self) or self.weight)
            end
        end
    end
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