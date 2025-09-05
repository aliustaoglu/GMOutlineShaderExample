if !isHovering {
	draw_self()
	return;
}

/// Simple Grey Outline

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

// Outline colors - Both set to grey (no color transition)
var grey_color = make_color_rgb(128, 128, 128);
var alpha_val = 1.0;
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour1"), 
    grey_color, alpha_val);
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour2"), 
    grey_color, alpha_val);

// Thickness settings: x = thickness, y = alpha_fading (0.0 = no fading for solid outline)
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vThickness"), 
    2.0,    // Outline thickness
    0.0);   // Disable alpha fading for solid outline

// Pulse settings: Set to static values (no animation)
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vPulse"), 
    2.0,    // Min thickness (same as max for no pulsing)
    2.0,    // Max thickness (same as min for no pulsing)  
    1.0,    // Frequency (doesn't matter since min=max)
    0.0);   // Time (set to 0, doesn't matter since no pulsing)

// Set the sprite surface as texture
texture_set_stage(shader_get_sampler_index(shaderOutline, "u_sSpriteSurface"), 
    surface_get_texture(sprite_surface));

// Draw a fullscreen quad to apply the shader
draw_surface(sprite_surface, 0, 0);

// Reset shader
shader_reset();