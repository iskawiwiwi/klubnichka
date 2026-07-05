extends Node3D

@export var bush_scene: PackedScene
@export var count := 100
@export var area_size := Vector2(50, 50)

func _ready():
	for i in range(count):
		var bush = bush_scene.instantiate()
		bush.has_strawberry = randf() > 0.6
		bush.position = Vector3(
			randf_range(-area_size.x, area_size.x),
			-1.5,
			randf_range(-area_size.y, area_size.y)
		)
		bush.get_node("Sprite3D").modulate = Color(0.0, 0.241, 0.217, 0.91)
		bush.rotation.y = randf() * TAU
		bush.scale *= randf_range(0.8, 1.2)
		add_child(bush)
