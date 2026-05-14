shader_type spatial;

#include "includes/lp_spat_bkg.gdshaderinc"

render_mode unshaded, skip_vertex_transform, fog_disabled, shadows_disabled, ambient_light_disabled, specular_disabled;

// -- the samplerCube has filter_linear_mipmap_anisotropic to work around a bug causing
// GUI rendering to disappear when this shader reads from the cubemap and writes to ALBEDO.
// This only happens when samplerCube has linear or linear_mipmap filtering, but not with nearest.
// If not for this bug, the filter shoud be just linear.
// Also, this only happended on the device below:
// OpenGL API 4.2 (Core Profile) Mesa 25.2.8-0ubuntu0.24.04.1 - Compatibility - Using Device: Intel - Mesa Intel(R) HD Graphics (BYT)
// CPU intel Atom Z3740
uniform samplerCube main_tex: source_color, filter_linear_mipmap_anisotropic;
varying vec3 eye_dir;
instance uniform float clip_offset: hint_range(0.0, 20.0, 1.0) = 0.0;

void vertex() {
	// mesh must be 2x2x2 cube with normals facing inside and origin at centre
	eye_dir = VERTEX;
	LP_SP_BKG_VERT_TRANSF(clip_offset);
}

void fragment() {
	ALBEDO = texture(main_tex, eye_dir, 0.0).rgb;
}
