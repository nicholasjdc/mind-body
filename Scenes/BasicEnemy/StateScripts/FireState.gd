extends BasicEnemyState
func enter(previous_state_path: String, data := {}) -> void:
	basic_enemy.velocity= Vector3(0,0,0)
func physics_update(delta: float) -> void:
	var distance_to_player: float = basic_enemy.global_position.distance_to(playervariables.position)
	basic_enemy.look_at(playervariables.position)
	if %FireCooldown.is_stopped():
		print("FIRE")
		basic_enemy.fire()
		%FireCooldown.start()		
	if distance_to_player <= basic_enemy.PURSUE_DISTANCE:
		finished.emit(PURSUING)
