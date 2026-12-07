@tool
extends BTAction
## Walks the agent toward the player using the NavigationAgent3D.
## Returns RUNNING while chasing, FAILURE if there is no player in the scene.

@export var speed: float = 3.0


# Shown as the task's label in the LimboAI editor (needs @tool).
func _generate_name() -> String:
	return "FollowPlayer"


# Called every physics frame while the tree is running this task.
func _tick(_delta: float) -> Status:
	# 1. Find the player (works because Player is in the "player" group).
	var player := agent.get_tree().get_first_node_in_group("player") as Node3D
	if player == null:
		return FAILURE

	# 2. Tell the navigation agent where we want to go.
	var nav: NavigationAgent3D = agent.get_node("NavigationAgent3D")
	nav.target_position = player.global_position

	# TODO(human): turn the navigation path into movement (see enemy.gd's move_and_slide).

	return RUNNING
