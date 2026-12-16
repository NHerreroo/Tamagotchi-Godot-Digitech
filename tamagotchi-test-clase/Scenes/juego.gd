extends Node2D

var obstaculo = preload("res://Scenes/Obstaculo.tscn")


func _ready() -> void:
	while true:
		generador_obstaculo()


func generador_obstaculo():
	var nuevo_obstaculo = obstaculo.instantiate()
	add_child(nuevo_obstaculo)
	
