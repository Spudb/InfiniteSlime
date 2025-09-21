extends Label

# Updating score when mob dies
func _ready():
	text = "Score: " + str(Global.score)
	Global.score_updated.connect(update_score_display)

func update_score_display(new_score):
	text = "Score: " + str(new_score)
