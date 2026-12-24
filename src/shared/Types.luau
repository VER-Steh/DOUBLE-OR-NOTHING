--!strict
export type ClassName = "Dragon" | "Heaven" | "Joker"

export type CardInstance = {
	instanceId: number,
	cardId: string,
}

export type PlayerState = {
	userId: number,
	class: ClassName,
	hp: number,
	mana: number,
	maxMana: number,
	turnsTaken: number,
	hand: { CardInstance },
	buildCards: { CardInstance },
	eliminated: boolean,
}

export type MatchState = {
	players: { PlayerState },
	turnIndex: number, -- 0 sebelum giliran pertama
	nextInstanceId: number,
}

return {}
