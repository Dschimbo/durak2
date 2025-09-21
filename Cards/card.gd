extends Area2D

signal clicked(card)

@export var spritesheet: Texture2D
@export var card_back_texture: Texture2D

const CARD_WIDTH = 512
const CARD_HEIGHT = 724

var card_data: CardData
var is_face_up = true

func set_card_data(data: CardData):
	self.card_data = data
	show_front()
	
func show_front():
	if not spritesheet or not card_data:
		return
	
	is_face_up = true
	var atlas = AtlasTexture.new()
	atlas.atlas = spritesheet
	
	var region_x = card_data.rank * CARD_WIDTH
	var region_y = card_data.suit * CARD_HEIGHT
	
	atlas.region = Rect2(region_x, region_y, CARD_WIDTH, CARD_HEIGHT)
	
	$CardSprite.texture = atlas

func show_back():
	is_face_up = false
	$CardSprite.texture = card_back_texture

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		emit_signal("clicked", self)
