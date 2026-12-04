@tool
extends BTAction

@export var target_var: StringName = &"target"
@export var speed: float = 4.0
@export var stop_distance: float = 1.5

func _generate_name() -> String:
	return "Chase " + LimboUtility.decorate_var(target_var)

func _tick(_delta: float) -> Status:
	var target: Node3D = blackboard.get_var(target_var, null)
	if not is_instance_valid(target):
		return FAILURE

	var nav: NavigationAgent3D = agent.get_node("NavigationAgent3D")
	nav.target_position = target.global_position

	# Close enough: stop
	if agent.global_position.distance_to(target.global_position) <= stop_distance:
		agent.velocity.x = 0.0
		agent.velocity.z = 0.0
		return SUCCESS

	# Walk toward the next point on the path
	var dir: Vector3 = nav.get_next_path_position() - agent.global_position
	dir.y = 0.0
	if dir.length() > 0.01:
		dir = dir.normalized()
		agent.velocity.x = dir.x * speed
		agent.velocity.z = dir.z * speed
		agent.look_at(agent.global_position + dir, Vector3.UP)

	return RUNNING
