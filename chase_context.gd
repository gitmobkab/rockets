class_name ChaseContext
## ChaseContext serve as a validation layer between Enemies code 
## and the target provider (EnemySpawner for example).
##
## This isn't 100% error-proof, the goal is to just make slip ups
## easier to catch when developing and testing debug builds.

var _get_target_pos_callable: Callable
var _get_target_velocity_callable: Callable

func _init(
	target_pos_callable: Callable,
	target_velocity_callable: Callable
) -> void:
	_get_target_pos_callable = target_pos_callable
	_get_target_velocity_callable = target_velocity_callable

func get_target_pos() -> Vector2:
	return _check_callable_result(
		_get_target_pos_callable, TYPE_VECTOR2
	)

func get_target_velocity() -> Vector2:
	return _check_callable_result(
		_get_target_velocity_callable, TYPE_VECTOR2
	)
	
## Helper for callable validation.
##
## It uses assert to report type mismatch from what is returned 
## to what the caller expects.
##
## Of course, as mentioned above this is only visible in development
## since Godot disable asserts in Release builds
func _check_callable_result(func_to_call: Callable, expected_type: int) -> Variant:
	var result: Variant = func_to_call.call()
	var error_message: String = """
	result from {func} returned invalid type.
	Returned type: {return_type} (Value: {result})
	Expected type: {expected_type}
	"""
	assert(
		typeof(result) == expected_type,
		error_message.format({
			"func": func_to_call,
			"return_type": type_string(typeof(result)),
			"result": result,
			"expected_type": type_string(expected_type)
		})
	)
	return result
