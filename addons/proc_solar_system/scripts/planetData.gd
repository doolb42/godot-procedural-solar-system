# planet_data.gd
extends Node
class_name PlanetData

var planet_seed: int = 0
var name: String = ""
var size: float = 1.0
var eccentricity: float = 0.0
var tilt_x: float = 0.0
var tilt_z: float = 0.0
var semi_major: float = 10.0
var semi_minor: float = 10.0
var orbit_speed: float = 0.0
var progress: float = 0.0
var moons: Array = []
var cities: Array = []

func _init(seed := 0):
    planet_seed = seed
    randomize()

func randomize():
    var rng = RandomNumberGenerator.new()
    rng.seed = planet_seed
    size = rng.randf_range(0.5, 3.0)
    eccentricity = rng.randf()
    tilt_x = rng.randf_range(0, PI/6)
    tilt_z = rng.randf_range(0, PI/6)
    semi_major = rng.randf_range(5, 15)
    semi_minor = semi_major * rng.randf_range(0.8, 1.0)
    orbit_speed = rng.randf_range(0.001, 0.01)
    progress = rng.randf()
    
    # Generate moons
    moons.clear()
    var num_moons = rng.randi_range(0, 3)
    for i in range(num_moons):
        var moon = MoonData.new(rng.randi())
        moons.append(moon)
    
    # Generate cities
    cities.clear()
    var num_cities = rng.randi_range(1, 5)
    for i in range(num_cities):
        var city = CityData.new(rng.randi())
        cities.append(city)

func serialize() -> Dictionary:
    return {
        "planet_seed": planet_seed,
        "name": name,
        "size": size,
        "eccentricity": eccentricity,
        "tilt_x": tilt_x,
        "tilt_z": tilt_z,
        "semi_major": semi_major,
        "semi_minor": semi_minor,
        "orbit_speed": orbit_speed,
        "progress": progress,
        "moons": [m.serialize() for m in moons],
        "cities": [c.serialize() for c in cities]
    }

func deserialize(data: Dictionary):
    planet_seed = data.get("planet_seed", 0)
    name = data.get("name", "")
    size = data.get("size", 1.0)
    eccentricity = data.get("eccentricity", 0.0)
    tilt_x = data.get("tilt_x", 0.0)
    tilt_z = data.get("tilt_z", 0.0)
    semi_major = data.get("semi_major", 10.0)
    semi_minor = data.get("semi_minor", semi_major)
    orbit_speed = data.get("orbit_speed", 0.0)
    progress = data.get("progress", 0.0)
    moons.clear()
    for mdata in data.get("moons", []):
        var moon = MoonData.new()
        moon.deserialize(mdata)
        moons.append(moon)
    cities.clear()
    for cdata in data.get("cities", []):
        var city = CityData.new()
        city.deserialize(cdata)
        cities.append(city)

