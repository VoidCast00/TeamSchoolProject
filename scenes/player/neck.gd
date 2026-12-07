extends Node3D
@export var camera_3d: Camera3D

func _ready() -> void:
	
	camera_3d.rotation_degrees = Vector3(0,0,0)
	camera_3d.position = Vector3(0,0.6,-0.2)

var cameraView = 1
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("camera"):
		cameraView += 1
		if cameraView > 3:
			cameraView = 1
		if cameraView == 1:
			camera_3d.rotation_degrees = Vector3(0,0,0)
			camera_3d.position = Vector3(0,0.6,-0.2)
		if cameraView == 2:
			camera_3d.rotation_degrees = Vector3(0,0,0)
			camera_3d.position = Vector3(0,2,3)
		if cameraView == 3:
			camera_3d.rotation_degrees = Vector3(180,0,180)
			camera_3d.position = Vector3(0,2,-3)
		
