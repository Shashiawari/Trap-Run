extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -530.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var dead = false
var can_move = true
# Get the gravity from the project settings
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	if dead:
		return
	# Animations
	if (velocity.x > 1 || velocity.x < -1):
		$AnimatedSprite2D.animation = "run"
	else:
		$AnimatedSprite2D.animation = "idle"

	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
		$AnimatedSprite2D.animation = "jump"
	if can_move:
		# Handle Jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		var direction = Input.get_axis("left", "right")

		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()
		 
		if direction == 1.0:
			$AnimatedSprite2D.flip_h = false
		elif direction == -1.0:
			$AnimatedSprite2D.flip_h = true

func die():
	if dead:
		return
	dead = true
	$AnimatedSprite2D.play("hit")
	await get_tree().create_timer(0.6).timeout
