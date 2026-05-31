shader_type canvas_item;
uniform float outline_width = 2.0;
uniform vec4 outline_color : source_color;
void fragment() {
    vec4 color = texture(TEXTURE, UV);
    // Faz a média das cores para criar o efeito PB
    float gray = (color.r + color.g + color.b) / 2.5;
    COLOR = vec4(vec3(gray), color.a);
	
	
}