extends Area3D

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var monstre: CharacterBody3D = $"../Monstre"
@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"

func interact() -> void:
	animation_player.play("open")
	await animation_player.animation_finished
	audio_stream_player.play()
	monstre.course = true
