extends CharacterBody2D


@export var gravity := 980
@export var speed := 32.0
var direction := 1
var is_dead = false
@onready var sprite: Sprite2D = $Sprite2D
@onready var ap: AnimationPlayer = $AnimationPlayer
@onready var ray: RayCast2D = %RayCast2D

func _process(delta: float) -> void:
	if !is_dead:
		# Apply gravity
		velocity.y += gravity * delta
		
		# Start idle when near edge
		if !ray.is_colliding() and direction != 0:
			direction = 0
			$Timer.start()

		# Handle horizontal movement
		if direction:
			velocity.x = direction * speed
		else:
			velocity.x = 0
		check_anim()
	move_and_slide()

func check_anim():
	# Flip sprite based on move direction
	if velocity.x > 0:
		sprite.scale.x = 1
	elif velocity.x < 0:
		sprite.scale.x = -1

	# Choose animation based on velocity
	if abs(velocity.x) > 0:
		ap.play("walk")
	else:
		ap.play("idle")

func flip():
	var new_dir = sprite.scale.x * -1
	sprite.scale.x = new_dir
	direction = new_dir

func die():
	is_dead = true
	ap.play("die")
	$StarParticles.emitting = true
	$DieSFX.play()

func _on_timer_timeout() -> void:
	flip()
	pass # Replace with function body.


func _on_hitbox_body_entered(body: Node2D) -> void:
	body.die()
	pass # Replace with function body.
