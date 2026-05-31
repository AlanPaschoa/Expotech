extends CharacterBody2D

@onready var anim = $AnimatedSprite2D

var speed = 800
var dir: Vector2

func _ready() -> void:
	if get_tree().current_scene.name == "Level 3" or get_tree().current_scene.name == "Level 4":
		scale = Vector2(1, 1)
	else:
		scale = Vector2(0.3, 0.3)
	rotation = dir.angle()

func _physics_process(_delta: float) -> void:
	velocity = dir * speed
	move_and_slide()
	
func bullet_anim():
	dir = Vector2.ZERO
	anim.play("Hit")
	await get_tree().create_timer(0.6).timeout
	queue_free()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Enemy"):
		bullet_anim()
		area.get_parent().hp -= 1
		area.get_parent().anim.play("Hit")
		await get_tree().create_timer(0.2).timeout
		area.get_parent().anim.play("Move")
		if area.get_parent().hp == 0:
			area.get_parent().die()
			
	elif area.is_in_group("Enemy"):
		$Area2D/CollisionShape2D.queue_free()
		area.hp -= 1
		bullet_anim()
		if area.hp == 0:
			area.die()

func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
