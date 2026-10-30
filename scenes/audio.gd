extends Area3D

@onready var portes_sérure_2: StaticBody3D = $"../Portes sérure2"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	portes_sérure_2.open = false
	portes_sérure_2.close = true
