# FAT MAN! 🎮
### A 8086 Assembly Language Game

**FAT MAN!** is a falling-object catching game developed as a semester project for **Computer Organization and Assembly Language (COAL)** at FAST-NUCES.

The objective is simple: control a basket, catch falling fruits to earn points, and avoid bombs and TNT!

## 🎯 Gameplay

- Move the basket left and right to catch falling objects.
- Catch fruits to increase your score.
- Avoid bombs and TNT, as catching either ends the game.
- Complete the round before the timer runs out.

### Controls

| Key | Action |
|---|---|
| ← Left Arrow | Move basket left |
| → Right Arrow | Move basket right |
| Enter | Start the game / Restart |

## ✨ Features

- 8086 Assembly Language implementation.
- Custom-designed start, gameplay, and end screens.
- Sprite-based object rendering.
- Multiple falling objects: apples, bananas, mangoes, bombs, and TNT.
- Random object spawning and falling speeds.
- Keyboard input handling using BIOS interrupts.
- Timer management using a custom timer interrupt routine.
- Collision detection between falling objects and the basket.
- Real-time score and countdown updates.
- Modular code organization using separate assembly files.

## 🛠️ Technologies Used

- 8086 Assembly Language
- NASM (Netwide Assembler)
- DOS `.COM` executable format
- BIOS and DOS interrupts
- VGA text-mode memory (`B800h`)

## 📂 Project Structure

The project is divided into smaller modules, with each file responsible for a particular task.

| File | Responsibility |
|---|---|
| `main.asm` | Main program flow |
| `start.asm` | Start screen and instructions |
| `run.asm` | Main gameplay and drawing routines |
| `end.asm` | Game-over screen and final score |
| `settings.asm` | Game constants and configuration |
| `objects.asm` | Object spawning, movement, and collision logic |
| `pot.asm` | Basket movement |
| `keyboard.asm` | Keyboard input handling |
| `timer.asm` | Timer interrupt and round management |
| `clock.asm` | Countdown timer updates |
| `random.asm` | Random number generation |
| `draw.asm` | Shape and text drawing routines |
| `clear.asm` | Screen clearing |

## ⚙️ How to Run

### Requirements
- NASM
- DOSBox or another compatible DOS environment

### Step 1: Assemble the project

Keep all assembly files in the same directory and run:

```bash
nasm -f bin main.asm -o game.com
```

### Step 2: Run the game

Open DOSBox, navigate to the directory containing `game.com`, and execute:

```dos
game.com
```

## 📚 What We Learned

This project was a practical opportunity to apply concepts studied in COAL, particularly:

- Working with registers, memory, and addressing modes.
- Understanding interrupts and BIOS services.
- Managing screen memory and rendering graphics.
- Handling keyboard input.
- Implementing game logic at a low level.
- Organizing a larger program into smaller, reusable modules.

Most importantly, this project taught us how to approach a complex problem by breaking it down into smaller, manageable components, developing each component independently, and gradually integrating everything into one working system.

## 🤝 Team

Developed collaboratively by:

- **Muhammad Abubakar**
- **Asghar**

---

*Built with Assembly Language, teamwork, and plenty of debugging!* 🚀
