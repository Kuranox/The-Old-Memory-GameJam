extends Area3D
@onready var labelui_2: Label = $Control/Labelui2

func _on_area_3d_2_body_entered(body: Node3D) -> void:
	labelui_2.show()
