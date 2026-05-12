extends GeometryInstance3D

# Render a mesh with a spatial material after the regular opaques.
# Can make skyboxes more performant on very low end devices by reducing
# overdraw.

# The built-in sky materials with a Sky shader also render after opaques.
# However, they incur a noticeable baseline cost even for the simplest shader,
# likely due to SKY_COORDS calculation.

const LayerSeparation = 0.05

## Higher numbers render first. Skybox background should have priority 0.
@export_range(0, 15, 1) var render_priority: int = 0

## Copy camera position every frame
@export var follow_camera_position := true

## If enabled (recommended for the furthest skybox layer), forces
## world environment background mode to KEEP, ensuring best performance
@export var force_keep_background := true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	extra_cull_margin = 16384

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var root_node := get_tree().root

	var cam := root_node.get_viewport().get_camera_3d()
	
	if cam:
		if follow_camera_position:
			global_position = cam.global_position
		if force_keep_background and visible:
			var env = cam.environment
			if not env:
				env = root_node.get_viewport().world_3d.environment
			if env and not env.background_mode == Environment.BG_KEEP:
				env.background_mode = Environment.BG_KEEP
		
		# Place aabb close to the far plane, causing the object
		# to be sorted at the end of the opaque rendering queue.
		custom_aabb.size = Vector3.ONE;
		var extra_offset = (render_priority + 1) * LayerSeparation
		custom_aabb.position = cam.global_position -cam.global_basis.z * (cam.far - extra_offset)
		
		#TODO: apply extra offset to material parameter to avoid z-fightihg
