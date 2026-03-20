class_name PlayerVariables extends Node
var position: Vector3
var health: int = 5
signal health_change(old_health, new_health)
signal dead
func _ready() -> void:
	health_change.connect(_on_health_change)
	signalbus.reset.connect(_on_reset)
func get_position()->Vector3:
	return position
func set_position(new_pos: Vector3) -> void:
	position = new_pos
func take_damage(amt: int):
	health_change.emit(health, health-1)
func _on_health_change(old_health, new_health):
	health = new_health
	if health <=0:
		dead.emit()
func _on_reset():
	health=5
	position=Vector3(0,0,0)
