extends Area2D

@export var damage = 1

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		area.get_parent().hp -= damage
		area.get_parent().damage(global_position, true)
