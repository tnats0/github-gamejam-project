extends "res://scripts/level_manager.gd"


func _on_body_entered(_body: Node2D) -> void:
	var current_scene := get_tree().current_scene
	if current_scene == null:
		push_error("Cannot advance levels because there is no current scene.")
		return

	var current_level_path := _find_level_path(current_scene)
	if current_level_path.is_empty():
		push_error("Could not find the current level in the levels list.")
		return

	var current_level_index := levels.find(current_level_path)
	if current_level_index < 0:
		push_error("Current level is not in the levels list: %s" % current_level_path)
		return

	var next_level_index := current_level_index + 1
	if next_level_index >= levels.size():
		push_warning("There is no level after %s." % current_level_path)
		return

	var next_level_path := levels[next_level_index]
	var error := get_tree().change_scene_to_file(next_level_path)
	if error != OK:
		push_error("Could not load next level '%s' (error %d)." % [next_level_path, error])


func _find_level_path(node: Node) -> String:
	if levels.has(node.scene_file_path):
		return node.scene_file_path

	for child in node.get_children():
		var child_level_path := _find_level_path(child)
		if not child_level_path.is_empty():
			return child_level_path

	return ""
