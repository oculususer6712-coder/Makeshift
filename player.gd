extends XROrigin3D

@export var move_speed: float = 3.0
@export var turn_speed: float = 2.0

var left_controller: XRController3D
var right_controller: XRController3D
var camera: XRCamera3D

func _ready():
	left_controller = $LeftHand
	right_controller = $RightHand
	camera = $XRCamera3D

func _physics_process(delta):
	var input_vec = Vector2.ZERO
	if left_controller:
		input_vec = left_controller.get_vector2("primary")
	var forward = -camera.global_transform.basis.z
	forward.y = 0
	forward = forward.normalized()
	var right = camera.global_transform.basis.x
	right.y = 0
	right = right.normalized()
	var move = (forward * input_vec.y + right * input_vec.x) * move_speed * delta
	global_position += move

	if right_controller:
		var turn_input = right_controller.get_vector2("primary").x
		if abs(turn_input) > 0.5:
			rotate_y(-turn_input * turn_speed * delta)
