extends Node
## Save/Load system - autoload singleton

const SAVE_DIR = "user://saves/"

func _ready():
	# Ensure save directory exists
	DirAccess.make_dir_absolute(SAVE_DIR)

func save_game(character, world):
	## Save the game state
	## Parameters are untyped to avoid circular dependencies
	if character == null:
		push_warning("Cannot save: character is null")
		return
	
	var save_data = {
		"character": character.to_dict() if character.has_method("to_dict") else {},
		"world": world.to_dict() if world != null and world.has_method("to_dict") else {},
		"timestamp": Time.get_unix_time_from_system(),
		"version": "1.0"
	}
	
	var character_name = character.name if "name" in character else "Unknown"
	var filename = SAVE_DIR + sanitize_name(character_name) + "_save.json"
	var file = FileAccess.open(filename, FileAccess.WRITE)
	
	if file:
		file.store_line(JSON.stringify(save_data, "\t"))
		file.close()
		print("Game saved: " + filename)
	else:
		push_error("Failed to save game")

func load_game(filename: String) -> Dictionary:
	var file = FileAccess.open(filename, FileAccess.READ)
	
	if file:
		var json_string = file.get_as_text()
		file.close()
		var json = JSON.new()
		var error = json.parse(json_string)
		if error == OK:
			return json.data
		else:
			push_error("JSON parse error: " + json.get_error_message())
			return {}
	else:
		push_error("Failed to load save file: " + filename)
		return {}

func load_latest_save() -> Dictionary:
	var saves = get_save_files()
	if saves.size() > 0:
		return load_game(SAVE_DIR + saves[0])
	return {}

func get_save_files() -> Array:
	var saves = []
	var dir = DirAccess.open(SAVE_DIR)
	
	if dir:
		dir.list_dir_begin()
		var filename = dir.get_next()
		
		while filename != "":
			if filename.ends_with("_save.json"):
				saves.append(filename)
			filename = dir.get_next()
		
		dir.list_dir_end()
	
	return saves

func has_save_files() -> bool:
	return get_save_files().size() > 0

func sanitize_name(character_name: String) -> String:
	var safe_name = ""
	for i in range(character_name.length()):
		var c = character_name[i]
		if c.is_valid_identifier() or c == " " or c == "_":
			safe_name += c
	return safe_name.replace(" ", "_")
