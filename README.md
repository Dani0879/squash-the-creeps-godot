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

- **Godot Engine 4.x** o superior
- Sistema operativo: Windows, macOS o Linux

## 📦 Instalación

1. Clona este repositorio:
   ```bash
   git clone https://github.com/tu-usuario/squash-the-creeps.git
   ```

2. Abre Godot Engine

3. Importa el proyecto:
   - Click en "Import"
   - Navega a la carpeta del proyecto
   - Selecciona el archivo `project.godot`

4. Ejecuta el juego presionando F5

## 🎯 Controles

- **W/A/S/D o Flechas**: Mover al jugador
- **Espacio**: Saltar
- **ESC**: Pausar el juego

## 📚 Recursos Utilizados

- Tutorial oficial de Godot: [Your first 3D game](https://docs.godotengine.org/en/stable/getting_started/first_3d_game/index.html)
- Assets oficiales del tutorial
- Documentación de Godot 4.x
- Godot Asset Library para assets adicionales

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
