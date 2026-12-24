-- Jalankan dari root repo: luau tests/Turn.spec.luau
local MatchState = require("../src/server/engine/MatchState")
local DeckSystem = require("../src/server/engine/DeckSystem")
local TurnSystem = require("../src/server/engine/TurnSystem")
local Rules = require("../src/shared/Rules")

local pools = { Dragon = { "d" }, Heaven = { "h" }, Joker = { "j" } }
local function rng(min, _max)
	return min
end

local match = MatchState.new(Rules, {
	{ userId = 1, class = "Dragon" },
	{ userId = 2, class = "Heaven" },
	{ userId = 3, class = "Joker" },
})

-- Mana: 2, 3, 4, 5, 6, lalu tetap 6; terisi penuh walau sudah dipakai
for _, expected in { 2, 3, 4, 5, 6, 6 } do
	for seat = 1, 3 do
		local p = TurnSystem.advance(match, Rules, pools, rng)
		assert(p.userId == seat and p.mana == expected)
		assert(TurnSystem.spendMana(match, seat, 1))
		assert(not TurnSystem.spendMana(match, seat, 99))
		assert(not TurnSystem.spendMana(match, seat, -1))
	end
end
assert(not TurnSystem.spendMana(match, 1, 1), "bukan gilirannya")

-- Refill hanya saat tangan kosong
local first = match.players[1]
assert(#first.hand == 4)
table.remove(first.hand)
TurnSystem.advance(match, Rules, pools, rng)
assert(#first.hand == 3)

-- Pemain tereliminasi dilewati
match.players[2].eliminated = true
assert(TurnSystem.advance(match, Rules, pools, rng).userId == 3)

-- Batas 7 kartu, ID unik, exchange
assert(DeckSystem.draw(match, first, 10, Rules, pools.Dragon, rng) == 4 and #first.hand == 7)
local old = first.hand[1].instanceId
assert(DeckSystem.exchange(match, first, old, pools.Dragon, rng))
assert(#first.hand == 7 and not DeckSystem.findInHand(first, old))
assert(not DeckSystem.exchange(match, first, match.players[3].hand[1].instanceId, pools.Dragon, rng))
local ids = {}
for _, p in match.players do
	for _, c in p.hand do
		assert(not ids[c.instanceId])
		ids[c.instanceId] = true
	end
end

print("OK Turn dan Deck")
