@tool
extends BTAction

## Returns RUNNING when chasing, FAILURE if there is no player
@export var SPEED :float= 500

## Rubber banding: speed when the player is at/below near_distance, and at/above far_distance.
@export var min_speed: float = 3.0
@export var max_speed: float = 9.0
@export var near_distance: float = 5.0
@export var far_distance: float = 30.0

var enemy:Enemy
var nav:NavigationAgent3D

#limbo ai name generator
func _generate_name() -> String:
	return "Follow Last Seen Pos speed:  %s " % SPEED


func _setup() -> void:
	enemy = agent as Enemy
	nav = enemy.get_node("NavigationAgent3D") as NavigationAgent3D



# Called every physics frame while the tree is running this task.
func _tick(delta: float) -> Status:

	var player := Global.playerRef
	if player == null:
		return FAILURE

	nav.target_position = Global.lastSeenPlayerPos
	
	if( nav.is_navigation_finished()):
		enemy.velocity = Vector3.ZERO
		return SUCCESS
		
		

	var nextPos: = nav.get_next_path_position()
	var dir = nextPos - enemy.global_position
	dir.y = 0
	dir = dir.normalized()
	enemy.look_at(Global.playerRef.global_position)
	enemy.velocity.x = dir.x * SPEED * delta
	enemy.velocity.z = dir.z * SPEED * delta
	


	return RUNNING
