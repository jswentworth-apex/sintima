extends Control
## Character creation screen

var character = null  # Will be Character object once created
var state: String = "name"  # name, aspect_selection, skill_selection, complete

@onready var name_input = $NameInput if has_node("NameInput") else null
@onready var aspect_list = $AspectList if has_node("AspectList") else null
@onready var skill_list = $SkillList if has_node("SkillList") else null

func _ready():
	# Load Character class and create instance
	var Character = load("res://scripts/character/character.gd")
	if Character:
		character = Character.new()
	else:
		push_error("Failed to load Character class")

func _on_name_confirmed():
	if character != null and name_input != null:
		character.name = name_input.text
		state = "aspect_selection"
		show_aspect_selection()

func show_aspect_selection():
	# TODO: Display aspects from AspectManager
	pass

func _on_aspect_selected(aspect_name: String):
	state = "skill_selection"
	show_skill_selection(aspect_name)

func show_skill_selection(aspect_name: String):
	# TODO: Display skills for selected aspect
	pass

func _on_skill_selected(skill):
	if character != null:
		character.skills.append(skill)
		character.active_skills.append(skill)
		complete_creation()

func complete_creation():
	if character != null:
		character.calculate_derived_stats()
		character.hp = character.max_hp
		character.mana = character.max_mana
		character.stamina = character.max_stamina
		GameManager.new_game(character)
