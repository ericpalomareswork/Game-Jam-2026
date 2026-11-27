
extends Node2D

@export var animacion: AnimatedSprite2D
@export var niveles: Array[PackedScene] = []
@export var escena_final: PackedScene

var _nivel_actual: int = 1
var _nivel_instanciado: Node

@export var cambio_gravedad: AudioStreamPlayer2D 
@export var cambio_direccion: AudioStreamPlayer2D 
@export var win: AudioStreamPlayer2D 
@export var muerte: AudioStreamPlayer2D 


func _ready() -> void:
	print("este es el cargador de niveles")
	animacion.process_mode = Node.PROCESS_MODE_ALWAYS
	_nivel_actual = Global.nivel_seleccionado
	get_tree().paused = true
	_crear_nivel(_nivel_actual)

func cargar_siguiente_nivel():
	get_tree().paused = true

	print("pasamos al siguiente nivel")
	if Global.nivel_seleccionado >= niveles.size():
		get_tree().paused = false
		Global.juego_ganado = true
		print ("no hay mas niveles")
		get_tree().change_scene_to_packed(escena_final)
		return
	Global.avanzar_nivel()
	await get_tree().create_timer(1.5, true, false, true).timeout
	cargar_nivel(Global.nivel_seleccionado)


func cargar_nivel(numero_nivel: int):
	if numero_nivel < 1 or numero_nivel > niveles.size():
		print("El nivel no existe")
		get_tree().paused = false
		return

	get_tree().paused = true

	_nivel_actual = numero_nivel

	if _nivel_instanciado != null:
		_eliminar_nivel()

	call_deferred("_crear_nivel", _nivel_actual)


func _crear_nivel(numero_nivel: int):
	_nivel_instanciado = niveles[numero_nivel - 1].instantiate()
	add_child(_nivel_instanciado)
	var hijos := _nivel_instanciado.get_children()
	for hijo in hijos:
		if hijo.is_in_group("personajes"):
			hijo.personaje_muerto.connect(_reiniciar_nivel)
		if hijo.is_in_group("metas"):
			hijo.meta_alcanzada.connect(cargar_siguiente_nivel)
	
	get_tree().paused = true
	await get_tree().process_frame
	await get_tree().process_frame
	
	animacion.stop()
	animacion.frame = 0
	animacion.play("cuenta atras")
	
	await get_tree().create_timer(1.5, true).timeout
	
	get_tree().paused = false


func _eliminar_nivel():
	if _nivel_instanciado != null:
		_nivel_instanciado.queue_free()
		_nivel_instanciado = null


func _reiniciar_nivel():
	get_tree().paused = true

	animacion.play("cuenta atras")

	_eliminar_nivel()

	call_deferred("_crear_nivel", _nivel_actual)

func reproducir_muerte():
	muerte.play()
func reproducir_win():
	win.play()
func reproducir_cambio_gravedad():
	cambio_gravedad.play()
func reproducir_cambio_direccion():
	cambio_direccion.play()
