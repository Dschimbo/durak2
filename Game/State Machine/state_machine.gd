extends Node

class_name StateMachine

@onready var durak: Control = $".."


var current_state: Node = null

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)
	
func change_state(state_name: String) -> void:
	if current_state:
		current_state.exit()
	
	current_state = get_node(state_name)
	current_state.game = durak
	current_state.enter()
