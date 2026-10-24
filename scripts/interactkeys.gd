extends Area3D

@onready var label: Label = $Control/Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_entered(area: Area3D) -> void:
	if Input.is_action_pressed("interact"):
		queue_free()
		label.show()
	else:
		label.hide()
