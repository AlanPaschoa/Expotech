extends Node2D

@onready var name_node = $CanvasLayer/PanelContainer2/MarginContainer2/VBoxContainer/NameLabel
@onready var text_node = $CanvasLayer/PanelContainer/MarginContainer/VBoxContainer/TextLabel
@onready var arrow = $CanvasLayer/Next
@onready var anim_player = $AnimationPlayer

var current_text = 0
var typing = false

var dialogue = [
	{"name": "Alavanca", "text": "* som de puxada *"},
	{"name": "Jorge", "text": "Acho que..."},
	{"name": "Jorge", "text": "Acho que deu certo, parece que desativamos o que fazia essas criaturas se moverem."},
	{"name": "Roberto", "text": "Parece que deu."},
	{"name": "Roberto", "text": "Tudo ficou tão silencioso."},
	{"name": "Jorge", "text": "..."},
	{"name": "Jorge", "text": "E agora?"},
	{"name": "Roberto", "text": "Acho que está na hora de ir para casa."},
	{"name": "Jorge", "text": "Andando?"},
	{"name": "Roberto", "text": "E você acha que aqui dá para pedir um uber?"},
	{"name": "Jorge", "text": "Ah... realmente."},
	{"name": "Rádio", "text": "..."},
	{"name": "Rádio", "text": "Podem destrancar suas portas novamente, as criaturas pararam de se mover e começaram a derreter."},
	{"name": "Rádio", "text": "Não sabemos como, mas parece que a cidade está segura de novo!"},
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
		get_tree().change_scene_to_file("res://scenes/level_13.tscn")

func next_text():
	current_text += 1
	display_text()
