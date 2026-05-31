extends Node2D

@onready var name_node = $CanvasLayer/PanelContainer2/MarginContainer2/VBoxContainer/NameLabel
@onready var text_node = $CanvasLayer/PanelContainer/MarginContainer/VBoxContainer/TextLabel
@onready var arrow = $CanvasLayer/Next
@onready var anim_player = $AnimationPlayer

var current_text = 0
var typing = false

var dialogue = [
	{"name": "Rádio", "text": "ALERTA!"},
	{"name": "Rádio", "text": "Gosmas pretas não identificadas, com formatos desconhecidos, começaram a invadir a cidade"},
	{"name": "Rádio", "text": "Mantenham-se o mais longe possível, não se sabe seu nível de perigo!"},
	{"name": "Rádio", "text": "Ao que tudo indica seu surgimento começou a partir de um laboratório escondido em um castelo abandonado"},
	{"name": "Rádio", "text": "Transmissão finalizada..."},
	{"name": "Jorge", "text": "..."},
	{"name": "Jorge", "text": "E agora o que vamos fazer? Estamos expostos em um acampamento aberto"},
	{"name": "Roberto", "text": "Eu não planejei nada para esse fim de semana, o que custa se aventurar?"},
	{"name": "Jorge", "text": "Você ficou louco??"},
	{"name": "Jorge", "text": "Se aventurar pode custar nossas vidas"},
	{"name": "Roberto", "text": "Bom... O carro está logo ali"},
	{"name": "Roberto", "text": "Vou pegar nossas armas!"},
	{"name": "Jorge", "text": "Eu ainda vou me dar mal por sua causa"},
]

func _ready():
	display_text()

func _input(event):
	if event is InputEventMouseButton or event.is_action_pressed("ui_accept"):
		if event.is_pressed():
			if typing:
				skip_animation()
			elif arrow.visible:
				next_text()
				
func skip_animation():
	text_node.visible_ratio = 1.0
	typing = false

	var current_tweens = get_tree().get_processed_tweens()
	for t in current_tweens:
		t.kill()

	arrow.visible = true
	anim_player.play("next_dialogue")
	
func display_text():
	if current_text < dialogue.size():
		arrow.visible = false
		anim_player.stop() 
		
		typing = true
		name_node.text = dialogue[current_text]["name"]
		text_node.text = dialogue[current_text]["text"]
		
		text_node.visible_ratio = 0
		var tween = create_tween()
		
		tween.tween_property(text_node, "visible_ratio", 1.0, 2.0)
		tween.tween_interval(0.5)

		tween.finished.connect(func():
			typing = false
			arrow.visible = true       
			anim_player.play("next_dialogue") 
		)
	else:
		get_tree().change_scene_to_file("res://scenes/level_2.tscn")

func next_text():
	current_text += 1
	display_text()
