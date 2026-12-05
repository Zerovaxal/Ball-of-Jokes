local init_game_object_ref = Game.init_game_object
function Game:init_game_object()
    local ret = init_game_object_ref(self)
    ret.extra_apple_eaten_ball_of_jokes = false
    ret.extra_r_ball_of_jokes = false
    ret.extra_r2_ball_of_jokes = false
    ret.extra_r_blind_ball_of_jokes = G.P_BLINDS['bl_small']
    return ret
end