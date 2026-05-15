extends CharacterBody2D

const SPEED = 400.0

func _ready():
	add_to_group("player")

func _physics_process(_delta):
	# Movimento horizontal apenas (teclas esquerda/direita ou A/D)
	var input_dir = Input.get_axis("ui_left", "ui_right")
	velocity = Vector2(input_dir * SPEED, 0.0)
	move_and_slide()
	
	# Limitar a nave dentro da tela (480x720)
	var viewport_size = get_viewport().get_visible_rect().size
	global_position.x = clamp(global_position.x, 30, viewport_size.x - 30)
	global_position.y = clamp(global_position.y, viewport_size.y - 80, viewport_size.y - 80)
