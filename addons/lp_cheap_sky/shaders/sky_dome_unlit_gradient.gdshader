shader_type spatial;

render_mode unshaded, skip_vertex_transform, fog_disabled, shadows_disabled, ambient_light_disabled, specular_disabled;

#include "includes/lp_spat_bkg.gdshaderinc"

uniform sampler2D main_tex : source_color, repeat_disable, filter_linear;
instance uniform float clip_offset: hint_range(0.0, 20.0, 1.0) = 0.0;

void vertex() {
	LP_SP_BKG_VERT_TRANSF(clip_offset);
	UV = vec2(1.0 - UV.y, 0.5);
}

void fragment() {
	ALBEDO = texture(main_tex, UV).rgb;
}
