shader_type canvas_item;

uniform sampler2D screen_texture: hint_screen_texture, filter_nearest;
void fragment(){
	vec4 bg = texture(screen_texture, SCREEN_UV);
	if (bg.r > 0.5){
		COLOR.rgb = vec3(0.098);
	}
	else{
		COLOR.rgb = vec3(0.824);
	}
}