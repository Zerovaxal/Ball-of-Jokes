local card_open_ref = Card.open
function Card:open()
    local is_booster = self.ability and self.ability.set == 'Booster'
    local allow2 = false
    local set_set = {{'j_green_joker', 'j_blue_joker', 'j_red_card'}}
    for n = 1, #set_set do
        local set = set_set[n]
        for i = 1, #set do
            local allow = false
            for I = 1, #G.jokers.cards do
                if G.jokers.cards[I].config.center.key == set[i] then
                    allow = true
                    break
                end
            end
            if not allow then
                break
            elseif allow and i == #set then
                allow2 = true
            end
        end
        if allow2 then
            break
        end
    end
    if is_booster and type(self.ability.extra) == 'number' and allow2 then
        self.ability.extra = self.ability.extra + 1
    end
    local ret = card_open_ref(self)
    return ret
end
for _, center in ipairs(G.P_CENTER_POOLS.Booster) do
    local base_create_card = center.create_card
    center.create_card = function(self, card, i)
        local allow2 = false
        local set_set = {{'j_green_joker', 'j_blue_joker', 'j_red_card'}}
        for n = 1, #set_set do
            local set = set_set[n]
            for i = 1, #set do
                local allow = false
                for I = 1, #G.jokers.cards do
                    if G.jokers.cards[I].config.center.key == set[i] then
                        allow = true
                        break
                    end
                end
                if not allow then
                    break
                elseif allow and i == #set then
                    allow2 = true
                end
            end
            if allow2 then
                break
            end
        end
        if i == math.max(1, (card.ability.extra or 0) + (G.GAME.modifiers.booster_size_mod or 0)) and allow2 then
        return {
            set = 'Spectral',
            key = 'c_ballof_s3',
            area = G.pack_cards,
            skip_materialize = true,
            soulable = true,
            key_append = 'ballof_merger_queue',
        }
        end
        if base_create_card then
            return base_create_card(self, card, i)
        end
        return SMODS.Booster.create_card(self, card, i)
    end
end