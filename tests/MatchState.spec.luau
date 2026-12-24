-- Jalankan dari root repo: luau tests/MatchState.spec.luau
local MatchState = require("../src/server/engine/MatchState")
local Rules = require("../src/shared/Rules")

local three = {
	{ userId = 1, class = "Dragon" },
	{ userId = 2, class = "Heaven" },
	{ userId = 3, class = "Joker" },
}

local match = MatchState.new(Rules, three)
assert(#match.players == 3)
for _, p in match.players do
	assert(p.hp == 20 and p.mana == 2 and not p.eliminated)
	assert(#p.hand == 0 and #p.buildCards == 0)
end

assert(not pcall(MatchState.new, Rules, { three[1] }), "1 pemain harus ditolak")
assert(not pcall(MatchState.new, Rules, { three[1], three[1] }), "pemain ganda harus ditolak")
assert(not pcall(MatchState.new, Rules, { three[1], { userId = 9, class = "X" } }), "kelas salah harus ditolak")

print("OK MatchState")
