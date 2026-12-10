extends CharacterBody3D
class_name Enemy

const SPEED = 500
const JUMP_VELOCITY = 4.5

func _ready() -> void:
	var room:Rect2i = Global.rooms.pick_random()
	var center := Global.room_center(room)
	global_position.x = center.x
	global_position.z = center.z
func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
