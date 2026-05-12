#define LP_BKG_SCALE 1000000.0
#define LP_BKG_CLIP_FACTOR -0.99999

// TODO: benchmark upgrading to 4.4 or up, then change below POSITION.z value to CLIP_SPACE_FAR + 0.00001
// -0.99999 instead of -1 is to allow previewing in the editor when the default environment is on
#define LP_SP_BKG_VERT_TRANSF(CLIP_OFFSET) \
		VERTEX *= LP_BKG_SCALE; \
		vec4 view_vert = MODELVIEW_MATRIX * vec4(VERTEX, 1.0); \
		vec4 clip_v = PROJECTION_MATRIX * view_vert; \
		float clip_factor = LP_BKG_CLIP_FACTOR + 0.0000003 * ##CLIP_OFFSET; \
		POSITION = vec4(clip_v.xy, clip_factor * clip_v.w, clip_v.w)
	// below line for forward+ before upgrading to 4.4
	//POSITION = vec4(clip_v.xy, 1., clip_v.w);
		
	// float clip_factor = clip_v.z / 1000001.0; \

