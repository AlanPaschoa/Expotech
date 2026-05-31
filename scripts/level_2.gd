extends Node2D

@onready var fadein = $FadeIn
@onready var color_rect = $FadeIn/ColorRect
@onready var camera = $Camera2D

func _ready() -> void:
	camera.target_zoom = Vector2(3.0, 3.0)
	fadein.visible = true
	color_rect.color.a = 1.5
	await fadein.fade(0.0, 1.5).finished
