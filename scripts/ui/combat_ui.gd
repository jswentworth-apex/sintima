extends CanvasLayer
## Combat UI controller

@onready var hp_bar = $Panel/HPBar
@onready var mana_bar = $Panel/ManaBar
@onready var stamina_bar = $Panel/StaminaBar
@onready var turn_label = $TurnLabel
@onready var combat_log = $CombatLog/RichTextLabel

func update_stats(hp: int, max_hp: int, mana: int, max_mana: int, stamina: int, max_stamina: int):
	hp_bar.value = (float(hp) / max_hp) * 100
	mana_bar.value = (float(mana) / max_mana) * 100
	stamina_bar.value = (float(stamina) / max_stamina) * 100

func update_turn_display(turn_text: String):
	turn_label.text = turn_text

func add_log_entry(text: String):
	combat_log.append_text(text + "\n")
	combat_log.scroll_to_line(combat_log.get_line_count())
