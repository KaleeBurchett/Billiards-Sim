extends Node3D

enum {AIM, SET_POWER, SHOOT, WIN}

@onready var area_3d: Area3D = $Pocket/Area3D
@onready var area_3d_2: Area3D = $Pocket/Area3D2
@onready var area_3d_3: Area3D = $Pocket/Area3D3
@onready var area_3d_4: Area3D = $Pocket/Area3D4
@onready var area_3d_5: Area3D = $Pocket/Area3D5
@onready var area_3d_6: Area3D = $Pocket/Area3D6
@onready var camera: Node3D = $Camera


@export var power_speed = 100
@export var reset_position: Vector3 = Vector3(0, 5, 0)

var delta = 0.0
var power_change = 1
var state = AIM
var power = 0
var hole_dir = 0
var is_shooting = false
var initial_direction = Vector3.ZERO
var is_charged_back = false


var max_power = 3.0
var charge_rate = 1.50

func _ready():
	$RigidBody3D.position = $Start.position


func _process(delta):
	if Input.is_action_pressed("shoot"):
		Manager.current_power = min(Manager.current_power + charge_rate * delta, max_power)
		if not is_shooting:
			is_shooting = true
	else:
		if Manager.current_power > 0:
			start_charge(Vector3(1,0,0))
			Manager.current_power = 0.0

func start_charge(direction: Vector3):
	initial_direction = direction.normalized()
	is_charged_back = true
	await get_tree().create_timer(.25).timeout
	if is_charged_back:
		var back_direction = global_transform.basis.z
		camera.global_position += global_transform.basis.z * power * delta
		print("going")

func set_start_angle():
	var pocket_position1 = Vector2(area_3d.position.z, area_3d.position.x)
	var ball_position = Vector2($RigidBody3D.position.z, $RigidBody3D.position.x)
	hole_dir = (ball_position - pocket_position1).angle()
	$Camera.rotation.y = hole_dir


func _on_rigid_body_3d_body_entered(body: Node) -> void:
	if body is RigidBody3D:
		var impulse_direction = (body.global_transform.origin - global_transform.origin).normalized()
		var impulse_strength = 10.0
		body.apply_central_impulse(impulse_direction * impulse_strength)


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("cue_ball"):
		if body.has_method("request_reset_position"):
			body.request_reset_position(reset_position)
	if body.is_in_group("balls"):
		Manager.ball_count -= 1
		print(Manager.ball_count)
		body.queue_free()


func _on_area_3d_2_body_entered(body: Node3D) -> void:
	if body.is_in_group("cue_ball"):
		if body.has_method("request_reset_position"):
			body.request_reset_position(reset_position)
	if body.is_in_group("balls"):
		Manager.ball_count -= 1
		print(Manager.ball_count)
		body.queue_free()


func _on_area_3d_3_body_entered(body: Node3D) -> void:
	if body.is_in_group("cue_ball"):
		if body.has_method("request_reset_position"):
			body.request_reset_position(reset_position)
	if body.is_in_group("balls"):
		Manager.ball_count -= 1
		print(Manager.ball_count)
		body.queue_free()


func _on_area_3d_4_body_entered(body: Node3D) -> void:
	if body.is_in_group("cue_ball"):
		if body.has_method("request_reset_position"):
			body.request_reset_position(reset_position)
	if body.is_in_group("balls"):
		Manager.ball_count -= 1
		print(Manager.ball_count)
		body.queue_free()


func _on_area_3d_5_body_entered(body: Node3D) -> void:
	if body.is_in_group("cue_ball"):
		if body.has_method("request_reset_position"):
			body.request_reset_position(reset_position)
	if body.is_in_group("balls"):
		Manager.ball_count -= 1
		print(Manager.ball_count)
		body.queue_free()


func _on_area_3d_6_body_entered(body: Node3D) -> void:
	if body.is_in_group("cue_ball"):
		if body.has_method("request_reset_position"):
			body.request_reset_position(reset_position)
	if body.is_in_group("balls"):
		Manager.ball_count -= 1
		print(Manager.ball_count)
		body.queue_free()
