extends BasicEnemyState
func enter(previous_state_path: String, _data := {}) -> void:
	basic_enemy.velocity= Vector3(0,0,0)
func physics_update(_delta: float) -> void:
	var distance_to_player: float = basic_enemy.global_position.distance_to(playervariables.position)
	if distance_to_player <= basic_enemy.PURSUE_DISTANCE:
		finished.emit(PURSUING)
	
