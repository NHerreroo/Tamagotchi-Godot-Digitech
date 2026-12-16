extends Node2D



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.position.x -= 5
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("Huevo"):
		print("Funca")
