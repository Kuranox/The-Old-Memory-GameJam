extends StaticBody3D

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var static_body_3d_2: StaticBody3D = $"../StaticBody3D2"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func interact() -> void:
	animation_player.play("levier2")
	static_body_3d_2.levier += 1
	collision_layer = false
	
