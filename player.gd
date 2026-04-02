class_name Player

extends Area2D

signal hit

@export var speed = 400

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

var screen_size

func _ready() -> void:
	body_entered.connect(_on_body_entered)

	screen_size = get_viewport_rect().size
	hide()

func start(pos: Vector2):
	position = pos
	show()
	collision_shape_2d.disabled = false

func _on_body_entered(_body):
	hide()
	hit.emit()
	collision_shape_2d.set_deferred("disabled", true)

func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		animated_sprite_2d.play()
	else:
		animated_sprite_2d.stop()

	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	if velocity.x != 0:
		animated_sprite_2d.animation = "walk"
		animated_sprite_2d.flip_v = false
		animated_sprite_2d.flip_h = velocity.x < 0
	else:
		animated_sprite_2d.animation = "up"
		animated_sprite_2d.flip_v = velocity.y > 0
