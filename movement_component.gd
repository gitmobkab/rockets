class_name MovementComponent
extends Node

## Calculates the steering velocity based on desired and current velocities.
func get_steer_velocity(
	desired_velocity: Vector2,
	current_velocity: Vector2,
	steer_force: float = 50.0,
) -> Vector2:
	var steer_direction = (desired_velocity - current_velocity).normalized()
	var steer_velocity = steer_direction * steer_force
	return steer_velocity
