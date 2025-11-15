Full RPG (48x48 tiles) - Complete Package

Run instructions:
1) pip install pygame pillow
2) From project root run: python src/main.py

Features included:
- 48x48 Zelda-like original tiles
- Player movement, run, attack, hearts, rupees
- NPCs with patrols, dialogue, portraits, choices
- Enemies with chase, knockback, HP
- Tilemap CSV loader and two maps with door transitions
- Tileset editor tool
- Placeholder sounds & sprites (replace with your art if desired)

Notes:
- Player spawn is guaranteed on a non-solid tile to prevent locking in walls.
- Dialog choices are basic; the system includes give_quest/complete_quest fields in dialogues.json
