package models

type Dice struct {
	ID          int
	name        string
	description string
	facesProbs  [6]float32
}
