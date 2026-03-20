extends Node3D

@export var basic_enemy_scene: PackedScene
@export var cube_enemy_scene: PackedScene
func random_spawn_position() -> Vector3:
	var min_dist = 8.0
	var max_dist = 25.0
	var angle = randf() * TAU
	var dist = randf_range(min_dist, max_dist)
	return Vector3(cos(angle) * dist, 0, sin(angle) * dist) + playervariables.position

func _ready() -> void:
	var timer: Timer = get_node("SpawnTimer")
	var cube_timer: Timer = %CubeTimer
	cube_timer.timeout.connect(_on_cube_timer_timeout)
	timer.timeout.connect(_on_spawn_timer_timeout)
	playervariables.connect("dead", _on_dead)
func _on_spawn_timer_timeout():
	var mob = basic_enemy_scene.instantiate()
	var mob_spawn_location = random_spawn_position()
	mob.global_position=mob_spawn_location
	add_child(mob)
func _on_cube_timer_timeout():
	var mob = cube_enemy_scene.instantiate()
	var mob_spawn_location = random_spawn_position()
	mob.global_position=mob_spawn_location
	add_child(mob)
func _on_dead() -> void:
	get_tree().change_scene_to_file("res://Scenes/GameOverScreen/game_over.tscn")
