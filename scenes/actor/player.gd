extends Area2D

@onready var animation_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")

const JUMP_VELOCITY = -200.0

const rot_speed = 300.0
var velocity: Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gravity = 500.0
	random_bird()

func random_bird() -> void:
	var animation = animation_sprite.sprite_frames.get_animation_names()
	animation_sprite.animation = animation[randi() % animation.size()]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity.y += gravity * delta
	if rotation_degrees <= 45.0 and velocity.y > 0:
		rotation_degrees += rot_speed * delta
	else:
		if rotation_degrees >= -45.0:
			rotation_degrees -= rot_speed * delta
	if Input.is_action_just_pressed("Flappy"):
		velocity.y = JUMP_VELOCITY
		animation_sprite.play()
	position += velocity * delta
		
