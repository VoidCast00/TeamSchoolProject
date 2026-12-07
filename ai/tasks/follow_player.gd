@tool
extends BTAction
## Walks the agent toward the player using the NavigationAgent3D.
## Returns RUNNING while chasing, FAILURE if there is no player in the scene.

var enemy:Enemy
var nav:NavigationAgent3D


func _setup() -> void:
	enemy = agent as Enemy
	nav = enemy.get_node("NavigationAgent3D") as NavigationAgent3D

# Shown as the task's label in the LimboAI editor (needs @tool).
func _generate_name() -> String:
	return "FollowPlayer"


# Called every physics frame while the tree is running this task.
func _tick(delta: float) -> Status:

	var player := Global.playerRef
	if player == null:
		return FAILURE

	nav.target_position = player.global_position
	
	if( nav.is_navigation_finished()):
		enemy.velocity = Vector3.ZERO
		return SUCCESS
		
		
	var nextPos: = nav.get_next_path_position()
	var dir = nextPos - enemy.global_position
	dir.y = 0
	dir = dir.normalized()
	enemy.velocity.x = dir.x * enemy.SPEED * delta
	enemy.velocity.z = dir.z * enemy.SPEED * delta
	
	# TODO(human): turn the navigation path into movement (see enemy.gd's move_and_slide).

	return RUNNING
