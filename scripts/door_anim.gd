extends AnimatableBody2D


func _on_event_button_pressed(body: CharacterBody2D) -> void:
	$AnimationPlayer.play("door_open")
