extends RigidBody2D

var can_jump = true
var jump_count = 0
var screamer_shown = false

@onready var screamer = $"../../o/AnimatedSprite2D"

func _ready():
	screamer.visible = false

func _input(event):
	if event.is_action_pressed("jump"):
		if !can_jump or screamer_shown:
			return

		can_jump = false
		jump_count += 1

		print("Подкидываний:", jump_count)

		# Показываем скример после 20-го подкидывания
		if jump_count >= 20:
			show_screamer()
			return

		var screen_height = get_viewport_rect().size.y
		var t = global_position.y / screen_height

		# У верха -300, у низа -700
		var impulse = lerp(-300.0, -700.0, t)

		print("Impulse:", impulse)
		apply_central_impulse(Vector2(0, impulse))

func _physics_process(delta):
	if !can_jump and linear_velocity.y > 0:
		can_jump = true

func show_screamer():
	screamer_shown = true
	screamer.visible = true
	screamer.play("scared")

	# Ждём окончания анимации
	await screamer.animation_finished

	# Переход на другой уровень
	get_tree().change_scene_to_file("res://scenes/oxae.tscn")
