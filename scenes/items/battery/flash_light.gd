extends Node3D

# This scene is used in two places:
#  - in your hand: view_model.gd creates it when you select the flashlight
#  - on the floor: interactables.gd uses it as the pickup's model

@export var spot_light: SpotLight3D

func _ready() -> void:
	# Always start turned off
	spot_light.visible = false

func _process(_delta: float) -> void:
	if get_parent().is_in_group("interactable"):
		return
	if Input.is_action_just_pressed("light"):
		spot_light.visible = not spot_light.visible
