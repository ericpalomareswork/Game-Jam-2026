extends Button

@export var numero_nivel: int = 1

func _pressed():
	
	Global.nivel_seleccionado = numero_nivel
	get_tree().change_scene_to_file("res://Niveles/Cargador/cargador_de_niveles.tscn")
