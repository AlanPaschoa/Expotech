shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

// --- Controles para você ajustar no Inspetor ---
uniform float intensidade_linhas : hint_range(0.0, 0.05) = 0.01;
uniform float densidade_linhas : hint_range(0, 1000) = 600.0;
uniform float intensidade_chiado : hint_range(0.0, 0.4) = 0.04;

// --- NOVO: Controle do tamanho do grão ---
uniform float tamanho_granulado : hint_range(1.0, 500.0) = 150.0; // Menor o número, maior o grão

void fragment() {
    vec2 uv = SCREEN_UV;
    
    // 1. Pegar a cor original da tela
    vec4 col = texture(SCREEN_TEXTURE, uv);
    
    // 2. Adicionar o chiado/granulado MAIOR
    // Criamos uma UV "blocada" para o grão
    vec2 grain_uv = floor(uv * tamanho_granulado) / tamanho_granulado;
    float grain = (fract(sin(dot(grain_uv, vec2(12.9898, 78.233) * TIME)) * 43758.5453));
    
    col.rgb += grain * intensidade_chiado;
    
    // 3. Criar as linhas horizontais (Scanlines)
    float scanline = sin(uv.y * densidade_linhas) * intensidade_linhas;
    col.rgb -= scanline;
    
    // 4. Efeito de vinheta
    float vignette = uv.x * (1.0 - uv.x) * uv.y * (1.0 - uv.y) * 15.0;
    vignette = pow(vignette, 0.2);
    col.rgb *= vignette;

    COLOR = col;
}