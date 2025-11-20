# Guía de Desarrollo - Estructura del Código

## 📁 Estructura del Proyecto

```
Actividad (Godot)/
├── assets/
│   ├── fonts/          # Fuentes personalizadas
│   ├── sounds/         # Efectos de sonido
│   └── textures/       # Imágenes y texturas
├── .git/               # Control de versiones
├── .gitignore          # Archivos ignorados por Git
├── icon.svg            # Icono del proyecto
├── project.godot       # Configuración del proyecto
│
├── main.gd             # Script principal del juego
├── main.tscn           # Escena principal
│
├── player.gd           # Script del jugador
├── player.tscn         # Escena del jugador
│
├── mob.gd              # Script de los enemigos
├── mob.tscn            # Escena de los enemigos
│
├── powerup.gd          # Script de los power-ups
├── powerup.tscn        # Escena de los power-ups
│
├── pause_menu.gd       # Script del menú de pausa
│
├── README.md           # Documentación principal
├── INSTALLATION_GUIDE.md
├── VISUAL_IMPROVEMENTS.md
└── DEVELOPMENT_GUIDE.md (este archivo)
```

## 🎮 Componentes Principales

### 1. Main Scene (main.tscn / main.gd)

**Propósito**: Gestionar el flujo del juego, spawn de enemigos, UI y lógica general.

**Componentes clave**:
- `Ground`: Plano de juego (StaticBody3D)
- `WorldEnvironment`: Skybox y ambiente
- `Camera3D`: Cámara ortogonal para vista isométrica
- `DirectionalLight3D`: Iluminación principal
- `Player`: Instancia del jugador
- `SpawnPath`: Ruta para spawn de mobs
- `MobTimer`: Timer para generar mobs
- `PowerupTimer`: Timer para generar power-ups
- `UserInterface`: HUD y menús

**Funciones importantes**:
```gdscript
_on_mob_timer_timeout()      # Genera un nuevo mob
_on_powerup_timer_timeout()  # Genera un nuevo power-up
_on_mob_squashed(mob)        # Maneja puntos y combos
_on_player_hit()             # Actualiza salud y game over
game_over()                  # Termina la partida
```

### 2. Player (player.tscn / player.gd)

**Propósito**: Controlar el movimiento, salud y habilidades del jugador.

**Componentes clave**:
- `CharacterBody3D`: Cuerpo físico del jugador
- `Pivot`: Nodo para rotación del modelo
- `Character`: Malla 3D (cubo azul)
- `CollisionShape3D`: Forma de colisión
- `MobDetector`: Area3D para detectar mobs
- `AnimationPlayer`: Animación de flotación

**Variables exportadas**:
```gdscript
@export var speed = 14              # Velocidad de movimiento
@export var fall_acceleration = 75  # Gravedad
@export var jump_impulse = 20       # Fuerza de salto
@export var bounce_impulse = 16     # Rebote al aplastar
@export var max_health = 3          # Vida máxima
```

**Funciones importantes**:
```gdscript
_physics_process(delta)           # Movimiento y física
take_damage()                     # Recibe daño
die()                            # Muerte del jugador
on_mob_squashed()                # Registra mob aplastado
get_combo_multiplier()           # Calcula multiplicador
activate_double_jump(duration)   # Activa power-up
```

**Sistema de Combos**:
```gdscript
# Se resetea si pasan más de 2 segundos
if Time.get_ticks_msec() / 1000.0 - last_squash_time > 2.0:
    squash_count = 0
```

### 3. Mob (mob.tscn / mob.gd)

**Propósito**: Enemigos que persiguen al jugador.

**Componentes clave**:
- `CharacterBody3D`: Cuerpo físico
- `Character`: Malla 3D (cubo rojo/normal)
- `CollisionShape3D`: Forma de colisión
- `VisibleOnScreenNotifier3D`: Detecta cuando sale de pantalla

**Variables exportadas**:
```gdscript
@export var min_speed = 10
@export var max_speed = 18
```

**Variables internas**:
```gdscript
var is_fast_mob = false      # ¿Es mob rojo?
var speed_multiplier = 1.0   # Multiplicador de velocidad
```

**Funciones importantes**:
```gdscript
initialize(start_position, player_position)  # Configura dirección
squash()                                      # Destruye el mob
_on_visible_on_screen_notifier_3d_screen_exited()  # Limpia mob fuera
```

**Lógica de Mob Rojo**:
```gdscript
# 20% de probabilidad de ser rápido
if randf() < 0.2:
    is_fast_mob = true
    speed_multiplier = 2.0
    # Cambiar a color rojo
```

### 4. PowerUp (powerup.tscn / powerup.gd)

**Propósito**: Coleccionable que otorga habilidad de doble salto.

**Componentes clave**:
- `Area3D`: Área de detección
- `MeshInstance3D`: Esfera dorada
- `CollisionShape3D`: Forma de colisión
- `OmniLight3D`: Luz para destacar

**Variables exportadas**:
```gdscript
@export var duration = 10.0  # Duración del efecto
```

**Efectos visuales**:
```gdscript
# Rotación constante
rotate_y(rotation_speed * delta)

# Flotación (movimiento vertical)
position.y += sin(Time.get_ticks_msec() / 1000.0 * 3.0) * delta * 0.5
```

### 5. Pause Menu (pause_menu.gd)

**Propósito**: Menú para pausar y reanudar el juego.

**Componentes clave**:
- `Control`: Contenedor principal
- `ColorRect`: Fondo semi-transparente
- `PausePanel`: Panel con botones
- `ResumeButton`: Botón para reanudar
- `RestartButton`: Botón para reiniciar

**Funciones importantes**:
```gdscript
toggle_pause()     # Alternar pausa
pause_game()       # Pausar juego
resume_game()      # Reanudar juego
```

**Configuración importante**:
```gdscript
# Para que funcione durante la pausa
process_mode = Node.PROCESS_MODE_ALWAYS
```

## 🎯 Physics Layers

Configurado en `project.godot`:

- **Layer 1 (players)**: Jugador
- **Layer 2 (enemies)**: Enemigos/Mobs
- **Layer 3 (world)**: Suelo y objetos estáticos
- **Layer 4 (powerups)**: Power-ups coleccionables

**Máscaras de colisión**:
- Player: colisiona con enemies (2) y world (3)
- Mob: colisiona con players (1) y world (3)
- Ground: solo en layer world (3)
- PowerUp: solo detecta players (1)

## 🔧 Input Actions

Configurado en `project.godot`:

```
move_left    → A / ←
move_right   → D / →
move_forward → W / ↑
move_back    → S / ↓
jump         → Space
pause        → ESC
```

## 📊 Flujo del Juego

```
Inicio del Juego
    ↓
Inicializar UI (corazones, score)
    ↓
Activar Timers (mob, powerup)
    ↓
┌─────────────────────────┐
│   Loop de Juego         │
│                         │
│  • Mover jugador        │
│  • Spawning mobs        │
│  • Spawning powerups    │
│  • Detectar colisiones  │
│  • Actualizar UI        │
│  • Verificar combos     │
│  • Verificar salud      │
└─────────────────────────┘
    ↓
Colisión detectada
    ↓
¿Jugador aplasta mob?
    │
    ├─ SÍ → Incrementar score
    │        Verificar combo
    │        Rebotar jugador
    │        Destruir mob
    │
    └─ NO → Jugador recibe daño
             Perder 1 corazón
             ¿Salud = 0?
                 │
                 └─ SÍ → GAME OVER
                          Detener timers
                          Mostrar botón Retry
```

## 🎨 Sistema de Señales

### Player → Main
```gdscript
signal hit                  # Jugador recibe daño o muere
signal powerup_collected    # Power-up recogido
```

### Mob → Main
```gdscript
signal squashed  # Mob aplastado
```

### Conexiones en main.gd
```gdscript
mob.squashed.connect(_on_mob_squashed.bind(mob))
# Conecta señal squashed del mob a la función del main
```

## 💡 Tips de Desarrollo

### Añadir un Nuevo Tipo de Power-Up

1. Duplica `powerup.tscn` como `powerup_speed.tscn`
2. Cambia el color del material
3. En `powerup_speed.gd`:
```gdscript
func _on_body_entered(body):
    if body.has_method("activate_speed_boost"):
        body.activate_speed_boost(10.0)
        queue_free()
```
4. En `player.gd`:
```gdscript
func activate_speed_boost(duration):
    speed *= 1.5
    await get_tree().create_timer(duration).timeout
    speed /= 1.5
```

### Añadir Nuevo Tipo de Enemigo

1. Duplica `mob.tscn` como `mob_tank.tscn`
2. Cambia el tamaño y color
3. En `mob_tank.gd`:
```gdscript
@export var health = 3  # Requiere 3 golpes

func squash():
    health -= 1
    if health <= 0:
        squashed.emit()
        queue_free()
    else:
        # Cambiar color o escala
        scale *= 0.9
```

### Añadir Sistema de Niveles

1. Crea variable en `main.gd`:
```gdscript
var level = 1
var mobs_per_level = 20
var mobs_spawned = 0
```

2. En `_on_mob_squashed()`:
```gdscript
mobs_spawned += 1
if mobs_spawned >= mobs_per_level:
    level_up()
```

3. Función `level_up()`:
```gdscript
func level_up():
    level += 1
    mob_timer.wait_time *= 0.9  # Spawn más rápido
    mobs_spawned = 0
```

## 🐛 Debugging

### Imprimir en Consola
```gdscript
print("Vida actual: ", current_health)
print("Posición: ", position)
```

### Debugger Integrado
- F7: Step Into
- F8: Step Over
- F9: Toggle Breakpoint
- F10: Continue

### Visualizar Colisiones
- Debug > Visible Collision Shapes
- Muestra las formas de colisión en el juego

## 📚 Recursos de GDScript

### Referencia Rápida
```gdscript
# Vectores
var pos = Vector3(0, 1, 0)
pos.length()                # Magnitud
pos.normalized()            # Normalizar

# Nodos
$Node                       # Obtener hijo
get_node("Node")           # Obtener hijo (alternativa)
get_parent()               # Obtener padre
get_tree()                 # Obtener SceneTree

# Física
move_and_slide()           # Mover CharacterBody3D
is_on_floor()             # ¿Está en el suelo?
velocity                   # Vector de velocidad

# Timers
await get_tree().create_timer(1.0).timeout
# Esperar 1 segundo

# Random
randf()                    # Float entre 0 y 1
randf_range(min, max)     # Float entre min y max
randi() % n               # Int entre 0 y n-1
```

## 🔍 Próximos Pasos Sugeridos

1. **Añadir Partículas**: Al aplastar mobs
2. **Implementar Audio**: Música de fondo y SFX
3. **Sistema de Save**: Guardar high score
4. **Más Power-Ups**: Escudo, velocidad, magnetismo
5. **Mejores Modelos 3D**: Reemplazar cubos con modelos
6. **Animaciones**: Animaciones de correr, saltar
7. **Tutorial Integrado**: Mostrar controles al inicio
8. **Achievements**: Sistema de logros

---

**¡Happy Coding! 🚀**
