extends Node3D

@export var cam_speed = PI / 2

var move_speed = 1.0
var motion = Vector3()
var velocity = Vector3()

@onready var node_3d: Node3D = $Node3D


func _process(delta):
	var y = Input.get_axis("cue_left", "cue_right")
	rotate_y(y * cam_speed * delta)
	
	if Input.is_action_pressed("move_forward"):
		motion.x = -1
	elif Input.is_action_pressed("move_backward"):
		motion.x = 1
	else:
		motion.x = 0

	if Input.is_action_pressed("move_left"):
		motion.z = 1
	elif Input.is_action_pressed("move_right"):
		motion.z = -1
	else:
		motion.z = 0
	
	motion = global_basis * motion
	motion = motion.slide(Vector3.UP)
	motion = motion.normalized()
	
	velocity = motion * move_speed
	position += velocity * delta
