class_name Character
extends CharacterBody2D

@warning_ignore("unused_signal")
signal OnTakeDamage(direction: Vector2)
@warning_ignore("unused_signal")
signal OnHealthChange

@export var cur_hp : int = 10
@export var max_hp : int = 10
@export var move_speed : float = 20
@export var force_drag : float = 5
@export var weight : float = 1.0

var move_input := Vector2.ZERO
var look_direction : Vector2
var external_force : Vector2

func _physics_process(delta):
	_move(delta)

func _move(delta: float):
	# Apply drag to external forces
	external_force = external_force.lerp(Vector2.ZERO, force_drag * delta)
	# Combine movement and external forces
	velocity = move_input * move_speed + external_force

	move_and_slide()
	
func take_damage (damage : int, force : Vector2):
	cur_hp -= damage
	add_force(force)
	
	if cur_hp <= 0:
		_die()
	
func _die ():
	print("something died")
	
func heal (amnount : int):
	pass
	
func add_force(force : Vector2):
	external_force += force / weight
