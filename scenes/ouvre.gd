extends Node3D

var open = false
var close = true

func interact() -> void:
	if open == false and close == true:
		$AnimationPlayer.play("ouvre")
		open = true
		close = false
	elif open == true and close == false:
		$AnimationPlayer.play("ferme")
		open = false
		close = true
