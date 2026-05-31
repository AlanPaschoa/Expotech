extends Node2D

@export var enemies: Array[PackedScene] = []
@onready var player_spawn = $PlayerSpawn
@onready var enemy_container = $Enemies
@onready var pause = $HUD/Pause/PausePanel
@onready var tutorial = $HUD/Tutorial
@onready var fadein = $FadeIn
@onready var road_timer = $LevelEnd
@onready var enemy_timer = $EnemySpawn
@onready var playercar = $PlayerCar

var player = null

func _ready() -> void:
	tutorial.show()
	player = get_tree().get_first_node_in_group("Player")
	player.global_position = player_spawn.global_position
	pause.hide()
	road_timer.start()

func _on_enemy_spawn_timeout() -> void:
	var enemy_car = enemies.pick_random().instantiate()
	enemy_car.global_position = Vector2(randi_range(399, 577), -30)
	enemy_container.add_child(enemy_car)

func _on_level_end_timeout() -> void:
	#Verificador se o player morrer depois que o timeout for ativado
	if playercar.is_alive == false:
		return
	else:
		enemy_timer.stop()
		await get_tree().create_timer(2).timeout
		if playercar.is_alive == false:
			return
		fadein.visible = true
		await fadein.fade(1.0, 1.5).finished
		get_tree().change_scene_to_file("res://scenes/level_4.tscn")
