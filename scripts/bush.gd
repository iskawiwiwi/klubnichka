extends Node3D

@export var textures: Array[Texture2D]
@export var has_strawberry := false
# Сюда в инспекторе перетащи сцену самой клубники, которую надо показать
@export var inspect_scene: PackedScene 

var player_inside := false
var player_ref: CharacterBody3D = null # Ссылка на игрока

func _ready():
	# Синхронизируем видимость клубники на кусте при старте
	$"rke,ybxrf".visible = has_strawberry
	if textures.size() > 0:
		$Sprite3D.texture = textures.pick_random()

func _process(_delta):
	# Если игрок рядом, у куста ЕСТЬ клубника, нажата "E" и игрок сейчас ничего не осматривает
	if player_inside and has_strawberry and Input.is_action_just_pressed("ui_accept"):
		if player_ref and not player_ref.is_inspecting:
			interact()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_inside = true
		player_ref = body

func _on_area_3d_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false
		player_ref = null

func interact():
	has_strawberry = false
	$"rke,ybxrf".visible = false
	
	# Отдаем клубнику на осмотр игроку
	if player_ref and inspect_scene:
		player_ref.start_inspection(inspect_scene)
