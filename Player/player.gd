extends CharacterBody2D

@export var velocity_component: VelocityComponent

var direction: Vector2
var is_moving: bool

func _physics_process(delta: float) -> void:
	var movement_vector = Input.get_vector("left", "right", "up", "down")
	is_moving = true if movement_vector else false
	if is_moving:
		direction = movement_vector
		velocity_component.accelerate(direction, BASE_SPEED)
	else:
		velocity_component.deccelerate(BASE_DECCELERATION)
	
	velocity *= delta
		
