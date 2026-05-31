extends RigidBody2D

@onready var anim = $AnimatedSprite2D

@export var min_x = 0.0
@export var max_x = 0.0
@export var speed = 100
@export var damage = 2

var hp = 4
var dir = -1

func _physics_process(delta: float) -> void:
	move(delta)
	
func move(delta):
	#Verificadores dos limites mínimo e máximo do eixo x do monstro
	if position.x <= min_x:
		position.x = min_x
		dir = 1
		anim.flip_h = false
		
	elif position.x >= max_x:
		position.x = max_x
		dir = -1
		anim.flip_h = true
	
	position.x += dir * speed * delta
	
func die():
	speed = 0
	anim.play("Death")
	$Area2d/CollisionShape2D.queue_free()
	await get_tree().create_timer(0.7).timeout
	queue_free()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		var y_delta = position.y - area.get_parent().position.y
		if (y_delta > 10):
			die()
			area.get_parent().velocity.y = -400
		else:
			area.get_parent().hp -= damage
			area.get_parent().damage(global_position)
