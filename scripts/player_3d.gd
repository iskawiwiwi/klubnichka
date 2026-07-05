extends CharacterBody3D

@export var speed: float = 5.0
@onready var sprite: AnimatedSprite3D = $AnimatedSprite3D

var is_inspecting := false
var current_item: Node = null # Поменяли на Node, теперь сюда залезет и 3D, и CanvasLayer
var inspect_place: Node3D = null

func _ready():
	# Ищем камеру автоматически, чтобы не зависеть от её точного имени
	var camera = find_child("Camera3D", true, false)
	if not camera:
		# Если не нашли Camera3D, ищем любую другую камеру в игроке
		for child in get_children():
			if child is Camera3D:
				camera = child
				break
	
	# Если камера есть, создаем точку осмотра сами прямо из кода!
	if camera:
		inspect_place = Node3D.new()
		inspect_place.name = "InspectPlace"
		camera.add_child(inspect_place)
		
		# БЫЛО: Vector3(0, 0, -1.5)
		# СТАЛО: Подвинули ближе к камере (поставь -0.5 или -0.3, если надо ЕЩЁ ближе)
		inspect_place.position = Vector3(0, 0, -0.2)

func _physics_process(_delta):
	if is_inspecting:
		velocity = Vector3.ZERO
		move_and_slide()
		return

	var input := Vector3.ZERO
	if Input.is_action_pressed("left"):
		input.x -= 1
		sprite.flip_h = true
	if Input.is_action_pressed("right"):
		input.x += 1
		sprite.flip_h = false
	if Input.is_action_pressed("up"):
		input.z -= 1
	if Input.is_action_pressed("down"):
		input.z += 1

	input = input.normalized()
	velocity.x = input.x * speed
	velocity.z = input.z * speed
	velocity.y = 0
	move_and_slide()

	if input != Vector3.ZERO:
		if sprite.animation != "walk": sprite.play("walk")
	else:
		if sprite.animation != "default": sprite.play("default")

func _input(event):
	if is_inspecting and current_item:
		# Если это 3D объект, автоматически крутим его мышкой
		if current_item is Node3D and event is InputEventMouseMotion:
			current_item.rotate_y(-event.relative.x * 0.005)
			current_item.rotate_x(-event.relative.y * 0.005)
		
		# По любому клику мышки закрываем осмотр
		if event is InputEventMouseButton and event.pressed:
			stop_inspection()

func start_inspection(item_scene: PackedScene):
	if not item_scene: return
	
	is_inspecting = true
	current_item = item_scene.instantiate()
	
	# Если это 3D-моделька — крепим её перед созданной точкой у камеры
	if current_item is Node3D and inspect_place:
		inspect_place.add_child(current_item)
		current_item.position = Vector3.ZERO
	else:
		# Если это CanvasLayer (2D интерфейс), просто кидаем на экран поверх всего
		get_tree().current_scene.add_child(current_item)

func stop_inspection():
	is_inspecting = false
	if current_item:
		current_item.queue_free()
		current_item = null
