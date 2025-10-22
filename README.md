# Sintima - Godot Edition

Converted from Pygame to Godot 4.x

## Project Structure

- `/scenes/` - Godot scene files (.tscn)
- `/scripts/` - GDScript files organized by system
- `/resources/` - JSON data files, textures, audio
- `/addons/` - Godot plugins/addons

## Getting Started

1. Open this project in Godot 4.x
2. The main scene is `scenes/main_menu.tscn`
3. Autoload scripts are configured in project.godot

## Systems

### Core
- GameManager: Main game state controller
- SaveManager: Save/load system
- Constants: Game constants
- Colors: Color definitions

### Character
- Character: Character data and stats
- CharacterCreation: Character creation flow

### Combat
- TacticalCombat: Main combat scene
- TacticalPlayer: Player in combat
- TacticalEnemy: Enemy entities
- AuraManager: Aura system

### World
- World: World map data
- Rift: Dungeon/rift data

## Converting Python Code

Use this as a reference for converting remaining Pygame code:

| Pygame | Godot |
|--------|-------|
| `pygame.init()` | Handled by engine |
| `pygame.display.set_mode()` | Project settings |
| Event loop | `_input()`, `_process()` |
| `pygame.Surface` | `Sprite2D`, `TextureRect` |
| Manual rendering | Scene tree |
| `pygame.Rect` | `Rect2` |
| `pygame.font.Font` | `Label`, `RichTextLabel` |

## Next Steps

1. Import aspect data from Python files to JSON
2. Create UI scenes for all game states
3. Implement combat mechanics
4. Add visual effects
5. Test and polish
