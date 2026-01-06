# sun_data.gd
extends Node
class_name SunData

var sun_seed: int = 0
var size: float = 5.0
var sun_color_start: Color = Color(1, 0.8, 0.5)
var sun_color_end: Color = Color(1, 1, 0.8)
var num_planets: int = 0

func _init(seed := 0):
    sun_seed = seed
    randomize()

func randomize():
    var rng = RandomNumberGenerator.new()
    rng.seed = sun_seed
    size = rng.randf_range(4.0, 6.0)
    sun_color_start = Color(rng.randf(), rng.randf(), rng.randf())
    sun_color_end = Color(rng.randf(), rng.randf(), rng.randf())
    num_planets = rng.randi_range(3, 10)

func serialize() -> Dictionary:
    return {
        "sun_seed": sun_seed,
        "size": size,
        "sun_color_start": sun_color_start,
        "sun_color_end": sun_color_end,
        "num_planets": num_planets
    }

func deserialize(data: Dictionary):
    sun_seed = data.get("sun_seed", 0)
    size = data.get("size", 5.0)
    sun_color_start = data.get("sun_color_start", Color(1,0.8,0.5))
    sun_color_end = data.get("sun_color_end", Color(1,1,0.8))
    num_planets = data.get("num_planets", 0)

