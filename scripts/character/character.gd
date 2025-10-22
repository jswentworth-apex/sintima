extends Resource
class_name Character
## Character data class - stores all character information

@export var name: String = ""
@export var rank: int = 0  # 0=Mortal, 1=Exemplar, etc.
@export var level: int = 1
@export var experience: int = 0

# Core Attributes
@export var strength: int = 10
@export var agility: int = 10
@export var constitution: int = 10
@export var intelligence: int = 10
@export var wisdom: int = 10
@export var charisma: int = 10

# Derived Stats
var max_hp: int = 100
var hp: int = 100
var max_mana: int = 50
var mana: int = 50
var max_stamina: int = 50
var stamina: int = 50

# Skills and Equipment
var skills: Array = []
var active_skills: Array = []
var inventory: Array = []
var gold: int = 0
var weapon = null
var armor: Array = []
var left_ring = null
var right_ring = null

# World Position
var world_x: int = 75
var world_y: int = 75

func _init():
	calculate_derived_stats()

func calculate_derived_stats():
	max_hp = 100 + (constitution * 10)
	max_mana = 50 + (intelligence * 5) + (wisdom * 5)
	max_stamina = 50 + (agility * 3) + (constitution * 2)
	
	# Ensure current values don't exceed max
	hp = min(hp, max_hp)
	mana = min(mana, max_mana)
	stamina = min(stamina, max_stamina)

func gain_experience(amount: int):
	experience += amount
	check_level_up()

func check_level_up():
	var xp_needed = level * Constants.XP_PER_LEVEL
	while experience >= xp_needed:
		level += 1
		experience -= xp_needed
		xp_needed = level * Constants.XP_PER_LEVEL

func to_dict() -> Dictionary:
	# Convert skills array to dictionary array
	var skills_data = []
	for skill in skills:
		if skill != null and skill.has_method("to_dict"):
			skills_data.append(skill.to_dict())
	
	# Convert active skills to name array
	var active_skills_data = []
	for skill in active_skills:
		if skill != null:
			active_skills_data.append(skill.name)
	
	return {
		"name": name,
		"rank": rank,
		"level": level,
		"experience": experience,
		"attributes": {
			"strength": strength,
			"agility": agility,
			"constitution": constitution,
			"intelligence": intelligence,
			"wisdom": wisdom,
			"charisma": charisma
		},
		"hp": hp,
		"mana": mana,
		"stamina": stamina,
		"gold": gold,
		"world_x": world_x,
		"world_y": world_y,
		"skills": skills_data,
		"active_skills": active_skills_data,
		"inventory": inventory
	}

static func from_dict(data: Dictionary) -> Character:
	var character = Character.new()
	character.name = data.get("name", "")
	character.rank = data.get("rank", 0)
	character.level = data.get("level", 1)
	character.experience = data.get("experience", 0)
	
	var attrs = data.get("attributes", {})
	character.strength = attrs.get("strength", 10)
	character.agility = attrs.get("agility", 10)
	character.constitution = attrs.get("constitution", 10)
	character.intelligence = attrs.get("intelligence", 10)
	character.wisdom = attrs.get("wisdom", 10)
	character.charisma = attrs.get("charisma", 10)
	
	character.calculate_derived_stats()
	character.hp = data.get("hp", character.max_hp)
	character.mana = data.get("mana", character.max_mana)
	character.stamina = data.get("stamina", character.max_stamina)
	character.gold = data.get("gold", 0)
	character.world_x = data.get("world_x", 75)
	character.world_y = data.get("world_y", 75)
	
	# TODO: Restore skills from data
	# This will be implemented when Skill class is working
	
	return character
