extends Area2D

@onready var label = $"../Power_Up_Label"

func _ready() -> void:
	$"../../AnimationPlayer".play("Power_Up")
	
func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		if self.name == "Fire Rate":
			Global.gun_fire_rate -= 0.05
			$Sprite2D.queue_free()
			$CollisionShape2D.queue_free()
			label.show()
			await get_tree().create_timer(3.0).timeout
			label.hide()
			queue_free()
			
		elif self.name == "Key":
			$AnimatedSprite2D.queue_free()
			$CollisionShape2D.queue_free()
			label.show()
			await get_tree().create_timer(3.0).timeout
			label.hide()
			queue_free()
