shader_type spatial;

#include "includes/lp_spat_bkg.gdshaderinc"

render_mode unshaded, skip_vertex_transform, fog_disabled, shadows_disabled, specular_disabled, ambient_light_disabled;
instance uniform float clip_offset: hint_range(0.0, 20.0, 1.0) = 0.0;

void vertex() {
	LP_SP_BKG_VERT_TRANSF(clip_offset);
}

void fragment() {
	ALBEDO = COLOR.rgb;
}
