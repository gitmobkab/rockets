extends CharacterBody2D

@onready var movement_component: MovementComponent = $MovementComponent

@export var speed: float = 300.0
@export var steer_force: float = 50.0


func _physics_process(_delta: float) -> void:
	var desired_direction := Input.get_vector("left", "right", "up", "down")
	var desired_velocity := desired_direction * speed
	var steering_velocity := movement_component.get_steer_velocity(desired_velocity,
		velocity, steer_force
	)
		
	velocity += steering_velocity
	move_and_slide()
