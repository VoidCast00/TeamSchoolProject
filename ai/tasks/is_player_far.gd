@tool
extends BTCondition
## A condition ONLy answers SUCCESS, FAILURE never RUNNING 

@export var detect_distance: float = 10.0
var enemy:Enemy


func _setup() -> void:
	enemy = agent as Enemy


#limbo ai name generator
func _generate_name() -> String:
	return "IsPlayerNear (> %s m)" % detect_distance


func _tick(_delta: float) -> Status:
	var player := Global.playerRef
	if player == null:
		return FAILURE

	if player.global_position.distance_to(enemy.global_position) > detect_distance:
		return SUCCESS

	return FAILURE
