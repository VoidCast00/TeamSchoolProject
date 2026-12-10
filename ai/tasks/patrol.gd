@tool
extends BTAction

## Returns RUNNING when chasing, FAILURE if there is no player
@export var SPEED :float= 500


var enemy:Enemy
var nav:NavigationAgent3D

#limbo ai name generator
func _generate_name() -> String:
	return "patrol:  %s " % SPEED


func _setup() -> void:
	enemy = agent as Enemy
	nav = enemy.get_node("NavigationAgent3D") as NavigationAgent3D



# Called every physics frame while the tree is running this task.
func _tick(delta: float) -> Status:

	var player := Global.playerRef
	if player == null:
		return FAILURE


	if( nav.is_navigation_finished()):
		#random floor cell in a random room
		var room : Rect2i = Global.rooms.pick_random()
		var target := Global.random_point_in_room(room)
		target.y = Global.playerRef.global_position.y
		nav.target_position = target
		enemy.velocity = Vector3.ZERO
		return SUCCESS
		
		

	var nextPos: = nav.get_next_path_position()
	var dir = nextPos - enemy.global_position
	dir.y = 0
	dir = dir.normalized()
	enemy.velocity.x = dir.x * SPEED * delta
	enemy.velocity.z = dir.z * SPEED * delta
	


	return RUNNING
