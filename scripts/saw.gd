extends Area2D

@onready var start_position = global_position

@export_enum("Up", "Down", "Left", "Right")
var move_dir: int

@export var speed: float = 100

@export_range(50.0, 2000.0, 2.0)
var distance: float = 10

@export var damage = 1

var dir: Vector2

func _ready() -> void:
	set_dir()
	
func _physics_process(delta: float) -> void:
	move(delta)
	
func set_dir():
	dir = Vector2()
	
	match move_dir:
		
		0:
			dir = Vector2(0, -1)
		1:
			dir = Vector2(0, 1)
		2:
			dir = Vector2(-1, 0)
		3:
			dir = Vector2(1, 0)

func move(delta):
	global_position += dir * speed * delta
	
	if global_position.distance_to(start_position) >= distance:
		dir = -dir
		start_position = global_position

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("Player"):
		area.get_parent().hp -= damage
		area.get_parent().damage(global_position)
