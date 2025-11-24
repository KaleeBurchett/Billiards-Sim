extends RigidBody3D

@onready var ray_cast: RayCast3D = $RayCast3D

func _physics_process(delta):
	if Input.is_action_just_released("shoot") and ray_cast.is_colliding():
		var collider = ray_cast.get_collider()
		if collider.is_in_group("cue_ball"):
			print("collide")
			var push_direction = (collider.global_transform.origin - global_transform.origin).normalized()
			collider.apply_central_impulse(push_direction * Manager.current_power)
