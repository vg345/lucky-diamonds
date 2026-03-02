shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	// vec2 iResolution = 1./SCREEN_PIXEL_SIZE;
	vec2 gv = fract(UV*8.);
	float d = .5/smoothstep(1., 0., length(gv)/4.);
	vec3 color = vec3(1., .85, .95)*1.45;
	COLOR = vec4(color * d, 1.);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
