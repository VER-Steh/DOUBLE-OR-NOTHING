--!strict
-- Membuat state awal match. Logika murni: tidak memakai API Roblox,
-- sehingga bisa diuji di luar Studio. Bentuk data: lihat shared/Types.luau.
local MatchState = {}

local VALID_CLASSES = { Dragon = true, Heaven = true, Joker = true }

export type Setup = { userId: number, class: string }
export type StartRules = { startingHp: number, startingMana: number }

function MatchState.new(rules: StartRules, setups: { Setup })
	assert(#setups >= 2, "match butuh minimal 2 pemain")

	local players = {}
	local seen: { [number]: boolean } = {}
	for _, setup in setups do
		assert(VALID_CLASSES[setup.class], `kelas tidak dikenal: {setup.class}`)
		assert(not seen[setup.userId], `pemain ganda: {setup.userId}`)
		seen[setup.userId] = true

		table.insert(players, {
			userId = setup.userId,
			class = setup.class,
			hp = rules.startingHp,
			mana = rules.startingMana,
			maxMana = rules.startingMana,
			turnsTaken = 0,
			hand = {}, -- diisi DeckSystem (TASK-006)
			buildCards = {}, -- tidak ada Build Card gratis di awal
			eliminated = false,
		})
	end

	return { players = players, turnIndex = 0, nextInstanceId = 1 }
end

return MatchState
