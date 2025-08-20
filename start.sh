#!/bin/bash

# Cub3D Startup Script

echo "=== Cub3D Startup Script ==="
echo "Building Cub3D..."

# Check if we're in the right directory
if [ ! -f "Makefile" ]; then
    echo "Error: Makefile not found. Please run this script from the cub3d directory."
    exit 1
fi

# Clean previous build
echo "Cleaning previous build..."
make fclean

# Build the project
echo "Building project..."
make

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "Build successful!"
    echo ""
    echo "Available test maps:"
    echo "  maps/good/ - Valid maps"
    echo "  maps/bad/  - Invalid maps (for testing error handling)"
    echo ""
    echo "Usage examples:"
    echo "  ./cub3D maps/good/subject_map.cub"
    echo "  ./cub3D maps/good/big.cub"
    echo "  ./cub3D maps/good/dungeon.cub"
    echo ""
    echo "Controls:"
    echo "  W/A/S/D - Move"
    echo "  Mouse   - Look around"
    echo "  ESC     - Exit"
    echo ""
    
    # Check if a map file was provided as argument
    if [ $# -eq 1 ]; then
        if [ -f "$1" ]; then
            echo "Starting Cub3D with map: $1"
            ./cub3D "$1"
        else
            echo "Error: Map file '$1' not found."
            echo "Please provide a valid .cub file."
        fi
    else
        echo "To run the game, use: ./cub3D [map_file.cub]"
    fi
else
    echo "Build failed! Please check for compilation errors."
    exit 1
fi 