extends StaticBody3D

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

var levier = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if levier == 4:
		animation_player.play("final")
		await animation_player.animation_finished
		levier = 0
