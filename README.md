# Arkanoid

**A classic arcade experience recreated with LÖVE2D and Lua.**

A remake of the legendary 1986 arcade game by Taito, developed as a personal project to explore game development, Lua programming and software architecture using the LÖVE framework.

## History

The brick-breaking genre began with *Breakout*, released by Atari in 1976. Its simple formula — bounce a ball against a paddle to clear rows of bricks — inspired a wave of clones throughout the late 1970s and early 1980s.

In 1986, Taito released *Arkanoid* for the arcades, reimagining the formula with power-up capsules, special bricks, varied stage layouts, enemies and a final boss. Its blend of classic mechanics and new ideas made it one of the most influential games of the genre.

## Features

- Classic Arkanoid gameplay
- 20 levels
- 10 brick types, including multi-hit silver bricks and indestructible gold bricks
- 6 collectible power-ups: Slow, Catch, Laser, Enlarge, Disruption and Player (extra life)
- Multiple balls and laser shots
- Score, lives and round HUD
- 5 backgrounds and sound effects

## Controls

| Key       | Action                                                     |
| --------- | ---------------------------------------------------------- |
| `←` / `→` | Move the paddle                                            |
| `Z`       | Launch the ball / release a caught ball / fire the laser   |
| `X`       | Start the game, restart after Game Over or Congratulations |

## Project Status

Arkanoid is an active personal project, currently at **v0.1.0-beta**. The game is playable from the title screen through all 20 levels, with core systems in place: state machine, paddle and ball physics, brick collisions, power-ups, HUD, audio and multiple backgrounds.

Not implemented yet: persistent high scores, music, enemies, pause and settings menus.

## Roadmap

- [ ] Add more levels
- [ ] Music
- [ ] High score
- [ ] Enemies
- [ ] Final polish
