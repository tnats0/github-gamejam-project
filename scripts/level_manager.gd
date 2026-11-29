extends Node

const LEVELS_DIRECTORY := "res://scenes/Levels"

var levels: Array[String] = []


func _ready() -> void:
	levels = get_existing_levels()


func get_existing_levels() -> Array[String]:
	var found_levels: Array[String] = []
	var directory := DirAccess.open(LEVELS_DIRECTORY)
	if directory == null:
		push_error("Could not open levels directory: %s" % LEVELS_DIRECTORY)
		return found_levels

	directory.list_dir_begin()
	var file_name := directory.get_next()
	while not file_name.is_empty():
		if not directory.current_is_dir() and file_name.get_extension() == "tscn":
			found_levels.append("%s/%s" % [LEVELS_DIRECTORY, file_name])
		file_name = directory.get_next()
	directory.list_dir_end()

	found_levels.sort()
	return found_levels
