extends Node2D

signal meta_alcanzada

var activada: bool = false

func _ready():
	add_to_group("metas")
	$Area2D.body_entered.connect(_on_area_body_entered)

func _on_area_body_entered(body: Node2D):
	print("q onda")
	var audio = get_node("/root/Cargador de niveles")
	audio.reproducir_win()
	activada = true
	meta_alcanzada.emit()
