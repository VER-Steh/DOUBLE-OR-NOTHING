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

print(`[DoN] Server siap. Match uji: {#match.players} pemain, HP {match.players[1].hp}`)
