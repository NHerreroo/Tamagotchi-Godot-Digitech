extends Node2D

func _process(delta: float) -> void:
	$Precio2.text = str(Global.precio_comida2)
	$Precio1.text = str(Global.precio_comida1)
	


func _on_button_pressed() -> void:
	if Global.dinero - Global.precio_comida1 >= 0:
		Global.dinero -= Global.precio_comida1
		Global.comida1 += 1


func _on_button_2_pressed() -> void:
	if Global.dinero - Global.precio_comida2 >= 0:
		Global.dinero -= Global.precio_comida2
		Global.comida2 += 1


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main.tscn")
