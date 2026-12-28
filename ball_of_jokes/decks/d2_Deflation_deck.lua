SMODS.Back {
    key = 'd2',
    atlas = 'decksball',
    pos = {
        x = 1,
        y = 0
    },
    config = {
        number = 0,
        ante_number = {1},
        vouchers = {
            'v_clearance_sale',
            'v_liquidation',
            'v_reroll_surplus'
        }
    },
    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.number,
                localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
                localize { type = 'name_text', key = self.config.vouchers[2], set = 'Voucher' },
                localize { type = 'name_text', key = self.config.vouchers[3], set = 'Voucher' }
            }
        }
    end,
    calculate = function(self, back, context)
        if G.GAME.round_resets.ante < self.config.ante_number[1] then
            self.config.ante_number[1] = G.GAME.round_resets.ante
        end
        if G.GAME.round_resets.ante > self.config.ante_number[1] then
            self.config.ante_number[1] = G.GAME.round_resets.ante
            if G.GAME.dollars ~= 0 then
                ease_dollars(-G.GAME.dollars + self.config.number)
            end
        end
    end,
    no_collection = function(self)
        return not SMODS.Mods['ball_of_jokes'].config.enabled_basic
    end
}