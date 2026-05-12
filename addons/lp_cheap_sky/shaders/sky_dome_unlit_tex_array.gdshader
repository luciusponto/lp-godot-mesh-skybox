shader_type spatial;

#include "includes/lp_spat_bkg.gdshaderinc"

render_mode unshaded, skip_vertex_transform, fog_disabled, shadows_disabled, ambient_light_disabled, specular_disabled;

uniform sampler2DArray main_tex : source_color, repeat_disable, filter_linear;
varying vec3 uv_array;
instance uniform float clip_offset: hint_range(0.0, 20.0, 1.0) = 0.0;

void vertex() {
	LP_SP_BKG_VERT_TRANSF(clip_offset);
	
	uv_array = vec3(UV, step(0.5, COLOR.r));
}

void fragment() {
	ALBEDO = texture(main_tex, uv_array).rgb;
	//ALBEDO = vec3(UV.xy, 1.0);
	//ALBEDO = vec3(uv_array.z);
	//ALBEDO = COLOR.rgb;
}
