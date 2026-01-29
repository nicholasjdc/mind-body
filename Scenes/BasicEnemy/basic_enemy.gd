class_name BasicEnemy extends CharacterBody3D
@export var SPEED: float
@export var JUMP_HEIGHT: float
@export var PURSUE_DISTANCE: float
func _ready() -> void:
	pass
func _physics_process(delta: float) -> void:
	move_and_slide()
func on_hit():
	print("AH I DIE")
func interact():
	on_hit()
