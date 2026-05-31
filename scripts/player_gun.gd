extends Sprite2D

@onready var player = $".."
@onready var marker = $Marker2D

@export var fire_rate = 0.4

const laser = preload("res://prefabs/laser.tscn")

var shoot_cooldown = false

func _ready() -> void:
	rotation_degrees = 0
	position = Vector2(5, -1)
	aim_right()

func _process(delta: float) -> void:
	move(delta)

func move(_delta):
	#Arma na diagonal
	if player.looking_diagonal:
		if player.looking_right:
			position = Vector2(10, -7.5)
			rotation_degrees = 315
			aim_right()
			
		elif player.looking_left:
			position = Vector2(-10, -7.5)
			rotation_degrees = 45
			aim_left()
			
	#Arma pra cima
	elif player.looking_up:
		if player.looking_right:
			position = Vector2(-3, -10)
			rotation_degrees = 270
			aim_right()
		elif player.looking_left:
			position = Vector2(3, -10)
			rotation_degrees = 90
			aim_left()
	
	#Arma pra frente
	else:
		rotation_degrees = 0
		if player.looking_right:
			position = Vector2(5, -1)
			aim_right()
			
		elif player.looking_left:
			position = Vector2(-5, -1)
			aim_left()

func aim_left():
	flip_h = true
	marker.position = Vector2(-7, -2)

func aim_right():
	flip_h = false
	marker.position = Vector2(8, -3)

func shoot() -> void:
	if !shoot_cooldown:
		var new_laser = laser.instantiate()
		shoot_cooldown = true
		new_laser.global_position = marker.global_position
		
		if player.looking_diagonal:
			if player.looking_right:
				new_laser.dir = Vector2(1, -1).normalized()
			elif player.looking_left:
				new_laser.dir = Vector2(-1, -1).normalized()
				
		elif player.looking_up:
			new_laser.dir = Vector2(0, -1).normalized()
			
		else:
			new_laser.dir = Vector2(player.shooting_dir, 0).normalized()
		
		Global.add_child(new_laser)
		await get_tree().create_timer(fire_rate).timeout
		shoot_cooldown = false
