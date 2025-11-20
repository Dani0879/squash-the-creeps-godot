# Squash the Creeps - Godot 3D Game

Este es un proyecto de juego 3D desarrollado en Godot Engine siguiendo el tutorial oficial "Your first 3D game" (Squash the Creeps).

## 📋 Descripción del Proyecto

Squash the Creeps es un juego 3D donde controlas un personaje que debe saltar y aplastar enemigos (creeps) para obtener puntos. El jugador debe evitar ser golpeado por los enemigos mientras intenta sobrevivir el mayor tiempo posible.

## 🎮 Características del Juego Base

- ✅ Movimiento del jugador en 3D
- ✅ Generación aleatoria de enemigos
- ✅ Mecánica de salto y aplastamiento
- ✅ Sistema de puntaje básico
- ✅ Pantalla de Game Over
- ✅ Animaciones del personaje

## 🚀 Mejoras Implementadas

### 1. Barra de Vida y HUD
- Sistema de salud con 3 corazones visuales
- El jugador pierde un corazón al ser golpeado
- Game Over cuando se pierden todos los corazones

### 2. Menú de Pausa
- Presiona ESC para pausar el juego
- Opciones de Reanudar y Reiniciar Partida
- El juego se detiene completamente durante la pausa

### 3. Estilo Visual y Fuentes Personalizadas
- Fuente pixel art para el puntaje
- Skybox degradado para mejorar la atmósfera
- Textura mejorada para el suelo

### 4. Sistema de Power-Ups
- Power-Up de Doble Salto (10 segundos de duración)
- Aparece aleatoriamente en el área de juego
- Efecto visual para indicar cuando está activo

### 5. Sistema de Score Dinámico
- Multiplicador x3 si aplastas 3 creeps en menos de 2 segundos
- Contador de combo visible en pantalla
- Incentiva el juego rápido y efectivo

### 6. Creep Modificado (Rojo)
- Creep rojo con velocidad doble
- Aparece aleatoriamente junto a los creeps normales
- Mayor desafío y variedad

### 7. Efectos de Sonido
- Sonido de "woosh" al saltar
- Sonido de "ding" al recoger power-up
- Sonido de "crash" al perder vida
- Sonido al aplastar creeps

## 🛠️ Requisitos

- **Godot Engine 4.3** o superior
- Sistema operativo: Windows, macOS o Linux
- **Git** para control de versiones

## 📦 Instalación Rápida

### Paso 1: Clonar el Repositorio
```bash
git clone https://github.com/tu-usuario/squash-the-creeps-godot.git
cd squash-the-creeps-godot
```

### Paso 2: Abrir en Godot

1. Descarga Godot 4.3+ desde https://godotengine.org/download
2. Abre Godot Engine
3. Click en **Import**
4. Navega a la carpeta del proyecto
5. Selecciona `project.godot`
6. Click en **Import & Edit**

### Paso 3: Ejecutar

Presiona **F5** o click en el botón ▶️ (Play)

📖 **Para instrucciones detalladas, consulta [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)**

## 📚 Documentación Adicional

Este proyecto incluye documentación detallada:

- 📘 **[INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)**: Guía completa de instalación y configuración
- 💻 **[DEVELOPMENT_GUIDE.md](DEVELOPMENT_GUIDE.md)**: Estructura del código y guía de desarrollo
- � **[VISUAL_IMPROVEMENTS.md](VISUAL_IMPROVEMENTS.md)**: Cómo mejorar texturas, skybox y efectos visuales
- 🐙 **[GITHUB_GUIDE.md](GITHUB_GUIDE.md)**: Instrucciones para subir y gestionar el proyecto en GitHub

### Recursos para Assets

- **Sonidos**: `assets/sounds/README.md` - Guía para descargar efectos de sonido
- **Fuentes**: `assets/fonts/README.md` - Guía para agregar fuentes pixel art

## 🎯 Mecánicas del Juego

### Controles
- **W/A/S/D o Flechas**: Mover al jugador
- **Espacio**: Saltar (o doble salto con power-up)
- **ESC**: Pausar el juego

### Sistema de Puntuación
- **Creep Normal**: 1 punto
- **Creep Rojo**: 2 puntos
- **Combo x3**: Si aplastas 3 creeps en menos de 2 segundos, el tercer creep vale x3

### Sistema de Salud
- Inicias con 3 corazones ❤️❤️❤️
- Pierdes 1 corazón al ser golpeado
- Game Over al perder todos los corazones

### Power-Ups
- **Doble Salto**: Esfera dorada que aparece cada 15 segundos
  - Duración: 10 segundos
  - Permite saltar dos veces en el aire

### Enemigos
- **Creep Normal**: Velocidad estándar, 1 punto
- **Creep Rojo**: Velocidad x2, 2 puntos (20% de probabilidad de aparecer)

## 📚 Recursos Utilizados

- **Tutorial oficial de Godot**: [Your first 3D game](https://docs.godotengine.org/en/stable/getting_started/first_3d_game/index.html)
- **Documentación de Godot 4.x**: https://docs.godotengine.org/
- **Godot Asset Library**: https://godotengine.org/asset-library/asset

### Fuentes Recomendadas para Assets Adicionales

- **Texturas**: [Poly Haven](https://polyhaven.com/)
- **Sonidos**: [Freesound](https://freesound.org/), [OpenGameArt](https://opengameart.org/)
- **Fuentes**: [Google Fonts](https://fonts.google.com/) (Press Start 2P recomendada)
- **Modelos 3D**: [OpenGameArt](https://opengameart.org/), [itch.io](https://itch.io/game-assets)

## 🔧 Estructura del Proyecto

```
Actividad (Godot)/
├── assets/              # Assets del juego
│   ├── fonts/          # Fuentes personalizadas
│   ├── sounds/         # Efectos de sonido
│   └── textures/       # Texturas e imágenes
├── main.tscn/gd        # Escena y script principal
├── player.tscn/gd      # Escena y script del jugador
├── mob.tscn/gd         # Escena y script de enemigos
├── powerup.tscn/gd     # Escena y script de power-ups
├── pause_menu.gd       # Script del menú de pausa
├── project.godot       # Configuración del proyecto
└── *.md                # Documentación
```

## 🚀 Características Técnicas

### Physics Layers
- **Layer 1**: Jugador
- **Layer 2**: Enemigos
- **Layer 3**: Mundo (suelo, paredes)
- **Layer 4**: Power-ups

### Señales (Signals)
- `Player.hit`: Emitida cuando el jugador recibe daño
- `Player.powerup_collected`: Emitida al recoger power-up
- `Mob.squashed`: Emitida cuando el mob es aplastado

### Input Actions
- `move_left`, `move_right`, `move_forward`, `move_back`: Movimiento
- `jump`: Saltar
- `pause`: Pausar juego

## 🎓 Aprendizajes

Durante el desarrollo de este proyecto se aprendió:
- Trabajo con coordenadas 3D y mecánicas de salto
- Uso de kinematic bodies para movimiento y detección de colisiones
- Física layers y grupos para detectar interacciones
- Generación procedural de enemigos
- Animaciones y control de velocidad en runtime
- Diseño de UI para juegos 3D
- Implementación de power-ups y efectos temporales
- Sistema de puntuación dinámico con combos
- Integración de audio y feedback visual

## 👤 Autor

Proyecto desarrollado como parte de una actividad académica.

## 📄 Licencia

Este proyecto utiliza assets del tutorial oficial de Godot, que están bajo licencia MIT.

---

**Fecha de creación**: Noviembre 2025
**Engine**: Godot 4.x
