extends Area2D

@onready var lava = $Lava

var dir = Vector2(0, -1)
var speed = 35
var player1_inside = false
var player2_inside = false
var both_players_inside = false
var damage = 3

func _physics_process(delta: float) -> void:
	if player1_inside and player2_inside:
		both_players_inside = true
	
	if both_players_inside:
		move(delta)
	
	if lava.position.y == -653.0:
		dir = Vector2.ZERO
	
func move(delta):
	lava.global_position += dir * speed * delta
	lava.play("default")

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().name == "Player":
		player1_inside = true
	if area.get_parent().name == "Player2":
		player2_inside = true

func _on_lava_damage_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		area.get_parent().hp -= damage
		area.get_parent().damage(global_position, true)

func _on_area_exited(area: Area2D) -> void:
	if area.get_parent().name == "Player":
		player1_inside = false
	if area.get_parent().name == "Player2":
		player2_inside = false
