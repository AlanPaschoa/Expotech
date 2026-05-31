extends Camera2D

@onready var player1 = $"../Player"
@onready var player2 = $"../Player2"

var target_zoom = Vector2(2.0, 2.0)

func _process(delta):
	camera_position(delta)
	
func camera_position(_delta):
	#Determina que o zoom padrão é de (2, 2)
	zoom = target_zoom
	
	#Verificadores para as posições possíveis da câmera
	if player1.is_alive and player2.is_alive:
		global_position = (player1.global_position + player2.global_position) / 2
		
	elif player1.is_alive:
		global_position = player1.global_position
		
	elif player2.is_alive:
		global_position = player2.global_position
		
	else:
		global_position = Vector2(53, 148)
