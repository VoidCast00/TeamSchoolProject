extends CanvasLayer

@onready var mat: ShaderMaterial = $Vignette.material as ShaderMaterial
var tween: Tween

func _ready() -> void:
	Global.healDown.connect(on_damage)
	Global.healthUp.connect(on_heal)

func flash_vignette(color: Color, strength: float = 1.0, duration: float = 0.5) -> void:
	if tween:
		tween.kill()  
	mat.set_shader_parameter("tint", color)
	mat.set_shader_parameter("intensity", strength)
	tween = create_tween()
	tween.tween_property(mat, "shader_parameter/intensity", 0.0, duration)

func on_damage() -> void:
	flash_vignette(Color.RED, 1.0, 0.6)

func on_heal() -> void:
	flash_vignette(Color.GREEN, 0.6, 0.8)
