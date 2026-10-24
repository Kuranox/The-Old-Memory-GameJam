extends Area3D

@onready var character_body_3d: CharacterBody3D = $"../CharacterBody3D"

func interact() -> void:
	character_body_3d.key_yellow = true
	queue_free()
