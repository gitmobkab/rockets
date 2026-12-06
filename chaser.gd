class_name Chaser
extends EnemyBase

func _physics_process(_delta: float):
	super._physics_process(_delta)
	var target := get_target_pos()
	var steer_velocity = seek(target)
	velocity += steer_velocity
	
	move_and_slide()
	
func explode():
	queue_free()
