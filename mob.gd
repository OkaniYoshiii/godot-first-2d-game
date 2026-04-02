extends RigidBody2D

func _ready() -> void:
	var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D

	visible_on_screen_notifier_2d.screen_exited.connect(_on_visible_on_screen_notifier_2d_screen_exited)

	var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
	var mob_types = Array(animated_sprite_2d.sprite_frames.get_animation_names())
	animated_sprite_2d.animation = mob_types.pick_random()
	animated_sprite_2d.play()

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
