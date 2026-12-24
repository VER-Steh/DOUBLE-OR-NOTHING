--!strict
-- Urutan giliran dan Mana (GAME_RULES.md). Jumlah aksi tidak dibatasi
-- selama Mana cukup; giliran selesai saat advance dipanggil.
local DeckSystem = require("./DeckSystem")

local TurnSystem = {}

function TurnSystem.current(match: any): any
	return match.players[match.turnIndex]
end

-- Pindah ke pemain hidup berikutnya dan mulai gilirannya.
-- `pools` memetakan kelas ke daftar cardId.
function TurnSystem.advance(match: any, rules: any, pools: { [string]: { string } }, rng: DeckSystem.Rng): any
	local count = #match.players
	for step = 1, count do
		local index = (match.turnIndex + step - 1) % count + 1
		local player = match.players[index]
		if not player.eliminated then
			match.turnIndex = index
			player.turnsTaken += 1
			player.maxMana = math.min(rules.startingMana + (player.turnsTaken - 1) * rules.manaPerTurn, rules.manaCap)
			player.mana = player.maxMana
			if #player.hand == 0 then
				DeckSystem.draw(match, player, rules.refillSize, rules, pools[player.class], rng)
			end
			return player
		end
	end
	error("tidak ada pemain yang masih hidup")
end

function TurnSystem.spendMana(match: any, userId: number, cost: number): boolean
	local player = TurnSystem.current(match)
	if not player or player.userId ~= userId or cost < 0 or player.mana < cost then
		return false
	end
	player.mana -= cost
	return true
end

return TurnSystem
