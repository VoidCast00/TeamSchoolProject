extends CharacterBody3D
class_name Enemy

const SPEED = 500
const JUMP_VELOCITY = 4.5

func _ready() -> void:
	var room:Rect2i = Global.rooms.pick_random()
	global_position.z = room.position.y + room.size.y / 2
	global_position.x = room.position.x + room.size.x / 2
func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()
