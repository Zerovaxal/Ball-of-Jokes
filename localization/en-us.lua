return {
    descriptions = {
        Back = {
            b_ballof_d1 = {
                name = 'All-Star deck',
                text = {
                    'Create a free',
                    'small {C:attention}Buffoon{} pack',
                    'when shop is entered',
                    '{C:attention}#1#{} Booster pack slot'
                }
            },
            b_ballof_d2 = {
                name = 'Deflation deck',
                text = {
                    'Start run with',
                    '{C:money}#2#{}, {C:money}#3#{}',
                    'and {C:money}#4#{}',
                    'Set money to {C:money}$#1#{}',
                    'at the start of every ante'
                }
            },
        },
        Joker = {
            j_ballof_j001 = {
                name = 'When Stars Align',
                text = {
                    'When a {C:attention}Boss Blind{} is defeated',
                    'upgrade most played {C:attention}Poker Hand{}'
                }
            },
            j_ballof_j002 = {
                name = 'Forbidden Ritual',
                text = {
                    {
                        'When sold during blind or pack:',
                        '{C:blue}#1#{} hands, destroy all cards',
                        'held in hand, create a {C:attention}Philosopher Stone{}',
                        'Create {C:attention}Soul Bond{}'
                    }
                }
            },
            j_ballof_j003 = {
                name = 'Soul Bond',
                text = {
                    {
                        'All {C:attention}Philosopher Stones{} are {C:attention}face{} cards,',
                        'can not be debuffed, or {C:red}gotten rid off{}',
                        'When sold destroy all {C:attention}Philosopher Stones{} in deck'
                    }
                }
            },
            j_ballof_j004 = {
                name = 'Automation',
                text = {
                    {
                        'Once per round:',
                        'Make first {C:attention}3{} scored {C:attention}non-face{} cards {C:attention}Steel{}',
                    }
                }
            },
            j_ballof_j005 = {
                name = 'Double Triple Combo',
                text = {
                    {
                        'If a played hand contains a {C:attention}#3#{}:',
                        '{C:blue}+#1#{} Hands this round',
                        'If a played hand is a {C:attention}#3#{}:',
                        '{C:attention}#2#{} Handsize this round'
                    }
                }
            },
            j_ballof_j006 = {
                name = 'Straight Line Test',
                text = {
                    {
                        'If a played hand does not',
                        'contain a {C:attention}#2#{}:',
                        '{C:attention}+#1#{} Handsize this round,',
                        'hand does not score'
                    }
                }
            },
            j_ballof_j007 = {
                name = 'Fontaine',
                text = {
                    {
                        'When a {C:attention}Wild{} card is discarded:',
                        '{C:green}#2#/#3#{} Chance to get',
                        '{C:red}+#1#{} discard this round'
                    }
                }
            },
            j_ballof_j008 = {
                name = 'No Trash Zone',
                text = {
                    {
                        'When a hand is played:',
                        'If all cards are scoring {C:chips}+#2#{} Chips,',
                        'otherwise {C:chips}#3#{} Chips',
                        '{C:inactive}(Currently {}{C:chips}+#1#{}{C:inactive} Chips){}'
                    }
                }
            },
            j_ballof_j009 = {
                name = 'Avalanche',
                text = {
                    {
                        'Cards give {X:mult,C:white}X#1#{} Mult',
                        'for every card',
                        'of the same {C:attention}rank{}',
                        'scored previously'
                    }
                }
            },
            j_ballof_j010 = {
                name = 'Looping the Rooms',
                text = {
                    {
                        'After a {C:attention}Small Blind{} restarts',
                        'the {C:attention}Blind{} with {C:attention}Reduced payout{},',
                        'and doubled {C:attention}Blind Requirement{}'
                    }
                }
            },
            j_ballof_j011 = {
                name = 'Golden Apple',
                text = {
                    {
                        'Earn {C:money}$#1#{} and decrease payout',
                        'by {C:money}$#2#{} at end of round'
                    }
                }
            },
            j_ballof_j012 = {
                name = 'Enchanted Golden Apple',
                text = {
                    {
                        '{X:mult,C:white}X#1#{} Mult for every {C:money}$#2#{} you have',
                        'If money goes bellow {C:money}$0{}',
                        'destroy self',
                        '{C:inactive}(Currently{} {X:mult,C:white}X#3#{} {C:inactive}Mult){}'
                    }
                }
            },
            j_ballof_j013 = {
                name = 'Toxic Stall',
                text = {
                    {
                        'After hand finishes scoring:',
                        'Add {X:attention,C:white}#1#%{} of the difference between',
                        '{C:attention}Current Chips{} and {C:attention}Blind Requirement{} to score'
                    }
                }
            },
            j_ballof_j014 = {
                name = 'Sacred Ball',
                text = {
                    {
                        'Double {C:rare}Rare{} joker {C:green,E:1}rates{}',
                        'Half {C:common}Common{} joker {C:green,E:1}rates{}',
                        '{s:0.7,C:inactive}(Current odds: #1#% {}{}{s:0.7,C:common}Common{}{s:0.7,C:inactive}, #2#% {s:0.7,C:uncommon}Uncommon{}{s:0.7,C:inactive}, #3#%{}{s:0.7,C:rare} Rare{}{s:0.7,C:inactive}){}'
                    }
                }
            },
            j_ballof_j015 = {
                name = 'Placebo',
                text = {
                    {
                        '{C:chips}+#1#{} Chips... Maybe...',
                        '{s:0.7}From {}{s:0.7,C:chips}+#2#{}{s:0.7} to {}{s:0.7,C:chips}+#3#{}{s:0.7} Chips{}',
                        '{C:inactive,s:0.7}(Next {}{C:chips,s:0.7}+#4#{}{C:inactive,s:0.7} Chips){}'
                    }
                }
            },
            j_ballof_j016 = {
                name = 'Diversity',
                text = {
                    {
                        'Handtypes played last round',
                        'are debuffed. {X:mult,C:white}X#1#{} Mult',
                        'for every debuffed handtype',
                        '{C:inactive}(Currently{} {X:mult,C:white}X#2#{} {C:inactive}Mult){}'
                    }
                }
            },
            j_ballof_j017 = {
                name = 'Astrologer',
                text = {
                    {
                        'When a {C:planet}Planet{} card is used',
                        'create a {C:tarot}Tarot{} card',
                        '{C:inactive}(Must have room){}'
                    }
                }
            },
            j_ballof_j018 = {
                name = 'Violet Joker',
                text = {
                    {
                        '{C:mult}-#1#{} Mult per hand played',
                        'after first one',
                        '{C:mult}+#1#{} Mult per discard',
                        '{C:inactive}(Currently{} {C:mult}+#2#{} {C:inactive}Mult){}'
                    }
                }
            },
            j_ballof_j019 = {
                name = 'Match Fixing',
                text = {
                    {
                        'Earn {C:money}#1#${} if played hand',
                        'scored less than the highest',
                        'scoring hand of round'
                    }
                }
            },
            j_ballof_j020 = {
                name = 'Crown Jewel',
                text = {
                    {
                        '{X:money,C:white}X$#1#{} if played hand',
                        'is a {C:diamonds}Diamond{} {C:attention}Flush{}',
                        '{C:inactive}(Max of {}{C:money}$#2#{}{C:inactive}){}'
                    }
                }
            },
            j_ballof_j021 = {
                name = 'Lonely Joker',
                text = {
                    {
                        'Cards with {C:hearts}Heart{} suit held in hand',
                        'give {X:mult,C:white}X1{} Mult and gain',
                        '{X:mult,C:white}X#1#{} Mult for every',
                        '{C:attention}non-heart{} card scored'
                    }
                }
            },
            j_ballof_j022 = {
                name = 'Pit',
                text = {
                    {
                        'Played cards with {C:spades}Spade{} suit',
                        'give {C:chips}+#2#{} Chips for every time a card',
                        'with {C:spades}Spade{} suit is discarded this {C:attention}Ante{}',
                        '{C:inactive}(Currently {}{C:chips}+#1#{}{C:inactive} Chips){}'
                    }
                }
            },
            j_ballof_j023 = {
                name = 'Prehistoric Joker',
                text = {
                    {
                        '{C:mult}+#1#{} Mult',
                        'If played hand contains {C:attention}#3#{} or more',
                        'cards with {C:clubs}Club{} suit {X:mult,C:white}X#2#{} the output',
                        '{C:inactive,s:0.7}(Resets at the end of round){}'
                    }
                }
            },
            j_ballof_j024 = {
                name = 'Prisoner Joker',
                text = {
                    {
                        'If this is your',
                        'leftmost joker {C:mult}+#1#{} Mult,',
                        'this joker is {C:attention}pinned{} for the round',
                        'Otherwise earn {C:money}$#2#{}'
                    }
                }
            },
            j_ballof_j025 = {
                name = 'Locusts',
                text = {
                    {
                        'Before scoring:',
                        'This joker gains {X:mult,C:white}X#2#{} Mult for every',
                        'scoring card and subtracts {X:mult,C:white}X#3#{} Mult',
                        '{C:inactive}(Currently{} {X:mult,C:white}X#1#{} {C:inactive}Mult){}'
                    }
                }
            },
            j_ballof_j026 = {
                name = 'YinYang',
                text = {
                    {
                        'Played {C:attention}Bonus{} cards give {C:mult}+#3#{} Mult',
                        'for every {C:attention}Mult{} card in deck',
                        'Played {C:attention}Mult{} cards give {C:chips}+#1#{} Chips',
                        'for every {C:attention}Bonus{} card in deck',
                        '{C:inactive}(Currently {}{C:mult}+#4#{}{C:inactive} Mult and {}{C:chips}+#2#{}{C:inactive} Chips){}'
                    }
                }
            },
            j_ballof_j027 = {
                name = 'Optimist',
                text = {
                    {
                        'Create a {C:tarot}Tarot{} card',
                        'if played hand scored more than',
                        '{C:attention}#1#%{} of blind requirement',
                        '{C:inactive}(Must have room)'
                    }
                }
            },
            j_ballof_j101 = {
                name = 'Stanczyk',
                text = {
                    {
                        'After a {C:attention}Boss Blind{} starts a different',
                        '{C:attention}Boss Blind{} with {C:attention}Reduced payout{}',
                        'If you win gain {X:mult,C:white}X#2#{} Mult',
                        'If you lose subtract {X:mult,C:white}X#2#{} Mult',
                        '{C:inactive}(Currently{} {X:mult,C:white}X#1#{} {C:inactive}Mult){}'
                    }
                },
                unlock = {
                    "{E:1,s:1.3}?????",
                }
            },
            j_ballof_j102 = {
                name = 'Sommers',
                text = {
                    {
                        '{C:chips}+#2#{} Chips when Chips are added',
                        '{C:mult}+#1#{} Mult when Mult is added',
                        '{X:mult,C:white}X#3#{} Mult when Mult is multiplied',
                        '{C:inactive,s:0.7}(Excluding Sommers){}'
                    }
                },
                unlock = {
                    "{E:1,s:1.3}?????",
                }
            },
            j_ballof_j103 = {
                name = 'Motley',
                text = {
                    {
                        'All {C:attention}Editioned{} cards give {X:mult,C:white}X#1#{} Mult',
                        'Give {C:attention}Foil{}, {C:attention}Holographic{} or {C:attention}Polychrome{} edition',
                        'to the joker to the right',
                        'at the end of round'
                    }
                },
                unlock = {
                    "{E:1,s:1.3}?????",
                }
            },
            j_ballof_mj001 = {
                name = 'TV',
                text = {
                    {
                        'Gain {C:mult}+#3#{} for every boosterpack',
                        'skipped this round {C:inactive}(#5#){} and',
                        '{C:chips}+#4#{} Chips for every 6th card',
                        'in {C:attention}deck{} per hand is played',
                        'Lose same per discard',
                        '{C:inactive}(Currently {}{C:mult}+#1#{}{C:inactive} Mult and {}{C:chips}+#2#{}{C:inactive} Chips){}'
                    }
                }
            }
        },
        Enhanced = {
            m_ballof_e1 = {
                name = 'Philosopher Stone',
                text = {
                    'No rank or suit',
                    'When scored {C:chips}+#1#{} Chips and {X:mult,C:white}X#2#{} Mult,',
                    '{X:mult,C:white}X#3#{} Mult if held in hand',
                    '{C:money}+#4#${} at the end of round in hand'
                }
            }
        },
        Spectral = {
            c_ballof_s1 = {
                name = 'Gates',
                text = {
                    'Remove enhancement from all',
                    'cards in full deck',
                    'Enhances {C:attention}#1#{} selected card',
                    'to {C:attention}Philosopher Stone{}'
                }
            },
            c_ballof_s2 = {
                name = 'Corona',
                text = {
                    'Add a {C:green}Virus Seal{}',
                    'to {C:attention}#1#{} selected',
                    'card in your hand'
                }
            },
            c_ballof_s3 = {
                name = 'Merger',
                text = {
                    'Combine jokers',
                    'into a {C:ballof_merged}Merged{} joker',
                    '{C:inactive}(Must have room){}'
                }
            }
        },
        Stake = {
            stake_ballof_t1 = {
                name = "Diamond Stake",
                text = {
                    'Required score scales',
                    'faster for each {C:attention}Ante',
                    '{s:0.8}Applies all previous Stakes'
                },
            }
        },
        Other = {
            ballof_c1_seal = {
                name = 'Virus Seal',
                text = {
                    'If played hand is',
                    '{C:attention}first hand{} of round:',
                    'Convert {C:attention}scoring{} card to the left',
                    'into this card without {C:attention}seal{}'
                },
            },
            ballof_t1_sticker = {
                name = "Diamond Sticker",
                text = {
                    "Used this Joker",
                    "to win on {C:blue}Diamond{}",
                    "{C:attention}Stake{} difficulty",
                },
            },
        },
        Infoqueue = {
            ballof_reduced_payout = {
                name = 'Reduced payout',
                text = {
                    'Only gives {C:money}${} for',
                    'hands/discards remaining',
                    'and acumulated {C:attention}Tags{}'
                }
            },
            ballof_joker_rates = {
                name = 'Joker rates',
                text = {
                    'Base joker rates are:',
                    '70 {C:common}Common{}, 25 {C:uncommon}Uncommon{}, 5 {C:rare}Rare{}',
                    "Doubling joker {C:green,E:1}rates{} doesn't",
                    'double the odds'
                }
            },
            ballof_pinned = {
                name = 'Pinned',
                text = {
                    'This joker stays',
                    'pinned to the',
                    'leftmost position'
                }
            }
        }
    },
    misc = {
        dictionary = {
            machine1 = 'Machine!',
            machine2 = 'ACTIVE!',
            machine3 = 'INACTIVE!',
            ball_sacrafice = 'Exchange!',
            he_ate_them = 'Bite!',
            he_ate_them2 = 'Eaten!',
            he_ate_them3 = 'Enchant!',
            pain = 'Ouch!',
            downgrade = 'Downgrade!',
            ph_stanczyk = 'Saved by Stanczyk.',
            jailbreak = 'FREE!'
        },
        labels = {
            ballof_c1_seal = 'Virus Seal'
        }
    }
}