extends Node
class_name UIManager

var slots := {} # Dictionary: slots[player][index] = Position2D

func _ready() -> void:
	_cache_slots()
	
func _cache_slots() -> void:
	pass
