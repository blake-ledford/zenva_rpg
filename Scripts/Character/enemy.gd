class_name Enemy
extends Character

@export var target: Character
@export var stop_distance: float = 50.0

func _process(delta):
	if not target:
		return
	
	var raw_direction = target.global_position - global_position
	var direction_to_target = raw_direction.normalized()
	var distance_to_target = raw_direction.length()
	
	look_direction = direction_to_target
	
	if distance_to_target > stop_distance:
		move_input = direction_to_target
	else:
		move_input = Vector2.ZERO

func _die ():
	queue_free()
