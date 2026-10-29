extends Node3D

@onready var ray_cast_3d: RayCast3D = $"../RayCast3D"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var cam := $Camera3D
	var mousepos := get_viewport().get_mouse_position()
	
	
	#if ray_cast_3d.is_colliding():
	#	var target = ray_cast_3d.get_collider()
	#	target.interact()
