extends Resource
class_name Rift
## Rift/dungeon data

@export var x: int
@export var y: int
@export var rank: int
@export var completed: bool = false
@export var combat_type: String = "tactical"  # "tactical" or "bullet_heaven"

func to_dict() -> Dictionary:
	return {
		"x": x,
		"y": y,
		"rank": rank,
		"completed": completed,
		"combat_type": combat_type
	}
