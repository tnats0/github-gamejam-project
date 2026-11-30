extends Node2D


func _ready() -> void:
	spawn_player()


func spawn_player() -> void:
	var scene := get_tree().current_scene
	if scene == null:
		push_warning("Spawnpoint could not find the current scene.")
		return

	var player := scene.get_node_or_null("CharacterBody2D") as CharacterBody2D
	if player == null:
		push_warning("Spawnpoint could not find CharacterBody2D in the current scene.")
		return

	player.global_position = global_position
