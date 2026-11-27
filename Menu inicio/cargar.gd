extends Button


const SELECTOR_NIVELES_PATH = "res://Menu inicio/selector_de_niveles.tscn"

func _ready() -> void:
	pressed.connect(_cargar)

func _cargar():
	if Global.juego_ganado == true:
		get_tree().change_scene_to_file(SELECTOR_NIVELES_PATH)
