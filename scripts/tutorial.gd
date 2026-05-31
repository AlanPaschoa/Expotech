extends Control

@onready var tutorial = $TutorialPanel
@onready var start = $TutorialPanel/Start

func _ready() -> void:
	get_tree().paused = true
	tutorial.show()
	start.grab_focus()

func _on_start_pressed():
	tutorial.hide()
	get_tree().paused = false
