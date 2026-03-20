class_name CubeEnemy extends CharacterBody3D
@export var SPEED: float
@export var PURSUE_DISTANCE: float
@export var HEALTH: int
@export var target_scale: Vector3 = Vector3(1.5, 0.0, 1.5)  # flatten on death
@export var squash_speed: float = 5.0
func _ready() -> void:
	pass
func _physics_process(delta: float) -> void:
	move_and_slide()
func on_hit():
	HEALTH-=1
	print(HEALTH)
	if(HEALTH <=0):
		die()
	
func interact():
	on_hit()
func die():
	WorldVariables.increase_score(1)
	velocity = Vector3.ZERO
	
	var tween = create_tween()
	tween.tween_property(self, "scale", target_scale, 0.3)\
		.set_trans(Tween.TRANS_BOUNCE)\
		.set_ease(Tween.EASE_IN)
	await tween.finished
	
	if is_instance_valid(self):
		queue_free()
