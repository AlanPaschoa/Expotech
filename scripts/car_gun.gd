extends Sprite2D

@onready var marker_2d = $Marker2D

@export var fire_rate = 0.25

const laser = preload("res://prefabs/laser.tscn")

var shoot_cooldown = false

func _process(_delta: float) -> void:
	aim()
	
func aim():
	#Mira da arma do carro
	var look_vector = Vector2.ZERO
	look_vector.x = Input.get_action_strength("Right2") - Input.get_action_strength("Left2")
	look_vector.y = Input.get_action_strength("Down2") - Input.get_action_strength("Up2")
	if look_vector.length() > 0.2:
		rotation = look_vector.angle()

func shoot() -> void:
	if !shoot_cooldown:
		var new_laser = laser.instantiate()
		shoot_cooldown = true
		new_laser.position = marker_2d.global_position
		new_laser.dir = marker_2d.global_transform.x.normalized()
		Global.add_child(new_laser)
		await get_tree().create_timer(fire_rate).timeout
		shoot_cooldown = false
