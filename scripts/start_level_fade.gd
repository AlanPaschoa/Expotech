extends Node2D

@onready var fadein = $FadeIn
@onready var color_rect = $FadeIn/ColorRect

func _ready() -> void:
	fadein.visible = true
	color_rect.color.a = 1.5
	await fadein.fade(0.0, 1.5).finished
