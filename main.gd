extends Node

# Escena del mob que se instanciará
@export var mob_scene: PackedScene
@export var powerup_scene: PackedScene

# Referencia al timer de spawn
@onready var mob_timer = $MobTimer
@onready var powerup_timer = $PowerupTimer
@onready var score_label = $UserInterface/ScoreLabel
@onready var retry_button = $UserInterface/Retry
@onready var game_over_label = $UserInterface/GameOverLabel
@onready var combo_label = $UserInterface/ComboLabel
@onready var health_container = $UserInterface/HealthContainer

# Variable de puntaje
var score = 0

# Referencias de corazones
var hearts = []

func _ready():
	# Ocultar botón de retry y mensaje de game over al inicio
	retry_button.hide()
	game_over_label.hide()
	combo_label.hide()
	
	# Inicializar corazones
	initialize_hearts()

func initialize_hearts():
	# Limpiar array de corazones
	hearts.clear()
	
	# Obtener todos los corazones del contenedor
	for child in health_container.get_children():
		if child is TextureRect:
			hearts.append(child)
			child.show()

func _on_mob_timer_timeout():
	# Crear una instancia del mob
	var mob = mob_scene.instantiate()
	
	# Elegir una ubicación aleatoria en el SpawnPath
	var mob_spawn_location = $SpawnPath/SpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	# Obtener la posición del jugador
	var player_position = $Player.position
	mob.initialize(mob_spawn_location.position, player_position)
	
	# Agregar el mob al grupo
	mob.add_to_group("mob")
	
	# Conectar la señal squashed
	mob.squashed.connect(_on_mob_squashed.bind(mob))
	
	# Añadir el mob a la escena
	add_child(mob)

func _on_powerup_timer_timeout():
	if powerup_scene == null:
		return
	
	# Crear instancia del power-up
	var powerup = powerup_scene.instantiate()
	
	# Posición aleatoria en el área de juego
	var random_x = randf_range(-10, 10)
	var random_z = randf_range(-10, 10)
	powerup.position = Vector3(random_x, 1, random_z)
	
	# Añadir a la escena
	add_child(powerup)

func _on_mob_squashed(mob):
	# Obtener multiplicador del jugador
	var multiplier = $Player.get_combo_multiplier()
	
	# Calcular puntos
	var points = 1
	if mob.is_fast_mob:
		points = 2  # Mobs rojos valen el doble
	
	points *= multiplier
	
	# Incrementar puntaje
	score += points
	score_label.text = "Score: %d" % score
	
	# Mostrar combo si hay multiplicador
	if multiplier > 1:
		combo_label.text = "COMBO x%d!" % multiplier
		combo_label.show()
		# Ocultar después de 1 segundo
		await get_tree().create_timer(1.0).timeout
		combo_label.hide()

func _on_player_hit():
	# Actualizar corazones
	update_health_display()
	
	# Si el jugador murió, terminar el juego
	if $Player.current_health <= 0:
		game_over()

func update_health_display():
	var health = $Player.current_health
	
	# Actualizar visibilidad de corazones
	for i in range(hearts.size()):
		if i < health:
			hearts[i].show()
		else:
			hearts[i].hide()

func game_over():
	# Detener spawning de mobs
	mob_timer.stop()
	powerup_timer.stop()
	
	# Mostrar UI de game over
	game_over_label.show()
	retry_button.show()
	
	# Eliminar todos los mobs
	get_tree().call_group("mob", "queue_free")

func _on_retry_pressed():
	# Reiniciar la escena
	get_tree().reload_current_scene()

func _on_player_powerup_collected():
	# Esta señal se emite desde el player cuando recoge un power-up
	pass

# Función para pausar el juego
func pause_game():
	get_tree().paused = true

# Función para reanudar el juego
func resume_game():
	get_tree().paused = false
