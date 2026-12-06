extends Node

## Max amount of enemies that can be in the world at the same time
@export var max_enemy_count: int = 5
## Amount of time between spawns
@export var spawn_time: float = 1.5

## To be fair, i'm going to change the spawn mecanism
## For now this is to be implemented
## The spawner should spawn an enemy at random coordinates
## But for fairness, we define a dead radius in which enemies cannot spawn
## You can decide how to handle, i don't give a fuck i just wanna goon
## TODO: implement better spawn system
@export_custom(PROPERTY_HINT_NONE, "suffix:px") var spawn_dead_radius: float = 200
var chase_context: ChaseContext

@onready var spawn_timer: Timer = $SpawnTimer
@onready var enemies_container: Node = $EnemiesContainer


const ENEMIES_PACKED_SCENES: Array[PackedScene] = [
	preload("res://chaser.tscn"),
]
const ENEMIES_COUNT: int = len(ENEMIES_PACKED_SCENES)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_timer.start(spawn_time)

func _on_spawn_timer_timeout() -> void:
	var enemies := get_tree().get_nodes_in_group("enemy")
	if len(enemies) == max_enemy_count:
		return
	var random_enemy_index := randi() % ENEMIES_COUNT
	var new_enemy_node: EnemyBase = ENEMIES_PACKED_SCENES[random_enemy_index].instantiate()
	new_enemy_node.chase_context = chase_context
	enemies_container.add_child(new_enemy_node)
