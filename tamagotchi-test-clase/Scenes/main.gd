extends Node2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Energy_Label.text = str(Global.energia)
	$Money_Label.text = str(Global.dinero)
	$Food_Label.text = str(Global.hambre)
	$Happyness_label.text = str(Global.felicidad)
	$Nombre.text = str(Global.nombre)
	
	
	$Coimda1.text = str(Global.comida1)
	$Comida2.text = str(Global.comida2)


func _on_dormir_pressed() -> void:
	$ColorRect.visible = true
	await get_tree().create_timer(3).timeout
	$ColorRect.visible = false
	Global.energia += 3


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Juego.tscn")


func _on_button_2_pressed() -> void:
	pass # Replace with function body.


func _on_button_3_pressed() -> void:
	pass # Replace with function body.
