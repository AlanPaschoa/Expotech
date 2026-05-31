extends Area2D

@onready var panel = $Panel
@onready var anim = get_node_or_null("AnimationPlayer")
@onready var fadein = $"../FadeIn"

@export var next_level: PackedScene
@export var need_interaction = false
@export var locked = false

var player_in_range = false

func _process(_delta) -> void:
	#Verificador se o player está dentro da área (apenas para portas que pedem interação)
	if player_in_range:
		
		#Verificador de porta que os players não podem entrar
		if locked:
			pass
			
		#Verificador da interação
		elif Input.is_action_just_pressed("Interact") or Input.is_action_just_pressed("Interact2"):
			fadein.visible = true
			await fadein.fade(1.0, 1.5).finished
			get_tree().call_deferred("change_scene_to_packed", next_level)
			Global.life_counter = 2

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		#Verificador se a porta pede uma interação
		if need_interaction == true:
			player_in_range = true
			panel.show()
			if get_tree().current_scene.name == "Level 2" or get_tree().current_scene.name == "Level 9": 
				anim.play("Press_E")
		else:
			fadein.visible = true
			await fadein.fade(1.0, 1.5).finished
			get_tree().call_deferred("change_scene_to_packed", next_level)
			Global.life_counter = 2

func _on_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		if need_interaction == true:
			player_in_range = false
			panel.hide()
