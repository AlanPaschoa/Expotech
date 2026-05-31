extends CharacterBody2D

@export var damage = 1

var speed = 150
var dir = Vector2.ZERO

func _ready() -> void:
	if dir != Vector2.ZERO:
		rotation = dir.angle()

func _physics_process(_delta: float) -> void:
	velocity = dir * speed
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		queue_free()
		area.get_parent().hp -= damage
		area.get_parent().damage(global_position)


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
