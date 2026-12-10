extends Node

@export var items :Array[ItemData]
@onready var itemLoad = preload("res://scenes/items/interactables.tscn")

func _ready() -> void:
	
	while Global.rooms.is_empty():
		await get_tree().process_frame
		
	for i in items:
		if i.ItemName == "Battery":
			continue
		var randomRoom = randi_range(0, Global.rooms.size() - 1)
		var positionXY = Vector2i(
			randi_range(Global.rooms[randomRoom].position.x, Global.rooms[randomRoom].end.x - 1),
			randi_range(Global.rooms[randomRoom].position.y, Global.rooms[randomRoom].end.y - 1)
			) 
		var item = itemLoad.instantiate()
		item.itemData = i
		item.position = Vector3(positionXY.x, 3, positionXY.y)
		add_child(item)
		
