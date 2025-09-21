extends Node

enum GameState {INIT, DEAL_CARDS, START_ROUND, ATTACK, DEFEND, ADDITIONAL_ATTACK, RESOLVE_SUCCESS, RESOLVE_FAIL, REFILL_HANDS, END_ROUND, GAME_OVER}

@onready var state_machine: StateMachine = $StateMachine

var player_count

func _ready():
	state_machine.change_state("INIT")
	$Backgorund.modulate = Color(1,1,1,0.3)
	#Das blendet die Alpha-Eigenschaft innerhalb von 0.5 Sekunden auf 30 %.
	#var tween = create_tween()
	#tween.tween_property($TextureRect, "modulate:a", 0.3, 0.5)
	



func printHI():
	print("slm alaykum")

func _process(delta: float) -> void:
	pass
