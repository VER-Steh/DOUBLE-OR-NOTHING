--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Rules = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Rules"))
local MatchState = require(script.Parent:WaitForChild("engine"):WaitForChild("MatchState"))

-- Uji sambungan: match tiruan 3 pemain. Dihapus saat MatchService dibuat (TASK-009).
local match = MatchState.new(Rules, {
	{ userId = 1, class = "Dragon" },
	{ userId = 2, class = "Heaven" },
	{ userId = 3, class = "Joker" },
})

-- Kartu tiruan sampai TASK-002 selesai.
local pools = { Dragon = { "dummy_dragon" }, Heaven = { "dummy_heaven" }, Joker = { "dummy_joker" } }
local random = Random.new()
local function rng(min: number, max: number): number
	return random:NextInteger(min, max)
end

local TurnSystem = require(script.Parent.engine:WaitForChild("TurnSystem"))
local first = TurnSystem.advance(match, Rules, pools, rng)

print(`[DoN] Server siap. {#match.players} pemain, giliran {first.class}, Mana {first.mana}, kartu {#first.hand}`)
