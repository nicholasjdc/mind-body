extends Node3D
@export var SPEED: float
func _process(delta: float) -> void:
	position += transform.basis * Vector3(0,0,-SPEED) * delta

func _on_bullet_duration_timeout() -> void:
	queue_free()
