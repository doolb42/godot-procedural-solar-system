# moon_data.gd
extends Node
class_name MoonData

var moon_seed: int = 0
var name: String = ""
var size: float = 0.3
var eccentricity: float = 0.0
var tilt_x: float = 0.0
var tilt_z: float = 0.0
var semi_major: float = 1.0
var semi_minor: float = 1.0
var orbit_speed: float = 0.0
var progress: float = 0.0
var type: String = "Lunar desert"
var local_authority: String = "Moon"

func _init(seed := 0):
    moon_seed = seed
    randomize()

func randomize():
    var rng = RandomNumberGenerator.new()
    rng.seed = moon_seed
    size = rng.randf_range(0.1, 0.6)
    eccentricity = rng.randf()
    tilt_x = rng.randf_range(0, PI/6)
    tilt_z = rng.randf_range(0, PI/6)
    semi_major = rng.randf_range(1, 3)
    semi_minor = semi_major * rng.randf_range(0.8, 1.0)
    orbit_speed = rng.randf_range(0.001, 0.01)
    progress = rng.randf()

func serialize() -> Dictionary:
    return {
        "moon_seed": moon_seed,
        "name": name,
        "size": size,
        "eccentricity": eccentricity,
        "tilt_x": tilt_x,
        "tilt_z": tilt_z,
        "semi_major": semi_major,
        "semi_minor": semi_minor,
        "orbit_speed": orbit_speed,
        "progress": progress,
        "type": type,
        "local_authority": local_authority
    }

func deserialize(data: Dictionary):
    moon_seed = data.get("moon_seed", 0)
    name = data.get("name", "")
    size = data.get("size", 0.3)
    eccentricity = data.get("eccentricity", 0.0)
    tilt_x = data.get("tilt_x", 0.0)
    tilt_z = data.get("tilt_z", 0.0)
    semi_major = data.get("semi_major", 1.0)
    semi_minor = data.get("semi_minor", semi_major)
    orbit_speed = data.get("orbit_speed", 0.0)
    progress = data.get("progress", 0.0)
    type = data.get("type", "Lunar desert")
    local_authority = data.get("local_authority", "Moon")

