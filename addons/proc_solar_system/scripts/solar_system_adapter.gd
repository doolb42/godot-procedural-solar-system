# solar_system_adapter.gd
extends Node3D
class_name SolarSystemAdapter

@export var sun_scene: PackedScene
@export var planet_scene: PackedScene
@export var moon_scene: PackedScene
@export var city_scene: PackedScene
@export var business_scene: PackedScene

# Root containers
var planets_root: Node3D
var moons_root: Node3D
var cities_root: Node3D

func _ready():
    planets_root = Node3D.new()
    planets_root.name = "Planets"
    add_child(planets_root)

    moons_root = Node3D.new()
    moons_root.name = "Moons"
    add_child(moons_root)

    cities_root = Node3D.new()
    cities_root.name = "Cities"
    add_child(cities_root)

# -------------------------
# SUN SPAWNING
# -------------------------
func spawn_sun(sun_data: SunData) -> Node3D:
    if not sun_scene:
        push_error("Sun scene not assigned!")
        return null
    var sun_instance = sun_scene.instantiate()
    sun_instance.name = sun_data.name
    sun_instance.scale = Vector3(sun_data.size, sun_data.size, sun_data.size)
    if sun_instance.has("sun_seed"):
        sun_instance.sun_seed = sun_data.sun_seed
    if sun_instance.has("ss_seed"):
        sun_instance.ss_seed = sun_data.ss_seed
    if sun_instance.has("num_planets"):
        sun_instance.num_planets = sun_data.num_planets
    add_child(sun_instance)
    return sun_instance

# -------------------------
# PLANET SPAWNING
# -------------------------
func spawn_planet(planet_data: PlanetData) -> Node3D:
    if not planet_scene:
        push_error("Planet scene not assigned!")
        return null

    var planet_instance = planet_scene.instantiate()
    planet_instance.name = planet_data.name
    planet_instance.scale = Vector3(planet_data.size, planet_data.size, planet_data.size)
    # Assign seeds and properties
    planet_instance.planet_seed = planet_data.planet_seed
    planet_instance.semi_major = planet_data.semi_major
    planet_instance.semi_minor = planet_data.semi_minor
    planet_instance.tilt_x = planet_data.tilt_x
    planet_instance.tilt_z = planet_data.tilt_z
    planet_instance.orbit_speed = planet_data.orbit_speed
    planet_instance.progress = planet_data.progress

    planets_root.add_child(planet_instance)

    # Spawn moons for this planet
    for moon_data in planet_data.moons:
        spawn_moon(moon_data, planet_instance)

    # Spawn cities on this planet
    for city_data in planet_data.cities:
        spawn_city(city_data, planet_instance)

    return planet_instance

# -------------------------
# MOON SPAWNING
# -------------------------
func spawn_moon(moon_data: MoonData, planet_parent: Node3D) -> Node3D:
    if not moon_scene:
        push_error("Moon scene not assigned!")
        return null

    var moon_instance = moon_scene.instantiate()
    moon_instance.name = moon_data.name
    moon_instance.scale = Vector3(moon_data.size, moon_data.size, moon_data.size)
    moon_instance.moon_seed = moon_data.moon_seed
    moon_instance.semi_major = moon_data.semi_major
    moon_instance.semi_minor = moon_data.semi_minor
    moon_instance.tilt_x = moon_data.tilt_x
    moon_instance.tilt_z = moon_data.tilt_z
    moon_instance.orbit_speed = moon_data.orbit_speed
    moon_instance.progress = moon_data.progress

    # Parent moon to planet's orbit
    planet_parent.add_child(moon_instance)

    return moon_instance

# -------------------------
# CITY SPAWNING
# -------------------------
func spawn_city(city_data: CityData, planet_parent: Node3D) -> Node3D:
    if not city_scene:
        push_error("City scene not assigned!")
        return null

    var city_instance = city_scene.instantiate()
    city_instance.name = city_data.city_name
    city_instance.city_seed = city_data.city_seed

    # Randomly position city on planet surface
    var lat = randf_range(-90, 90)
    var lon = randf_range(-180, 180)
    city_instance.global_transform.origin = spherical_to_cartesian(lat, lon, planet_parent.scale.x)

    planet_parent.add_child(city_instance)

    # Spawn businesses for city
    for business_data in city_data.businesses:
        spawn_business(business_data, city_instance)

    return city_instance

# -------------------------
# BUSINESS SPAWNING
# -------------------------
func spawn_business(business_data: BusinessData, city_parent: Node3D) -> Node3D:
    if not business_scene:
        push_error("Business scene not assigned!")
        return null

    var business_instance = business_scene.instantiate()
    business_instance.name = business_data.business_name
    business_instance.business_seed = business_data.business_seed
    business_instance.business_type = business_data.business_type
    business_instance.global_transform.origin = Vector3(business_data.business_coords.x, 0, business_data.business_coords.y)
    city_parent.add_child(business_instance)
    return business_instance

# -------------------------
# HELPER FUNCTION: SPHERICAL TO CARTESIAN
# -------------------------
func spherical_to_cartesian(latitude: float, longitude: float, radius: float) -> Vector3:
    var lat_rad = deg_to_rad(latitude)
    var lon_rad = deg_to_rad(longitude)
    return Vector3(
        radius * cos(lat_rad) * cos(lon_rad),
        radius * sin(lat_rad),
        radius * cos(lat_rad) * sin(lon_rad)
    )

