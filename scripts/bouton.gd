extends Control
@onready var play: Button = $VBoxContainer/Play
@onready var play_2: Button = $VBoxContainer/Play2
@onready var quitter: Button = $VBoxContainer/Quitter
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var color_rect: ColorRect = $ColorRect
@onready var paramètres: ColorRect = $"../paramètres"
@onready var quitter_2: Button = $"../paramètres/Quitter2"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play.disabled = true
	quitter.disabled = true
	play_2.disabled = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	await animation_player.animation_finished
	play.disabled = false
	quitter.disabled = false
	play_2.disabled = false


func _on_quitter_pressed() -> void:
	animation_player.play("change")
	await animation_player.animation_finished
	get_tree().quit()


func _on_play_pressed() -> void:
	animation_player.play("change")
	await animation_player.animation_finished
	get_tree().change_scene_to_file("res://scenes/level.tscn")

func _on_play_2_pressed() -> void:
	paramètres.show()


func _on_quitter_2_pressed() -> void:
	paramètres.hide()
