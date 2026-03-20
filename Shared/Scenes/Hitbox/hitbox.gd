class_name Hitbox extends Area3D
@export var hitsPlayer: bool=true
func _init() ->void:	
	collision_mask=0
	collision_layer=0
	if hitsPlayer:
		set_collision_layer_value(3, true)
	else:
		set_collision_layer_value(2, true)
