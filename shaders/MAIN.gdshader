shader_type canvas_item;

void fragment() {
    vec4 color = texture(TEXTURE, UV);
    // Faz a média das cores para criar o efeito PB
    float gray = (color.r + color.g + color.b) / 1.7;
    COLOR = vec4(vec3(gray), color.a);
}

