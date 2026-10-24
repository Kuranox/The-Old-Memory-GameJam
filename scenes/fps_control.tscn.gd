extends CharacterBody3D
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D
@onready var camera_3d: Camera3D = $Head/Camera3D
@onready var timer: Timer = $Timer

var speed
var WALK_SPEED = 5.0
var SPRINT_SPEED = 8.0
var JUMP_VELOCITY = 4.5
const SENSIBILITY = 0.003

@onready var head = $Head
@onready var camera = $Head/Camera3D

var slide = false
const BOB_FREQ = 2.0
const BOB_AMP = 0.08
var t_bob = 0.0

var run = false

const BASE_FOV = 75.0
const FOV_CHANGE = 1.5

var can_sprint = true
var can_crouch = true
var crouching = false
var crouch_height = 0.5
var stand_height = 2.0

var gravity = 9.8

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
func _unhandled_input(event):
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * SENSIBILITY)
		camera.rotate_x(-event.relative.y * SENSIBILITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-70), deg_to_rad(70))
	if event is InputEventMouseButton:
		pass

func _physics_process(delta: float) -> void:
	sliding()
	crouch()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	if can_sprint == true:
		if Input.is_action_pressed("sprint"):
			speed = SPRINT_SPEED
			run = true
		else:
			speed = WALK_SPEED
			run = false
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("left", "right", "forward", "backward")
	var direction = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if is_on_floor():
		if direction:
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
		else:
			velocity.x = lerp(velocity.x, direction.x * speed, delta * 7.0)
			velocity.z = lerp(velocity.z, direction.z * speed, delta * 7.0)
	else:
		velocity.x = lerp(velocity.x, direction.x * speed, delta * 0.0)
		velocity.z = lerp(velocity.z, direction.z * speed, delta * 0.0)
		
		
	t_bob += delta * velocity.length() * float(is_on_floor())
	camera.transform.origin = _headbob(t_bob)
	
	var velocity_clamped = clamp(velocity.length(), 0.5, SPRINT_SPEED * 2)
	var target_fov = BASE_FOV + FOV_CHANGE * velocity_clamped
	camera.fov = lerp(camera.fov, target_fov, delta *  8.0)

	move_and_slide()
	
	
func _headbob(time) -> Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * BOB_FREQ) * BOB_AMP
	pos.x = cos(time * BOB_FREQ / 2) * BOB_AMP
	return pos

func crouch() -> void:
	if can_crouch == true:
		if Input.is_action_just_pressed("crouch") and is_on_floor():
			crouching = !crouching
			if crouching == true:
				collision_shape_3d.shape.height = crouch_height
				WALK_SPEED = 3.0
				SPRINT_SPEED = 3.0
				JUMP_VELOCITY = 2.0
			else:
				collision_shape_3d.shape.height = stand_height
				WALK_SPEED = 5.0
				SPRINT_SPEED = 8.0
				JUMP_VELOCITY = 4.5
				velocity.y = 2.5
				can_sprint = true
func sliding() -> void:
	if Input.is_action_pressed("forward") and run == true:
		timer.start()
		await timer.timeout
		slide = true
		can_crouch = false
		slide = false
		can_crouch = true
	if Input.is_action_just_released("forward") or run == false:
		timer.is_stopped()
		slide = false
		can_crouch = true
