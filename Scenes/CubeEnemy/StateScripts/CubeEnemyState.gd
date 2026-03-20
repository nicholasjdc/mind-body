class_name CubeEnemyState extends State

const IDLE = "Idle"
const PURSUING = "Pursuing"
var cube_enemy: CubeEnemy

func _ready() -> void:
	await owner.ready
	cube_enemy = owner as CubeEnemy
	assert(cube_enemy != null, "The BasicEnemyState state type must be used only in the player scene. It needs the owner to be a BasicEnemy node.")
