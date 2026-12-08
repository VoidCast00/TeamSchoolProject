extends CharacterBody3D
class_name Enemy

const SPEED = 500
const JUMP_VELOCITY = 4.5


func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
