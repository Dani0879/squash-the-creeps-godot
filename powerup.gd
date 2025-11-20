extends Area3D

# Duración del power-up en segundos
@export var duration = 10.0

# Velocidad de rotación
var rotation_speed = 2.0

func _ready():
	# Conectar señal de colisión
	body_entered.connect(_on_body_entered)

func _process(delta):
	# Rotar el power-up
	rotate_y(rotation_speed * delta)
	
	# Efecto de flotación (movimiento vertical)
	position.y += sin(Time.get_ticks_msec() / 1000.0 * 3.0) * delta * 0.5

func _on_body_entered(body):
	# Verificar si es el jugador
	if body.has_method("activate_double_jump"):
		# Activar el power-up en el jugador
		body.activate_double_jump(duration)
		# Eliminar el power-up
		queue_free()
