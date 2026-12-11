extends Node

var spawnHeight: float = 3.0

var curItemName: String = ""
var playerRef:Player
var generatorsRunning = 0
var rooms:Array[Rect2i]= []
var canSee = false
var maze: GridMap
signal healthUp
signal healDown
var lastSeenPlayerPos:Vector3
var health:float = 100:
	set(newVal):
		if health < newVal:
			healthUp.emit()
		elif health > newVal:
			healDown.emit()
		health = clamp(newVal, 0, 100)
			
	
var generatorRooms:Array[Rect2i]= [ Rect2i(Vector2i(0,0), Vector2i(0,0)) , Rect2i(Vector2i(0,0), Vector2i(0,0)) , Rect2i(Vector2i(0,0), Vector2i(0,0))]


func cell_to_world(cell: Vector2) -> Vector3: # fix the scale problem
	return maze.to_global(Vector3(cell.x, 0, cell.y))


func room_center(room: Rect2i) -> Vector3:
	return cell_to_world(Vector2(room.position) + (Vector2(room.size) / 2.0))

func room_centerMap(room: Rect2i) -> Vector2i:
	return Vector2(room.position) + (Vector2(room.size) / 2.0)

func random_point_in_room(room: Rect2i) -> Vector3:
	var cell := Vector3i(
		randi_range(room.position.x, room.end.x - 1),
		0,
		randi_range(room.position.y, room.end.y - 1))
	var local := maze.map_to_local(cell) # center of the cell
	local.y = 0 
	return maze.to_global(local)
