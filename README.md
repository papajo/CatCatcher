# Cat Catcher

A playful game where you control a basket at the bottom of the screen to catch objects that cats push off the shelf above.

## Requirements

- **Godot 4.2+** — [Download Godot](https://godotengine.org/download)

## How to Run

1. Install Godot 4.2 or later
2. Open Godot Engine
3. Click **Import** and select the `project.godot` file in this folder
4. Press **F5** or click the **Play** button to run the game

## Controls

- **A** or **Left Arrow** — Move basket left
- **D** or **Right Arrow** — Move basket right

## How to Play

- Cats spawn at the top and walk to random positions on the shelf
- They push objects off; catch **green** objects for +10 points
- Avoid **red** (dangerous) objects — catching them costs lives and points
- Miss an object: lose 1 life and 5 points
- Game over when you lose all 3 lives

## Project Structure

```
CatCatcher/
├── project.godot      # Godot project config
├── scenes/           # Game scenes
│   ├── title_screen.tscn
│   ├── instructions.tscn
│   ├── gameplay.tscn
│   ├── game_over.tscn
│   ├── basket.tscn
│   ├── cat.tscn
│   └── falling_object.tscn
├── scripts/          # GDScript logic
├── assets/
│   └── audio/        # Add .wav/.ogg files for sound (see README there)
└── icon.svg          # App icon
```

## Adding Audio

Place audio files in `assets/audio/` as described in `assets/audio/README.md`. The game works without them.

## Customization

Basket color and other options can be expanded via `GameManager` in the scripts.
