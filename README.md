# Pokémon TCG Meta Analytics — Local Offline Viewer (`ES / EN`)

> **Análisis y visualización por [@chamakov](https://github.com/chamakov)** · Datos oficiales de [Limitless Labs](https://labs.limitlesstcg.com/)
>
> **[Español](#-español)** · **[English](#-english)**

---

## 🇪🇸 Español

Paquete liviano, **comprimido y extraíble bajo demanda** para explorar de forma **100% local y sin conexión a internet** el metagame interactivo de **3 torneos mayores consecutivos de Pokémon TCG (División Masters)** — sumando **8,220 jugadores**, **8,187 decklists completas de 60 cartas** y **33,501 partidas reales**.

### Torneos incluidos

| Torneo | Fecha | Jugadores | Decklists | Día 2 | Arquetipos | Campeón |
| :--- | :--- | :-: | :-: | :-: | :-: | :--- |
| **LAIC São Paulo (`#0081`)** | November 20–22, 2026 | 2,646 | 2,638 | 474 | 77 | N's Zoroark (Vinícius fernandez) |
| **Regional Stuttgart (`#0082`)** | November 28–29, 2026 | 2,698 | 2,692 | 501 | 87 | Slowking (Leander Andreichuk) |
| **Regional Las Vegas (`#0083`)** | December 4–6, 2026 | 2,876 | 2,857 | 518 | 94 | Basic Box (Evan Kirkpatrick) |

### Qué incluye el paquete (`12.80 MB` comprimido → `29.5 MB` extraído)

- **Dashboard interactivo bilingüe (`ES / EN`)** con tema claro/oscuro y carga rápida por torneo:
  - **Comparativa de los 3 torneos:** evolución de Meta Share, Conversión a Día 2 y Win Rate ajustado (`São Paulo → Stuttgart → Las Vegas`), tendencias de ACE SPECs y cartas con mayores subidas/caídas.
  - **Metagame individual por torneo:** Top 8/16 con inspector de listas de 60 cartas, Arquetipos y Super-Arquetipos agrupados, gráfico interactivo Popularidad vs Conversión.
  - **Explorador de Arquetipo + Comparador Deck vs Deck:** lista consenso legal de 60 cartas (General y Día 2), descarga directa en formato **PTCGL `.txt`**, distribución de copias `1x/2x/3x/4x+`, señales Día 1 vs Día 2 (Test Exacto de Fisher) y comparativa lado a lado (*Head-to-Head* y cartas compartidas/exclusivas).
  - **Cartas Globales y ACE SPECs:** clic en cualquier carta para ver exactamente qué arquetipos la juegan, inclusión D1/D2 y copias.
  - **Matriz de Matchups interactiva (15×15):** alterna entre Torneo Completo, Día 1 y Día 2+; haz clic en cualquier celda para abrir su comparativa Deck vs Deck.
  - **Reportes completos en HTML** (`report-0081.html`, `report-0082.html`, `report-0083.html`), **26 gráficos PNG en 200 DPI** y **datasets CSV/JSON descargables**.
- **100% autónomo y offline:** `Chart.js`, todos los sprites Pokémon y todos los datos vienen empaquetados dentro del `.zip`. No requiere instalar Python, Node ni dependencias externas.

### Uso rápido (Extraer y abrir en 1 paso)

#### macOS / Linux
```bash
git clone https://github.com/chamakov/pokemon-tcg-meta-viewer.git
cd pokemon-tcg-meta-viewer
./launch.sh
```

Comandos opcionales de `./launch.sh`:
- `./launch.sh` — Extrae `dist/pokemon-tcg-meta-viewer.zip` en `./viewer/` (si aún no existe) y abre el dashboard en tu navegador.
- `./launch.sh --serve` — Extrae y levanta un servidor HTTP local en `http://localhost:8080`.
- `./launch.sh --extract` — Solo extrae `./viewer/` sin abrir navegador.
- `./launch.sh --clean` — Elimina `./viewer/` para volver a ocupar solo `12.80 MB`.
- `./launch.sh --pack` — Vuelve a comprimir `./viewer/` en `dist/pokemon-tcg-meta-viewer.zip`.

#### Windows
1. Clona el repositorio o descarga `pokemon-tcg-meta-viewer.zip` desde **Releases**.
2. Haz doble clic en `launch.bat` (extrae automáticamente en `viewer\` y abre `viewer\index.html` en tu navegador).
3. Para limpiar la carpeta extraída: `launch.bat --clean`.

#### Sin usar scripts (descarga directa)
Descarga `dist/pokemon-tcg-meta-viewer.zip` (o desde la pestaña **Releases**), descomprímelo donde quieras y abre `index.html` con doble clic.

### Metodología
- **Win Rate Ajustado (Limitless Labs):** `WR_adj = (W + T/3) / (W + L + T)` (victoria = 3 pts, empate = 1 pt).
- **Listas consenso (60 cartas):** maximizan la probabilidad marginal de inclusión por copia respetando límite de 4 copias y máximo 1 ACE SPEC.

---

## 🇺🇸 English

Lightweight, **compressed, extract-on-demand local package** to explore — **100% locally and offline** — the interactive metagame of **3 consecutive major Pokémon TCG tournaments (Masters Division)** covering **8,220 players**, **8,187 validated 60-card decklists**, and **33,501 tournament matches**.

### Included Tournaments

| Tournament | Date | Players | Decklists | Day 2 | Archetypes | Champion |
| :--- | :--- | :-: | :-: | :-: | :-: | :--- |
| **LAIC São Paulo (`#0081`)** | November 20–22, 2026 | 2,646 | 2,638 | 474 | 77 | N's Zoroark (Vinícius fernandez) |
| **Regional Stuttgart (`#0082`)** | November 28–29, 2026 | 2,698 | 2,692 | 501 | 87 | Slowking (Leander Andreichuk) |
| **Regional Las Vegas (`#0083`)** | December 4–6, 2026 | 2,876 | 2,857 | 518 | 94 | Basic Box (Evan Kirkpatrick) |

### What's Inside (`12.80 MB` zipped → `29.5 MB` extracted)

- **Bilingual Interactive Dashboard (`ES / EN`)** with Dark/Light mode and instant tournament switching:
  - **3-Event Evolution View:** Meta Share, Day 2 Conversion, and Adjusted Win Rate trajectories (`São Paulo → Stuttgart → Las Vegas`), ACE SPEC shifts, and top rising/falling cards.
  - **Independent Per-Tournament Analytics:** Top 8/16 clickable 60-card decklists, Archetypes & consolidated Super-Archetypes, interactive Popularity vs Conversion bubble chart.
  - **Archetype Explorer + Deck vs Deck Comparator:** legal 60-card consensus lists (Overall & Day 2), 1-click **PTCGL `.txt` export**, `1x/2x/3x/4x+` copy distribution bars, Day 1 vs Day 2 tech impact (Fisher's Exact Test), and side-by-side Head-to-Head & card overlap comparison.
  - **Global Cards & ACE SPECs:** click any card to inspect every archetype playing it, D1/D2 inclusion, and copy counts.
  - **Interactive 15×15 Matchup Matrix:** switch between Full Tournament, Day 1, and Day 2+; click any cell to jump straight into Deck vs Deck comparison.
  - **Full HTML Analytical Reports** (`report-0081.html`, `report-0082.html`, `report-0083.html`), **26 high-res PNG charts (200 DPI)**, and **downloadable CSV/JSON datasets**.
- **100% Self-Contained & Offline:** `Chart.js`, Pokémon archetype sprites, and all datasets are bundled inside the archive. Zero Python, Node, or internet connection required.

### Quick Start (Extract & Open in 1 Step)

#### macOS / Linux
```bash
git clone https://github.com/chamakov/pokemon-tcg-meta-viewer.git
cd pokemon-tcg-meta-viewer
./launch.sh
```

Optional `./launch.sh` flags:
- `./launch.sh` — Extracts `dist/pokemon-tcg-meta-viewer.zip` into `./viewer/` (if needed) and opens the dashboard in your default browser.
- `./launch.sh --serve` — Extracts and starts a local HTTP server at `http://localhost:8080`.
- `./launch.sh --extract` — Extracts into `./viewer/` without opening a browser.
- `./launch.sh --clean` — Deletes `./viewer/` to keep disk usage at `12.80 MB`.
- `./launch.sh --pack` — Re-compresses `./viewer/` back into `dist/pokemon-tcg-meta-viewer.zip`.

#### Windows
1. Clone this repository or download `pokemon-tcg-meta-viewer.zip` from **Releases**.
2. Double-click `launch.bat` (automatically extracts into `viewer\` and opens `viewer\index.html`).
3. Run `launch.bat --clean` anytime to remove the extracted folder.

#### Manual / Zero-CLI Usage
Download `dist/pokemon-tcg-meta-viewer.zip` (or grab it from **Releases**), unzip anywhere, and double-click `index.html`.

### Methodology & Credits
- **Adjusted Win Rate (Limitless Labs):** `WR_adj = (W + T/3) / (W + L + T)` (win = 3 pts, tie = 1 pt).
- **60-Card Consensus Skeletons:** built by maximizing marginal copy inclusion probability under standard Pokémon TCG deckbuilding rules (max 4 copies, max 1 ACE SPEC).
- **Data Source:** [Limitless Labs](https://labs.limitlesstcg.com/) (`#0081`, `#0082`, `#0083`).
- **Analysis & Visualization:** [@chamakov](https://github.com/chamakov).
