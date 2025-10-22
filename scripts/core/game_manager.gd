extends Node
## Main game manager - handles game state and scene transitions
## This is an autoload singleton

enum GameState {
	MAIN_MENU,
	CHARACTER_CREATION,
	WORLD_MAP,
	TACTICAL_COMBAT,
	INVENTORY,
	ASPECT_SELECTION,
	EXPERIENCE_ALLOCATION,
	TOWN,
	CHARACTER_STATS
}

var current_state: GameState = GameState.MAIN_MENU
var character = null  # Will be Character type once created
var world = null  # Will be World type once created

# Scene paths
const SCENES = {
	"main_menu": "res://scenes/main_menu.tscn",
	"character_creation": "res://scenes/character_creation.tscn",
	"world_map": "res://scenes/world_map.tscn",
	"tactical_combat": "res://scenes/tactical_combat.tscn",
	"inventory": "res://scenes/inventory.tscn"
}

func _ready():
	print("Game Manager initialized")

func change_scene(scene_key: String):
	if scene_key in SCENES:
		get_tree().change_scene_to_file(SCENES[scene_key])
	else:
		push_error("Scene not found: " + scene_key)

func new_game(character_data):
	character = character_data
	# Create world - will need World class
	# world = World.new()
	SaveManager.save_game(character, world)
	change_scene("world_map")

func continue_game():
	var save_data = SaveManager.load_latest_save()
	if save_data:
		# Load character using Character.from_dict when available
		var Character = load("res://scripts/character/character.gd")
		if Character:
			character = Character.from_dict(save_data.get("character", {}))
		
		# Load world - will need World class
		# var World = load("res://scripts/world/world.gd")
		# if World:
		#     world = World.from_dict(save_data.get("world", {}))
		
		change_scene("world_map")
		return true
	return false

func exit_rift(experience_gained: int = 0, gold_gained: int = 0, died: bool = false):
	if character == null:
		return
	
	if died:
		var penalty = character.experience / 2
		character.experience -= penalty
		character.experience = max(0, character.experience)
		experience_gained = 0
		gold_gained = 0
	else:
		character.experience += experience_gained
		character.gold += gold_gained
	
	SaveManager.save_game(character, world)
	change_scene("world_map")
