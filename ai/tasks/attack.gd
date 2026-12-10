@tool
extends BTAction



func _tick(delta: float) -> Status:
	Global.health -= 10
	print("damge NOM NOM")
	return SUCCESS
