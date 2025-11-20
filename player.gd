extends CharacterBody3D

# Señales
signal hit
signal powerup_collected

# Velocidad de movimiento en metros por segundo
@export var speed = 14
# Velocidad de caída en metros por segundo
@export var fall_acceleration = 75
# Impulso vertical en metros por segundo
@export var jump_impulse = 20
# Impulso de rebote al aplastar enemigos
@export var bounce_impulse = 16

# Variables de salud
@export var max_health = 3
var current_health = max_health

# Variables de power-up
var has_double_jump = false
var double_jump_used = false
var powerup_timer = 0.0

# Variable para el combo de score
var last_squash_time = 0.0
var squash_count = 0

# Referencia al pivot para rotación
@onready var pivot = $Pivot

func _ready():
	current_health = max_health

func _physics_process(delta):
	# Dirección de entrada
	var direction = Vector3.ZERO
	
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_back"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
	
	# Normalizar para evitar movimiento diagonal más rápido
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		# Rotar el pivot para mirar en la dirección del movimiento
		pivot.basis = Basis.looking_at(direction)
	
	# Aplicar velocidad horizontal
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	
	# Aplicar gravedad
	velocity.y -= fall_acceleration * delta
	
	# Salto
	if is_on_floor():
		double_jump_used = false
		if Input.is_action_just_pressed("jump"):
			velocity.y = jump_impulse
			# Reproducir sonido de salto
			if has_node("JumpSound"):
				$JumpSound.play()
	else:
		# Doble salto si tiene el power-up
		if has_double_jump and not double_jump_used and Input.is_action_just_pressed("jump"):
			velocity.y = jump_impulse
			double_jump_used = true
			if has_node("JumpSound"):
				$JumpSound.play()
	
	# Mover el personaje
	move_and_slide()
	
	# Actualizar timer del power-up
	if has_double_jump:
		powerup_timer -= delta
		if powerup_timer <= 0:
			has_double_jump = false
	
	# Actualizar combo timer
	if squash_count > 0:
		if Time.get_ticks_msec() / 1000.0 - last_squash_time > 2.0:
			squash_count = 0
	
	# Detectar si el jugador cayó del mapa
	if position.y < -10:
		die()

# Función para recibir daño
func take_damage():
	current_health -= 1
	
	# Reproducir sonido de daño
	if has_node("HitSound"):
		$HitSound.play()
	
	if current_health <= 0:
		die()
	else:
		# Emitir señal de hit para actualizar UI
		hit.emit()

# Función de muerte
func die():
	hit.emit()
	queue_free()

# Función llamada cuando el jugador aplasta un mob
func on_mob_squashed():
	var current_time = Time.get_ticks_msec() / 1000.0
	
	# Verificar si es parte de un combo
	if current_time - last_squash_time < 2.0:
		squash_count += 1
	else:
		squash_count = 1
	
	last_squash_time = current_time

# Función para obtener el multiplicador de combo
func get_combo_multiplier():
	if squash_count >= 3:
		return 3
	return 1

# Función para activar power-up de doble salto
func activate_double_jump(duration = 10.0):
	has_double_jump = true
	powerup_timer = duration
	double_jump_used = false
	powerup_collected.emit()
	
	# Reproducir sonido de power-up
	if has_node("PowerupSound"):
		$PowerupSound.play()

func _on_mob_detector_body_entered(body):
	if body.is_in_group("mob"):
		# Si el jugador está cayendo (velocidad negativa en Y)
		if velocity.y < 0:
			# Aplastar al mob
			body.squash()
			on_mob_squashed()
			# Rebotar
			velocity.y = bounce_impulse
		else:
			# El mob golpea al jugador
			take_damage()
