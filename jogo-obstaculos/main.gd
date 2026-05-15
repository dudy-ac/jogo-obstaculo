extends Node2D

var score = 0
var lives = 3
var game_over = false

@onready var score_label = $UI/ScoreLabel
@onready var lives_label = $UI/LivesLabel
@onready var game_over_label = $UI/GameOverLabel
@onready var spawn_timer = $SpawnTimer
@onready var asteroid_scene = preload("res://asteroid.tscn")

func _ready():
	randomize()
	game_over_label.visible = false
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)

func _process(delta):
	if not game_over:
		score += 10 * delta
		score_label.text = "Score: " + str(int(score))
		lives_label.text = "Vidas: " + str(lives)
	
	if game_over and Input.is_action_just_pressed("ui_accept"):
		get_tree().reload_current_scene()

func _on_spawn_timer_timeout():
	if game_over:
		return
	var asteroid = asteroid_scene.instantiate()
	asteroid.position = Vector2(randf_range(50, 430), -20)
	add_child(asteroid)
	asteroid.hit_player.connect(_on_asteroid_hit)

func _on_asteroid_hit():
	if game_over:
		return
	lives -= 1
	lives_label.text = "Vidas: " + str(lives)
	if lives <= 0:
		game_over = true
		spawn_timer.stop()
		game_over_label.visible = true
		for child in get_children():
			if child.is_in_group("asteroids"):
				child.queue_free()
