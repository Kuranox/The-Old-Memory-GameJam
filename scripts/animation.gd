extends Area3D

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

func interact() -> void:
	animation_player.play("open")
	queue_free()
