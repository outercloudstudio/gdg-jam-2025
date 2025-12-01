extends CharacterBody3D

const SPEED = 2
# const SPEED = 10
const SENSITIVITY = 0.03

@export var _camera: Camera3D
@export var _step_player: AudioStreamPlayer3D

var _current_speed = 0
var _last_move = Vector2.ZERO
var _mouse_movement_buffer = Vector2.ZERO

const STEP_1 = preload("res://sfx/step-1.wav")
const STEP_2 = preload("res://sfx/step-2.wav")
const STEP_3 = preload("res://sfx/step-3.wav")
const STEP_4 = preload("res://sfx/step-4.wav")
const STEP_5 = preload("res://sfx/step-5.wav")
const STEP_6 = preload("res://sfx/step-6.wav")

const STEP_SOUNDS = [STEP_1, STEP_2, STEP_3, STEP_4, STEP_5, STEP_6]

const STEP_DELAY = 1
var _step_timer = STEP_DELAY

var _random = RandomNumberGenerator.new()

func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left", "right", "forward", "back")

	if input.length() > 0:
		_current_speed = fixed_lerp(_current_speed, SPEED, 16, delta)
		_last_move = input
	else:
		_current_speed = fixed_lerp(_current_speed, 0, 8, delta)

	var movement = (_camera.global_transform.basis * Vector3(_last_move.x, 0, _last_move.y)).normalized() * _current_speed

	if movement.length() > 0.1:
		_step_timer -= delta

		if _step_timer <= 0:
			_step_timer = STEP_DELAY

			_step_player.stream = STEP_SOUNDS[_random.randi_range(0, 5)]
			_step_player.pitch_scale = _random.randf_range(0.95, 1.05)
			_step_player.volume_linear = _random.randf_range(0.2, 0.3)
			_step_player.play()
	else:
		_step_timer = STEP_DELAY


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
