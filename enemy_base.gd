class_name EnemyBase
extends CharacterBody2D

@export_category("Movements and gameplay")
## speed of the rocket
@export var speed: float = 350.0
## force of steering
@export var steer_force: float = 15.0
## lifetime of the rocket before explosion in seconds
@export var lifetime: float = 10.0
## warn_percent indicate at which percent of the lifetime
## before which the warn function is called
@export_range(0.1, 1.0, 0.05, "suffix:%") var warn_percent: float = 0.4

@export_category("Visual effects")
@export var min_effect_interval: float = 0.2
@export var max_effect_interval: float = 0.03

var acceleration := Vector2.ZERO
var chase_context: ChaseContext
var _warn_thresold: float
var _already_warning: bool = false


@onready var lifetime_timer: Timer = $LifetimeTimer
@onready var movement_component: MovementComponent = $MovementComponent
@onready var warn_effect_timer: Timer = $WarnEffectTimer

func _ready() -> void:
	lifetime_timer.start(lifetime)
	_warn_thresold = lifetime * warn_percent

func _physics_process(_delta: float) -> void:
	if can_warn():
		warn()

func get_target_pos() -> Vector2:
	return chase_context.get_target_pos()

func get_target_velocity() -> Vector2:
	return chase_context.get_target_velocity()

func can_warn() -> bool:
	return (!_already_warning and lifetime_timer.time_left <= _warn_thresold)

func warn():
	_already_warning = true
	_warning_effect()

func explode():
	feature_not_implemented("explode()")


func seek(target: Vector2):
	var desired_direction = (target - global_position).normalized()
	var desired_velocity = desired_direction * speed
	var steer = movement_component.get_steer_velocity(desired_velocity,
		velocity, steer_force
	)
	return steer

func feature_not_implemented(feature: String):
	var msg := "{feature} not implemented".format({"feature": feature})
	assert(false, msg)


func _warning_effect():
	visible = !visible
	var warning_effect_progress := 1 - (
		lifetime_timer.time_left / _warn_thresold
	)
	var wait_time := lerpf(min_effect_interval,
		max_effect_interval, warning_effect_progress
	)
	warn_effect_timer.start(wait_time)

func _on_warn_effect_timer_timeout() -> void:
	_warning_effect()

func _on_lifetime_timer_timeout() -> void:
	explode()
