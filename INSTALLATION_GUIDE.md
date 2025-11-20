# Guía de Instalación y Configuración

## 📥 Instalación de Godot

### Paso 1: Descargar Godot Engine

1. Ve a la página oficial: https://godotengine.org/download
2. Descarga **Godot 4.3** o superior (versión estándar, no .NET)
3. Extrae el archivo ZIP
4. Ejecuta `Godot_v4.x_win64.exe` (no requiere instalación)

### Paso 2: Configurar el Proyecto

1. Abre Godot Engine
2. Click en **Import**
3. Navega a la carpeta del proyecto
4. Selecciona el archivo `project.godot`
5. Click en **Import & Edit**

## 🎮 Ejecutar el Juego

### Desde el Editor

1. Presiona **F5** o click en el botón ▶️ (Play) en la esquina superior derecha
2. El juego se ejecutará en una ventana nueva

### Exportar el Juego

1. Ve a **Project > Export**
2. Selecciona la plataforma deseada (Windows, Linux, Web, etc.)
3. Configura las opciones de exportación
4. Click en **Export Project**

## 🎯 Cómo Jugar

### Controles Básicos

- **W / ↑**: Mover hacia adelante
- **S / ↓**: Mover hacia atrás
- **A / ←**: Mover a la izquierda
- **D / →**: Mover a la derecha
- **Espacio**: Saltar
- **ESC**: Pausar el juego

### Objetivo del Juego

1. **Aplastar Creeps**: Salta sobre los enemigos (cubos rojos/normales) para eliminarlos
2. **Evitar Colisiones**: No dejes que los creeps te golpeen de lado
3. **Acumular Puntos**: Cada creep aplastado suma puntos
4. **Mantener Salud**: Tienes 3 corazones, pierdes uno cada vez que te golpean
5. **Recoger Power-Ups**: Esferas doradas que te dan habilidad de doble salto

### Mecánicas Especiales

#### Sistema de Combos
- Aplasta 3 creeps en menos de 2 segundos
- Obtienes multiplicador x3 en el puntaje
- Aparece mensaje "COMBO x3!" en pantalla

#### Creeps Rojos
- Velocidad doble
- Otorgan 2 puntos en vez de 1
- Aparecen aleatoriamente (20% de probabilidad)

#### Power-Up de Doble Salto
- Aparece cada 15 segundos
- Duración: 10 segundos
- Permite saltar dos veces en el aire

#### Sistema de Salud
- Inicias con 3 corazones
- Pierdes 1 corazón al ser golpeado por un creep
- Game Over al perder todos los corazones

## 🔧 Mejoras Visuales Opcionales

### Agregar Fuentes Personalizadas

1. Descarga **Press Start 2P** de Google Fonts:
   - https://fonts.google.com/specimen/Press+Start+2P
2. Copia el archivo `.ttf` a `assets/fonts/`
3. En Godot, selecciona cada Label en la UI
4. En Inspector > Theme Overrides > Fonts
5. Arrastra el archivo de fuente

### Agregar Efectos de Sonido

Los sonidos recomendados están documentados en `assets/sounds/README.md`:

1. **jump.ogg**: Sonido al saltar
2. **powerup.ogg**: Sonido al recoger power-up
3. **hit.ogg**: Sonido al recibir daño
4. **squash.ogg**: Sonido al aplastar enemigo

Descarga sonidos de:
- Freesound.org
- OpenGameArt.org
- itch.io (game assets)

### Agregar Texturas al Suelo

Ver guía completa en `VISUAL_IMPROVEMENTS.md`

## 🐛 Solución de Problemas

### El juego no inicia
- Verifica que estás usando Godot 4.x (no 3.x)
- Asegúrate de que `main.tscn` está configurado como escena principal
- Revisa la consola de errores en el editor

### Los corazones no aparecen
- Verifica que `heart.svg` esté en `assets/textures/`
- Godot debe importar automáticamente la imagen

### Los mobs no spawning
- Revisa que `mob.tscn` esté correctamente referenciado en `main.tscn`
- Verifica que el MobTimer esté activo (autostart = true)

### El menú de pausa no funciona
- Asegúrate de que el input action "pause" está configurado en Project Settings
- Verifica que ESC está mapeado a la acción "pause"

## 📚 Recursos Adicionales

### Documentación Oficial
- Tutorial base: https://docs.godotengine.org/en/stable/getting_started/first_3d_game/
- Documentación Godot 4: https://docs.godotengine.org/

### Assets Gratuitos
- **Texturas**: https://polyhaven.com/
- **Sonidos**: https://freesound.org/
- **Modelos 3D**: https://opengameart.org/
- **Fuentes**: https://fonts.google.com/

### Tutoriales Útiles
- Godot Health Bar: Buscar "Godot 4 health bar tutorial" en YouTube
- Godot Audio: Buscar "Godot 4 audio tutorial"
- Godot UI: Buscar "Godot 4 UI tutorial"

## 🎓 Extensiones Sugeridas

### Ideas para Mejorar el Juego

1. **Dificultad Progresiva**: Aumentar velocidad de spawn con el tiempo
2. **Tipos de Power-Ups**: Agregar escudo, velocidad, invulnerabilidad
3. **Partículas**: Efectos visuales al aplastar mobs
4. **Música de Fondo**: Agregar música ambiente
5. **High Score**: Sistema para guardar mejor puntaje
6. **Diferentes Arenas**: Crear múltiples niveles
7. **Boss Fights**: Agregar jefe cada cierta cantidad de puntos

## ✅ Checklist de Completitud

- [x] Movimiento del jugador en 3D
- [x] Generación aleatoria de enemigos
- [x] Mecánica de salto y aplastamiento
- [x] Sistema de puntaje básico
- [x] Pantalla de Game Over
- [x] Sistema de salud con 3 corazones
- [x] Menú de pausa (ESC)
- [x] Estilo visual mejorado (Skybox)
- [x] Power-Up de doble salto
- [x] Sistema de score dinámico (combos)
- [x] Creep rojo rápido
- [x] Estructura para efectos de sonido

## 📞 Soporte

Si encuentras problemas o tienes preguntas:
1. Revisa la documentación oficial de Godot
2. Consulta los archivos README en las carpetas de assets
3. Revisa la consola de errores en Godot
4. Busca tutoriales específicos en YouTube

---

**¡Diviértete aplastando creeps! 🎮**
