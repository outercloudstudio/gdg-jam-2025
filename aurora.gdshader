shader_type spatial;
render_mode cull_disabled, blend_add, depth_draw_never;

uniform sampler2D gradient;
uniform sampler2D noise;

void vertex() {
	vec4 world_position = INV_VIEW_MATRIX * vec4(VERTEX, 1.0);
	float noise_value_x = texture(noise, world_position.xz / 100.0 + TIME / 50.0).r;
	float noise_value_y = texture(noise, world_position.xz / 100.0 + TIME / 50.0 + 24.51).r;
	float noise_value_z = texture(noise, world_position.xz / 100.0 + TIME / 50.0 + 83.31).r;
	
	VERTEX += vec3(noise_value_x, noise_value_y, noise_value_z) * 10.0;
}

void fragment() {
	vec4 world_position = INV_VIEW_MATRIX * vec4(VERTEX, 1.0);
	float height_fac = clamp((world_position.y - 37.5) / 22.0, 0.0, 1.0);
	vec4 gradient_color = texture(gradient, vec2(height_fac, 0.0));
	float noise_value = texture(noise, world_position.xz / 50.0 + TIME / 20.0).r;
	
	//EMISSION = vec3(height_fac);
	EMISSION = gradient_color.rgb * 1.5;
	ALPHA = height_fac * (0.7 + noise_value * 0.5 - height_fac) * noise_value;
	
	FOG.a = 0.0;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
