# Cub3D

A 3D raycasting game engine inspired by Wolfenstein 3D, built with the MiniLibX graphics library.

## Description

Cub3D is a 3D game engine that renders a 3D world from a 2D map using raycasting techniques. The project features texture mapping, sprite rendering, collision detection, and smooth player movement.

## Features

- **3D Raycasting Engine**: Real-time 3D rendering using raycasting algorithm
- **Texture Mapping**: Support for wall textures (North, South, East, West)
- **Sprite System**: Dynamic sprite rendering with sorting and distance calculation
- **Player Movement**: WASD controls with collision detection
- **Mouse Look**: Mouse-controlled camera rotation
- **Map Parsing**: Custom .cub file format for level design
- **Color Support**: Floor and ceiling color customization
- **Minimap**: 2D overhead view of the current position

## Controls

- **W/A/S/D**: Move forward/left/backward/right
- **Mouse**: Look around
- **ESC**: Exit game
- **Arrow Keys**: Rotate camera

## Installation

```bash
make
```

## Usage

```bash
./cub3D [map_file.cub]
```

### Map File Format (.cub)

The map file must contain:
- **Textures**: NO, SO, EA, WE (North, South, East, West wall textures)
- **Colors**: F (floor) and C (ceiling) in RGB format
- **Map**: 2D grid where:
  - `0`: Empty space
  - `1`: Wall
  - `N/S/E/W`: Player spawn position and direction
  - `2`: Sprite

Example:
```
NO ./textures/north.xpm
SO ./textures/south.xpm
EA ./textures/east.xpm
WE ./textures/west.xpm
F 220,100,0
C 225,30,0

        1111111111111111111111111
        1000000000110000000000001
        1011000001110000000000001
        1001000000000000000000001
111111111011000001110000000000001
100000000011000001110111111111111
11110111111111011100000010001
11110111111111011101010010001
11000000110101011100000010001
10000000000000001100000010001
10000000000000001101010010001
11000001110101011111011110N0111
11110111 1110101 101111010001
11111111 1111111 111111111111
```

## Project Structure

```
cub3d/
├── inc/           # Header files
├── lib/           # Libraries (libft, minilibx)
├── maps/          # Test maps (good/bad)
├── src/           # Source code
├── sprites/       # Sprite textures
├── textures/      # Wall textures
└── Makefile
```

## Dependencies

- **MiniLibX**: Graphics library (included in lib/)
- **libft**: Custom C library (included in lib/)
- **X11**: X Window System libraries

## Build Commands

- `make`: Build the project
- `make clean`: Remove object files
- `make fclean`: Remove object files and executable
- `make re`: Rebuild the project

## Testing

The project includes test maps in the `maps/` directory:
- `maps/good/`: Valid map files for testing
- `maps/bad/`: Invalid map files for error testing

## Error Handling

The program handles various error cases:
- Invalid map format
- Missing textures
- Invalid color values
- Map validation (walls, player position)
- File access errors

## Performance

- Optimized raycasting algorithm
- Efficient sprite sorting
- Smooth 60 FPS rendering
- Memory leak prevention


