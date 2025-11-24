extends RigidBody3D

var _should_reset: bool = false
var _target_reset_position: Vector3 = Vector3.ZERO

func request_reset_position(new_position: Vector3):
	_should_reset = true
	_target_reset_position = new_position

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	if _should_reset:
		state.transform.origin = _target_reset_position
		state.linear_velocity = Vector3.ZERO
		state.angular_velocity = Vector3.ZERO
		_should_reset = false
