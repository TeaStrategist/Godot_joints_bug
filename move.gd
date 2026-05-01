extends RigidBody3D

func _input(_event: InputEvent) -> void:
	if _event is InputEventKey and _event.pressed:
		if _event.keycode == KEY_A:
			apply_force(Vector3(10,0,0),Vector3(0,0,0))
		if _event.keycode == KEY_D:
			apply_force(Vector3(-10,0,0),Vector3(0,0,0))
