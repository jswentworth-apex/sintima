extends CharacterBody2D
class_name TacticalPlayer
## Player entity in tactical combat

const UNIT_SIZE = 30

var character_data = null  # Reference to Character object

var max_hp: int
var hp: int
var max_mana: int
var mana: int
var max_stamina: int
var stamina: int

@onready var sprite = $Sprite2D if has_node("Sprite2D") else null
@onready var collision = $CollisionShape2D if has_node("CollisionShape2D") else null

func _ready():
	if character_data != null:
		sync_stats()
		update_visual()

func sync_stats():
	if character_data == null:
		return
	
	max_hp = character_data.max_hp
	hp = character_data.hp
	max_mana = character_data.max_mana
	mana = character_data.mana
	max_stamina = character_data.max_stamina
	stamina = character_data.stamina

func move_to_tile(tile_pos: Vector2i):
	var world_pos = Vector2(tile_pos) * UNIT_SIZE + Vector2(UNIT_SIZE, UNIT_SIZE) / 2
	var tween = create_tween()
	tween.tween_property(self, "position", world_pos, 0.3)
	await tween.finished

func take_damage(damage: int):
	hp -= damage
	hp = max(0, hp)
	if character_data != null:
		character_data.hp = hp
	update_visual()
	
	if hp <= 0:
		die()

func heal(amount: int):
	hp += amount
	hp = min(hp, max_hp)
	if character_data != null:
		character_data.hp = hp
	update_visual()

func die():
	# Handle player death
	modulate = Color.DARK_GRAY
	print("Player died!")

func update_visual():
	# Update sprite based on HP, status effects, etc.
	if hp > 0:
		modulate = Color.WHITE
	else:
		modulate = Color.GRAY
