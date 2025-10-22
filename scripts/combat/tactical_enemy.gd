extends CharacterBody2D
class_name TacticalEnemy
## Enemy entity in tactical combat

const UNIT_SIZE = 30

@export var enemy_name: String = "Enemy"
@export var max_hp: int = 50
@export var hp: int = 50
@export var attack_damage: int = 10
@export var movement_range: int = 4
@export var exp_reward: int = 10

var is_boss: bool = false

func _ready():
	update_visual()

func take_damage(damage: int):
	hp -= damage
	hp = max(0, hp)
	update_visual()
	
	if hp <= 0:
		die()

func die():
	# Drop experience, items, etc.
	queue_free()

func update_visual():
	modulate = Color.RED if hp > 0 else Color.DARK_GRAY

func get_move_targets(player_pos: Vector2) -> Array:
	# AI logic to determine movement
	return []
