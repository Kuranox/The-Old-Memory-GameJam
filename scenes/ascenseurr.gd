extends Area3D
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

func _on_body_entered(body: Node3D) -> void:
	animation_player.play("ascenseur")
	queue_free()
