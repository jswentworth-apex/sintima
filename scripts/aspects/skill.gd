extends Resource
class_name Skill
## Skill definition

@export var name: String = ""
@export var aspect: String = ""
@export var level: int = 1
@export var max_level: int = 10

@export_group("Skill Type")
@export var is_active: bool = true
@export var is_aura: bool = false
@export var is_passive: bool = false

@export_group("Costs")
@export var mana_cost: int = 0
@export var stamina_cost: int = 0
@export var cooldown: int = 0
var current_cooldown: int = 0

@export_group("Effects")
@export var damage: int = 0
@export var healing: int = 0
@export var range_tiles: int = 5
@export var area_of_effect: int = 0
@export var duration: int = 0

@export_group("Targeting")
@export var target_enemy: bool = true
@export var target_self: bool = false
@export var target_ally: bool = false

func can_use(character) -> bool:
	## Check if skill can be used by given character
	## Using untyped parameter to avoid circular dependency
	if current_cooldown > 0:
		return false
	if character.mana < mana_cost:
		return false
	if character.stamina < stamina_cost:
		return false
	return true

func use(character):
	## Use the skill and pay costs
	## Using untyped parameter to avoid circular dependency
	character.mana -= mana_cost
	character.stamina -= stamina_cost
	current_cooldown = cooldown

func tick_cooldown():
	if current_cooldown > 0:
		current_cooldown -= 1

func to_dict() -> Dictionary:
	return {
		"name": name,
		"aspect": aspect,
		"level": level,
		"is_active": is_active
	}
