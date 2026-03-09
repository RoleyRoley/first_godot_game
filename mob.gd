extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Get a list of all animations available - ["walk", "swim", "fly"].
	var mob_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	# Picks a random animation.
	$AnimatedSprite2D.animation = mob_types.pick_random()
	# Play chosen animation.
	$AnimatedSprite2D.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
