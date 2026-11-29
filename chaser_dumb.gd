extends CharacterBody2D

@export var speed: float = 350.0
@export var steer_force: float = 15.0
@export var lifetime: float = 10.0

@onready var movement_component: MovementComponent = $MovementComponent
var acceleration := Vector2.ZERO

func _ready() -> void:
	pass

func _physics_process(_delta: float):
	var target := GameManager.get_target_position()
	var steer_velocity = seek(target)
	velocity += steer_velocity
	
	move_and_slide()

func seek(target: Vector2):
	var desired_direction = (target - global_position).normalized()
	var desired_velocity = desired_direction * speed
	var steer = movement_component.get_steer_velocity(desired_velocity,
		velocity, steer_force
	)
	return steer
