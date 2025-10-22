extends Node
## Aspect Manager - handles loading and managing aspects/skills
## This is an autoload singleton

var aspects: Dictionary = {}
var aura_effects: Dictionary = {}

func _ready():
	load_aspects()
	load_aura_effects()
	print("Loaded %d aspects" % aspects.size())

func load_aspects():
	# Load aspect definitions from JSON files
	var aspect_parts = [
		"res://resources/aspects/aspects_part1.json",
		"res://resources/aspects/aspects_part2.json",
		"res://resources/aspects/aspects_part3.json",
		"res://resources/aspects/aspects_part4.json",
		"res://resources/aspects/aspects_part5.json"
	]
	
	for file_path in aspect_parts:
		if FileAccess.file_exists(file_path):
			var file = FileAccess.open(file_path, FileAccess.READ)
			var json_string = file.get_as_text()
			var json = JSON.parse_string(json_string)
			
			if json:
				aspects.merge(json)
		else:
			push_warning("Aspect file not found: " + file_path)

func load_aura_effects():
	# Define aura effects
	aura_effects = {
		"fire": {
			"type": "damage_boost",
			"description": "Fire aspected damage doubled within aura",
			"effect": "fire_damage_boost",
			"multiplier": 2.0
		},
		"lightning": {
			"type": "damage",
			"description": "Electric damage to enemies",
			"effect": "damage"
		},
		"ice": {
			"type": "slow",
			"description": "Slows enemy movement",
			"effect": "movement_reduction"
		}
		# Add more as needed
	}

func get_aspect(aspect_name: String) -> Dictionary:
	return aspects.get(aspect_name, {})

func get_skill(aspect_name: String, skill_name: String) -> Dictionary:
	var aspect = get_aspect(aspect_name)
	if aspect.has("skills"):
		return aspect.skills.get(skill_name, {})
	return {}

func get_aspect_names() -> Array:
	return aspects.keys()
