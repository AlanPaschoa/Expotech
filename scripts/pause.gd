extends Node

@onready var pause = $PausePanel
@onready var resume = $PausePanel/Buttons/Resume
@onready var hearts = $"../Heart"

func _process(_float) -> void:
	if Input.is_action_just_pressed("Pause"):
		get_tree().paused = true
		pause.show()
		resume.grab_focus()
		hearts.hide()
		
func _on_resume_pressed() -> void:
	pause.hide()
	get_tree().paused = false
	hearts.show()

func _on_menu_pressed() -> void:
	pause.hide()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/start.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
