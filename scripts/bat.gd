extends Area2D

@onready var player1 = $"../../Player"
@onready var player2 = $"../../Player2"
@onready var anim = $AnimatedSprite2D

@export var speed = 100.0
@export var damage = 1

var is_alive = true
var player_near = null
var following_player = false
var hp = 1

func _process(delta: float) -> void:
	move(delta)
	
func move(delta):
	#Distância dos players pro monstro
	var distp1 = global_position.distance_to(player1.global_position)
	var distp2 = global_position.distance_to(player2.global_position)
	
	#Verificadores de qual player é o mais próximo do monstro
	if player1.is_alive and player2.is_alive:
		if distp1 < distp2:
			player_near = player1
		elif distp2 < distp1:
			player_near = player2
			
	elif player1.is_alive:
		player_near = player1
		
	elif player2.is_alive:
		player_near = player2
	
	#Distância atual do monstro para o player mais próximo
	var current_dist = global_position.distance_to(player_near.global_position)
	
	#Verificador se o monstro está vivo e a distância dele para o player
	if is_alive and current_dist <= 200:
		following_player = true
	
	#Verificador pra caso o player estiver perto, o monstro perseguí-lo
	if following_player:
		var dir = global_position.direction_to(player_near.global_position)
		
		global_position += dir * speed * delta
		
		if dir.x < 0:
			anim.flip_h = false
		elif dir.x > 0:
			anim.flip_h = true
	
func die():
	speed = 0
	anim.play("Death")
	is_alive = false
	$CollisionShape2D.queue_free()
	await get_tree().create_timer(0.7).timeout
	queue_free()
	
func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		area.get_parent().hp -= damage
		area.get_parent().damage(global_position)
