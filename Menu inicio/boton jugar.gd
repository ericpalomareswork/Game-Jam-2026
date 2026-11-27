extends Button

@export var cargador_de_niveles: PackedScene

func _ready() -> void:
	pressed.connect(_jugar)


func _jugar():
	get_tree().change_scene_to_packed(cargador_de_niveles)
	
