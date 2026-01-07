extends Node
class_name VelocityComponent

@export var character: CharacterBody2D
@export var max_speed: float
@export var acceleration_coeff: float

var velocity: Vector2 = Vector2.ZERO

func accelerate_to_velocity(target_velocity: Vector2):
	velocity = velocity.lerp(target_velocity, 1.0 - exp(-acceleration_coeff * get_physics_process_delta_time()))

func accelerate_in_direction(direction: Vector2):
	accelerate_to_velocity(direction * max_speed)
	
func deccelerate():
	accelerate_to_velocity(Vector2.ZERO)

func set_velocity(direction: Vector2, speed: int):
	velocity = direction * speed
	character.velocity = velocity

func move(character: CharacterBody2D):
	character.velocity = velocity
	

func knock_back():
	pass
