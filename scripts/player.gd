extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var death_line = $"../DeathLine"
@onready var game_over = $"../HUD/GameOverPanel"
@onready var heart_node = $"../HUD/Heart"
@onready var pause = $"../HUD/Pause/PausePanel"

@export var Left: String = "Left"
@export var Right: String = "Right"
@export var Up: String = "Up"
@export var Down: String = "Down"
@export var Jump: String = "Jump"
@export var Shoot: String = "Shoot"
@export var Interact: String = "Interact"

@export var hearts : Array[Node2D]
@export var tombstone_scene: PackedScene = preload("res://prefabs/tombstone.tscn")

var dir
var speed = 160
var gravity = 980
var jump_velocity = -400
var extra_jumps = 1
var hp = 3
var shooting_dir = 1
var camera_max_distance
var is_alive = true
var taking_damage = false
var other_player
var already_died = false
var time_outside_floor = 0.0

var looking_up = false
var looking_diagonal = false
var looking_left = false
var looking_right = false

func _ready() -> void:
	pause.hide()
	
	#Verificador se o "outro player" existe (variável usada na distância da câmera)
	var all_players = get_tree().get_nodes_in_group("Player")
	for p in all_players:
		if p != self:
			other_player = p
	
	#Distância da câmera adaptada pro level 2
	if get_tree().current_scene.name == "Level 2":
		camera_max_distance = 310
		speed = 100
		jump_velocity = -300
	else:
		camera_max_distance = 470
		speed = 160
		jump_velocity = -400

func _physics_process(delta: float) -> void:
	if not is_alive:
		return
	
	#Verificadores que guardam o tempo do player fora do chão (em caso de rampas diagonais)
	if is_on_floor():
		time_outside_floor = 0.0
	else:
		time_outside_floor += delta
		
	fall_death()
	move(delta)
	animations()

func move(delta):
	if is_alive and not taking_damage:
		dir = Input.get_axis(Left, Right)
		if dir:
			velocity.x = dir * speed
		elif dir == 0:
			velocity.x = 0
		
	if not is_on_floor():
		velocity.y += gravity * delta
	
	#Verificadores de pulo e pulos extras, além da lógica das diagonais
	if Input.is_action_just_pressed(Jump) and is_alive and not taking_damage:
		if is_on_floor() or time_outside_floor < 0.15:
			velocity.y = jump_velocity
			time_outside_floor = 0.5
		elif extra_jumps > 0:
			velocity.y = jump_velocity
			extra_jumps -= 1
			
	if is_on_floor():
		extra_jumps = 1
	
	if Input.is_action_pressed(Up):
		looking_up = true
	
	if Input.is_action_pressed(Shoot) and is_alive and not taking_damage:
		get_node("PlayerGun").shoot()
		
	move_and_slide()
	apply_camera_limit()

func apply_camera_limit():
	if other_player == null:
		return
	
	#Verificadores que usam o "outro player" e limita o movimento ao passar do limite
	if is_alive and other_player.is_alive:
		var distance = global_position.x - other_player.global_position.x
		var distance_pos = abs(distance)
		
		if distance_pos > camera_max_distance:
			var dir_limit = sign(distance)
			global_position.x = other_player.global_position.x + (camera_max_distance * dir_limit)

func animations():
	#Verificadores dos lados que o player está olhando
	if dir > 0:
		anim.flip_h = false
		shooting_dir = 1
		looking_right = true
		looking_left = false
		
	elif dir < 0:
		anim.flip_h = true
		shooting_dir = -1
		looking_right = false
		looking_left = true
		
	var up_pressed = Input.is_action_pressed(Up)
	var is_moving = (velocity.x != 0)
	
	#Player olhando na diagonal
	if up_pressed and is_moving:
		looking_up = false
		looking_diagonal = true
	
	#Player olhando para cima
	elif up_pressed and not is_moving:
		looking_up = true
		looking_diagonal = false
	
	#Player andando ou parado
	else:
		looking_up = false
		looking_diagonal = false

	#Animações no chão
	if is_on_floor():
		if is_moving:
			if looking_diagonal:
				anim.play("Run_aiming_diagonal")
			else:
				anim.play("Run")
		else:
			if looking_up:
				anim.play("Idle_aiming_up")
			else:
				if Input.is_action_pressed(Shoot):
					anim.play("Idle_aiming")
				else:
					anim.play("Idle")
				
	#Animações no ar
	else:
		if is_moving:
			if looking_diagonal:
				anim.play("Jump_aiming_diagonal")
		elif looking_up:
			anim.play("Jump_aiming_up")
		else:
			anim.play("Jump")
		
func fall_death():
	if global_position.y >= death_line.global_position.y and is_alive:
		hp = 0
		die()

func damage(damage_source: Vector2, spike_knockback: bool = false):
	taking_damage = true
	
	#Verificador do knockback de espinhos
	if spike_knockback:
		velocity.x = 0
		velocity.y = -400
	
	else:
		var knockback_dir
		
		if damage_source.x > global_position.x:
			knockback_dir = -1
		else:
			knockback_dir = 1
		
		velocity.x = knockback_dir * 350
		velocity.y = -250
	
	#Corações mostrando o hp
	for h in 3:
		if (h < hp):
			hearts[h].show()
		else:
			hearts[h].play("Hit")
			
	if hp <= 0:
		die()
	else:
		await get_tree().create_timer(0.2).timeout
		taking_damage = false

func die():
	is_alive = false
	anim.play("Hit")
	anim.hide()
	$PointLight2D.hide()
	$CollisionShape2D.set_deferred("disabled", true)
	$Area2D/CollisionShape2D.set_deferred("disabled", true)
	velocity.y = jump_velocity + 10
	Global.life_counter -= 1
	
	if Global.life_counter > 0:
		if already_died == false:
			spawn_tombstone()
	
	else:
		game_over.show()
		heart_node.hide()
		await get_tree().create_timer(1.5).timeout
		get_tree().reload_current_scene()
		Global.life_counter = 2

func spawn_tombstone():
	if tombstone_scene:
		var tombstone = tombstone_scene.instantiate()
		tombstone.global_position = self.global_position
		tombstone.dead_player = self
		get_parent().call_deferred("add_child", tombstone)

func revive():
	is_alive = true
	hp = 2
	taking_damage = false
	Global.life_counter += 1
	anim.show()
	$PointLight2D.show()
	$CollisionShape2D.set_deferred("disabled", false)
	$Area2D/CollisionShape2D.set_deferred("disabled", false)
	update_hearts()
	already_died = true
	
func update_hearts():
	for h in range (hearts.size()):
		if h < hp:
			hearts[h].play("Idle")
		else:
			hearts[h].play("Hit")
