# orbit_utils.gd
extends Node
class_name OrbitUtils

static func compute_orbit_position(semi_major: float, semi_minor: float, tilt_x: float, tilt_z: float, progress: float) -> Vector3:
    var angle = TAU * progress
    var x = semi_major * cos(angle)
    var z = semi_minor * sin(angle)
    var point = Vector3(x, 0, z)
    point = point.rotated(Vector3(1, 0, 0), tilt_x)
    point = point.rotated(Vector3(0, 0, 1), tilt_z)
    return point

