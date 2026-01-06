# city_data.gd
extends Node
class_name CityData

var city_seed: int = 0
var city_name: String = ""
var citysize: int = 10
var num_business: int = 0
var num_hospitals: int = 0
var num_landingbays: int = 0
var num_freight: int = 0
var prosperity: float = 100.0
var population: float = 10000.0
var local_authority: String = ""
var businesses: Array = []

func _init(seed := 0):
    city_seed = seed
    randomize()

func randomize():
    var rng = RandomNumberGenerator.new()
    rng.seed = city_seed
    citysize = rng.randi_range(3, 21)
    population = citysize * 1000
    num_hospitals = citysize >= 10 ? 2 : 1
    num_landingbays = citysize >= 10 ? 2 : 1
    num_freight = 0
    num_business = citysize - num_hospitals - num_landingbays
    local_authority = "Planet"
    generate_businesses(rng)

func generate_businesses(rng: RandomNumberGenerator):
    businesses.clear()
    for i in range(num_business):
        var b = BusinessData.new(rng.randi())
        businesses.append(b)

func serialize() -> Dictionary:
    return {
        "city_seed": city_seed,
        "city_name": city_name,
        "citysize": citysize,
        "num_business": num_business,
        "num_hospitals": num_hospitals,
        "num_landingbays": num_landingbays,
        "num_freight": num_freight,
        "prosperity": prosperity,
        "population": population,
        "local_authority": local_authority,
        "businesses": [b.serialize() for b in businesses]
    }

func deserialize(data: Dictionary):
    city_seed = data.get("city_seed", 0)
    city_name = data.get("city_name", "")
    citysize = data.get("citysize", 10)
    num_business = data.get("num_business", 0)
    num_hospitals = data.get("num_hospitals", 0)
    num_landingbays = data.get("num_landingbays", 0)
    num_freight = data.get("num_freight", 0)
    prosperity = data.get("prosperity", 100)
    population = data.get("population", 10000)
    local_authority = data.get("local_authority", "")
    businesses.clear()
    for bdata in data.get("businesses", []):
        var b = BusinessData.new()
        b.deserialize(bdata)
        businesses.append(b)

