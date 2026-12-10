package models

import (
	"time"
)

type GameState struct {
	status         string
	playeronescore uint16
	playertwoscore uint16
}

type Game struct {
	ID        string
	startedAt time.Time
	endedAt   time.Time
	winnerID  int
	loserID   int
	scores    []uint16
}

type Session struct {
	ID        string
	Players   []Player
	State     GameState
	CreatedAt time.Time
	UpdatedAt time.Time
}
