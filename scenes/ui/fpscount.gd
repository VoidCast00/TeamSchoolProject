extends Control
@export var label: Label


func _process(_delta: float) -> void:
	label.text = "FPS: " + str(Engine.get_frames_per_second())
