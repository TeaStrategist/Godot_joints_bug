extends VehicleBody3D


const MAX_STEER = 0.45
const ENGINE_POWER = 130

func _physics_process(delta: float) -> void:
	steering = move_toward(steering, Input.get_axis("move_right","move_left") * MAX_STEER, delta * 2)
	engine_force = Input.get_axis("move_back","move_forward") * ENGINE_POWER
	
	
	brake = 0
	if abs(Input.get_axis("move_back","move_forward")) < 0.1 and abs(Input.get_axis("move_right","move_left")) < 0.1:
		brake = 0.75
