extends Area3D

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var monstre: CharacterBody3D = $"../Monstre"

func interact() -> void:
	animation_player.play("open")
	
	await animation_player.animation_finished
	monstre.course = true
