# Guía para Subir el Proyecto a GitHub

## 📝 Paso 1: Crear Repositorio en GitHub

1. Ve a https://github.com
2. Inicia sesión en tu cuenta
3. Click en el botón **+** (arriba a la derecha)
4. Selecciona **New repository**
5. Configura el repositorio:
   - **Repository name**: `squash-the-creeps-godot`
   - **Description**: "Juego 3D en Godot - Squash the Creeps con mejoras adicionales"
   - **Public** o **Private** (según preferencia)
   - **NO** marcar "Initialize with README" (ya tenemos uno)
6. Click en **Create repository**

## 🔗 Paso 2: Conectar Repositorio Local con GitHub

### Opción A: Usando la Terminal de VS Code

Abre la terminal en VS Code (Ctrl + `) y ejecuta:

```powershell
# Navegar a la carpeta del proyecto (si no estás ahí)
cd "c:\Users\DANIEL LOPEZ\Desktop\Actividad (Godot)"

# Agregar el remote de GitHub (reemplaza TU-USUARIO con tu nombre de usuario)
git remote add origin https://github.com/TU-USUARIO/squash-the-creeps-godot.git

# Verificar que se agregó correctamente
git remote -v

# Subir el código a GitHub
git push -u origin master
```

### Opción B: Usando GitHub Desktop

1. Descarga e instala GitHub Desktop: https://desktop.github.com/
2. Abre GitHub Desktop
3. File > Add Local Repository
4. Selecciona la carpeta del proyecto
5. Click en "Publish repository"
6. Configura nombre y descripción
7. Click en "Publish"

## 🔐 Paso 3: Autenticación (si es necesario)

Si GitHub te pide autenticación:

### Personal Access Token (Recomendado)

1. Ve a GitHub.com
2. Click en tu foto de perfil > Settings
3. Developer settings > Personal access tokens > Tokens (classic)
4. Generate new token (classic)
5. Dale un nombre descriptivo: "Godot Project Upload"
6. Selecciona scopes: `repo` (todos los checkboxes bajo repo)
7. Click en "Generate token"
8. **COPIA EL TOKEN** (solo se muestra una vez)
9. Usa este token como contraseña al hacer push

### SSH (Alternativa)

```powershell
# Generar llave SSH (si no tienes una)
ssh-keygen -t ed25519 -C "tu-email@ejemplo.com"

# Copiar la llave pública
cat ~/.ssh/id_ed25519.pub

# Agregar en GitHub: Settings > SSH and GPG keys > New SSH key
```

Luego cambia el remote a SSH:
```powershell
git remote set-url origin git@github.com:TU-USUARIO/squash-the-creeps-godot.git
```

## 📤 Paso 4: Hacer Push de los Cambios

```powershell
# Ver estado actual
git status

# Si hay cambios sin commitear
git add .
git commit -m "Descripción de los cambios"

# Subir a GitHub
git push origin master
```

## 🔄 Workflow para Futuros Cambios

### Cuando hagas cambios en el proyecto:

```powershell
# 1. Ver qué archivos cambiaron
git status

# 2. Agregar cambios al staging
git add .
# O agregar archivos específicos
git add player.gd main.tscn

# 3. Hacer commit con mensaje descriptivo
git commit -m "Add sound effects and particle system"

# 4. Subir a GitHub
git push origin master
```

### Mensajes de Commit Descriptivos

Buenos ejemplos:
```
✅ Add health system with 3 hearts
✅ Implement pause menu with ESC key
✅ Create fast red mob variant
✅ Fix player collision detection bug
✅ Update README with installation guide
```

Malos ejemplos:
```
❌ "cambios"
❌ "fix"
❌ "update"
❌ "asdfasdf"
```

## 🌿 Buenas Prácticas con Git

### Estructura de Commits

Usa commits frecuentes y específicos:

```powershell
# En lugar de un commit gigante al final
git commit -m "Everything working"

# Haz commits por cada funcionalidad
git commit -m "Add player movement script"
git commit -m "Create mob spawning system"
git commit -m "Implement combo score multiplier"
```

### Usar Branches (Ramas) para Nuevas Funcionalidades

```powershell
# Crear una rama para nueva funcionalidad
git checkout -b feature/particle-effects

# Trabajar en la funcionalidad...
# Hacer commits...

# Regresar a master
git checkout master

# Fusionar la rama (merge)
git merge feature/particle-effects

# Subir cambios
git push origin master
```

### Ignorar Archivos Grandes

El `.gitignore` ya está configurado para ignorar:
- Carpeta `.godot/` (archivos de caché)
- Archivos de importación
- Builds exportados

## 📋 Checklist Pre-Upload

Antes de subir a GitHub, verifica:

- [ ] `.gitignore` está correctamente configurado
- [ ] README.md está actualizado
- [ ] No hay contraseñas o datos sensibles en el código
- [ ] Todos los archivos necesarios están incluidos
- [ ] El proyecto funciona correctamente
- [ ] Los commits tienen mensajes descriptivos

## 🎯 Estructura Recomendada de README en GitHub

Tu README.md ya tiene:

- ✅ Título y descripción
- ✅ Características implementadas
- ✅ Instrucciones de instalación
- ✅ Controles del juego
- ✅ Recursos utilizados
- ✅ Créditos

Puedes agregar:
- 🖼️ Screenshots del juego
- 🎥 GIF animado del gameplay
- ⭐ Badges (shields.io)

### Agregar Screenshots

1. Toma capturas del juego (F12 en Windows)
2. Guárdalas en carpeta `screenshots/`
3. En README.md:

```markdown
## 📸 Screenshots

![Gameplay](screenshots/gameplay.png)
![Menu](screenshots/pause_menu.png)
```

### Agregar Badge

```markdown
![Godot](https://img.shields.io/badge/Godot-4.3-blue)
![License](https://img.shields.io/badge/license-MIT-green)
```

## 🔍 Ver el Repositorio

Una vez subido, tu proyecto estará en:
```
https://github.com/TU-USUARIO/squash-the-creeps-godot
```

## 🤝 Colaboración

### Clonar el Repositorio en Otra Computadora

```powershell
git clone https://github.com/TU-USUARIO/squash-the-creeps-godot.git
cd squash-the-creeps-godot
```

### Actualizar con Cambios Remotos

```powershell
# Descargar cambios de GitHub
git pull origin master
```

## 📊 GitHub Pages (Opcional)

Para publicar el juego en la web:

1. Exporta el juego para HTML5 en Godot
2. Coloca los archivos en carpeta `docs/`
3. En GitHub: Settings > Pages
4. Source: Deploy from a branch > `master` > `/docs`
5. Tu juego estará en: `https://TU-USUARIO.github.io/squash-the-creeps-godot`

## 🎓 Comandos Git Útiles

```powershell
# Ver historial de commits
git log --oneline

# Ver cambios en un archivo
git diff player.gd

# Deshacer cambios no commiteados
git checkout -- player.gd

# Ver remote configurado
git remote -v

# Crear tag de versión
git tag v1.0
git push origin v1.0

# Ver ramas
git branch -a
```

## 🆘 Solución de Problemas

### Error: "remote origin already exists"
```powershell
git remote remove origin
git remote add origin https://github.com/TU-USUARIO/squash-the-creeps-godot.git
```

### Error: "failed to push some refs"
```powershell
# Primero descarga cambios remotos
git pull origin master --rebase
# Luego intenta de nuevo
git push origin master
```

### Error: Authentication failed
- Usa un Personal Access Token en vez de tu contraseña
- O configura SSH keys

### Archivo muy grande
```powershell
# Si accidentalmente agregaste un archivo grande
git rm --cached archivo_grande.exe
echo "*.exe" >> .gitignore
git commit -m "Remove large file"
```

## ✅ Verificación Final

Después de subir, verifica en GitHub:

1. ✅ Todos los archivos están presentes
2. ✅ README se visualiza correctamente
3. ✅ .gitignore está funcionando (no hay carpeta .godot/)
4. ✅ El código se ve correctamente formateado
5. ✅ Los commits aparecen con tus datos

---

## 🎉 ¡Listo!

Tu proyecto ahora está en GitHub y puedes:
- ✅ Compartir el link con profesores/compañeros
- ✅ Agregar colaboradores
- ✅ Hacer pull requests
- ✅ Abrir issues para bugs
- ✅ Tener un portfolio en línea

**URL del proyecto**: `https://github.com/TU-USUARIO/squash-the-creeps-godot`

---

**¡Happy Coding! 🚀**
