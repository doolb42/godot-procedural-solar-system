# solar_system.gd
extends Node
class_name SolarSystemData

var ss_seed: int = 0
var planets: Array = []
var sun: SunData

func _init(seed := 0):
    ss_seed = seed
    randomize()

func randomize():
    var rng = RandomNumberGenerator.new()
    rng.seed = ss_seed
    sun = SunData.new(rng.randi_range(0, 999999))
    
    var num_planets = rng.randi_range(3, 10)
    planets.clear()
    for i in range(num_planets):
        var planet = PlanetData.new(rng.randi())
        planets.append(planet)

func serialize() -> Dictionary:
    return {
        "ss_seed": ss_seed,
        "sun": sun.serialize(),
        "planets": [p.serialize() for p in planets]
    }

func deserialize(data: Dictionary):
    ss_seed = data.get("ss_seed", 0)
    sun = SunData.new()
    sun.deserialize(data.get("sun", {}))
    planets.clear()
    for pdata in data.get("planets", []):
        var planet = PlanetData.new()
        planet.deserialize(pdata)
        planets.append(planet)

