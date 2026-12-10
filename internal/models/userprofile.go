package models

type Player struct {
	ID          string
	name        string
	avatar      uint8
	desc        string
	latestGames [5]Game
}
