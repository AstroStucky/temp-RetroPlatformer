extends CharacterBody2D

@export var gravity := 980
@export var speed := 100.0
@export var jump_velocity := -320.0
var is_dead = false
@onready var ap: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	get_tree().paused = false

func _process(delta: float) -> void:
	if !is_dead:
		# Apply gravity
		velocity.y += gravity * delta

		# Handle jump input
		if Input.is_action_just_pressed("ui_up") and is_on_floor():
			jump()

		# Handle horizontal movement
		var direction = Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * speed
		else:
			velocity.x = 0
		check_anim()
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func jump():
	$JumpSFX.play()
	velocity.y = jump_velocity

func check_anim():
	# Flip sprite based on move direction
	if velocity.x > 0:
		sprite.scale.x = 1
	elif velocity.x < 0:
		sprite.scale.x = -1

	# Choose animation based on velocity on floor or in air
	if is_on_floor():
		if abs(velocity.x) > 0:
			ap.play("walk")
		else:
			ap.play("idle")
	else:
		if velocity.y < 0:
			ap.play("rise")
		else:
			ap.play("fall")

func die():
	is_dead = true
	ap.play("die")
	$StarParticles.emitting = true
	$DieSFX.play()

func reload():
	get_tree().reload_current_scene()

func _on_hitbox_body_entered(body: Node2D) -> void:
	print("entered")
	jump()
	body.die()
	pass # Replace with function body.
