extends CharacterBody2D

@onready var explosion = get_node_or_null("Explosion")
@onready var fire1 = $CarSprite/Fire1
@onready var fire2 = $CarSprite/Fire2
@onready var game_over = $"../HUD/GameOverPanel"
@onready var game_over_label = $"../HUD/GameOverPanel/GameOver"
@onready var lanterna = $CarSprite/Taillight

@export var hearts : Array[Node2D]

@export var horizontal_speed = 300.0
@export var vertical_speed = 200.0
@export var reverse_speed = 200.0
@export var max_tilt_angle = 15.0
@export var tilt_speed = 10.0

var target_rotation
var is_alive = true
var hp = 3
var laser_scene = preload("res://prefabs/laser.tscn")

func _physics_process(delta):
	if is_alive:
		move_car(delta)
	
	if Input.is_action_pressed("Shoot2"):
		get_node("CarGun").shoot()

func move_car(delta):
	var move_input = Vector2.ZERO
	move_input.x = Input.get_axis("Left", "Right")
	move_input.y = Input.get_axis("Up", "Down")
	
	#Movimentação Horizontal
	velocity.x = move_input.x * horizontal_speed

	#Movimentação Vertical
	if move_input.y < 0:
		velocity.y = move_input.y * vertical_speed
	elif move_input.y > 0:
		velocity.y = move_input.y * reverse_speed
	else:
		velocity.y = move_toward(velocity.y, 0, vertical_speed * delta)
	
	#Verificadores do fogo traseiro
	if Input.is_action_pressed("Up"):
		fire1.show()
		fire2.show()
		
	elif not Input.is_action_pressed("Up"):
		fire1.hide()
		fire2.hide()
	
	#Inclinação do carro
	if Input.is_action_pressed("Down"):
		target_rotation = -(move_input.x * deg_to_rad(max_tilt_angle))
		lanterna.show()
	else:
		target_rotation = move_input.x * deg_to_rad(max_tilt_angle)
		lanterna.hide()
	rotation = lerp_angle(rotation, target_rotation, tilt_speed * delta)

	move_and_slide()

func damage():
	hp -= 1
	
	for h in 3:
		if (h < hp):
			hearts[h].show()
		else:
			hearts[h].play("Hit")
			
	if hp <= 0:
		die()

func die():
	is_alive = false
	$Area2D/CollisionShape2D.queue_free()
	$CarSprite.hide()
	$CarGun.hide()
	explosion.show()
	explosion.play("Explosion")
	await get_tree().create_timer(1.5).timeout
	game_over.show()
	await get_tree().create_timer(2).timeout
	get_tree().reload_current_scene()
