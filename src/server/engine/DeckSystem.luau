--!strict
-- Draw, refill, dan Card Exchange. Logika murni.
-- SEMENTARA (belum diputuskan): kartu diambil acak dari pool kelas dengan
-- pengembalian, tanpa tumpukan discard.
local DeckSystem = {}

export type Rng = (min: number, max: number) -> number

local function newCard(match: any, pool: { string }, rng: Rng)
	assert(#pool > 0, "pool kartu kosong")
	local card = { instanceId = match.nextInstanceId, cardId = pool[rng(1, #pool)] }
	match.nextInstanceId += 1
	return card
end

-- Mengambil sampai `count` kartu tanpa melewati batas tangan.
function DeckSystem.draw(match: any, player: any, count: number, rules: any, pool: { string }, rng: Rng): number
	local amount = math.max(0, math.min(count, rules.maxHandSize - #player.hand))
	for _ = 1, amount do
		table.insert(player.hand, newCard(match, pool, rng))
	end
	return amount
end

function DeckSystem.findInHand(player: any, instanceId: number): number?
	for index, card in player.hand do
		if card.instanceId == instanceId then
			return index
		end
	end
	return nil
end

-- Menukar 1 kartu pilihan dengan 1 kartu acak. Batas dan timing belum diputuskan.
function DeckSystem.exchange(match: any, player: any, instanceId: number, pool: { string }, rng: Rng): boolean
	local index = DeckSystem.findInHand(player, instanceId)
	if not index then
		return false
	end
	player.hand[index] = newCard(match, pool, rng)
	return true
end

return DeckSystem
