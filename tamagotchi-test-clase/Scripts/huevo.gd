extends Node2D

var cara1 = preload("res://Assets/Tamagotchi/Face1.png")
var cara2 = preload("res://Assets/Tamagotchi/Face2.png")
var cara3 = preload("res://Assets/Tamagotchi/Face3.png")

func _ready() -> void:
	$AnimationPlayer.play("IDLE")
	bucle_felicidad()

func _process(delta: float) -> void:
	if Global.cara == 1:
		$Egg/Face1.texture = cara1
	if Global.cara == 2:
		$Egg/Face1.texture = cara2
	if Global.cara == 3:
		$Egg/Face1.texture = cara3
		
	if Global.hambre <= 0:
		Global.hambre = 0
	if Global.felicidad <= 0:
		Global.felicidad = 0
	if Global.energia <= 0:
		Global.energia = 0

func bucle_felicidad():
	while true:
		var random = randi_range(1,3)
		await get_tree().create_timer(10).timeout
		Global.felicidad -= random
		Global.hambre -= random
		Global.energia -= random
