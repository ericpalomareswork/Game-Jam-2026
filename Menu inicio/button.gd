extends Button


const MENU_PRINCIPAL_PATH = "res://Menu inicio/menu_principal.tscn"

func _ready() -> void:
	pressed.connect(_cargar)

func _cargar():
	get_tree().change_scene_to_file(MENU_PRINCIPAL_PATH)
