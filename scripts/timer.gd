extends Area3D

@onready var timer: Timer = $"../Timer"
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var monstre: CharacterBody3D = $"../Monstre"


func _on_body_entered(body: Node3D) -> void:
	timer.start()


func _on_timer_timeout() -> void:
	animation_player.play("end")
	monstre.course = false
	await animation_player.animation_finished
	get_tree().change_scene_to_file("res://scenes/levelboss.tscn")
