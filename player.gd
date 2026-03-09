extends Area2D
signal hit

@export var speed = 400 # How fast player moves (pixels/sec)
var screen_size # Size of game window


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO # The player's movement vector (0,0)
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	
	# Account for diagonal speed - two inputs would result in the player moving faster diagonally.
	if velocity.length() > 0:
		# Normalise speed to be consistence with a single input movement.
		velocity = velocity.normalized() * speed
		# Play player animation if moving.
		$AnimatedSprite2D.play()
	else:
		# Else, stop animation
		$AnimatedSprite2D.stop()
	
	# Checks if player is moving
	if velocity.x != 0:
		# Play walk animation
		$AnimatedSprite2D.animation = "walk"
		# Make sure sprite isn't flipped vertically.
		$AnimatedSprite2D.flip_v = false
		# Flip sprite horizontally when moving left.
		$AnimatedSprite2D.flip_h = velocity.x < 0
		
	# Checks if player is moving up or down.
	elif  velocity.y != 0:
		# Play up animation
		$AnimatedSprite2D.animation = "up"
		# Flip when moving down.
		$AnimatedSprite2D.flip_v = velocity.y > 0
		
		
	position += velocity * delta # Ensures movement stays consistent with frame rate.
	position = position.clamp(Vector2.ZERO, screen_size) # Ensures player stays within the screen

# Function for everytime enemy hits player
func _on_body_entered(_body: Node2D) -> void:
	hide() # Player disappears after hit
	hit.emit() # Sends out "hit" signal.
	$CollisionShape2D.set_deferred("disabled", true) # Disables collision shape when safe to do so.
	
# Function to reset player when starting a new game.
func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
