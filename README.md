# Godot Procedural Solar System

**A Godot 4 plugin for procedurally generating solar systems, including stars, planets, moons, cities, and businesses.**

This addon provides a modular framework to create fully procedural solar systems in Godot, suitable for games, simulations, or educational tools. It emphasizes **modularity, reusability, and clarity**.

---

## Features

- **Procedural Celestial Bodies**
  - Stars (Sun) with configurable properties
  - Planets and moons with procedural orbits, size, tilt, and eccentricity
  - Configurable number of moons per planet

- **Procedural Cities and Businesses**
  - Procedural city placement on planets
  - Business distribution per city
  - Modular naming system (users can provide their own name lists)

- **Seamless Planet Textures**
  - `maptosphere.gdshader` for mapping 2D textures onto spherical planets
  - Optional shadow support

- **Orbit Management**
  - Utilities for calculating orbital paths
  - Automatic assignment of moons to planets
  - Flexible orbit hierarchy

- **Serialization**
  - Save and load solar system states
  - Node serialization for stars, planets, moons, cities, and businesses

---

## Installation

1. Copy the `addons/proc_solar_system` folder into your Godot project.
2. Enable the plugin in `Project Settings -> Plugins`.

---

## Usage

1. Add a `SolarSystem` node to your scene.
2. Optionally use `solar_system_adapter.gd` to automatically instantiate procedural planets and moons in your scene tree.
3. Customize parameters via the provided script properties:
   - `num_planets`, `planet_size_range`, `num_moons_range`, etc.
4. Users can provide custom name lists for cities and businesses under `resources/text/names/`.

---

## Modular Design

This system is designed so that **core procedural logic is decoupled from content**:

- Scripts in `scripts/` handle procedural logic and utilities.
- Shaders in `shaders/` handle visual representation.
- Resources in `resources/` provide optional user-defined content like names and noise textures.
- Scenes in `scenes/` define base nodes for stars, planets, moons, cities, and businesses.

This allows users to **extend or replace any component** without modifying the core system.

---

## License

This project is licensed under the **GNU General Public License v3 (GPL-3.0)**. See the `LICENSE` file for details.

