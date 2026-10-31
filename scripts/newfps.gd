extends CharacterBody3D

@onready var nek: Node3D = $nek
@onready var head: Node3D = $nek/Head 
@onready var standing_collision: CollisionShape3D = $standing_collision
@onready var crouching_collision: CollisionShape3D = $crouching_collision
@onready var ray_cast_3d: RayCast3D = $RayCast3D
@onready var camera_3d: Camera3D = $nek/Head/eyes/Camera3D
@onready var eyes: Node3D = $nek/Head/eyes
@onready var animation_player: AnimationPlayer = $nek/Head/eyes/AnimationPlayer
@onready var label: Label = $Label

@onready var seecast: RayCast3D = $nek/Head/eyes/Camera3D/seecast
@onready var labelui: Label = $Control/Labelui


var rerun = 70
var stamina = 100

var hp = 100

var walking = false
var sprinting = false
var crouching = false
var free_look = false
var sliding = false

var key_blue = false
var key_red = false
var key_yellow = false




#power
var double_jump = false

const head_bobbing_sprinting_speed = 22.0
const head_bobbing_walking_speed = 14.0
const head_bobbing_crouching_speed = 10.0

const head_bobbing_crouching_intensity = 0.05
const head_bobbing_sprinting_intensity = 0.2
const head_bobbing_walking_intensity = 0.1

var head_bobbing_vector = Vector2.ZERO
var head_bobbing_index = 0.0
var head_bobbing_current_intensity = 0.0

var current_speed = 0.0

const walking_speed = 5.0
const sprinting_speed = 10.0
const crouching_speed = 2.0
const sprinting_crouch_speed = 2.8

var air_speed = walking_speed
var air_speed_run = sprinting_speed
var air_speed_run_crouch = sprinting_crouch_speed
var air_speed_crouch = crouching_speed

var slide_timer = 0.0
var slide_timer_max = 1.3
var slider_vector = Vector2.ZERO
var slide_speed = 10.0
var sprint_max = false

var jump = true

var lampe = false

const sensibility = 0.2

const JUMP_VELOCITY = 4.0

var camm = true

var crouching_depth = -0.5

var freelook_tilt_am = 8
var lerp_speed = 7.0
var speed_lerp_speed = 3.0
var direction = Vector3.ZERO

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	camera_3d.make_current()

func _input(event: InputEvent) -> void:
	if camm == true:
		if event is InputEventMouseMotion:
			if free_look == true:
				nek.rotate_y(deg_to_rad(-event.relative.x * sensibility))
				nek.rotation.y = clamp(nek.rotation.y,deg_to_rad(-130),deg_to_rad(130))
			else:
				rotate_y(deg_to_rad(-event.relative.x * sensibility))
			head.rotate_x(deg_to_rad(-event.relative.y * sensibility))
			head.rotation.x = clamp(head.rotation.x,deg_to_rad(-89),deg_to_rad(99))
	else:
		pass


func _physics_process(delta: float) -> void:
	if seecast.is_colliding():
		labelui.show()
		var target = seecast.get_collider()
		if Input.is_action_just_pressed("interact"):
			target.interact()
	else:
		labelui.hide()

	
	
	if hp == 0 or hp <= 0:
		current_speed = 0
		if current_speed >= 0:
			current_speed = 0
	else:
		pass
	
	
	if current_speed == sprinting_speed:
		sprint_max = true
	else:
		sprint_max = false
	
	if crouching:
		if current_speed == sprinting_speed or current_speed >= sprinting_speed:
			current_speed = sprinting
	
	
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	
	if sliding:
		input_dir != Vector2.ZERO
		if sprinting == true:
			sprinting = false
	
	if hp == 0 or hp <= 0:
		input_dir = Vector2.ZERO
		camm = false
		animation_player.play("camscreamer")


	if Input.is_action_pressed("crouch") or ray_cast_3d.is_colliding() and is_on_floor():
		standing_collision.disabled = true
		crouching_collision.disabled = false

		current_speed = lerp(current_speed,crouching_speed,delta*lerp_speed)
		head.position.y = lerp(head.position.y, crouching_depth,delta*lerp_speed)
		
		if sliding:
			if Input.is_action_just_pressed("crouch") and is_on_floor():
				sliding = false
		
		
		if sprint_max && input_dir != Vector2.ZERO:
			sliding = true
			slide_timer = slide_timer_max
			slider_vector = input_dir
			free_look = true
			crouching = false
			print("slides begins")
		
		walking = false
		sprinting = false
		crouching = true

	elif !ray_cast_3d.is_colliding():
		standing_collision.disabled = false
		crouching_collision.disabled = true
		head.position.y = lerp(head.position.y,0.0,delta*lerp_speed)
		current_speed = walking_speed
		
	else:
		sliding = false
	
	if Input.is_action_pressed("sprint") and is_on_floor():
		if stamina == 100 or stamina >= 3:
			sprinting = true
			if sprinting == true:
				stamina -= 0.9
				current_speed = sprinting_speed
		if stamina == 3 or stamina <= 3:
			current_speed = walking_speed
		if input_dir == Vector2.ZERO:
			stamina += 1.8
			if stamina >= 100:
				stamina = 100
	else:
		sprinting = false
		stamina += 0.9
		if stamina >= 100:
			stamina = 100
	if crouching:
		current_speed = crouching_speed
		walking = false
		sprinting = true
		crouching = false
	else:
		current_speed = lerp(current_speed,walking_speed,delta*lerp_speed)
		walking = true
		sprinting = false
		crouching = false


	if Input.is_action_pressed("free_look") or sliding:
		free_look = true
		if sliding:
			eyes.rotation.z = lerp(eyes.rotation.z,-deg_to_rad(7.0),delta * lerp_speed)
		else:
			eyes.rotation.z = -deg_to_rad(nek.rotation.y * freelook_tilt_am)
	else:
		free_look = false
		nek.rotation.y = lerp(nek.rotation.y,0.0,delta*lerp_speed)
		eyes.rotation.z = lerp(eyes.rotation.y,0.0,delta*lerp_speed)
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if sliding:
		current_speed = slide_timer
		slide_timer -= delta
		if current_speed == 0 or current_speed <= 0 :
			sliding = false
			free_look = false
			print("slides end")
	
	if sprinting:
		head_bobbing_current_intensity = head_bobbing_sprinting_intensity
		head_bobbing_index += head_bobbing_sprinting_speed * delta
	elif walking:
		head_bobbing_current_intensity = head_bobbing_walking_intensity
		head_bobbing_index += head_bobbing_walking_speed * delta
	elif crouching:
		head_bobbing_current_intensity = head_bobbing_crouching_intensity
		head_bobbing_index += head_bobbing_crouching_speed * delta
		
	if is_on_floor() && !sliding && input_dir != Vector2.ZERO:
		head_bobbing_vector.y = sin(head_bobbing_index)
		head_bobbing_vector.x = sin(head_bobbing_index/2)+0.5
		
		eyes.position.y = lerp(eyes.position.y,head_bobbing_vector.y*(head_bobbing_current_intensity/2.0 ),delta * lerp_speed)
		eyes.position.x = lerp(eyes.position.x,head_bobbing_vector.x*(head_bobbing_current_intensity ),delta * lerp_speed)
	else:
		eyes.position.y = lerp(eyes.position.y,head_bobbing_vector.y*0.0,delta * lerp_speed)
		eyes.position.x = lerp(eyes.position.x,head_bobbing_vector.x*0.0,delta * lerp_speed)
		
		
	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		double_jump = true
		velocity.y = JUMP_VELOCITY
		sliding = false
		
		


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if is_on_floor():
		direction = lerp(direction,(transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized(),delta * lerp_speed)
	else:
		if input_dir != Vector2.ZERO:
			direction = lerp(direction,(transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized(),delta * speed_lerp_speed)
	
	if sliding:
		direction = (transform.basis * Vector3(slider_vector.x,0,slider_vector.y)).normalized()
		current_speed = (slide_timer +0.1) * slide_speed

	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed

	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
	move_and_slide()

func death() -> void:
	current_speed = 0
	if current_speed >= 0:
		current_speed = 0

func lampee() -> void:
	if lampe == true:
		animation_player.play("lampe")
		$"nek/Head/eyes/Camera3D/Lampe cristal".show()
	else:
		lampe = false


func _on_timer_timeout() -> void:
	pass # Replace with function body.
