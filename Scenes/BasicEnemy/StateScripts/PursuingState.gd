extends BasicEnemyState
func enter(previous_state_path: String, data := {}) -> void:
	pass
func physics_update(delta: float) -> void:
	var player_distance = playervariables.position - basic_enemy.global_position
	if player_distance.length() >= basic_enemy.PURSUE_DISTANCE:
		finished.emit(IDLE)
	else:
		basic_enemy.velocity = player_distance.normalized() * basic_enemy.SPEED *Vector3(1,0,1)
		
