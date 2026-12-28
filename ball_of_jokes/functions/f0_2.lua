local main_menu_ref = Game.main_menu
function Game:main_menu(change_context)
    local ret = main_menu_ref(self, change_context)
    if G.SPLASH_LOGO then
        G.SPLASH_LOGO.T.w = G.SPLASH_LOGO.T.w * 1.2
        G.SPLASH_LOGO.T.h = G.SPLASH_LOGO.T.h * 1.2
        G.SPLASH_LOGO:set_alignment({
            major = G.title_top,
            type = 'cm',
            bond = 'Strong',
            offset = { x = 0, y = 0 }
        })
    end

    return ret
end