class_name CharacterVisual
extends Sprite2D

@export var character : Character

@export var wobble_speed : float = 15
@export var wobble_amount : float = 5

func _process(delta : float):
	#sprite flipping
	flip_h = character.look_direction.x < 0
	
	#move wobble
	var target_rot : float = 0
	if character.velocity.length() > 1:		
		var time = Time.get_unix_time_from_system()
		#global rotation is based on radians, which had to be converted to degrees
		target_rot = sin(time * wobble_speed) * wobble_amount
	
	rotation_degrees = lerpf(rotation_degrees, target_rot, delta * 20)
