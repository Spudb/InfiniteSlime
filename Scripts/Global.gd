extends Node

var score = 0
signal score_updated(score)
signal mob_died

# Score updating function
func add_score(points):
	score += points
	score_updated.emit(score)
