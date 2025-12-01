extends CharacterBody3D

const SPEED = 2
# const SPEED = 10
const SENSITIVITY = 0.03

@export var _camera: Camera3D

var _current_speed = 0
var _last_move = Vector2.ZERO
var _mouse_movement_buffer = Vector2.ZERO

func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left", "right", "forward", "back")

	if input.length() > 0:
		_current_speed = fixed_lerp(_current_speed, SPEED, 16, delta)
		_last_move = input
	else:
		_current_speed = fixed_lerp(_current_speed, 0, 8, delta)

	var movement = (_camera.global_transform.basis * Vector3(_last_move.x, 0, _last_move.y)).normalized() * _current_speed

	velocity = Vector3(movement.x, velocity.y, movement.z)

	velocity += Vector3(0, -9.8, 0) * delta

	if is_on_floor():
		velocity.y = 0

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_mouse_movement_buffer += event.relative * SENSITIVITY

		_camera.rotate_x(-_mouse_movement_buffer.y)
		_camera.rotation.x = clamp(_camera.rotation.x, -90 / 180.0 * PI, 90 / 180.0 * PI)

		rotate_y(-_mouse_movement_buffer.x)

func _process(_delta: float) -> void:
	_mouse_movement_buffer = Vector2.ZERO

func fixed_lerp(a, b, decay, delta):
	return b + (a - b) * exp(-decay * delta)
