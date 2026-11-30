extends EnemyBase

func _physics_process(_delta: float):
	if can_warn():
		warn()
	var target := GameManager.get_target_position()
	var steer_velocity = seek(target)
	velocity += steer_velocity
	
	move_and_slide()
	
func explode():
	queue_free()
