extends Control

@onready var start = $Buttons/Start
@onready var fadein = $FadeIn
@onready var color_rect = $FadeIn/ColorRect

func _ready() -> void:
	start.grab_focus()
	fadein.visible = true
	color_rect.color.a = 1.0
	await fadein.fade(0.0, 1.5)

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/start.tscn")
