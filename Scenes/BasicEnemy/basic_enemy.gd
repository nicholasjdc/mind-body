class_name BasicEnemy extends CharacterBody3D
@export var SPEED: float
@export var JUMP_HEIGHT: float
@export var PURSUE_DISTANCE: float
@export var FIRING_DISTANCE: float
@export var HEALTH: int
@onready var projectile_spawn = %ProjectileSpawn
@onready var fire_timer = %FireCooldown
@export var target_scale: Vector3 = Vector3(1.5, 0.0, 1.5)  # flatten on death
@export var squash_speed: float = 5.0
var bullet: Resource = load("res://Scenes/Projectile/projectile.tscn")
var bullet_instance
func _ready() -> void:
		pass
func _physics_process(delta: float) -> void:
	move_and_slide()
func on_hit():
	HEALTH-=1
	if(HEALTH <=0):
		die()
func fire() -> void:
	bullet_instance = bullet.instantiate()
	bullet_instance.position = projectile_spawn.global_position
	bullet_instance.transform.basis = projectile_spawn.global_transform.basis
	get_parent().add_child(bullet_instance)
func interact():
	on_hit()
func die():
	WorldVariables.increase_score(1)
	velocity = Vector3(0,0,0)
	while scale.y > 0.01:
		scale = scale.lerp(target_scale, squash_speed * get_process_delta_time())
		await get_tree().process_frame
	queue_free()
