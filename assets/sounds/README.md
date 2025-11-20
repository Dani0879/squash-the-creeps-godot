# Audio Assets Guide

Este proyecto necesita archivos de audio para los efectos de sonido. Puedes obtenerlos de las siguientes fuentes:

## Fuentes Recomendadas de Audio Gratuito

1. **Freesound.org** (https://freesound.org/)
   - Busca: "jump", "pickup coin", "hurt", "squash"
   - Formatos recomendados: .wav o .ogg

2. **OpenGameArt.org** (https://opengameart.org/)
   - Sección de efectos de sonido

3. **itch.io** (https://itch.io/game-assets/free/tag-sound-effects)
   - Assets de audio gratuitos

## Archivos de Audio Necesarios

Coloca los siguientes archivos en la carpeta `assets/sounds/`:

### 1. jump.ogg o jump.wav
- Efecto: Sonido de salto ("woosh")
- Duración sugerida: 0.3-0.5 segundos
- Búsqueda sugerida: "jump whoosh", "character jump"

### 2. powerup.ogg o powerup.wav
- Efecto: Sonido de recolección ("ding")
- Duración sugerida: 0.5-1 segundo
- Búsqueda sugerida: "coin pickup", "powerup collect", "ding"

### 3. hit.ogg o hit.wav
- Efecto: Sonido de daño ("crash")
- Duración sugerida: 0.5-1 segundo
- Búsqueda sugerida: "hurt sound", "damage", "crash"

### 4. squash.ogg o squash.wav
- Efecto: Sonido al aplastar enemigos
- Duración sugerida: 0.3-0.6 segundos
- Búsqueda sugerida: "squash", "stomp", "crush"

## Formato Recomendado

- **OGG Vorbis** (.ogg): Mejor para Godot, buena compresión
- **WAV** (.wav): Sin pérdida, pero archivos más grandes

## Configuración en Godot

Una vez descargados los archivos:

1. Colócalos en `assets/sounds/`
2. Godot los importará automáticamente
3. Los AudioStreamPlayer en las escenas necesitarán ser configurados con estos streams

## Licencias

Asegúrate de usar audio con licencias apropiadas:
- CC0 (dominio público)
- CC-BY (requiere atribución)
- Licencias específicas de juegos

Siempre verifica los términos de uso y da crédito cuando sea necesario.
