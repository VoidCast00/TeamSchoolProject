extends Node


var curItemName: String = ""
var playerRef:Player
var rooms:Array[Rect2i]= []
signal healthUp
signal healDown
var lastSeenPlayerPos:Vector3
var health:float = 100:
	set(newVal):
		health = clamp(newVal, 0, 100)
		if health > newVal:
			healthUp.emit()
		elif health < newVal:
			healDown.emit()
			
var generatorRooms:Array[Rect2i]= [ Rect2i(Vector2i(0,0), Vector2i(0,0)) , Rect2i(Vector2i(0,0), Vector2i(0,0)) , Rect2i(Vector2i(0,0), Vector2i(0,0))]
