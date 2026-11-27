extends CharacterBody2D

signal personaje_muerto

var _muerto: bool

@export var animacion: AnimatedSprite2D
@export var velocidad: float = 200.0
@export var gravedad: float = 1000.0
@export var cooldown_pared: float = 0.2
@export var cooldown_cambio: float = 1

@export var material_personaje_rojo: ShaderMaterial

@export var area_2d: Area2D

var direccion: int = 1
var gravedad_invertida: bool = false

var puede_cambiar_direccion: bool = true


func _ready():
	add_to_group("personajes")
	area_2d.body_entered.connect(_on_area_2d_body_entered)
func _physics_process(delta):

	if _muerto:
		return
	
	if Input.is_action_just_pressed("Cambiar_direccion") and puede_cambiar_direccion:
		direccion *= -1
		var audio = get_node("/root/Cargador de niveles")
		audio.reproducir_cambio_direccion()
		_cooldown_direccion()

	if Input.is_action_just_pressed("Cambiar_gravedad") and (is_on_floor() or is_on_ceiling()):
		gravedad_invertida = !gravedad_invertida
		var audio = get_node("/root/Cargador de niveles")
		audio.reproducir_cambio_gravedad()
		velocity.y = 0

	
	if gravedad_invertida:
		up_direction = Vector2.DOWN
		animacion.flip_v = true
		
	else:
		up_direction = Vector2.UP
		animacion.flip_v = false
		

	var sentido = -1 if gravedad_invertida else 1
	velocity.y += gravedad * sentido * delta

	
	velocity.x = velocidad * direccion

	if !is_on_floor():
		animacion.play("Salto")
	elif velocity.x != 0:
		animacion.play("Correr")
	
	
	if velocity.x <= 0:
		animacion.flip_h = true
	elif velocity.x >= 0:
		animacion.flip_h = false
	

	move_and_slide()

	
	if is_on_wall():
		direccion *= -1
		await get_tree().create_timer(cooldown_pared).timeout

func _on_area_2d_body_entered(body: Node2D) -> void:
	print("death")
	var audio = get_node("/root/Cargador de niveles")
	audio.reproducir_muerte()
	_muerto = true
	animacion.stop()
	animacion.material = material_personaje_rojo
	
	await get_tree().create_timer(0.5).timeout
	personaje_muerto.emit()

func _cooldown_direccion():
	puede_cambiar_direccion = false
	await get_tree().create_timer(0.3).timeout
	puede_cambiar_direccion = true
