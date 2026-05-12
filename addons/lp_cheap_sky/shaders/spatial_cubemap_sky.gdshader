shader_type spatial;

render_mode unshaded, skip_vertex_transform, fog_disabled, shadows_disabled, ambient_light_disabled, specular_disabled;

#include "includes/lp_spat_bkg.gdshaderinc"

uniform samplerCube main_tex: source_color, filter_linear;
varying vec3 eye_dir;
instance uniform float clip_offset: hint_range(0.0, 20.0, 1.0) = 0.0;

void vertex() {
	//vec3 vert_sph = normalize(VERTEX);
	//VERTEX = mix(VERTEX, vert_sph, spherical) * 200.0;
	// mesh must be 2x2x2 cube with normals facing inside and origin at centre
	eye_dir = VERTEX;
	LP_SP_BKG_VERT_TRANSF(clip_offset);
}

void fragment() {
	//if (VERTEX.x > 0.0) {
		//discard;
	//}
	ALBEDO = texture(main_tex, eye_dir).rgb;
	//ALBEDO = texture(main_tex, eye_dir).rgb * vec3(1.0, 0.75, 0.75);
}
