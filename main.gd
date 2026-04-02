extends Node

@export var mob_scene: PackedScene

@onready var player: Player = $Player
@onready var start_position: Marker2D = $StartPosition
@onready var start_timer: Timer = $StartTimer
@onready var score_timer: Timer = $ScoreTimer
@onready var mob_timer: Timer = $MobTimer
@onready var mob_spawn_location: PathFollow2D = $MobPath/MobSpawnLocation
@onready var hud: HUD = $HUD
@onready var music: AudioStreamPlayer = $Music
@onready var death_sound: AudioStreamPlayer = $DeathSound

var score: int = 0

func _ready() -> void:
	player.hit.connect(_on_player_hit)
	start_timer.timeout.connect(_on_start_timer_timeout)
	mob_timer.timeout.connect(_on_mob_timer_timeout)
	score_timer.timeout.connect(_on_score_timer_timeout)
	hud.start_game.connect(_on_hud_start_game)

func _on_player_hit():
	game_over()

func _on_start_timer_timeout():
	mob_timer.start()
	score_timer.start()

func _on_mob_timer_timeout():
	var mob: RigidBody2D = mob_scene.instantiate()
	mob_spawn_location.progress_ratio = randf()
	mob.position = mob_spawn_location.position

	var direction := mob_spawn_location.rotation + deg_to_rad(90)
	direction += randf_range(-deg_to_rad(45), deg_to_rad(45))
	mob.rotation = direction

	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	add_child(mob)


func _on_score_timer_timeout():
	score += 1
	hud.update_score(score)

func _on_hud_start_game():
	new_game()

func game_over():
	score_timer.stop()
	mob_timer.stop()
	hud.show_game_over()
	music.stop()
	death_sound.play()

func new_game():
	score = 0
	player.start(start_position.position)
	start_timer.start()
	hud.update_score(score)
	hud.show_message("Get Ready")
	get_tree().call_group("mobs", "queue_free")
	music.play()
