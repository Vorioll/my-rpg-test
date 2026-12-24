# my-rpg-test

[English](README.en.md) | [Русский](README.md)

Learning Godot with the help of AI. Review, testing, graphics, all done by my hand. Doing my best to add more from myself than from the model.

![Godot](https://img.shields.io/badge/Godot-4.x-blue)
![Status](https://img.shields.io/badge/status-WIP-yellow)

## About project

In future - text RPG with a wide freedom of choice for the player, with magic, with leveling, NPCs.

Currently - character creator: can make your char have different appearance (hair, eyes, sex, clothes, colors),
saving and loading done in '.tres'. There's no real gameplay yet.

Working on expanding the character creation, pumping up the amount of
available options and "layers" of which the player is created.

As of right now, layers are like this:

<img width="158" height="397" alt="123123123123" src="https://github.com/user-attachments/assets/4ec70ca9-24fc-4815-8437-59936a4d1f4a"/>

## Status

| What | Status |
|---|---|
| UI character creation | Done |
| Appearance save / load | Done |
| Saves reading | Done |
| Emotions | Haven't started |
| Items' / Characters' parameters | Haven't started |
| Lore | Haven't started |

## Roadmap

### Basic
- [x] Character creation (hair, eyes, sex, clothes, colors)
- [x] Saving in `.tres` using `ResourceSaver`
- [x] Loading with `ResourceLoader` and `CACHE_MODE_IGNORE`
- [x] Saves slots w/ "refresh" button
- [ ] Fix dictionary duplicate in `Global`

### Content
- [x] Basic appearance options: Body/Sex, Eyes, Hair, Clothes

### Later
- [ ] Establish the root structure of the code so that it doesn’t fall apart later.
- [ ] Increase the number of clothing sprites (at least 3 options for each clothing category for both genders).
- [ ] Increase the number of body part sprites (at least 2 styles for eyes, mouth, eyebrows; at least 3–5 hairstyle options).
- [ ] Separate the face part style sprites into sub‑folders so they can be distinguished from each other.
- [ ] Increase the number of layers for shaping the character’s body.
- [ ] Create code to display emotions, test run.
- [ ] Create parameters whose changes will change the character's emotions.

### Later-later
- [ ] Folder scan
- [ ] `MainGame` — character transfer into the game

## How to launch

1. Download **Godot 4.x** (https://godotengine.org/)
2. Open `project.godot`
3. Press **F5** to launch scene `CharacterCreation`

## Project structure

<details>
<summary>Unfold</summary>
  
res://

├── scenes/

│ └── character_avatar.gd # visual avatar controller

├── scripts/

│ ├── character_creation.gd # CharacterData (Resource)

│ ├── Global.gd # singleton: dictionaries + save/load

│ └── ItemData.gd # data of "clothes" items

├── sprites/

│ └── characters/ # sprites of body parts and clothes

└── character_creation.gd # UI-controller of character creation scene

</details>

## Tech notes

- **Saves** — `user://saves/<slot>.tres`. Text format, you can easily read it.
- **`CACHE_MODE_IGNORE`** for loading the character to not load cached object
- **Keys `appearance`** — english: `hair_front`, `top`, `top_color`, `body`, etc.
- **Layers** — 256×256, locked canvas, layering with `z_index`.

## Known limits

- `Height` doesn't do anything - will delete or work on it later.
- `traits` are there for choosing, but these have no function.
- `get_sex_folder()` reads `Global.character_data` — unobvious link.
- `*_items` and `*_display_to_file` in `Global` contain same data.
