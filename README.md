# El Corazón de Aurelia — Retro Game 8 Bits (Godot 4.7)

> Proyecto para el **Concurso Nacional de Retro Game 8 Bits** (6.º Foro Nacional de Ingenierías UVM 2026).

## Historia

Durante meses, un joven arqueólogo ha investigado la existencia de una antigua civilización conocida como **Aurelia**, la cual desapareció misteriosamente hace cientos de años. Según antiguas leyendas, en algún lugar del desierto se encuentra el **Templo de las Arenas Perdidas**, un santuario que resguarda una reliquia conocida como ***El Corazón de Aurelia***. Convencido de que finalmente ha encontrado su ubicación, el explorador emprende un viaje hacia el desierto hasta descubrir una enorme estructura enterrada bajo la arena.

Al ingresar al templo, comienza a explorar sus misteriosos pasillos y antiguas cámaras, hasta que accidentalmente activa un mecanismo que provoca el cierre de la entrada y bloquea su única salida. Ahora, atrapado en un lugar lleno de trampas, acertijos y caminos ocultos, deberá recorrer sus laberintos, recolectar objetos y superar los peligros que protegen el santuario. Su objetivo será encontrar ***El Corazón de Aurelia*** y descubrir los secretos de aquella civilización antes de quedar sepultado para siempre bajo las arenas del tiempo.

## Mecánicas y Etapas

Aventura **2D Top-Down de 3 pantallas (`256 × 240 px`)** contra reloj (*arenas del tiempo*, `180 s`) y con **3 corazones de vida**:

1. **Pantalla 1 — El Laberinto del Templo:** Recorrer los pasillos, recolectar monedas/reliquias, esquivar trampas, descubrir **2 caminos secretos** (`A` y `B`) y llegar a la salida (`EXIT`).
2. **Pantalla 2 — El Desafío del Guardián:** Cruzar el puente sobre la fosa del templo y hablar con el **Guardián de Aurelia** (`?`) para resolver un **acertijo** de 3 opciones, abrir el cofre y desbloquear el paso al santuario.
3. **Pantalla 3 — El Santuario del Corazón:** Superar las trampas finales y activar **2 interruptores** para quitar la barrera y tomar **El Corazón de Aurelia** antes de que se acabe el tiempo.

## Controles

| Acción (`InputMap`) | Teclas | Uso |
|---|---|---|
| `move_up` | `W` / `↑` | Moverse arriba / opción arriba |
| `move_down` | `S` / `↓` | Moverse abajo / opción abajo |
| `move_left` | `A` / `←` | Moverse izquierda |
| `move_right` | `D` / `→` | Moverse derecha |
| `action_a` | `Espacio` / `Z` / `J` | Interactuar / confirmar diálogo |
| `action_b` | `Shift` / `X` / `K` | Acción secundaria / cancelar |
| `pause` | `Esc` / `P` / `Enter` | Pausa / Start |

---

## Convenciones obligatorias (leer antes de programar)

Para que las escenas de los 4 integrantes encajen a la primera sin errores:

- **Cuadrícula:** pantalla de `256 × 240 px`, tiles y sprites de **`16 × 16 px`** (`16` columnas × `15` filas).
- **Zona reservada para el HUD:** la **fila superior (`y = 0..15`)** siempre se deja libre para el HUD. Todo mapa jugable va en `y = 16..239`.
- **Grupo del jugador:** el nodo raíz del jugador debe estar en el grupo **`player`** (en minúsculas).
- **Capas de colisión (*Collision Layers*):**
  - **Layer `1`:** Paredes, fosas y barreras sólidas (`TileMapLayer` / `StaticBody2D`).
  - **Layer `2`:** Jugador (`CharacterBody2D`, Mask `1`).
  - **Layer `3`:** Trampas, monedas, interruptores, NPC y salidas (`Area2D`, Mask `2` para detectar solo al jugador).
- **Contrato único de `GameManager` (`res://shared/game_manager.gd`):** todos los scripts usan exactamente estos nombres:
  - **Variables:** `hp` (`int`, inicia en `3`), `coins` (`int`, inicia en `0`), `time_left` (`float`, inicia en `180.0`), `current_screen` (`int`: `1`, `2` o `3`).
  - **Señales:** `hp_changed(new_hp)`, `coins_changed(new_coins)`, `time_changed(seconds_left)`, `screen_requested(screen_number)`, `victory()`, `game_over()`.
  - **Métodos:** `GameManager.damage_player(amount := 1)`, `GameManager.add_coin(amount := 1)`, `GameManager.go_to_screen(screen_number)`, `GameManager.win_game()`, `GameManager.reset_game()`.

---

## Tablero de tareas asignadas

> **Cómo usarlo:** cada integrante trabaja **solo en su carpeta asignada** y va cambiando **Estado** (`Pendiente` → `En progreso` → `Listo`). Empiecen con cuadros de color `16×16` como placeholder si aún no llega el sprite final.

| ID | Módulo | Archivo(s) exacto(s) | Nodos y qué debe hacer exactamente | Criterio de "Listo" | Responsable | Estado |
|---|---|---|---|---|---|---|
| **1A** | **Jugador (movimiento)** | `diego/player.tscn`<br>`diego/player.gd` | Raíz `CharacterBody2D` (`Player`, grupo `player`, Layer `2`, Mask `1`). Hijos: `Sprite2D` (`16×16`), `CollisionShape2D` (`RectangleShape2D` de `12×12` para no atorarse en pasillos), `Area2D` (`InteractArea`, `18×18`, Mask `3`). Movimiento en 4 direcciones con `speed = 70.0` usando `Input.get_vector("move_left", "move_right", "move_up", "move_down")` y `move_and_slide()`. | Camina fluido en `256×240` y choca limpio contra paredes de Layer `1`. | Diego (Avelino) | Pendiente |
| **1B** | **Jugador (daño e interacción)** | `diego/player.gd` | 1) Crear método público `take_damage(amount: int = 1)`: si no está invencible, llama `GameManager.damage_player(amount)`, activa invencibilidad de `1.0 s` y parpadea (`modulate.a`).<br>2) Al pulsar `Input.is_action_just_pressed("action_a")`, recorre `InteractArea.get_overlapping_areas()` y si un área tiene `has_method("interact")`, llama `area.interact()`. | Al recibir daño parpadea 1 s sin volver a dañarse; `action_a` dispara `interact()`. | Diego (Avelino) | Pendiente |
| **1C** | **Pantalla 1: Laberinto** | `diego/screen_1_maze.tscn`<br>`diego/screen_1_maze.gd` | Raíz `Node2D` (`Screen1Maze`). Hijos: `TileMapLayer` (`shared/assets/tileset.tres`, mapa en `y = 16..239`), `Marker2D` llamado `SpawnPoint` (abajo al centro), `Area2D` llamado `ExitArea` (arriba al centro, Mask `2`), instancias de monedas y 1–2 picos. Incluir **Camino Secreto A** (izquierda, con tesoro) y **Camino Secreto B** (derecha, atajo o tesoro). Cuando `body.is_in_group("player")` entra a `ExitArea`, llama `GameManager.go_to_screen(2)`. | Puedes ir de `SpawnPoint` a los 2 caminos secretos y salir por `ExitArea` hacia Pantalla 2. | Diego (Avelino) | Pendiente |
| **2A** | **Pantalla 2: Puente y Guardián** | `luis/screen_2_challenge.tscn`<br>`luis/screen_2_challenge.gd`<br>`luis/guardian_npc.tscn`<br>`luis/guardian_npc.gd` | **`screen_2_challenge.tscn` (`Node2D`):** `TileMapLayer` (camino central, fosa con colisión Layer `1` y puente transitable), `Marker2D` (`SpawnPoint` abajo), instancia de `guardian_npc.tscn`, `Sprite2D` (`Chest`), `StaticBody2D` (`ExitBlocker` en Layer `1` bloqueando la salida arriba) y `Area2D` (`ExitArea` arriba que llama `GameManager.go_to_screen(3)`).<br>**`guardian_npc.tscn` (`Area2D`, Layer `3`, Mask `2`):** `Sprite2D` (`16×16`), ícono `?` arriba y `CollisionShape2D` (`20×20`). Tiene método `interact()` que abre `dialog_box.tscn`. Al ganar el acertijo: elimina `ExitBlocker`, cambia `Chest` a abierto y da `GameManager.add_coin(5)`. | Cruzas el puente, interactúas con el Guardián y al acertar se abre el cofre y el paso a Pantalla 3. | Luis Angel | Pendiente |
| **2B** | **Diálogo y Acertijo 8-bit** | `luis/dialog_box.tscn`<br>`luis/dialog_box.gd` | Raíz `CanvasLayer` (`process_mode = PROCESS_MODE_ALWAYS`). Hijos: `PanelContainer` abajo (`240×80 px`), `VBoxContainer` con `Label` (`QuestionLabel` con un acertijo corto de Aurelia) y 3 `Button` (`Option1`, `Option2`, `Option3`). Emite señales `riddle_solved` y `riddle_failed`. Al abrirse pausa el árbol (`get_tree().paused = true`); permite mover selección con `move_up`/`move_down` y elegir con `action_a` o clic. Correcta → mensaje breve, despausa, emite `riddle_solved` y cierra. Incorrecta → llama `GameManager.damage_player(1)`, muestra aviso y emite `riddle_failed`. | Se navega con teclado sin errores; fallar quita 1 vida y acertar dispara `riddle_solved`. | Luis Angel | Pendiente |
| **3A** | **Objetos y Trampas reusables** | `angel/spikes.tscn` + `.gd`<br>`angel/switch.tscn` + `.gd`<br>`angel/collectible.tscn` + `.gd` | Todas son `Area2D` (`16×16`, Layer `3`, Mask `2`) con `Sprite2D` y `CollisionShape2D`:<br>1) **`spikes`:** `Timer` de `1.5 s` que alterna `is_active` y sprite (`off`/`on`); si está activo y toca grupo `player`, llama `body.take_damage(1)`.<br>2) **`switch`:** señal `activated`; al pisarlo grupo `player` (una sola vez), cambia sprite a presionado y emite `activated`.<br>3) **`collectible`:** `@export var value: int = 1`; al tocarlo grupo `player`, llama `GameManager.add_coin(value)` y `queue_free()`. | Las 3 escenas funcionan independientes en una escena de prueba con un nodo en grupo `player`. | Angel Francisco | Pendiente |
| **3B** | **Pantalla 3: Santuario y Corazón** | `angel/screen_3_sanctuary.tscn`<br>`angel/screen_3_sanctuary.gd`<br>`angel/heart_relic.tscn`<br>`angel/heart_relic.gd` | **`screen_3_sanctuary.tscn` (`Node2D`):** `TileMapLayer` (cámara final `256×240`), `Marker2D` (`SpawnPoint` abajo), 3–4 `spikes.tscn`, **2 `switch.tscn`**, `StaticBody2D` (`Barrier`, Layer `1`, protegiendo el pedestal) y `heart_relic.tscn` arriba al centro. El script conecta las señales `activated` de ambos `switch`; al llegar a `2`, elimina `Barrier` (`Barrier.queue_free()`).<br>**`heart_relic.tscn` (`Area2D`, Layer `3`, Mask `2`):** al tocarlo grupo `player`, llama `GameManager.win_game()` y `queue_free()`. | Activas 2 interruptores esquivando picos, desaparece la barrera y tocar el Corazón dispara victoria. | Angel Francisco | Pendiente |
| **4A** | **Arte 8-bit y Tileset** | `shared/assets/palette.txt`<br>`shared/assets/tileset.png`<br>`shared/assets/tileset.tres`<br>`shared/assets/font.ttf`<br>`shared/assets/sprites/*.png` | 1) Elegir paleta fija de **≤ 16 colores** y anotar sus HEX en `palette.txt`.<br>2) Crear `tileset.png` (`16×16` por tile: suelo arena, muro templo, muro secreto agrietado, fosa/abismo, puente, pedestal, antorcha) + `tileset.tres` con colisión en Layer `1` para muros y fosa. **Subir versión placeholder en los primeros 15 min** y luego reemplazar el PNG.<br>3) Crear sprites `16×16` PNG transparentes: `player.png`, `guardian.png`, `spikes_off.png`, `spikes_on.png`, `switch_off.png`, `switch_on.png`, `coin.png`, `chest_closed.png`, `chest_open.png`, `heart_relic.png`, `hud_heart.png`.<br>4) Agregar 1 fuente pixel art (`font.ttf`) libre y anotarla en `CREDITS.txt`. | Todos los mapas usan `shared/assets/tileset.tres` sin errores y respetan ≤ 16 colores. | Sebastian | Pendiente |
| **4B** | **UI, HUD y Menús** | `sebastian/hud.tscn` + `.gd`<br>`sebastian/title_screen.tscn` + `.gd`<br>`sebastian/end_screen.tscn` + `.gd`<br>`sebastian/pause_menu.tscn` + `.gd` | Todo diseñado en `256×240` con `font.ttf`:<br>1) **`hud.tscn`:** barra superior `256×16 px` escuchando `GameManager.hp_changed` (3 corazones), `coins_changed` y `time_changed` (`MM:SS`).<br>2) **`title_screen.tscn`:** título, 2 líneas de historia, botón `JUGAR` (`GameManager.reset_game()`).<br>3) **`end_screen.tscn`:** método `show_result(is_victory: bool)` mostrando victoria o derrota + puntaje/tiempo + botón `REINTENTAR`.<br>4) **`pause_menu.tscn`:** abre/cierra con `pause`, botones `CONTINUAR` y `REINICIAR`. | Flujo completo Título → HUD activo → Pausa → Victoria / Game Over → Reintentar sin textos cortados. | Sebastian | Pendiente |
| **4C** | **Audio Chiptune (≤ 5 canales)** | `shared/assets/audio/bgm_temple.ogg`<br>`shared/assets/audio/sfx_coin.wav`<br>`shared/assets/audio/sfx_damage.wav`<br>`shared/assets/audio/sfx_switch.wav`<br>`shared/assets/audio/sfx_door.wav`<br>`shared/assets/audio/sfx_win.wav`<br>`shared/assets/audio/sfx_gameover.wav` | 1) Componer 1 música loop en **BeepBox.co** usando **máx. 4 canales** (2 Square, 1 Triangle, 1 Noise) y exportar a `bgm_temple.ogg`.<br>2) Generar los 6 SFX retro en **jsfxr** o **Chiptone**.<br>3) Reproducir con 1 `AudioStreamPlayer` para música + 1 para SFX en `main.tscn` (garantiza ≤ 5 canales simultáneos). | Suena música en loop + SFX clave sin saturar ni pasar de 5 canales chiptune. | Sebastian | Pendiente |
| **4D** | **Integración y Entregables** | `shared/game_manager.gd`<br>`shared/main.tscn`<br>`shared/main.gd`<br>`builds/ElCorazonDeAurelia.exe`<br>`README.md` y `CREDITS.txt` | 1) Implementar el contrato exacto en `shared/game_manager.gd` (vidas, monedas, timer `180 s`, señales y métodos).<br>2) En `shared/main.tscn` + `main.gd`: instanciar UI y cambiar entre `screen_1_maze`, `screen_2_challenge` y `screen_3_sanctuary` colocando `player.tscn` en cada `SpawnPoint`.<br>3) Exportar `.exe` de Windows y probarlo fuera de Godot.<br>4) Completar `README.md`, `CREDITS.txt` y grabar **video demo de 1 a 3 min**. | El `.exe` corre estable en Windows de principio a fin, con documentación y video listos. | Sebastian | Pendiente |

### Reparto asignado
- **Bloque 1 — Diego (Avelino) (`diego/`):** Jugador + Pantalla 1 Laberinto (`1A`, `1B`, `1C`)
- **Bloque 2 — Luis Angel (`luis/`):** Pantalla 2 Puente/Guardián + Diálogo/Acertijo (`2A`, `2B`)
- **Bloque 3 — Angel Francisco (`angel/`):** Trampas/Objetos + Pantalla 3 Santuario (`3A`, `3B`)
- **Bloque 4 — Sebastian (`sebastian/` + `shared/`):** Arte 8-bit + UI/HUD + Audio + Integración (`4A`, `4B`, `4C`, `4D`)

---

## Cumplimiento técnico 8 bits

- **Resolución interna:** `256 × 240 px` (`stretch/mode = viewport`, `aspect = keep`, `scale_mode = integer`, escalado inicial `3×` a `768 × 720 px`, filtro `Nearest`).
- **Paleta de color:** máximo 64 colores *(objetivo del equipo: paleta fija de ≤ 16 colores documentada en `shared/assets/palette.txt`)*.
- **Audio:** máximo 5 canales con timbres estilo chiptune *(4 canales música + 1 canal SFX)*.
- **Plataforma:** PC (Windows).

## Uso de IA generativa (Declaración obligatoria)

*(Actualizar antes de la entrega final conforme a la Sección 3 de las Bases.)*
- **Herramienta(s) empleada(s):** Antigravity (asistente de programación).
- **Alcance y partes asistidas:** Configuración inicial del repositorio Git, estructura de carpetas, configuración base de `project.godot` (`256 × 240 px`, controles y escena principal vacía), y apoyo en organización de tareas, especificaciones técnicas y formato de `README.md` / `CREDITS.txt`.
- **Trabajo original del equipo:** *(Describir aquí la historia, código, diseño de niveles, arte y audio realizados por el equipo.)*

---

## Estructura del proyecto y reglas de Git

- `shared/` — Escena principal (`main.tscn`), `GameManager` autoload y assets compartidos (`assets/tileset.png`, `assets/sprites/`, `assets/audio/`, `assets/font.ttf`). *(Sebastian)*
- `diego/` — Bloque 1: Diego Eduardo Avelino (Jugador + Pantalla 1).
- `luis/` — Bloque 2: Luis Angel (Pantalla 2 + Diálogo/Acertijo).
- `angel/` — Bloque 3: Angel Francisco (Trampas/Objetos + Pantalla 3).
- `sebastian/` — Bloque 4: Sebastian (UI/HUD + Integración).

1. **Cada quien trabaja solo dentro de su carpeta.** Hagan sus escenas autocontenidas ahí para que luego se instancien en `shared/main.tscn`.
2. **Solo una persona edita `shared/main.tscn`** para integrar todo.
3. **No tocar `project.godot` sin avisar** (ya tiene la resolución `256×240`, controles 8-bit y `GameManager`).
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
