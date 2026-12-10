extends BTCondition
var enemy:Enemy 


func _setup() -> void:
	enemy = agent as Enemy
	
	
	
func _tick(delta: float) -> Status:
	var raycast:RayCast3D = enemy.get_node("RayCast3D")
	raycast.target_position = enemy.to_local(Global.playerRef.global_position)
	if raycast.get_collider() is Player:
		Global.lastSeenPlayerPos = raycast.get_collision_point()
		Global.canSee = true
		return SUCCESS
	Global.canSee = false
	return FAILURE
	
