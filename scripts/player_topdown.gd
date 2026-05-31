extends CharacterBody2D

@onready var anim_sprite = $AnimatedSprite2D

@export var Left: String = "Left"
@export var Right: String = "Right"
@export var Up: String = "Up"
@export var Down: String = "Down"

var looking_dir: String
var speed = 120
var dir = Vector2.ZERO
var is_alive = true

func _physics_process(_delta) -> void:	
	move()
	anim()

func move():
	dir = Input.get_vector(Left, Right, Up, Down)
	
	if dir != Vector2.ZERO:
		velocity = dir * speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO , speed)
	
	move_and_slide()

func anim():
	#Player Parado
	if dir == Vector2.ZERO:
		if looking_dir == "Left":
			anim_sprite.play("Idle_side")
			anim_sprite.flip_h = true
			
		elif looking_dir == "Right":
			anim_sprite.play("Idle_side")
			anim_sprite.flip_h = false
			
		elif looking_dir == "Up":
			anim_sprite.play("Idle_up")
			anim_sprite.flip_h = false
			
		elif looking_dir == "Down":
			anim_sprite.play("Idle_down")
			anim_sprite.flip_h = false
			
		elif looking_dir == "Diagonal_up_left":
			anim_sprite.play("Idle_diagonal_up")
			anim_sprite.flip_h = true
			
		elif looking_dir == "Diagonal_up_right":
			anim_sprite.play("Idle_diagonal_up")
			anim_sprite.flip_h = false
			
		elif looking_dir == "Diagonal_down_left":
			anim_sprite.play("Idle_diagonal_down")
			anim_sprite.flip_h = true
			
		elif looking_dir == "Diagonal_down_right":
			anim_sprite.play("Idle_diagonal_down")
			anim_sprite.flip_h = false
	
	#Player se movendo
	else:
		if abs(dir.x) > abs(dir.y): 
			anim_sprite.play("Walk_side")
			if dir.x < 0:
				anim_sprite.flip_h = true
				looking_dir = "Left"
			else:
				anim_sprite.flip_h = false
				looking_dir = "Right"
				
		elif dir.y < 0 and dir.x != 0:
			anim_sprite.play("Walk_diagonal_up")
			if dir.x < 0:
				anim_sprite.flip_h = true
				looking_dir = "Diagonal_up_left"
			else:
				anim_sprite.flip_h = false
				looking_dir = "Diagonal_up_right"
				
		elif dir.y > 0 and dir.x != 0:
			anim_sprite.play("Walk_diagonal_down")
			if dir.x < 0:
				anim_sprite.flip_h = true
				looking_dir = "Diagonal_down_left"
			else:
				anim_sprite.flip_h = false
				looking_dir = "Diagonal_down_right"
		
		elif dir.y > 0:
			anim_sprite.play("Walk_down")
			looking_dir = "Down"
		else:
			anim_sprite.play("Walk_up")
			looking_dir = "Up"
