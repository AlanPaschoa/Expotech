extends CanvasLayer

@onready var color_rect = $ColorRect

func _ready() -> void:
	color_rect.color.a = 0.0

func fade(target: float, duration: float = 1.0):
	var tween_fade = create_tween()
	tween_fade.tween_property(color_rect, "color:a", target, duration)
	return tween_fade
