local init_game_object_ref = Game.init_game_object
function Game:init_game_object()
    local ret = init_game_object_ref(self)
    ret.extra_r_ball_of_jokes = false
    ret.extra_r_blind_ball_of_jokes = false
    return ret
end