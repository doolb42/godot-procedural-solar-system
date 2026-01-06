# orbit_manager.gd
extends Node

# Called once after planets and moons are loaded to setup all orbit paths
func setup_orbits(solar_system_root: Node3D):
    for planet in solar_system_root.get_children():
        if planet is Planet:
            _create_orbit_for_body(planet, solar_system_root)
            # moons
            for moon in planet.get_children():
                if moon is Moon:
                    _create_orbit_for_body(moon, planet)


# Internal helper: attach PathFollow3D to the body along its orbit
func _create_orbit_for_body(body: Node3D, parent: Node3D):
    # Create Path3D and Curve3D
    var path = Path3D.new()
    path.name = body.name + "_OrbitPath"
    var curve = Curve3D.new()

    var segments = 64  # smooth orbit curve
    for i in range(segments + 1):
        var angle = TAU * i / segments
        var x = body.semi_major * cos(angle)
        var z = body.semi_minor * sin(angle)
        var point = Vector3(x, 0, z)
        point = point.rotated(Vector3(1, 0, 0), body.tilt_x)
        point = point.rotated(Vector3(0, 0, 1), body.tilt_z)
        curve.add_point(point)

    path.curve = curve
    parent.add_child(path)

    # Create PathFollow3D to move the body
    var follow = PathFollow3D.new()
    follow.name = body.name + "_PathFollow"
    follow.loop = true
    follow.progress = body.progress  # initial position
    path.add_child(follow)

    # Reparent body under PathFollow3D
    if body.get_parent():
        body.get_parent().remove_child(body)
    follow.add_child(body)

    # Optional: visualize orbit
    var mesh_instance = MeshInstance3D.new()
    mesh_instance.mesh = _create_orbit_mesh(body)
    mesh_instance.name = body.name + "_OrbitVisual"
    path.add_child(mesh_instance)

    # Animate along orbit
    body.set_process(true)
    body._orbit_data = {"follow": follow, "speed": body.orbit_speed}


# Optional helper to draw the orbit
func _create_orbit_mesh(body: Node3D) -> ImmediateMesh:
    var mesh = ImmediateMesh.new()
    mesh.surface_begin(Mesh.PRIMITIVE_LINE_STRIP)
    var segments = 64
    for i in range(segments + 1):
        var angle = TAU * i / segments
        var x = body.semi_major * cos(angle)
        var z = body.semi_minor * sin(angle)
        var point = Vector3(x, 0, z)
        point = point.rotated(Vector3(1, 0, 0), body.tilt_x)
        point = point.rotated(Vector3(0, 0, 1), body.tilt_z)
        mesh.surface_add_vertex(point)
    mesh.surface_end()
    return mesh


# Call this in _process to move planets along their orbits
func _process(delta):
    for planet in get_tree().get_nodes_in_group("planets"):
        if planet.has("_orbit_data"):
            var follow = planet._orbit_data.follow
            var speed = planet._orbit_data.speed
            follow.offset += delta * speed

