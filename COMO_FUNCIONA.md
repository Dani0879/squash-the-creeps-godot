# 🎮 CÓMO FUNCIONA EL JUEGO - Explicación Detallada

## 📖 Descripción General

**Squash the Creeps** es un juego 3D donde controlas un personaje que debe saltar y aplastar enemigos (creeps) mientras evita ser golpeado, acumula puntos y sobrevive el mayor tiempo posible.

---

## 🎯 OBJETIVO DEL JUEGO

```
🏃 Muévete por el área 3D
    ↓
👾 Enemigos aparecen y te persiguen
    ↓
⬆️ Salta sobre ellos para aplastarlos
    ↓
⭐ Acumula puntos y haz combos
    ↓
💓 Mantén tus 3 corazones
    ↓
🏆 Sobrevive el mayor tiempo posible
```

---

## 🕹️ CONTROLES

### Movimiento
```
W / ↑  →  Adelante
S / ↓  →  Atrás
A / ←  →  Izquierda
D / →  →  Derecha
```

### Acciones
```
ESPACIO  →  Saltar (o doble salto con power-up)
ESC      →  Pausar juego
```

---

## 🎮 MECÁNICAS PRINCIPALES

### 1️⃣ **Movimiento del Jugador**

```
El jugador (cubo azul) se mueve libremente en el área 3D:
- Velocidad: 14 m/s
- Rotación automática hacia la dirección de movimiento
- Física realista con gravedad
```

**Código en player.gd:**
```gdscript
# Lee inputs WASD/Flechas
var direction = Vector3.ZERO
if Input.is_action_pressed("move_right"):
    direction.x += 1
# ... etc

# Aplica movimiento y gravedad
velocity.x = direction.x * speed
velocity.y -= fall_acceleration * delta
move_and_slide()
```

---

### 2️⃣ **Sistema de Salto**

```
Estado en suelo:
  ├─ Presionar ESPACIO → Saltar (impulso: 20)
  └─ Con power-up → Permite doble salto en el aire

Estado en aire:
  ├─ Sin power-up → No puede saltar de nuevo
  └─ Con power-up → 1 salto adicional disponible
```

**Funciona así:**
1. Detecta si estás en el suelo con `is_on_floor()`
2. Al presionar espacio, aplica impulso vertical
3. Si tienes power-up, permite segundo salto en el aire

---

### 3️⃣ **Aplastamiento de Enemigos**

```
Jugador cayendo (velocidad Y negativa)
    ↓
Colisiona con enemigo
    ↓
¿Cayendo sobre él? → SÍ → Aplastar
    ↓                    ↓
   NO                 +Puntos
    ↓                 Rebote
Jugador pierde vida   Combo++
```

**Detección en player.gd:**
```gdscript
func _on_mob_detector_body_entered(body):
    if body.is_in_group("mob"):
        if velocity.y < 0:  # Cayendo
            body.squash()   # Aplastar
            velocity.y = bounce_impulse  # Rebotar
        else:
            take_damage()   # Recibir daño
```

---

### 4️⃣ **Sistema de Salud (3 Corazones)**

```
Inicio del juego: ❤️❤️❤️ (3 corazones)
    ↓
Enemigo te golpea
    ↓
Pierdes 1 corazón: ❤️❤️🖤
    ↓
Otro golpe
    ↓
2 corazones: ❤️🖤🖤
    ↓
Último golpe
    ↓
GAME OVER: 🖤🖤🖤
```

**Actualización visual en main.gd:**
```gdscript
func update_health_display():
    var health = $Player.current_health
    for i in range(hearts.size()):
        if i < health:
            hearts[i].show()  # Mostrar corazón
        else:
            hearts[i].hide()  # Ocultar corazón
```

---

### 5️⃣ **Generación de Enemigos (Spawning)**

```
Timer cada 0.5 segundos
    ↓
Crear nuevo mob
    ↓
Posición aleatoria en el borde
    ↓
Apuntar hacia el jugador
    ↓
Velocidad aleatoria (10-18 m/s)
    ↓
20% probabilidad → Mob ROJO (x2 velocidad)
```

**Spawn en main.gd:**
```gdscript
func _on_mob_timer_timeout():
    var mob = mob_scene.instantiate()
    mob_spawn_location.progress_ratio = randf()  # Posición random
    mob.initialize(spawn_pos, player_pos)
    add_child(mob)
```

---

### 6️⃣ **Enemigos: Normal vs Rojo**

#### 🟥 Mob Normal (80% probabilidad)
```
Color: Rojo normal
Velocidad: 10-18 m/s
Puntos: 1
```

#### 🔴 Mob Rojo Rápido (20% probabilidad)
```
Color: Rojo intenso
Velocidad: 20-36 m/s (x2)
Puntos: 2
Mayor desafío
```

**Determinación en mob.gd:**
```gdscript
func _ready():
    if randf() < 0.2:  # 20% probabilidad
        is_fast_mob = true
        speed_multiplier = 2.0
        # Cambiar a color rojo intenso
```

---

### 7️⃣ **Sistema de Power-Ups (Doble Salto)**

```
Cada 15 segundos:
    ↓
Aparece esfera dorada ⭐
    ↓
Posición aleatoria en el área
    ↓
Jugador la recoge
    ↓
Efecto: Doble salto por 10 segundos
    ↓
Timer expira → Efecto termina
```

**Visual del power-up:**
- Esfera dorada brillante
- Luz ambiental
- Rotación constante
- Flotación (sube y baja)

---

### 8️⃣ **Sistema de Combos (Score x3)**

```
Aplastas 1er creep
    ↓
Timer interno: 2 segundos
    ↓
Aplastas 2do creep (< 2 seg)
    ↓
Continúa el combo
    ↓
Aplastas 3er creep (< 2 seg)
    ↓
¡COMBO x3! → Puntos multiplicados
    ↓
Mensaje en pantalla: "COMBO x3!"
```

**Lógica en player.gd:**
```gdscript
func on_mob_squashed():
    var current_time = Time.get_ticks_msec() / 1000.0
    
    if current_time - last_squash_time < 2.0:
        squash_count += 1  # Incrementar combo
    else:
        squash_count = 1   # Resetear
    
    last_squash_time = current_time

func get_combo_multiplier():
    if squash_count >= 3:
        return 3  # Multiplicador x3
    return 1
```

---

### 9️⃣ **Menú de Pausa**

```
Durante el juego:
    ↓
Presionar ESC
    ↓
Juego se PAUSA completamente
    ↓
Aparece menú con opciones:
    ├─ REANUDAR → Continuar juego
    └─ REINICIAR → Nueva partida
```

**Implementación en pause_menu.gd:**
```gdscript
func pause_game():
    get_tree().paused = true  # Pausar TODO
    show()  # Mostrar menú

func resume_game():
    get_tree().paused = false  # Reanudar
    hide()  # Ocultar menú
```

---

## 🎨 INTERFAZ DE USUARIO (HUD)

```
┌─────────────────────────────────────┐
│  Score: 42                ❤️❤️❤️    │  ← Arriba
├─────────────────────────────────────┤
│                                     │
│              [JUEGO]                │  ← Centro
│                                     │
│         🔴 👾 🔴 ⭐                  │
│            🏃 (jugador)             │
│                                     │
├─────────────────────────────────────┤
│          COMBO x3! ⚡               │  ← Mensajes
└─────────────────────────────────────┘
```

### Elementos del HUD:
- **ScoreLabel** (arriba izquierda): Puntuación actual
- **HealthContainer** (arriba derecha): 3 corazones
- **ComboLabel** (centro): Aparece al hacer combo
- **GameOverLabel** (centro): "GAME OVER"
- **RetryButton** (centro): Botón "Retry"

---

## 🔄 FLUJO DEL JUEGO

### Inicio
```
1. Cargar escena main.tscn
2. Inicializar UI (ocultar game over, mostrar corazones)
3. Activar timers (mob: 0.5s, powerup: 15s)
4. Jugador en posición (0, 0, 0)
5. ¡Juego comienza!
```

### Loop de Juego
```
Cada Frame (60 FPS):
    ├─ Leer inputs del jugador
    ├─ Mover jugador
    ├─ Aplicar física (gravedad)
    ├─ Mover todos los mobs
    ├─ Detectar colisiones
    ├─ Actualizar timers
    ├─ Verificar combos
    ├─ Actualizar UI
    └─ Renderizar frame
```

### Game Over
```
Salud = 0 o Caída del mapa
    ↓
Detener timers
    ↓
Eliminar todos los mobs
    ↓
Mostrar mensaje "GAME OVER"
    ↓
Mostrar botón "Retry"
    ↓
Esperar input del jugador
    ↓
Click Retry → Reiniciar escena
```

---

## 🎯 SISTEMA DE PUNTUACIÓN

### Cálculo de Puntos:
```
Mob Normal aplastado:
    Base: 1 punto
    Con combo x3: 3 puntos

Mob Rojo aplastado:
    Base: 2 puntos
    Con combo x3: 6 puntos
```

**Código en main.gd:**
```gdscript
func _on_mob_squashed(mob):
    var multiplier = $Player.get_combo_multiplier()
    
    var points = 1
    if mob.is_fast_mob:
        points = 2  # Mob rojo vale más
    
    points *= multiplier  # Aplicar combo
    score += points
    score_label.text = "Score: %d" % score
```

---

## 🌍 ENTORNO 3D

### Elementos de la Escena:
```
Main (Nodo raíz)
├── WorldEnvironment
│   └── Skybox degradado (azul → verde)
│
├── Ground (Suelo)
│   └── Box 30x30 metros color verde
│
├── DirectionalLight3D
│   └── Luz con sombras
│
├── Camera3D
│   └── Vista isométrica 45°
│
├── Player (Jugador)
│   ├── Cubo azul
│   └── Detector de mobs (cilindro)
│
├── SpawnPath (Ruta de spawn)
│   └── Círculo alrededor del área
│
└── UserInterface (HUD)
    ├── Labels, Botones
    └── Corazones
```

---

## ⚙️ CONFIGURACIÓN TÉCNICA

### Physics Layers:
```
Layer 1 (players)   → Jugador
    ↓ colisiona con
Layer 2 (enemies)   → Enemigos
Layer 3 (world)     → Suelo

Layer 4 (powerups)  → Power-ups
    ↓ detecta
Layer 1 (players)   → Jugador
```

### Input Actions:
```
move_left     → A, ←
move_right    → D, →
move_forward  → W, ↑
move_back     → S, ↓
jump          → Espacio
pause         → ESC
```

---

## 🎬 ANIMACIONES

### Player (Jugador):
- **Float**: Flotación constante (sube/baja 0.2m)
- Duración: 1.2 segundos
- Loop infinito

### Power-Up:
- **Rotación**: Gira constantemente
- **Flotación**: Sube/baja con función seno
- Efecto de brillo con luz

---

## 🔊 SISTEMA DE AUDIO (Estructura)

### Sonidos Planificados:
```
JumpSound     → Se reproduce al saltar
PowerupSound  → Al recoger power-up
HitSound      → Al recibir daño
SquashSound   → Al aplastar mob
```

**Implementación:**
```gdscript
# En player.gd
if has_node("JumpSound"):
    $JumpSound.play()
```

*Nota: Los archivos de audio deben agregarse manualmente*
*Ver: assets/sounds/README.md para instrucciones*

---

## 🎮 CÓMO PROBARLO

### Paso 1: Instalar Godot
```
1. Descargar Godot 4.3+ desde godotengine.org
2. Extraer y ejecutar (portable, no requiere instalación)
```

### Paso 2: Abrir el Proyecto
```
1. Abrir Godot
2. Click "Import"
3. Seleccionar: project.godot
4. Click "Import & Edit"
```

### Paso 3: Jugar
```
Presionar F5 o click en ▶️
¡Disfruta el juego!
```

---

## 🎯 ESTRATEGIAS DE JUEGO

### Para Principiantes:
```
1. Practica el movimiento y salto
2. Espera a que los mobs se acerquen
3. Salta sobre ellos con cuidado
4. No te preocupes por combos al inicio
```

### Para Avanzados:
```
1. Busca mobs rojos (valen más)
2. Intenta hacer combos x3
3. Recoge power-ups inmediatamente
4. Usa doble salto para escape rápido
5. Muévete constantemente
```

### Record Alto:
```
1. Domina el doble salto
2. Haz combos constantes
3. Prioriza mobs rojos
4. Nunca te quedes quieto
5. Usa los bordes del área estratégicamente
```

---

## 📊 ESTADÍSTICAS DEL JUEGO

### Enemigos:
- Spawn: cada 0.5 segundos
- Velocidad normal: 10-18 m/s
- Velocidad rápida: 20-36 m/s
- Probabilidad mob rojo: 20%

### Jugador:
- Velocidad: 14 m/s
- Salto: 20 m/s
- Gravedad: 75 m/s²
- Salud: 3 corazones

### Power-Ups:
- Spawn: cada 15 segundos
- Duración: 10 segundos
- Efecto: Doble salto

### Combos:
- Ventana: 2 segundos
- Requerido: 3 kills
- Multiplicador: x3

---

## 🏆 LOGROS POSIBLES (Ideas)

```
🥉 "Primer Aplastamiento" → Aplastar 1 creep
🥈 "Combo Maestro" → Hacer combo x3
🥇 "Superviviente" → Sobrevivir 60 segundos
💎 "Cazador Rojo" → Aplastar 10 mobs rojos
⭐ "Power-Up Pro" → Recoger 5 power-ups
🔥 "Racha Imparable" → 50 puntos sin perder vida
👑 "Leyenda" → 100 puntos totales
```

---

## 🐛 DEPURACIÓN

### Ver información en tiempo real:
```gdscript
# Agregar en player.gd
func _process(_delta):
    print("Salud: ", current_health)
    print("Combo: ", squash_count)
    print("Power-up: ", has_double_jump)
```

### Consola de Godot:
- F6 → Ver errores
- Output panel → Ver prints
- Debugger → Inspeccionar variables

---

## 📚 ARCHIVOS RELACIONADOS

Para más información:
- **README.md** → Descripción general
- **DEVELOPMENT_GUIDE.md** → Arquitectura del código
- **INSTALLATION_GUIDE.md** → Instalación paso a paso
- **QUICKSTART.md** → Inicio rápido

---

## 🎉 ¡DIVIÉRTETE JUGANDO!

El juego está completamente funcional y listo para jugar.

**Siguiente paso**: ¡Abre Godot y presiona F5! 🚀

---

**Versión**: 1.0.0  
**Fecha**: 19 de Noviembre de 2025  
**Engine**: Godot 4.3+
