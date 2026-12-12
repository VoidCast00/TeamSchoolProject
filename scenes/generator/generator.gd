extends Node3D
var isPlayerIn = false
var isGeneratorRunning = false
var counted = false
@export var omni_light_3d: OmniLight3D
@export var first_after: OmniLight3D
@export var second_after: OmniLight3D
@export var trird_after: OmniLight3D

func _ready() -> void:
	first_after.light_energy = 0
	second_after.light_energy = 0
	trird_after.light_energy = 0

func _process(delta: float) -> void:
	if isPlayerIn:
		if Input.is_action_just_pressed("interact") and Global.curItemName == "Canister":
			isGeneratorRunning = true
			
			first_after.light_energy = 2
			second_after.light_energy = 2
			trird_after.light_energy = 2
	if isGeneratorRunning:
		if counted == false:
			counted = true
			Global.generatorsRunning += 1

func _on_area_3d_body_entered(player: Node3D) -> void:
	isPlayerIn = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	isPlayerIn = false
