--!strict
-- Aturan yang sudah disepakati: lihat GAME_DESIGN.md dan GAME_RULES.md.
return table.freeze({
	startingHp = 20,
	maxHp = 20,
	startingMana = 2,
	startingHandSize = 4,
	maxHandSize = 7,
	manaPerTurn = 1,
	manaCap = 6,
	refillSize = 4,
})
