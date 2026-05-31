extends Node2D

@onready var anim = $LogoINK/AnimationPlayer

var skip = false

func _ready():
	#Sinal pra quando a logo terminar de aparecer
	anim.animation_finished.connect(_on_animation_finished)

func _on_animation_finished(anim_name):
	if anim_name == "Show":
		anim.play("Blink")
		skip = true

func _input(event):
	if skip:
		if event is InputEventKey or event is InputEventJoypadButton:
			if event.pressed:
				get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
