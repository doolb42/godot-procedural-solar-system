# business_data.gd
extends Node
class_name BusinessData

enum BUSINESS_TYPE {BAR, GUN, BULK, EXOTIC, SHIP, MED, PORT, FREIGHT}

var business_seed: int = 0
var business_type: BUSINESS_TYPE = BUSINESS_TYPE.BAR
var business_name: String = ""
var business_motto: String = ""
var business_owner: String = "Sneed"
var business_coords: Vector2 = Vector2.ZERO

func _init(seed := 0):
    business_seed = seed
    randomize()

func randomize():
    var rng = RandomNumberGenerator.new()
    rng.seed = business_seed
    business_coords = Vector2(rng.randf_range(-50, 50), rng.randf_range(-50, 50))
    business_type = BUSINESS_TYPE.values()[rng.randi_range(0, BUSINESS_TYPE.values().size() - 1)]
    business_name = "Biz_" + str(rng.randi())
    business_motto = "Serving you daily!"

func serialize() -> Dictionary:
    return {
        "business_seed": business_seed,
        "business_type": int(business_type),
        "business_name": business_name,
        "business_motto": business_motto,
        "business_owner": business_owner,
        "business_coords": business_coords
    }

func deserialize(data: Dictionary):
    business_seed = data.get("business_seed", 0)
    business_type = BUSINESS_TYPE.values()[data.get("business_type", 0)]
    business_name = data.get("business_name", "")
    business_motto = data.get("business_motto", "")
    business_owner = data.get("business_owner", "Sneed")
    business_coords = data.get("business_coords", Vector2.ZERO)

