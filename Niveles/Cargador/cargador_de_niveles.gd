extends Node2D

@export var niveles: Array[PackedScene] = []

var _nivel_actual: int = 1
var _nivel_instanciado: Node

func _ready() -> void:
	print("este es el cargador de niveles")
	
	_nivel_actual = Global.nivel_seleccionado
	
	_crear_nivel(_nivel_actual)

func cargar_siguiente_nivel():
	print("pasamos al siguiente nivel")
	if Global.nivel_seleccionado >= niveles.size():
		return
	Global.avanzar_nivel()
	cargar_nivel(Global.nivel_seleccionado)

func cargar_nivel(numero_nivel: int):
	if numero_nivel < 1 or numero_nivel > niveles.size():
		print("El nivel no existe")
		return
	_nivel_actual = numero_nivel

	if _nivel_instanciado != null:
		_eliminar_nivel()

	_crear_nivel(_nivel_actual)

func _crear_nivel(numero_nivel: int):
	_nivel_instanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_instanciado)

	var hijos := _nivel_instanciado.get_children()

	for hijo in hijos:
		if hijo.is_in_group("personajes"):
			hijo.personaje_muerto.connect(_reiniciar_nivel)

		if hijo.is_in_group("metas"):
			hijo.meta_alcanzada.connect(cargar_siguiente_nivel)

func _eliminar_nivel():
	_nivel_instanciado.queue_free()

func _reiniciar_nivel():
	_eliminar_nivel()
	_crear_nivel.call_deferred(_nivel_actual)
