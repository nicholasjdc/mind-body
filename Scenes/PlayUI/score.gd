extends Label
func _ready() -> void:
	text="Score: 0"
	WorldVariables.score_change.connect(_on_score_change)
func _on_score_change(old_amt: int, new_amt: int) ->void:
	text="Score: " + str(new_amt)
