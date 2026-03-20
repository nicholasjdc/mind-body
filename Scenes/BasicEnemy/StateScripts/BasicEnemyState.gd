class_name BasicEnemyState extends State

const IDLE = "Idle"
const PURSUING = "Pursuing"
const FIRING = "Firing"
var basic_enemy: BasicEnemy

func _ready() -> void:
	await owner.ready
	basic_enemy = owner as BasicEnemy
	assert(basic_enemy != null, "The BasicEnemyState state type must be used only in the player scene. It needs the owner to be a BasicEnemy node.")
