# El Corazón de Aurelia — Retro Game 8 Bits (Godot 4.7)

> Proyecto desarrollado para el **Concurso Nacional de Retro Game 8 Bits** (6.º Foro Nacional de Ingenierías UVM 2026).

## Historia

Durante meses, una joven arqueóloga llamada **Kami** ha investigado la existencia de una antigua civilización conocida como **Aurelia**, la cual desapareció misteriosamente hace cientos de años. Según antiguas leyendas, en algún lugar del desierto se encuentra el **Templo de las Arenas Perdidas**, un santuario que resguarda una reliquia conocida como ***El Corazón de Aurelia***. Convencida de que finalmente ha encontrado su ubicación, la exploradora emprende un viaje hasta descubrir la entrada de aquella antigua estructura.

Al ingresar al templo, activa accidentalmente un mecanismo que provoca el cierre de la entrada y bloquea su única salida. Ahora, atrapada en un lugar lleno de trampas, acertijos y caminos ocultos, deberá recorrer sus laberintos, recolectar **3 tablones ancestrales** para reconstruir el puente sobre la fosa de arena, superar el desafío del **Guardián de Aurelia** y encontrar ***El Corazón de Aurelia*** antes de quedar sepultada para siempre bajo las arenas del tiempo.

---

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
                       [0. Lobby: Entrada Templo]   (diego/screen_0_lobby.tscn)
```

1. **Pantalla `0` — Entrada del Templo (Lobby):** Recorre el sendero exterior hacia la puerta del templo mientras recoges las primeras monedas.
2. **Pantalla `1` — El Laberinto Central:** La entrada se sella detrás de ti. Explora los pasillos del templo, esquiva picos y el escarabajo guardián, toma el **Tablón #1** y descubre las **2 grietas secretas** en los muros izquierdo y derecho.
3. **Pantalla `1.1` — Camino Secreto A (Izquierda):** Cámara oculta de arenas movedizas, picos rítmicos y escarabajo patrullero que resguarda el **Tablón #2**.
4. **Pantalla `1.2` — Camino Secreto B (Derecha):** Cámara oculta con barrera mágica; activa el interruptor inferior para abrir la bóveda y obtener el **Tablón #3**.
5. **Pantalla `2` — El Puente Roto y El Guardián:** Usa los **3 tablones** frente al puente roto (`Z` / `Espacio`) para reconstruirlo (si te faltan, puedes regresar abajo al Laberinto). Al cruzar, responde los **2 acertijos del Guardián de Aurelia** para abrir el cofre y desbloquear la puerta superior.
6. **Pantalla `3` — El Santuario del Corazón:** Supera el laberinto final de trampas y el escarabajo guardián, activa los **2 interruptores** en los extremos del santuario para desactivar la barrera y toma **El Corazón de Aurelia** para ganar.

---

## Controles

| Acción (`InputMap`) | Teclas | Uso |
|---|---|---|
| `move_up` | `W` / `↑` | Moverse arriba / opción arriba |
| `move_down` | `S` / `↓` | Moverse abajo / opción abajo |
| `move_left` | `A` / `←` | Moverse izquierda |
| `move_right` | `D` / `→` | Moverse derecha |
| `action_a` | `Espacio` / `Z` / `J` | Interactuar (reparar puente / hablar con Guardián) y confirmar |
| `action_b` | `Shift` / `X` / `K` | Curar **+1 corazón** a cambio de **3 monedas** |
| `pause` | `Esc` / `P` / `Enter` | Pausa / Continuar / Reiniciar / Salir |

---

## Cumplimiento técnico 8 bits (verificado)

- **Resolución interna:** `256 × 240 px` (`window/stretch/mode = "viewport"`, `aspect = "keep"`, `scale_mode = "integer"`, ventana escalada `3×` a `768 × 720 px`, filtro global `Nearest`). Todas las imágenes del proyecto miden `≤ 256 × 240 px`.
- **Paleta de color:** **29 colores opacos únicos exactos** en todo el proyecto (muy por debajo del máximo permitido de **64 colores**), documentados en `shared/assets/palette.txt`.
- **Audio:** **≤ 5 canales** simultáneos estilo chiptune (`1` `AudioStreamPlayer` para música en loop *Desert theme* CC0 + `1` `AudioStreamPlayer` para efectos 8-bit generados en `jsfxr`).
- **Plataforma:** Ejecutable en PC (Windows `.exe`).

---

## Tablero de tareas del equipo

| ID | Módulo | Carpeta / Archivos | Responsable | Estado |
|---|---|---|---|---|
| **1A** | **Jugador + animaciones de Kami** | `diego/player.tscn`, `diego/player.gd`, `personaje.tres` | Diego Eduardo Avelino | Listo |
| **1B** | **Pantalla 0: Entrada del Templo (Lobby)** | `diego/screen_0_lobby.tscn`, `diego/screen_0_lobby.gd` | Diego Eduardo Avelino | Listo |
| **1C** | **Pantalla 11: Camino Secreto A (Tablón #2)** | `diego/screen_1a_secret_a.tscn`, `diego/screen_1a_secret_a.gd` | Diego Eduardo Avelino | Listo |
| **2A** | **Pantalla 1: Laberinto Central (Tablón #1)** | `luis/screen_1_maze.tscn`, `luis/screen_1_maze.gd` | Luis Angel Arvizu | Listo |
| **2B** | **Pantalla 2: Puente Roto y Guardián** | `luis/screen_2_challenge.tscn`, `luis/broken_bridge.tscn`, `luis/guardian_npc.tscn` | Luis Angel Arvizu | Listo |
| **2C** | **Diálogo y Acertijos de Aurelia** | `luis/dialog_box.tscn`, `luis/dialog_box.gd` | Luis Angel Arvizu | Listo |
| **3A** | **Trampas, Interruptores, Monedas y Tablones** | `angel/spikes.tscn`, `angel/switch.tscn`, `angel/collectible.tscn`, `angel/plank.tscn` | Angel Francisco Juarez | Listo |
| **3B** | **Pantalla 3: Santuario del Corazón** | `angel/screen_3_sanctuary.tscn`, `angel/heart_relic.tscn`, `angel/bg_screen_3.png` | Angel Francisco Juarez | Listo |
| **3C** | **Enemigo patrullero (Escarabajo)** | `angel/patrol_enemy.tscn`, `angel/patrol_enemy.gd` | Angel Francisco Juarez | Listo |
| **4A** | **Paleta 29 colores, Tileset, Sprites y Fuente** | `shared/assets/` (`palette.txt`, `tileset.tres`, `font.ttf`, `retro_theme.tres`, `sprites/`) | Sebastian Guerra Rivera | Listo |
| **4B** | **UI, HUD (vidas, monedas, tablones, avisos) y Menús** | `sebastian/hud.tscn`, `title_screen.tscn`, `pause_menu.tscn`, `end_screen.tscn` | Sebastian Guerra Rivera | Listo |
| **4C** | **Audio Chiptune (música + SFX)** | `shared/assets/audio/` (`bgm_temple.ogg`, `sfx_*.wav`) | Sebastian Guerra Rivera | Listo |
| **4D** | **Pantalla 12: Camino Secreto B (Tablón #3)** | `sebastian/screen_1b_secret_b.tscn`, `sebastian/screen_1b_secret_b.gd` | Sebastian Guerra Rivera | Listo |
| **4E** | **Integración, Export `.exe` y Video demo (1–3 min)** | `shared/game_manager.gd`, `shared/main.tscn`, `builds/ElCorazonDeAurelia.exe` | Sebastian Guerra Rivera | En cierre (exportar `.exe` y video) |

---

## Uso de IA generativa (Declaración obligatoria)

Conforme a la Sección 3 de las Bases del 6.º Foro Nacional de Ingenierías UVM 2026:
- **Herramienta empleada:** Antigravity (asistente de programación).
- **Alcance y partes asistidas:** Configuración inicial de Git y `project.godot` (`256 × 240 px`, controles y tema retro), estado global y orquestador (`shared/game_manager.gd`, `shared/main.gd`), tileset y sprites `16×16` base, recorte/limpieza de fondo y cuantización a paleta de **29 colores** del personaje Kami y fondos (`bg_lobby.png`, `bg_screen_2.png`, `bg_screen_3.png`), apoyo en integración de escenas/mapas y redacción técnica de `README.md` y `CREDITS.txt`.
- **Trabajo original del equipo:** Concepto narrativo e historia de *El Corazón de Aurelia*, diseño y animación del personaje protagonista Kami (`personaje.tres`), selección artística de escenarios, diseño del Santuario y mecánicas de puente/acertijos, efectos de sonido creados en `jsfxr`, pruebas de jugabilidad y presentación final.
