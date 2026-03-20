class_name Hurtbox extends Area3D
@export var isPlayer: bool = false
func _init() -> void:
	collision_layer=0
	collision_mask=0
func _ready():
	if isPlayer:
		set_collision_mask_value(3, true)

	else:
		set_collision_mask_value(2, true)
	connect("area_entered",_on_area_entered)
func _on_area_entered(hitbox):
	if owner.has_method("on_hit"):
		owner.on_hit()
