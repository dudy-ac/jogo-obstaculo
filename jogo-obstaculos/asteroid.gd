extends Area2D

signal hit_player  # será emitido quando atingir o jogador

var speed = 200.0

func _ready():
	add_to_group("asteroids")
	speed = randf_range(150.0, 350.0)
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	position.y += speed * delta
	if position.y > 740:
		queue_free()

func _on_body_entered(body):
	if body.is_in_group("player"):
		hit_player.emit()
		queue_free()
