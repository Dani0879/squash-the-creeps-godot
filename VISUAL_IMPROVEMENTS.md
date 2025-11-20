# Visual Improvements Guide

## 1. Agregar Skybox Degradado

### Opción A: Usando el Editor de Godot

1. En el árbol de escenas, selecciona el nodo raíz
2. Ve a Project > Project Settings > Rendering > Environment
3. O crea un WorldEnvironment en la escena Main:

```gdscript
# Agregar como hijo de Main
[node name="WorldEnvironment" type="WorldEnvironment" parent="."]
```

4. Crea un nuevo Environment
5. En Sky > Sky Material, selecciona "New ProceduralSkyMaterial"
6. Configura los colores del degradado:
   - Sky Top Color: Azul claro (0.4, 0.6, 1.0)
   - Sky Horizon Color: Azul medio (0.6, 0.8, 1.0)
   - Ground Bottom Color: Verde oscuro (0.1, 0.3, 0.2)
   - Ground Horizon Color: Verde claro (0.3, 0.5, 0.3)

### Opción B: Código GDScript (para main.tscn)

Agregar al inicio del archivo de escena:

```
[sub_resource type="ProceduralSkyMaterial" id="ProceduralSkyMaterial_sky"]
sky_top_color = Color(0.4, 0.6, 1, 1)
sky_horizon_color = Color(0.6, 0.8, 1, 1)
ground_bottom_color = Color(0.1, 0.3, 0.2, 1)
ground_horizon_color = Color(0.3, 0.5, 0.3, 1)

[sub_resource type="Sky" id="Sky_sky"]
sky_material = SubResource("ProceduralSkyMaterial_sky")

[sub_resource type="Environment" id="Environment_env"]
background_mode = 2
sky = SubResource("Sky_sky")
ambient_light_source = 1
```

Luego agregar el nodo:

```
[node name="WorldEnvironment" type="WorldEnvironment" parent="."]
environment = SubResource("Environment_env")
```

## 2. Mejorar Textura del Suelo

### Opción A: Textura Procedural en GDScript

Modifica el material del suelo en main.tscn:

```
[sub_resource type="StandardMaterial3D" id="StandardMaterial3D_ground"]
albedo_color = Color(0.2, 0.7, 0.3, 1)
metallic = 0.0
roughness = 0.8
```

### Opción B: Usar Textura de Imagen

1. Descarga una textura de grass/césped de:
   - https://opengameart.org/
   - https://polyhaven.com/textures
   - https://www.textures.com/ (gratis con registro)

2. Busca "grass texture seamless" o "ground texture"

3. Guarda en `assets/textures/ground.png`

4. Modifica el material:

```
[sub_resource type="StandardMaterial3D" id="StandardMaterial3D_ground"]
albedo_texture = ExtResource("path_to_texture")
uv1_scale = Vector3(10, 10, 10)  # Para repetir la textura
```

## 3. Mejorar Iluminación

Modifica el DirectionalLight3D en main.tscn:

```
[node name="DirectionalLight3D" type="DirectionalLight3D" parent="."]
light_color = Color(1, 0.95, 0.9, 1)  # Luz cálida
light_energy = 1.2
shadow_enabled = true
directional_shadow_mode = 2  # ORTHOGONAL
```

## 4. Agregar Niebla (Opcional)

En el Environment:

```
fog_enabled = true
fog_light_color = Color(0.7, 0.8, 0.9, 1)
fog_density = 0.01
```

## Recursos Recomendados

- **Poly Haven**: https://polyhaven.com/ - Texturas y HDRIs gratis
- **OpenGameArt**: https://opengameart.org/ - Assets de juego
- **Textures.com**: https://www.textures.com/ - Texturas de alta calidad
- **Godot Asset Library**: https://godotengine.org/asset-library/asset

## Resultado Esperado

Después de estos cambios:
- ✅ Cielo con degradado natural
- ✅ Suelo con textura mejorada
- ✅ Iluminación más realista
- ✅ Ambiente más pulido y profesional
