extends CharacterBody3D


const SPEED: float = 5.0
const JUMP_VELOCITY:float = 4.5
const ROTATION_SPEED: float = 0.025
@onready var Camera: Camera3D = $Camera3D
@onready var raycast: RayCast3D = $Camera3D/RayCast3D
func _physics_process(delta: float) -> void:

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("body_action") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("character_left","character_right","character_up", "character_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if Input.is_action_pressed("camera_left"):
		rotate_y(ROTATION_SPEED)
	if Input.is_action_pressed("camera_right"):
		rotate_y(-ROTATION_SPEED)
	if Input.is_action_pressed("camera_down"):
		Camera.rotate_x(-ROTATION_SPEED)
	if Input.is_action_pressed("camera_up"):
		Camera.rotate_x(ROTATION_SPEED)
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	playervariables.position=global_position
	move_and_slide()
func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("mind_action"):
		if raycast.is_colliding():
			var collider: Object  = raycast.get_collider()
			if collider.has_method("interact"):
				collider.interact()
		print("Shoot")
func on_hit():
	playervariables.take_damage(1)
