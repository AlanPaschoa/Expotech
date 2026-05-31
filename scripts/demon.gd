extends Area2D

@onready var player1 = $"../../Player"
@onready var player2 = $"../../Player2"
@onready var anim = $AnimatedSprite2D
@onready var marker_2d = $Marker2D

@export var fire_rate = 0.7
@export var damage = 1
@export var looking_range = 200
@export var shooting_range = 100

const fire_ball = preload("res://prefabs/fire_ball.tscn")

var is_alive = true
var player_near = null
var shoot_cooldown = false
var hp = 1

func _process(delta: float) -> void:
	move(delta)
	
func move(_delta):
	#Distância dos players pro monstro
	var distp1 = global_position.distance_to(player1.global_position)
	var distp2 = global_position.distance_to(player2.global_position)
	
	#Verificador de qual player é o player mais próximo do monstro
	if player1.is_alive and player2.is_alive:
		if distp1 < distp2:
			player_near = player1
		elif distp2 < distp1:
			player_near = player2
			
	elif player1.is_alive:
		player_near = player1
		
	elif player2.is_alive:
		player_near = player2
	
	#Verificador se o player está próximo pro monstro olhar para ele
	if is_alive and player_near.global_position.distance_to(global_position) <= looking_range:
		if player_near.global_position < global_position:
			anim.flip_h = false
		else:
			anim.flip_h = true
	else:
		pass
	
	#Verificador se o player está próximo pro monstro atirar nele
	if is_alive and player_near.global_position.distance_to(global_position) <= shooting_range:
		anim.play("Attack")
		shoot()
	elif is_alive:
		anim.play("Idle")
	
func shoot() -> void:
	if !shoot_cooldown:
		var new_fire_ball = fire_ball.instantiate()
		shoot_cooldown = true
		
		new_fire_ball.global_position = marker_2d.global_position
		new_fire_ball.dir = (player_near.global_position - marker_2d.global_position).normalized()
		Global.add_child(new_fire_ball)
		
		await get_tree().create_timer(fire_rate).timeout
		shoot_cooldown = false
		
func die():
	is_alive = false
	$CollisionShape2D.queue_free()
	anim.play("Death")
	await get_tree().create_timer(0.3).timeout
	queue_free()
	
func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		area.get_parent().hp -= damage
		area.get_parent().damage(global_position)
