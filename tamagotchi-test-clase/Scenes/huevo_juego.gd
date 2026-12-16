extends Node2D

var cara1 = preload("res://Assets/Tamagotchi/Face1.png")
var cara2 = preload("res://Assets/Tamagotchi/Face2.png")
var cara3 = preload("res://Assets/Tamagotchi/Face3.png")

func _process(delta: float) -> void:
	self.position.y = lerp(self.position.y, get_global_mouse_position().y, 0.05)
	
	if Global.cara == 1:
		$Egg/Face1.texture = cara1
	if Global.cara == 2:
		$Egg/Face1.texture = cara2
	if Global.cara == 3:
		$Egg/Face1.texture = cara3
