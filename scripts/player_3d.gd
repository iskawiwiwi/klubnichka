extends CharacterBody3D

@export var speed: float = 5.0
@onready var sprite: AnimatedSprite3D = $AnimatedSprite3D

func _physics_process(_delta):
	var input := Vector3.ZERO

	if Input.is_action_pressed("ui_left"):
		input.x -= 1
		sprite.flip_h = true
	if Input.is_action_pressed("ui_right"):
		input.x += 1
		sprite.flip_h = false
	if Input.is_action_pressed("ui_up"):
		input.z -= 1
	if Input.is_action_pressed("ui_down"):
		input.z += 1

	input = input.normalized()

	velocity.x = input.x * speed
	velocity.z = input.z * speed
	velocity.y = 0

	move_and_slide()

	if input != Vector3.ZERO:
		if sprite.animation != "walk":
			sprite.play("walk")
	else:
		if sprite.animation != "default":
			sprite.play("default")
