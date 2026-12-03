# Foro Ingeniería (Godot 4.7)

## Estructura del proyecto
- `shared/` — Escena principal (`main.tscn`), autoloads y assets compartidos.
- `angel/` — Trabajo de Angel Francisco.
- `diego/` — Trabajo de Diego Eduardo.
- `luis/` — Trabajo de Luis Angel.
- `sebastian/` — Trabajo de Sebastian.

## Reglas rápidas para no batir el repo
1. **Cada quien trabaja solo dentro de su carpeta.** Hagan sus escenas autocontenidas ahí (ej. `diego/player.tscn`) para que luego se instancien en `shared/`.
2. **Solo una persona edita `shared/main.tscn`** para integrar todo.
3. **Avisar antes de tocar `project.godot`** (Input Map, Autoloads, Project Settings).
4. **Cerrar Godot** antes de hacer `git pull` o cambiar de rama.
5. **Misma versión de Godot (4.7)** para todos y clonar el repo **fuera de OneDrive** (ej. `C:\Proyectos\foroIngenieria`).

## Flujo de Git sugerido
```bash
# Crear tu rama la primera vez
git checkout -b tu-nombre

# Guardar cambios
git add .
git commit -m "descripción corta de lo que hiciste"
git push -u origin tu-nombre

# Traer cambios de main a tu rama
git fetch origin
git merge origin/main
```
