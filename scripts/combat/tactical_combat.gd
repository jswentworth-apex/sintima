extends Node2D
## Main tactical combat scene controller

const UNIT_SIZE = 30

var character = null  # Reference to Character object
var rift_data: Dictionary

@onready var tilemap = $TileMap if has_node("TileMap") else null
@onready var player = $TacticalPlayer if has_node("TacticalPlayer") else null
@onready var camera = $Camera2D if has_node("Camera2D") else null
@onready var combat_ui = $CanvasLayer/CombatUI if has_node("CanvasLayer/CombatUI") else null

var enemies: Array = []
var pickups: Array = []
var rooms: Array = []

var current_turn: String = "player"
var turn_number: int = 1
var player_actions_remaining: int = 0
var player_movement_remaining: int = 0
var experience_gained: int = 0
var gold_gained: int = 0

func _ready():
	character = GameManager.character
	setup_combat()

func setup_combat():
	generate_rooms()
	spawn_player()
	spawn_enemies()
	start_player_turn()

func generate_rooms():
	# TODO: Implement room generation
	pass

func spawn_player():
	if player != null:
		player.character_data = character
		player.position = Vector2(400, 300)
		if camera != null:
			camera.position = player.position

func spawn_enemies():
	# TODO: Spawn enemies based on rift difficulty
	pass

func start_player_turn():
	current_turn = "player"
	player_actions_remaining = get_player_action_points()
	player_movement_remaining = get_player_movement_points()
	
	# Apply auras
	apply_active_auras()
	
	if combat_ui != null and combat_ui.has_method("update_turn_display"):
		combat_ui.update_turn_display("Your Turn")

func get_player_action_points() -> int:
	return Constants.BASE_ACTION_POINTS

func get_player_movement_points() -> int:
	var base_movement = Constants.BASE_MOVEMENT_POINTS
	if character != null:
		return base_movement + (character.agility / 10)
	return base_movement

func apply_active_auras():
	# TODO: Implement aura system
	pass

func end_player_turn():
	current_turn = "enemy"
	start_enemy_turn()

func start_enemy_turn():
	# TODO: Implement enemy AI
	await get_tree().create_timer(1.0).timeout
	end_enemy_turn()

func end_enemy_turn():
	turn_number += 1
	start_player_turn()

func end_combat(victory: bool):
	if victory:
		GameManager.exit_rift(experience_gained, gold_gained, false)
	else:
		GameManager.exit_rift(0, 0, true)
