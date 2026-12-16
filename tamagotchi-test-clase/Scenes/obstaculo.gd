extends Node2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.position.x -= Global.dificultad_vel
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("Huevo"):
		get_tree().change_scene_to_file("res://Scenes/GameOver.tscn")

func _ready() -> void:
	await  get_tree().create_timer(10).timeout
	Global.puntos += 1
	Global.dinero += 5
	queue_free()
