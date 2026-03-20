extends Label
func _ready() -> void:
	playervariables.health_change.connect(_on_health_change)
	text= "Health: " + str(playervariables.health)
func _on_health_change(old_amt, new_amt):
	text = "Health: " + str(playervariables.health)
