extends Node2D

var obstaculo = preload("res://Scenes/Obstaculo.tscn")


func _ready() -> void:
	while true:
		await get_tree().create_timer(Global.dificultad_spawn).timeout
		generador_obstaculo()


func generador_obstaculo():
	var nuevo_obstaculo = obstaculo.instantiate()
	nuevo_obstaculo.position.x = 1562.0
	nuevo_obstaculo.position.y = randi_range(429.0, 953.0)
	add_child(nuevo_obstaculo)
	
	
func _process(delta: float) -> void:
	if Global.puntos >= 5:
		Global.dificultad_vel = 20
		Global.dificultad_spawn = 1
		
		
	$Dinero.text = str(Global.dinero)
