extends Node3D

var mouse = Vector2()
const DIST = 1000
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		mouse = event.position
	if event is InputEventMouseButton:
		if event.pressed == false and event.button_index == MOUSE_BUTTON_LEFT:
			get_mouse_world_pos(get_viewport().get_mouse_position())

func get_mouse_world_pos(mouse:Vector2) -> void:
	var space = get_world_3d().direct_space_state
	var start = get_viewport().get_camera_3d().project_ray_origin(mouse)
	var end = get_viewport().get_camera_3d().project_position(mouse,DIST)
	var params = PhysicsRayQueryParameters3D.create(start, end)
	params.from = start
	params.to = end
	
	var result = space.intersect_ray(params)
	if result.is_empty() == false:
		print(result)
		var collider = result["collider"]
		if collider.has_method("interact"):
			collider.interacts()
			print(collider.name, " | script: ", collider.get_script(), " | parent: ", collider.get_parent())
			print("a interact ? ", collider.has_method("interact"))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	animation_player.play("camera")
	await  animation_player.animation_finished
	animation_player.play("camera 2")
