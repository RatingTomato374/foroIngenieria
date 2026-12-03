# Foro Ingeniería — Retro Game 8 Bits (Godot 4.7)

> Proyecto para el **Concurso Nacional de Retro Game 8 Bits** (6.º Foro Nacional de Ingenierías UVM 2026).

## Descripción del juego
*(Completar con el nombre del juego, el tema revelado y una breve descripción.)*

## Mecánicas
*(Describir las mecánicas principales del juego.)*

## Controles
| Acción (`InputMap`) | Teclas | Uso |
|---|---|---|
| `move_up` | `W` / `↑` | Arriba |
| `move_down` | `S` / `↓` | Abajo |
| `move_left` | `A` / `←` | Izquierda |
| `move_right` | `D` / `→` | Derecha |
| `action_a` | `Espacio` / `Z` / `J` | Botón A (saltar / confirmar / acción principal) |
| `action_b` | `Shift` / `X` / `K` | Botón B (atacar / correr / cancelar) |
| `pause` | `Esc` / `P` / `Enter` | Pausa / Start |

## Cumplimiento técnico 8 bits
- **Resolución interna:** `256 × 240 px` (`stretch/mode = viewport`, `aspect = keep`, `scale_mode = integer`, escalado inicial `3×` a `768 × 720 px`, filtro `Nearest`).
- **Paleta de color:** máximo 64 colores *(documentar la paleta elegida)*.
- **Audio:** máximo 5 canales con timbres estilo chiptune *(documentar canales usados)*.
- **Plataforma:** PC (Windows).

## Uso de IA generativa (Declaración obligatoria)
*(Actualizar antes de la entrega final conforme a la Sección 3 de las Bases.)*
- **Herramienta(s) empleada(s):** Antigravity (asistente de programación).
- **Alcance y partes asistidas:** Configuración inicial del repositorio Git, estructura de carpetas, plantillas de `README.md` y `CREDITS.txt`, y configuración base de `project.godot` (resolución `256 × 240 px`, controles y escena principal vacía).
- **Trabajo original del equipo:** *(Describir aquí el código, diseño, arte y audio realizados por el equipo.)*

---

## Estructura del proyecto (para el equipo)
- `shared/` — Escena principal (`main.tscn`), `GameManager` autoload y assets compartidos.
- `angel/` — Trabajo de Angel Francisco.
- `diego/` — Trabajo de Diego Eduardo.
- `luis/` — Trabajo de Luis Angel.
- `sebastian/` — Trabajo de Sebastian.

## Reglas rápidas de Git para el equipo
1. **Cada quien trabaja solo dentro de su carpeta.** Hagan sus escenas autocontenidas ahí para que luego se instancien en `shared/main.tscn`.
2. **Solo una persona edita `shared/main.tscn`** para integrar todo.
3. **No tocar `project.godot` sin avisar** (ya tiene la resolución 256×240, controles 8-bit y `GameManager`).
4. **Cerrar Godot** antes de hacer `git pull` o cambiar de rama.
5. **Clonar fuera de OneDrive** (ej. `C:\Proyectos\foroIngenieria`) y usar **Godot 4.7**.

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
Durante meses, un joven arqueólogo ha investigado la existencia de una antigua civilización conocida como **Aurelia**, la cual desapareció misteriosamente hace cientos de años. Según antiguas leyendas, en algún lugar del desierto se encuentra el Templo de las Arenas Perdidas, un santuario que resguarda una reliquia conocida como *El Corazón de Aurelia*. Convencido de que finalmente ha encontrado su ubicación, el explorador emprende un viaje hacia el desierto hasta descubrir una enorme estructura enterrada bajo la arena.

Al ingresar al templo, comienza a explorar sus misteriosos pasillos y antiguas cámaras, hasta que accidentalmente activa un mecanismo que provoca el cierre de la entrada y bloquea su única salida. Ahora, atrapado en un lugar lleno de trampas, acertijos y caminos ocultos, deberá recorrer sus laberintos, recolectar objetos y superar los peligros que protegen el santuario. Su objetivo será encontrar el Corazón de Aurelia y descubrir los secretos de aquella civilización antes de quedar sepultado para siempre bajo las arenas del tiempo.