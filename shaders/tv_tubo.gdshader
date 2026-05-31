shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

// --- Controles para você ajustar no Inspetor ---
uniform float intensidade_linhas : hint_range(0.0, 0.05) = 0.01; // Linhas bem sutis
uniform float densidade_linhas : hint_range(0, 1000) = 600.0;   // Linhas mais finas
uniform float intensidade_chiado : hint_range(0.0, 0.4) = 0.04; // Grão bem leve

void fragment() {
    vec2 uv = SCREEN_UV;
    
    // 1. Pegar a cor original da tela
    vec4 col = texture(SCREEN_TEXTURE, uv);
    
    // 2. Adicionar o chiado/granulado (muda a cada frame com o TIME)
    float grain = (fract(sin(dot(uv, vec2(12.9898, 78.233) * TIME)) * 43758.5453));
    col.rgb += grain * intensidade_chiado;
    
    // 3. Criar as linhas horizontais (Scanlines) bem suaves
    float scanline = sin(uv.y * densidade_linhas) * intensidade_linhas;
    col.rgb -= scanline;
    
    // 4. Efeito de vinheta (escurece levemente as pontas)
    float vignette = uv.x * (1.0 - uv.x) * uv.y * (1.0 - uv.y) * 15.0;
    vignette = pow(vignette, 0.2);
    col.rgb *= vignette;

    COLOR = col;
}