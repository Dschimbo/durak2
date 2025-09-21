extends BaseState

@onready var slider_playercount: HSlider = $Control/VBoxContainer/slider_playercount
@onready var start_btn: Button = $Control/VBoxContainer/start_btn
@onready var background: TextureRect = $"../../Backgorund"
@onready var control: Control = $Control




func _ready():

	pass
	# zeige UI, mit wie vielen Spielern er starten möchte (2-6)
	# wähle trumpf
	

	
func enter():
	print("now in init state")
	
	start_btn.connect(
	"pressed",
	Callable(self, "_on_start_pressed")
)


func update(delta:float): 
	pass

func exit():
	start_btn.disconnect(
	"pressed",
	Callable(self, "_on_start_pressed")
)

func _on_start_pressed():
	var count = int(slider_playercount.value)
	game.player_count = count
	control.hide()
	var tween = create_tween()
	tween.tween_property(background, "modulate:a", 1, 1)
	get_parent().change_state("DEAL_CARDS")
