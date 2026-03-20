extends BasicEnemyState
@export var bob_amplitude: float = 0.5
@export var bob_frequency: float = 2.0
@export var weave_amplitude: float = 0.8
@export var weave_frequency: float = 1.3  # intentionally not a round number
var time =0.0
@onready var phase_offset = randf() * TAU  # TAU is 2*PI, full random phase
func enter(previous_state_path: String, data := {}) -> void:
	pass
func physics_update(delta: float) -> void:
	time+=delta
	var player_distance = playervariables.position - basic_enemy.global_position
	if player_distance.length() <= basic_enemy.FIRING_DISTANCE:
		pass
		#finished.emit(FIRING)
	else:
		basic_enemy.look_at(playervariables.position) 
		var bob = Vector3.UP * sin(time * bob_frequency + phase_offset) * bob_amplitude
		var weave = basic_enemy.global_transform.basis.x * sin(time * weave_frequency + phase_offset) * weave_amplitude
		var to_player = (playervariables.position - basic_enemy.global_position).normalized()
		basic_enemy.velocity = (to_player * basic_enemy.SPEED) + bob + weave
		
