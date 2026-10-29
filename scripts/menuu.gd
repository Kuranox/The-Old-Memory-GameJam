extends Node3D

var mouse = Vector2()
const DIST = 1000
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer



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
