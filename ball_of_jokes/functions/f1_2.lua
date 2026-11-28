local is_face_ref = Card.is_face
function Card.is_face(card, from_boss)
    return SMODS.has_enhancement(card, 'm_ballof_e1') and next(find_joker('j_ballof_j003')) or is_face_ref(card, from_boss)
end