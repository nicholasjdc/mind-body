extends Area3D
func _init() ->void:
	collision_layer=0
	set_collision_mask_value(2, true)
func _ready():
	connect("area_entered",_on_area_entered)
func _on_area_entered(hitbox):
	if owner.has_method("on_hit"):
		owner.on_hit()
