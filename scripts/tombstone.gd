extends Area2D

@onready var panel = $Panel

var dead_player: CharacterBody2D = null
var player_in_range = false

func _process(_delta: float) -> void:
	if player_in_range:
		panel.show()
		if Input.is_action_just_pressed("Interact") or Input.is_action_just_pressed("Interact2"):
			revive_player()
	else:
		panel.hide()
		
func revive_player():
	dead_player.revive()
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player") and area.get_parent() != dead_player and area.get_parent().is_alive:
		player_in_range = true

func _on_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player") and area.get_parent() != dead_player and area.get_parent().is_alive:
		player_in_range = false
