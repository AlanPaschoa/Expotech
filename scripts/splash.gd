extends Node2D

func _ready():
	$AnimationPlayer.play("Splash") 
	$AnimationPlayer.animation_finished.connect(_on_animation_finished)

func _on_animation_finished(anim_name):
	if anim_name == "Splash":
		get_tree().change_scene_to_file("res://scenes/start.tscn")
