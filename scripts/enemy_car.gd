extends Area2D

@export var speed = 200

var hp = 1

func _physics_process(delta):
	global_position.y += speed * delta

func die():
	if hp == 0:
		$AnimatedSprite2D.hide()
		$Explosion.show()
		$Explosion.play("Explosion")
		$CollisionShape2D.queue_free()
		await get_tree().create_timer(0.5).timeout
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		area.get_parent().damage()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
