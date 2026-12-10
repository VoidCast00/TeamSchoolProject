extends CharacterBody3D
class_name Enemy


@export var music: AudioStreamPlayer3D

const SPEED = 500
const JUMP_VELOCITY = 4.5
var timer: float = 0.0

func _ready() -> void:
	var room:Rect2i = Global.rooms.pick_random()
	var center := Global.room_center(room)
	global_position.x = center.x
	global_position.z = center.z
func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()

func _process(delta: float) -> void:
	if Global.canSee == true:
		timer = 3.0
		if not music.playing:
			music.volume_linear = 1.0
			music.play()
	else:
		print(timer)
		if music.playing:
			timer -= delta
			music.volume_linear = timer / 3.0
		
			if timer <= 0.0:
				music.stop()
	
