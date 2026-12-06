extends Node

@onready var player: CharacterBody2D = $Player
@onready var enemy_spawner: Node = $EnemySpawner

var chase_context := ChaseContext.new(
	Callable(self, "get_target_pos"),
	Callable(self, "get_target_velocity")
)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy_spawner.chase_context = chase_context

func get_target_pos() -> Vector2:
	return player.global_position

func get_target_velocity() -> Vector2:
	return player.velocity
