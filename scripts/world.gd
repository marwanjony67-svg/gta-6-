extends Node3D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const WORLD_SIZE_METRES := 17320.0 # Target footprint: about 300 km².
const BLOCK_SPACING := 90.0
const CITY_RADIUS := 900.0

var player: CharacterBody3D

func _ready() -> void:
    _make_environment()
    _make_ground()
    _make_city_blockout()
    _make_player()
    _make_hud()

func _make_environment() -> void:
    var world_env := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.sky.sky_material = ProceduralSkyMaterial.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
    env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    world_env.environment = env
    add_child(world_env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -32, 0)
    sun.light_energy = 1.2
    sun.shadow_enabled = true
    add_child(sun)

func _make_ground() -> void:
    var ground := StaticBody3D.new()
    ground.name = "Ground"
    var mesh_instance := MeshInstance3D.new()
    var mesh := PlaneMesh.new()
    mesh.size = Vector2(WORLD_SIZE_METRES, WORLD_SIZE_METRES)
    mesh_instance.mesh = mesh
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.20, 0.34, 0.22)
    mesh_instance.material_override = mat
    ground.add_child(mesh_instance)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(WORLD_SIZE_METRES, 1.0, WORLD_SIZE_METRES)
    collision.shape = shape
    collision.position.y = -0.5
    ground.add_child(collision)
    ground.position.y = -0.5
    add_child(ground)

func _make_city_blockout() -> void:
    var rng := RandomNumberGenerator.new()
    rng.seed = 606300
    var building_mat := StandardMaterial3D.new()
    building_mat.albedo_color = Color(0.42, 0.48, 0.55)
    var road_mat := StandardMaterial3D.new()
    road_mat.albedo_color = Color(0.10, 0.11, 0.13)

    # A compact downtown blockout demonstrates the city layout.
    for i in range(-10, 11):
        var road := MeshInstance3D.new()
        var road_mesh := BoxMesh.new()
        road_mesh.size = Vector3(12, 0.08, 1900)
        road.mesh = road_mesh
        road.material_override = road_mat
        road.position = Vector3(i * BLOCK_SPACING, 0.02, 0)
        add_child(road)

    for x in range(-10, 11):
        for z in range(-10, 11):
            if abs(x) % 3 == 0 or abs(z) % 3 == 0:
                continue
            var height := rng.randf_range(12.0, 95.0)
            var building := MeshInstance3D.new()
            var box := BoxMesh.new()
            box.size = Vector3(rng.randf_range(28, 58), height, rng.randf_range(28, 58))
            building.mesh = box
            building.material_override = building_mat
            building.position = Vector3(x * BLOCK_SPACING, height * 0.5, z * BLOCK_SPACING)
            add_child(building)

func _make_player() -> void:
    player = CharacterBody3D.new()
    player.name = "Player"
    player.set_script(PLAYER_SCRIPT)
    player.position = Vector3(0, 3, 25)
    var capsule := CollisionShape3D.new()
    var shape := CapsuleShape3D.new()
    shape.radius = 0.45
    shape.height = 1.8
    capsule.shape = shape
    player.add_child(capsule)
    add_child(player)

func _make_hud() -> void:
    var layer := CanvasLayer.new()
    var label := Label.new()
    label.text = "BUDGIEGTA  |  OPEN-WORLD PROTOTYPE\nWASD: Move   SHIFT: Sprint   SPACE: Jump   Mouse: Look   ESC: Release Mouse"
    label.position = Vector2(18, 18)
    label.add_theme_font_size_override("font_size", 18)
    label.add_theme_color_override("font_color", Color.WHITE)
    layer.add_child(label)
    add_child(layer)
