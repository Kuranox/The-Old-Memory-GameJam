extends Node3D
@onready var character_body_3d: CharacterBody3D = $"../CharacterBody3D"
@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D
@onready var audio_stream_player_3d_2: AudioStreamPlayer3D = $AudioStreamPlayer3D2
@onready var audio_stream_player_3d_3: AudioStreamPlayer3D = $AudioStreamPlayer3D3

var open = false
var close = true

var nokey = false

func interact() -> void:
	if character_body_3d.key_yellow == true:
		nokey = true
		
	if character_body_3d.key_yellow == true:
		if open == false and close == true:
			$AnimationPlayer.play("ouvre")
			audio_stream_player_3d_2.play()
			await $AnimationPlayer.animation_finished
			open = true
			close = false
			character_body_3d.key_yellow = false
		elif open == true and close == false:
			$AnimationPlayer.play("ferme")
			await $AnimationPlayer.animation_finished
			audio_stream_player_3d_3.play()
			open = false
			close = true
	elif character_body_3d.key_yellow == false:
		audio_stream_player_3d_3.play()
		if open == true:
			audio_stream_player_3d_3.stop()
		
