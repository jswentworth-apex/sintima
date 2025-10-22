extends Resource
class_name World
## World/overworld map data

@export var grid_size: int = 150
var rifts: Array = []
var towns: Array = []
var completed_rifts: Array = []

func _init():
	generate_world()

func generate_world():
	# Generate rifts and towns
	pass

func get_rift_at(x: int, y: int) -> Dictionary:
	for rift in rifts:
		if rift.x == x and rift.y == y:
			return rift
	return {}

func to_dict() -> Dictionary:
	return {
		"rifts": rifts,
		"towns": towns,
		"completed_rifts": completed_rifts
	}

static func from_dict(data: Dictionary) -> World:
	var world = World.new()
	world.rifts = data.get("rifts", [])
	world.towns = data.get("towns", [])
	world.completed_rifts = data.get("completed_rifts", [])
	return world
