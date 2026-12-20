shader_type spatial; 
render_mode unshaded, fog_disabled, depth_test_disabled, depth_draw_never;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest; 
uniform float pixel_size : hint_range(0.0, 20.0, 1.0) = 2.0; // pixellisation
uniform float levels : hint_range(0.0, 100.0, 1.0) = 32.0; // palier de postérisation
uniform vec2 gamma = vec2(1.0, 1.0); // gamma 

void vertex() { 
	POSITION = vec4(VERTEX.xy, 1.0, 1.0); // Coordonnées XY du quad comme coordonnées de clip.
}

void fragment() { 
	vec2 sample_uv = SCREEN_UV; 

	if (pixel_size > 0.0) { // regroupe les pixels en blocs si la pixellisation est active.
		vec2 screen_size = vec2(textureSize(screen_texture, 0)); // dimensions de l’image en px.
		float block_size = max(pixel_size * 2.0, 1.0); // largeur de bloc
		vec2 block_origin = floor(SCREEN_UV * screen_size / block_size) * block_size; // coin de départ du bloc .
		vec2 block_end = min(block_origin + block_size, screen_size); 
		sample_uv = (block_origin + block_end) * 0.5 / screen_size; 
	}

	vec3 color = max(textureLod(screen_texture, sample_uv, 0.0).rgb, vec3(0.0)); // bornage des valeurs neg à zéro
	color = pow(color, vec3(max(gamma.x, 0.001))); // gamma d’entrée avec un exposant strictement +.
	float peak = max(color.r, max(color.g, color.b)); // canal RGB le plus élevé comme réf pour les paliers.

	if (levels > 0.0 && peak > 0.0) { // postérisation 
		float steps = max(levels, 1.0); 
		float quantized = floor(peak * steps + 0.5) / steps; // arrondit le canal dominant au palier le plus proche.
		color *= quantized / peak; // ajuste les 3 canaux ensemble pour conserver leurs proportions.
	}

	ALBEDO = pow(color, vec3(max(gamma.y, 0.001))); // gamma de sortie et couleur finale.
}
