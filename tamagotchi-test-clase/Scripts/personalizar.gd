extends Node2D


func _on_cara_1_pressed() -> void:
	Global.cara = 1


func _on_cara_2_pressed() -> void:
	Global.cara = 2


func _on_cara_3_pressed() -> void:
	Global.cara = 3


func _on_enviar_pressed() -> void:
	Global.nombre = $LineEdit.text
	if Global.cara != 0 and Global.nombre != "": 
		get_tree().change_scene_to_file("res://Scenes/Main.tscn")
	else:
		print("NO VA")
	
