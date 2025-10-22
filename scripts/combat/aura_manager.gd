extends Node
class_name AuraManager
## Manages aura effects during combat

var combat_scene: Node

func _init(combat: Node = null):
	combat_scene = combat

func maintain_active_auras(player):
	"""Pay costs for active auras at start of turn"""
	if player == null or not player.has("character_data"):
		return
	
	var character = player.character_data
	if character == null:
		return
	
	for skill in character.active_skills:
		if skill != null and skill.is_aura and skill.is_active:
			if player.mana >= skill.mana_cost:
				player.mana -= skill.mana_cost
			else:
				skill.is_active = false

func apply_active_auras(player, enemies: Array):
	"""Apply aura effects to all valid targets"""
	if player == null or not player.has("character_data"):
		return
	
	var character = player.character_data
	if character == null:
		return
	
	for skill in character.active_skills:
		if skill != null and skill.is_aura and skill.is_active:
			apply_aura_effect(skill, player, enemies)

func apply_aura_effect(skill, player, enemies: Array):
	var aura_range = skill.range_tiles * Constants.UNIT_SIZE
	
	# Find targets in range
	var targets_in_range = []
	for enemy in enemies:
		if enemy == null:
			continue
		var distance = player.position.distance_to(enemy.position)
		if distance <= aura_range:
			targets_in_range.append(enemy)
	
	# Apply effect to all targets
	for target in targets_in_range:
		if target != null and target.has_method("take_damage"):
			if skill.damage > 0:
				target.take_damage(skill.damage)
