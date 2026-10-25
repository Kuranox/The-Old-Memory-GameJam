extends Area3D

@onready var character_body_3d: CharacterBody3D = $"../CharacterBody3D"
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func interact() -> void:
	audio_stream_player.play()
	character_body_3d.key_blue = true
	queue_free()
