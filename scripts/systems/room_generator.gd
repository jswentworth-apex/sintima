extends Node
class_name RoomGenerator
## Generates rooms for tactical combat

var rift_rank: int
var unit_size: int

func _init(rank: int, unit: int):
	rift_rank = rank
	unit_size = unit

func generate_rooms() -> Array:
	var rooms = []
	var num_rooms = 5 + randi() % 3
	
	for i in range(num_rooms):
		var room = {
			"rect": Rect2(
				randi() % 800,
				randi() % 600,
				100 + randi() % 200,
				100 + randi() % 200
			),
			"type": "normal"
		}
		rooms.append(room)
	
	# Last room is boss room
	if rooms.size() > 0:
		rooms[-1]["type"] = "boss"
	
	return rooms
