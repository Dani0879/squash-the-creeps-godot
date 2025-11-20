extends CharacterBody3D

# Señal emitida cuando el mob es aplastado
signal squashed

# Velocidad mínima y máxima
@export var min_speed = 10
@export var max_speed = 18

# Variable para determinar si es un mob rápido (rojo)
var is_fast_mob = false
var speed_multiplier = 1.0

func _ready():
	# Determinar aleatoriamente si es un mob rápido (20% de probabilidad)
	if randf() < 0.2:
		is_fast_mob = true
		speed_multiplier = 2.0
		# Cambiar color a rojo
		if has_node("Pivot/Character"):
			var mesh_instance = $Pivot/Character
			if mesh_instance is MeshInstance3D:
				var material = StandardMaterial3D.new()
				material.albedo_color = Color(1.0, 0.2, 0.2)  # Rojo
				mesh_instance.material_override = material

func initialize(start_position, player_position):
	# Posicionar el mob en la ubicación de inicio
	look_at_from_position(start_position, player_position, Vector3.UP)
	# Rotar aleatoriamente para añadir variación
	rotate_y(randf_range(-PI / 4, PI / 4))
	
	# Calcular velocidad aleatoria
	var random_speed = randf_range(min_speed, max_speed)
	# Aplicar multiplicador si es mob rápido
	random_speed *= speed_multiplier
	# Calcular velocidad en la dirección de mirada
	velocity = Vector3.FORWARD * random_speed
	# Rotar la velocidad según la rotación del mob
	velocity = velocity.rotated(Vector3.UP, rotation.y)

func _physics_process(_delta):
	move_and_slide()

func squash():
	# Emitir señal de aplastado
	squashed.emit()
	# Eliminar el mob
	queue_free()

# Función llamada cuando el mob cae del escenario
func _on_visible_on_screen_notifier_3d_screen_exited():
	queue_free()
