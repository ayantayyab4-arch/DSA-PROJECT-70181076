PROJECT TITLE:  DEAD ZONE 2
NAME: AYYAN TAYYAB
SAP : 70181076
3-Mission Survival Horror (Godot 4)

## Quick Start
1. Extract `Dead_Zone_Godot4_Final.zip`.
2. Open **Godot 4.2+** -> **Import** -> Select `Dead_Zone/project.godot` -> **Import & Edit**.
3. Press **F5** to play!

## Key Features & Gameplay Systems
- **3-Mission 2-Story Survival Horror Campaign (`SCRIPTS/Game.gd`)**:
  1. **Mission 1: Granny's Wooden House** — Stalked by *Granny Evelyn*.
  2. **Mission 2: Infected County Jail** — Stalked by *Infected Officer Miller*.
  3. **Mission 3: Abandoned St. Jude Hospital** — Stalked by *Dr. Viktor (Infected Surgeon)*.
- **Resident Evil-Style Investigation, Safes & Connected Puzzles (`SCRIPTS/Interactable.gd`, `SCRIPTS/HUD.gd`)**:
  - Pick up physical **Note Pads** (`[E]`) and review all collected clues anytime in the **Files Archive (`[J]`)**.
  - Crack **4-Digit Combination Wall Safes** using clues discovered in collected notes.
  - Unlock key-sealed doors, pressurize/power **Puzzle Mechanisms**, and unbolt the fortified **Escape Gate**.
  - Hide inside **Wardrobes / Isolation Lockers / Linen Closets (`[E]`)** to break line-of-sight.
- **7 Core Data Structures + SQLite Persistence (`DATA STRUCTURE/`, `DATABASE/`)**:
  - `LevelLinkedList` (3-mission campaign progression), `MapGraph` (3D 2-floor BFS pathfinding with dynamic locked-door edge gating), `MinHeapPQ` (25s enemy stun wake-up timer), `BattleQueueFIFO` (attack queue), `InventoryStackLIFO` (backpack stack), `CircularQueue` (HUD event ring buffer), and `ScoreBST` + `dungeon_game.db` (persistent survivor leaderboard).
- **Spatial Horror Audio & Custom 3D Models (`SCRIPTS/SFX.gd`, `SCRIPTS/Pickup.gd`, `SCRIPTS/HumanoidModel.gd`)**:
  - Level-specific ambient soundscapes, 3D spatial whispers/events, surface-aware footsteps, realistic horror item meshes, and custom `.glb` character import support.
