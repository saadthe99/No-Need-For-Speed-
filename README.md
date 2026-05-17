# No Need For Speed

A classic 2D arcade car racing game built entirely from scratch in 8086 Assembly Language for a third-semester Computer Organization and Assembly Language (COAL) course. The game bypasses modern libraries and game engines to interact directly with CPU registers, system memory, and hardware interrupts inside the 16-bit real-mode environment of DOSBox.

---

## Features

### Phase 1: Start Screen and Initial Setup

- Title splash screen displaying the game name, semester, developer names, and roll numbers
- Static background canvas with asphalt road, green grass borders, and lane dividers
- Player's red car rendered in the center lane with the first obstacle car initialized
- "Press any key to start..." prompt on the main menu to begin gameplay

### Phase 2: Game Animation and Movement

- Road scrolls downward continuously to simulate forward motion
- Arrow keys steer the car across three defined lanes
- Oncoming cars, collectible coins, and fuel icons spawn randomly at timed intervals
- Infinite animation loop synced with system timers for smooth, lag-free movement

### Phase 3: Collision, Audio, and Game Over

- Continuous coordinate checking between the player car and obstacle traffic
- Custom Interrupt Service Routines (ISRs) replace native BIOS handlers for the system clock (INT 8h) and keyboard (INT 9h)
- PC speaker square-wave audio programmed via direct out-ports to the motherboard timer chip for crash sounds, coin collection, and horn honking
- Active video screen area saved to a temporary buffer on ESC press, allowing a clean pop-up menu without corrupting the game state
- Endgame screen summarizing total coins collected and kilometers traveled

---

## Controls

| Key | Action |
|-----|--------|
| Left / Right Arrows | Change lanes |
| H | Sound the car horn |
| ESC | Open exit confirmation menu |
| Y / N | Confirm exit / Resume game |
| R / E | Restart match / Exit to DOS (post-crash) |

---

## Technical Summary

- **Direct VRAM writes** to segment 0xB800, bypassing BIOS video interrupts for faster rendering
- **Custom interrupt handling** intercepts hardware signals directly to manage simultaneous input and rendering without stack conflicts
- **Modular codebase** with all screens, movement routines, and scoring logic organized into subroutines to stay within x86 assembly memory constraints

---

## Installation

1. Install DOSBox: [https://www.dosbox.com](https://www.dosbox.com)
2. Download the repository folder containing `racing.asm` and the pre-compiled `racing.com`
3. Open DOSBox and mount the project folder:

```
mount c C:\Path\To\Your\ProjectFolder
c:
```

4. Run the game:

```
racing.com
```
