extends CharacterBody3D

var player = null

var course = false

@onready var character_body_3d: CharacterBody3D = $"../CharacterBody3D"
@onready var camera_3d: Camera3D = $Camera3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

const SPEED = 5.5

@export var player_path : NodePath
@onready var timer: Timer = $"../Timer"
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_node(player_path)

func _process(delta: float) -> void:
	if course == true:
		run()

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func run() -> void:
	animation_player.play("course")
	velocity = Vector3.ZERO
	nav_agent.set_target_position(player.global_position)
	var next_nav_point = nav_agent.get_next_path_position()
	velocity = (next_nav_point - global_transform.origin).normalized() * SPEED
	
	look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z), Vector3.UP)
	move_and_slide()


func _on_area_3d_body_entered(body: Node3D) -> void:
	jumpscare()
	
func jumpscare() -> void:
	$AudioStreamPlayer.play()
	course = false
	camera_3d.make_current()
	animation_player.play("vraiscreamer")
	await animation_player.animation_finished
	character_body_3d.hp -= 100
	get_tree().reload_current_scene()
