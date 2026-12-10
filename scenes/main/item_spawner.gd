extends Node

@export var items :Array[ItemData]

@onready var itemLoad = preload("res://scenes/items/interactables.tscn")

func _ready() -> void:
	
	while Global.rooms.is_empty():
		await get_tree().process_frame
		
	for i in items:
		if i.ItemName == "Battery":
			continue
		var room: Rect2i = Global.rooms.pick_random()
		var spawnPos := Global.random_point_in_room(room)
		var item = itemLoad.instantiate()
		item.itemData = i
		add_child(item)
		# global_position only works once the item is in the game
		item.global_position = spawnPos + Vector3(0, Global.spawnHeight, 0)
		
