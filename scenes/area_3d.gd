extends Area3D
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var audio_stream_player_3d_9: AudioStreamPlayer3D = $"../AudioStreamPlayer3D9"

func _on_body_entered(body: Node3D) -> void:
	animation_player.play("lights in")
	audio_stream_player_3d_9.play()
	await animation_player.animation_finished
	queue_free()
