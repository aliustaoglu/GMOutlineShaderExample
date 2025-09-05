if !isHovering {
	draw_self()
	return;
}

if (!surface_exists(sprite_surface)) {
    sprite_surface = surface_create(room_width, room_height);
}

surface_set_target(sprite_surface);
draw_clear_alpha(c_black, 0);


draw_self()

surface_reset_target();

shader_set(shaderOutline);

// Surface and texel size
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vTexel"), 
    1.0/surface_get_width(sprite_surface), 
    1.0/surface_get_height(sprite_surface));

// Outline colors (packed as GameMaker colors)
// Color 1: Red outline
var color1 = make_color_rgb(255, 0, 0);
var alpha1 = 1.0;
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour1"), 
    color1, alpha1);

// Color 2: Yellow outline (for pulsing effect)
var color2 = make_color_rgb(255, 255, 0);  
var alpha2 = 1.0;
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour2"), 
    color2, alpha2);

// Thickness settings: x = thickness, y = alpha_fading (1.0 = true, 0.0 = false)
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vThickness"), 
    3.0,    // Outline thickness (1-10)
    1.0);   // Enable alpha fading

// Pulse settings: min_thickness, max_thickness, frequency, time
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vPulse"), 
    2.0,                    // Minimum thickness
    5.0,                    // Maximum thickness  
    2.0,                    // Frequency (seconds for full cycle)
    current_time * 0.001);  // Current time in seconds

// Set the sprite surface as texture
texture_set_stage(shader_get_sampler_index(shaderOutline, "u_sSpriteSurface"), 
    surface_get_texture(sprite_surface));

// Draw a fullscreen quad to apply the shader
draw_surface(sprite_surface, 0, 0);

// Reset shader
shader_reset();
