shader_type canvas_item;

// Essa é a textura que define a ordem que os pixels aparecem
uniform sampler2D noise_texture;
// Esse valor controla o progresso (0 = sumido, 1 = visível)
uniform float progress : hint_range(0.0, 1.0) = 0.0;

void fragment() {
    // Pega a cor original da imagem do logo
    vec4 tex_color = texture(TEXTURE, UV);
    
    // Pega o valor da textura de ruído (preto e branco)
    float noise = texture(noise_texture, UV).r;
    
    // Compara o ruído com o progresso atual
    // Se o valor do ruído for maior que o progresso, o pixel fica transparente
    if (noise > progress) {
        discard;
    }
    
    COLOR = tex_color;
}