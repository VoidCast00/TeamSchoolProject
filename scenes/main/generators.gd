extends Node3D



@onready var genTscn = preload("res://scenes/generator/generator.tscn")

func _ready() -> void:
	
	while Global.generatorRooms.is_empty():
		await get_tree().process_frame
	
	print(Global.generatorRooms)
	for room in Global.generatorRooms:
		var roomCetner:= Global.room_center(room)
		var gen : Node3D = genTscn.instantiate() 
		var light:= AreaLight3D.new()
		light.light_color = Color.ORANGE
		light.light_energy = 5 	
		add_child(light)
		add_child(gen)
		gen.global_position = roomCetner 
		gen.global_position.y = 1.1
		gen.scale = Vector3(5,5,5)
		light.global_position = roomCetner
		
