extends Node3D

func _input(event):
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if has_node("rke,ybxrf"):
			$"rke,ybxrf".rotate_y(-event.relative.x * 0.01)
			$"rke,ybxrf".rotate_x(-event.relative.y * 0.01)

#func _unhandled_input(event):
	#if event is InputEventMouseButton and event.pressed:
		#queue_free()
