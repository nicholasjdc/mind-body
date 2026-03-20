extends CubeEnemyState
func enter(previous_state_path: String, data := {}) -> void:
	print("PURSUING NOW")
	pass
func physics_update(delta: float) -> void:
	var player_distance = playervariables.position - cube_enemy.global_position
	if player_distance.length() >= cube_enemy.PURSUE_DISTANCE:
		finished.emit(IDLE)
	else:
		cube_enemy.look_at(playervariables.position)
		cube_enemy.velocity = player_distance.normalized() * cube_enemy.SPEED *Vector3(1,0,1)
		
