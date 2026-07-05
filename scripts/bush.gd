extends Node3D

@export var textures: Array[Texture2D]
@export var has_strawberry := false
# Сюда перетащи сцену осмотра клубники в инспекторе или укажи путь
@export var inspect_scene: PackedScene 

var player_inside := false

func _ready():
	# Синхронизируем видимость клубники на кусте при старте
	$"rke,ybxrf".visible = has_strawberry
	if textures.size() > 0:
		$Sprite3D.texture = textures.pick_random()

func _process(_delta):
	# Если игрок рядом, у куста ЕСТЬ клубника и нажата кнопка "E" (ui_accept по умолчанию это Enter/Space/E, настроить можно в Input Map)
	if player_inside and has_strawberry and Input.is_action_just_pressed("ui_accept"):
		interact()

func _on_area_3d_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_inside = true

func interact():
	has_strawberry = false
	$"rke,ybxrf".visible = false
	
	# Инстанцируем и открываем сцену просмотра клубники
	if inspect_scene:
		var inspect_instance = inspect_scene.instantiate()
		# Добавляем на экран (в корень текущей сцены, чтобы не крутилась вместе с кустом)
		get_tree().current_scene.add_child(inspect_instance)
