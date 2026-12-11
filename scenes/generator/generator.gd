extends Node3D
var isPlayerIn = false
var isGeneratorRunning = false
var counted = false
@export var omni_light_3d: OmniLight3D

func _process(delta: float) -> void:
	if isPlayerIn:
		if Input.is_action_just_pressed("interact") and Global.curItemName == "Canister":
			isGeneratorRunning = true
			
	if isGeneratorRunning:
		omni_light_3d.light_energy = 6
		if counted == false:
			counted = true
			Global.generatorsRunning += 1

func _on_area_3d_body_entered(player: Node3D) -> void:
	isPlayerIn = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	isPlayerIn = false
