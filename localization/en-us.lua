return {
    descriptions = {
        Joker = {
            j_ballof_j1 = {
                name = 'When Stars Align',
                text = {
                    'When a {C:attention}Boss Blind{} is defeated',
                    'upgrade most played hand.'
                }
            },
            j_ballof_j2 = {
                name = 'Forbidden Ritual',
                text = {
                    {
                        'When sold during blind or pack:',
                        '{C:blue}#1#{} hands, destroy all cards',
                        'held in hand, create a {C:attention}Philosopher Stone{}.',
                        'Create {C:attention}Soul Bond{}.'
                    }
                }
            },
            j_ballof_j3 = {
                name = 'Soul Bond',
                text = {
                    {
                        'All {C:attention}Philosopher Stones{} are {C:attention}face{} cards,',
                        "can't be debuffed, or {C:red}gotten rid off{}.",
                        'When sold destroy all {C:attention}Philosopher Stones{} in deck.'
                    }
                }
            },
            j_ballof_j4 = {
                name = 'Automation',
                text = {
                    {
                        'Once per round:',
                        'Make all scored {C:attention}non-face{} cards {C:attention}Steel{}.'
                    }
                }
            },
            j_ballof_j5 = {
                name = 'Double Triple Combo',
                text = {
                    {
                        'If a played hand contains a {C:attention}#3#{}:',
                        '{C:blue}+#1#{} Hands this round.',
                        'If a played hand is a {C:attention}#3#{}:',
                        '{C:attention}#2#{} Handsize this round.'
                    }
                }
            },
            j_ballof_j6 = {
                name = 'Straight Line Test',
                text = {
                    {
                        '{C:blue}+#3#{} Hands.',
                        "If a played hand doesn't",
                        "contain a {C:attention}#2#{}:",
                        "{C:attention}+#1#{} Handsize this round,",
                        "hand doesn't score."
                    }
                }
            },
            j_ballof_j7 = {
                name = 'Fontaine',
                text = {
                    {
                        'When a {C:attention}Wild{} card is discarded:',
                        '{C:green}#2#/#3#{} Chance to get',
                        '{C:red}+#1#{} discard this round.'
                    }
                }
            },
            j_ballof_j8 = {
                name = 'No Trash Zone',
                text = {
                    {
                        'When a hand is played:',
                        'If all cards are scoring {C:chips}+#2#{} Chips,',
                        'otherwise {C:chips}#3#{} Chips.',
                        '{C:inactive}(Currently {}{C:chips}+#1#{}{C:inactive} Chips){}'
                    }
                }
            },
            j_ballof_j9 = {
                name = 'Avalanche',
                text = {
                    {
                        'Cards give {X:mult,C:white}X#1#{} Mult',
                        'for every card',
                        'of the same {C:attention}rank{}',
                        'scored previously.'
                    }
                }
            }
        },
        Enhanced = {
            m_ballof_e1 = {
                name = 'Philosopher Stone',
                text = {
                    'No rank or suit.',
                    'When scored {C:chips}+#1#{} Chips and {X:mult,C:white}X#2#{} Mult,',
                    '{X:mult,C:white}X#3#{} Mult if held in hand.',
                    '{C:money}+#4#${} at the end of round in hand.'
                }
            }
        },
        Spectral = {
            c_ballof_s1 = {
                name = 'Gates',
                text = {
                    'Add {C:attention}Philosopher Stone{} to deck.'
                }
            }
        }
    },
    misc = {
        dictionary = {
            ball_sacrafice = 'Exchange!',
            downgrade = 'Downgrade!'
        }
    }
}
