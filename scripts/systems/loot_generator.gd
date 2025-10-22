extends Node
class_name LootGenerator
## Generates loot drops for enemies

var rift_rank: int

func _init(rank: int):
	rift_rank = rank

func generate_enemy_loot() -> Array:
	var loot = []
	
	# Random chance for item drops
	if randf() < 0.3:  # 30% chance
		loot.append(generate_random_item())
	
	return loot

func generate_random_item() -> Dictionary:
	return {
		"name": "Random Item",
		"type": "consumable",
		"value": 10
	}

func generate_boss_loot() -> Array:
	var loot = []
	
	# Bosses always drop items
	loot.append(generate_random_item())
	
	# Chance for aspect orb
	if randf() < 0.5:
		loot.append(generate_aspect_orb())
	
	return loot

func generate_aspect_orb() -> Dictionary:
	return {
		"name": "Aspect Orb",
		"type": "aspect_orb"
	}
