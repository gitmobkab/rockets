extends Node

var player_node: CharacterBody2D = null

## Returns the global position of the player
## If the player node is null, the cursor position will be returned instead
func get_target_position() -> Vector2:
	if player_node:
		return player_node.global_position
	return get_viewport().get_mouse_position()

## Returns the velocity of the player
## If the player node is null, Vector2.ZERO will be returned
func get_target_velocity() -> Vector2:
	if player_node:
		return player_node.velocity
	return Vector2.ZERO
