# El Corazón de Aurelia — Retro Game 8 Bits (Godot 4.7)

> Proyecto para el **Concurso Nacional de Retro Game 8 Bits** (6.º Foro Nacional de Ingenierías UVM 2026).

## Historia

Durante meses, un joven arqueólogo ha investigado la existencia de una antigua civilización conocida como **Aurelia**, la cual desapareció misteriosamente hace cientos de años. Según antiguas leyendas, en algún lugar del desierto se encuentra el **Templo de las Arenas Perdidas**, un santuario que resguarda una reliquia conocida como ***El Corazón de Aurelia***. Convencido de que finalmente ha encontrado su ubicación, el explorador emprende un viaje hacia el desierto hasta descubrir una enorme estructura enterrada bajo la arena.

Al ingresar al templo, comienza a explorar sus misteriosos pasillos y antiguas cámaras, hasta que accidentalmente activa un mecanismo que provoca el cierre de la entrada y bloquea su única salida. Ahora, atrapado en un lugar lleno de trampas, acertijos y caminos ocultos, deberá recorrer sus laberintos, recolectar objetos y superar los peligros que protegen el santuario. Su objetivo será encontrar ***El Corazón de Aurelia*** y descubrir los secretos de aquella civilización antes de quedar sepultado para siempre bajo las arenas del tiempo.

## Mapa de 6 pantallas y mecánicas

Aventura **2D Top-Down de 6 pantallas (`256 × 240 px`)** contra reloj (*arenas del tiempo*, `180 s`) y con **3 corazones de vida**:

```text
                       [3. Santuario del Corazón]   (angel/screen_3_sanctuary.tscn)
                                   ▲
                       [2. Puente Roto + Guardián]  (luis/screen_2_challenge.tscn)
                                   ▲ (reparar puente con 3 tablones)
  [11. Secreto A] ◄─── [1. Laberinto Central] ───► [12. Secreto B]
   (Tablón #2)          (Tablón #1)                 (Tablón #3)
                                   ▲
                       [0. Lobby: Entrada Sellada]  (diego/screen_0_lobby.tscn)
```

- **ID `0` — Lobby (Entrada Sellada):** Kami entra al templo, la puerta se sella detrás y el jugador practica controles/interacción antes de pasar arriba al Laberinto.
- **ID `1` — Laberinto Central:** Pasillos con monedas, picos, **Tablón #1** y accesos a izquierda (**Secreto A**), derecha (**Secreto B**) y arriba (**Puente**).
- **ID `11` — Camino Secreto A:** Cámara lateral con trampas que guarda el **Tablón #2** + monedas (regresa al Laberinto).
- **ID `12` — Camino Secreto B:** Cámara lateral con mini acertijo de interruptor/trampa que guarda el **Tablón #3** + monedas (regresa al Laberinto).
- **ID `2` — Puente Roto y El Guardián:** El puente está roto; al juntar los **3 tablones** puedes repararlo (`Z`/`Espacio`), cruzar la fosa y resolver el **acertijo del Guardián** para abrir el paso al Santuario (si te faltan tablones, puedes bajar al Laberinto).
- **ID `3` — Santuario del Corazón:** Trampas finales, enemigo patrullero, **2 interruptores** que quitan la barrera y **El Corazón de Aurelia** → ¡Victoria!

## Controles

| Acción (`InputMap`) | Teclas | Uso |
|---|---|---|
| `move_up` | `W` / `↑` | Moverse arriba / opción arriba |
| `move_down` | `S` / `↓` | Moverse abajo / opción abajo |
| `move_left` | `A` / `←` | Moverse izquierda |
| `move_right` | `D` / `→` | Moverse derecha |
| `action_a` | `Espacio` / `Z` / `J` | Interactuar (puente / Guardián) / confirmar diálogo |
| `action_b` | `Shift` / `X` / `K` | Acción secundaria / cancelar |
| `pause` | `Esc` / `P` / `Enter` | Pausa / Start |

---

## Convenciones obligatorias (leer antes de programar)

- **Cuadrícula:** pantalla de `256 × 240 px`, tiles de **`16 × 16 px`**. Fila superior (`y = 0..15`) reservada para el HUD; mapa jugable en `y = 16..239`.
- **Paleta 8-bit estricta:** máximo **64 colores** en todo el proyecto (**22 colores exactos** en `shared/assets/palette.txt`). **NO meter imágenes `.jpg` sin cuantizar** (riesgo de descalificación).
- **Grupo del jugador:** `player` (en minúsculas).
- **Capas de colisión (*Collision Layers*):**
  - **Layer `1` (`bitmask 1`):** Paredes, fosas, `BridgeBlocker`, `ExitBlocker` y `Barrier`.
  - **Layer `2` (`bitmask 2`):** Jugador (`CharacterBody2D`, Mask `1`).
  - **Layer `3` (`bitmask 4`):** Trampas, monedas, tablones, interruptores, NPC, `BridgeInteract` y salidas (`Area2D`, Mask `2`).
- **Contrato de `GameManager` (`res://shared/game_manager.gd`):**
  - **Variables:** `hp` (`3`), `coins` (`0`), `planks` (`0..3`, `PLANKS_REQUIRED = 3`), `bridge_repaired` (`false`), `time_left` (`180.0`), `current_screen`, `next_spawn_name`.
  - **Métodos clave:**
    - `GameManager.go_to_screen(id, spawn_name := "SpawnPoint")` — IDs: `0` Lobby, `1` Laberinto, `11` Secreto A, `12` Secreto B, `2` Puente/Guardián, `3` Santuario.
    - `GameManager.add_plank(1, "plank_1")` — suma tablón único (no se duplica al regresar a la sala).
    - `GameManager.has_collected_plank("plank_1")` — para ocultar el tablón si ya fue recogido.
    - `GameManager.repair_bridge()` — devuelve `true` si hay `3/3` tablones (y avisa por HUD si faltan).
    - `GameManager.show_message("texto")` — muestra aviso retro 2.5 s en el HUD.
    - `GameManager.add_coin(1)`, `GameManager.damage_player(1)`, `GameManager.play_sfx("switch" | "door" | "click")`, `GameManager.win_game()`, `GameManager.reset_game()`.

---

## Tablero de tareas asignadas (6 pantallas — estado real)

> **Estados:** `Listo` · `En progreso` · `Pendiente` · `Nuevo`

| ID | Módulo | Archivo(s) exacto(s) | Qué debe hacer exactamente | Criterio de "Listo" | Responsable | Estado |
|---|---|---|---|---|---|---|
| **1A** | **Jugador + animaciones Kami** | `diego/player.tscn`<br>`diego/player.gd`<br>`personaje.tres` | Movimiento 4 direcciones + `AnimatedSprite2D` con Kami, `take_damage(1)`, parpadeo e interacción con `Z`/`Espacio`. **Ajuste recomendado:** bajar `speed` de `200.0` a `~85–100`. | Camina con animación fluida, recibe daño y abre diálogos/puente con `Z`/`Espacio`. | Diego (Avelino) | Listo *(ajustar speed)* |
| **1B** | **[Nuevo] Pantalla 0: Lobby (Entrada Sellada)** | `diego/screen_0_lobby.tscn`<br>`diego/screen_0_lobby.gd` | Raíz `Node2D` con `TileMapLayer` (`tileset.tres`), `SpawnPoint` abajo (`128, 210`), decoración de entrada sellada (puerta cerrada abajo, antorchas, jeroglíficos) y `ExitArea` arriba que llama `GameManager.go_to_screen(1, "SpawnPoint")`. En `_ready()` llamar `GameManager.show_message("La entrada se sello! Busca El Corazon.")`. | El juego arranca en el Lobby, se entiende la historia y al subir entras al Laberinto. | Diego (Avelino) | Nuevo |
| **1C** | **[Nuevo] Pantalla 11: Camino Secreto A** | `diego/screen_1a_secret_a.tscn`<br>`diego/screen_1a_secret_a.gd` | Cuarto lateral `256×240` con `TileMapLayer`, `SpawnPoint` a la derecha (`224, 128`), 2–3 picos (`angel/spikes.tscn`), monedas y el **Tablón #2** (`angel/plank.tscn` con `plank_id = "plank_2"`). `ExitRight` a la derecha regresa al Laberinto llamando `GameManager.go_to_screen(1, "SpawnFromLeft")`. | Entras desde el Laberinto, agarras Tablón #2 esquivando picos y regresas al Laberinto en la puerta izquierda. | Diego (Avelino) | Nuevo |
| **2A** | **Pantalla 1: Laberinto Central** | `luis/screen_1_maze.tscn` *(o `diego/screen_1_maze.tscn`)* + `.gd` | Pintar el laberinto en `TileMapLayer` (`y = 16..239`) con monedas, picos y **Tablón #1** (`plank_id = "plank_1"`). Incluir 4 `Marker2D` (`SpawnPoint` abajo, `SpawnFromTop`, `SpawnFromLeft`, `SpawnFromRight`) y 3 salidas `Area2D`:<br>• Arriba → `go_to_screen(2, "SpawnPoint")`<br>• Izquierda (muro agrietado) → `go_to_screen(11, "SpawnPoint")`<br>• Derecha (muro agrietado) → `go_to_screen(12, "SpawnPoint")` | Laberinto jugable conectado con Lobby, Secreto A, Secreto B y Pantalla 2, con Tablón #1. | Luis Angel | En progreso |
| **2B** | **Pantalla 2: Puente Roto y Guardián** | `luis/screen_2_challenge.tscn`<br>`luis/screen_2_challenge.gd`<br>`luis/guardian_npc.tscn` | Completar mapa en `TileMapLayer`, **corregir `ExitBlocker.constant_linear_velocity` a `(0, 0)`**, agregar `BackArea` abajo (`go_to_screen(1, "SpawnFromTop")`) y **puente roto**: `BridgeBlocker` (`StaticBody2D`, Layer 1), sprite `bridge_broken.png` y `BridgeInteract` (`Area2D`, Layer 3, método `interact()` → llama `GameManager.repair_bridge()`; si devuelve `true`, oculta puente roto, muestra puente reparado y quita `BridgeBlocker`). En `_ready()`, si `GameManager.bridge_repaired` ya es `true`, inicia abierto. | No cruzas sin 3 tablones (puedes volver al Laberinto); al repararlo, pasas al Guardián y luego a Pantalla 3. | Luis Angel | En progreso |
| **2C** | **Diálogo y Acertijo(s) de Aurelia** | `luis/dialog_box.tscn`<br>`luis/dialog_box.gd` | Ya soporta `W`/`S`/flechas y `Z`/`Espacio`/clic. **Mejora:** personalizar 1–2 acertijos originales de Aurelia que quepan limpio en `240×104 px`. | Acertijo original sin textos cortados; acertar abre cofre + paso a Pantalla 3, fallar quita 1 vida. | Luis Angel | En progreso |
| **3A** | **Objetos, Trampas y Tablón** | `angel/spikes.tscn` + `.gd`<br>`angel/switch.tscn` + `.gd`<br>`angel/collectible.tscn` + `.gd`<br>`angel/plank.tscn` + `.gd` | 1) En `switch.gd`: llamar `GameManager.play_sfx("switch")` al activarse.<br>2) **[Nuevo] `angel/plank.tscn` + `.gd`:** `Area2D` (`16×16`, Layer 3, Mask 2) con `shared/assets/sprites/plank.png` y `@export var plank_id: String = "plank_1"`. En `_ready()`: si `GameManager.has_collected_plank(plank_id)`, `queue_free()`. Al entrar `player`: `GameManager.add_plank(1, plank_id)` y `queue_free()`. | Picos, switch con sonido, moneda y tablón (sin duplicarse al volver) funcionan perfecto. | Angel Francisco | En progreso |
| **3B** | **Pantalla 3: Santuario (corregir fondo 8-bit)** | `angel/screen_3_sanctuary.tscn`<br>`angel/screen_3_sanctuary.gd`<br>`angel/heart_relic.tscn` | **CRÍTICO (riesgo de descalificación):** `angel/fondo_escena_3.jpg` mide `1200×896` y tiene **41,309 colores** (el máximo son 64). Sustituirlo por fondo pintado con `TileMapLayer` o versión `256×240` cuantizada a la paleta de 16 colores. Quitar el botón flotante `angel/control.tscn` (ya está en el menú de pausa) y reproducir `GameManager.play_sfx("door")` al abrir `Barrier`. | Pantalla 3 cumple ≤ 64 colores, sin botón flotante, con 2 switches + barrera + Corazón de Aurelia. | Angel Francisco | En progreso |
| **3C** | **[Nuevo] Enemigo patrullero** | `angel/patrol_enemy.tscn`<br>`angel/patrol_enemy.gd` | `Area2D` (`16×16`, Layer 3, Mask 2) con `shared/assets/sprites/enemy_scarab.png` que patrulla ida y vuelta (`@export var move_offset := Vector2(48, 0)`, `speed := 35.0`) y llama `body.take_damage(1)` al tocar al jugador. Colocar 1 en Pantalla 3 (y opcionalmente en Laberinto). | Escarabajo guardián patrullando limpio en Pantalla 3 (sube el 20% de Jugabilidad). | Angel Francisco | Nuevo |
| **4A** | **Arte 8-bit, Fuente y Sprites** | `shared/assets/palette.txt`<br>`shared/assets/tileset.png/tres`<br>`shared/assets/font.ttf`<br>`shared/assets/retro_theme.tres`<br>`shared/assets/sprites/*.png` | Paleta fija **22 colores exactos** (≤ 64), tileset, Kami (4 dir + 10 frames), Press Start 2P, tema retro global y nuevos sprites `plank.png`, `bridge_broken.png` y `enemy_scarab.png`. | Todos los sprites y fuentes listos en `shared/assets/` respetando 22 colores. | Sebastian | Listo |
| **4B** | **UI, HUD (tablones + avisos) y Menús** | `sebastian/hud.tscn` + `.gd`<br>`sebastian/title_screen.tscn` + `.gd`<br>`sebastian/pause_menu.tscn` + `.gd`<br>`sebastian/end_screen.tscn` + `.gd` | HUD con 3 corazones, monedas, **tablones (`0/3`)**, código de sala (`LOB/LAB/S-A/S-B/PTE/SNT`), reloj `MM:SS` y **banner de avisos** (`2.5 s`). Botón **`SALIR`** en título y pausa. | Flujo UI completo sin textos cortados y con avisos claros para el jugador. | Sebastian | Listo |
| **4C** | **Audio Chiptune (≤ 5 canales)** | `shared/assets/audio/*.ogg`<br>`shared/assets/audio/*.wav` | `bgm_temple.ogg` (*Desert theme* CC0) en loop + 5 SFX de jsfxr conectados y acreditados. | Música y SFX suenan sin saturar y están acreditados. | Sebastian | Listo |
| **4D** | **[Nuevo] Pantalla 12: Camino Secreto B** | `sebastian/screen_1b_secret_b.tscn`<br>`sebastian/screen_1b_secret_b.gd` | Cuarto lateral `256×240` con `TileMapLayer`, `SpawnPoint` a la izquierda (`32, 128`), 1 interruptor (`angel/switch.tscn`) + barrera pequeña o picos guardando el **Tablón #3** (`plank_id = "plank_3"`). `ExitLeft` a la izquierda regresa al Laberinto (`GameManager.go_to_screen(1, "SpawnFromRight")`). | Entras desde la derecha del Laberinto, obtienes Tablón #3 y regresas en la puerta derecha. | Sebastian | Nuevo |
| **4E** | **Integración y Entregables finales** | `shared/game_manager.gd`<br>`shared/main.tscn` + `.gd`<br>`builds/ElCorazonDeAurelia.exe`<br>`README.md` y `CREDITS.txt` | `GameManager v2` + `main.gd` listos para las 6 pantallas. **Falta para mañana:** probar todo integrado de inicio a fin, exportar `.exe` Windows y probarlo fuera de Godot, llenar apellidos en `CREDITS.txt`, cerrar `README.md` y grabar **video demo de 1 a 3 min**. | `.exe` corre completo en Windows, cumple todos los límites 8-bit, con `README`, `CREDITS` y video listos. | Sebastian | En progreso |

---

### Alertas técnicas detectadas (arreglar antes de entregar)
1. **CRÍTICO — `angel/fondo_escena_3.jpg`:** mide `1200×896` y tiene **41,309 colores** (viola el máximo de **64 colores** de las bases). Reemplazar por tiles o versión `256×240` cuantizada a 16 colores.
2. **`luis/screen_2_challenge.tscn`:** `ExitBlocker` tiene `constant_linear_velocity = Vector2(128, 24)` — ponerlo en `(0, 0)`.
3. **Velocidad de Kami (`diego/player.gd`):** `speed = 200.0` es muy rápida para `256×240`; probar `85.0`–`100.0`.

---

## Cumplimiento técnico 8 bits

- **Resolución interna:** `256 × 240 px` (`stretch/mode = viewport`, `aspect = keep`, `scale_mode = integer`, escalado inicial `3×` a `768 × 720 px`, filtro `Nearest`).
- **Paleta de color:** máximo 64 colores (**22 colores exactos** en `shared/assets/palette.txt`, pendiente corregir `angel/fondo_escena_3.jpg`).
- **Audio:** máximo 5 canales con timbres estilo chiptune (música *Desert theme* CC0 + 1 canal SFX de jsfxr).
- **Plataforma:** PC (Windows).

## Uso de IA generativa (Declaración obligatoria)

*(Actualizar antes de la entrega final conforme a la Sección 3 de las Bases.)*
- **Herramienta(s) empleada(s):** Antigravity (asistente de programación).
- **Alcance y partes asistidas:** Configuración inicial del repositorio Git, estructura de carpetas, configuración base de `project.godot` (`256 × 240 px`, controles y tema retro), contrato base de `GameManager` y `main.gd`, assets base `16×16` y recorte/limpieza de los sprites de Kami, y organización del tablero de tareas y formato de `README.md` / `CREDITS.txt`.
- **Trabajo original del equipo:** Historia original (*El Corazón de Aurelia*), diseño del personaje Kami y su animación en `personaje.tres`, diseño y construcción de las 6 pantallas del templo, acertijos del Guardián, selección/creación de efectos de sonido en jsfxr y pruebas/integración final.

---

## Estructura del proyecto y reglas de Git

- `shared/` — Escena principal (`main.tscn`), `GameManager` autoload y assets compartidos. *(Sebastian)*
- `diego/` — Diego Eduardo Avelino (`player`, Lobby `screen_0_lobby`, Secreto A `screen_1a_secret_a`).
- `luis/` — Luis Angel (`screen_1_maze`, `screen_2_challenge`, `guardian_npc`, `dialog_box`).
- `angel/` — Angel Francisco (`spikes`, `switch`, `collectible`, `plank`, `patrol_enemy`, `heart_relic`, `screen_3_sanctuary`).
- `sebastian/` — Sebastian (`hud`, `title_screen`, `pause_menu`, `end_screen`, Secreto B `screen_1b_secret_b`).

1. **Cada quien trabaja solo dentro de su carpeta.**
2. **Solo Sebastian edita `shared/`** para evitar conflictos.
3. **No tocar `project.godot` sin avisar** ni subir imágenes `.jpg` sin pasarlas por la paleta de 22 colores.
4. **Cerrar Godot** antes de hacer `git pull` o cambiar de rama.
5. **Clonar fuera de OneDrive** y usar **Godot 4.7**.
