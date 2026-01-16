local blind = {
	loc_txt =  	{
        name = 'The Prism',
        text = { 'Debuffs any cards', 'with editions'}
    },
    boss = { min = 2, max = 10 },
    boss_colour = HEX("#ffffff"),
    atlas = "101",
    pos = { x = 0, y = 7}
}
blind.debuff_card = function(self, card, from_blind)
    if card.area ~= G.jokers then
        return card.ability.effect ~= 'Stone Card' and card.base.nominal < 7 -- for inter-mod compat
    end
end