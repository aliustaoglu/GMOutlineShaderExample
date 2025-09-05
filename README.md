# GameMaker Selective Outline Shader

A cross-platform outline shader for GameMaker Studio 2 that works on both Desktop and browser targets. Based on Juju Adams' selective outline shader with improvements for variable thickness, alpha fading, and HTML5 compatibility.

![GM Outline Shader](./gm-outline-shader.gif)

For original implementation check:
https://github.com/coldrockgames/gml-outline-shader-drawer

Why This Repository Exists
The original implementation by Juju Adams and coldrockgames, while excellent, came with many abstractions and helper systems that made it difficult to simply copy the shader files and use them directly in your project. This repository provides:

No abstractions - Just the raw shader files and basic implementation
Clear, readable code - Easy to understand Create and Draw events
Direct implementation - Copy, paste, and customize to your needs
Minimal dependencies - No external scripts or complex systems required

If you want to understand exactly how the shader works and implement it your own way, just read the Create and Draw events - everything is laid out clearly with no hidden complexity.

## Features

- **Variable pixel-width outlines** - Adjustable thickness from 1-10 pixels
- **Alpha fading** - Smooth outline edges with opacity falloff
- **Dual color support** - Two colors for gradient or pulsing effects
- **Pulsing animation** - Animated outline thickness with customizable timing
- **Cross-platform compatibility** - Works on all platforms including HTML5
- **Performance optimized** - Efficient sampling with WebGL compatibility

## Files

### Shader Files
- `shaderOutline.vsh` - Vertex shader (HTML5 compatible version)
- `shaderOutline.fsh` - Fragment shader with variable thickness and alpha fading

### GameMaker Object Events
- **Create Event** - Initialize surface variable
- **Draw Event** - Main outline rendering code
- **Clean Up Event** - Surface memory management

## Setup Instructions

1. **Import Shader**
   - Create a new shader resource in GameMaker
   - Name it `shaderOutline` 
   - Replace the vertex shader code with `shaderOutline.vsh`
   - Replace the fragment shader code with `shaderOutline.fsh`

2. **Object Setup**
   - Add the Create Event code to initialize `sprite_surface = -1`
   - Add the Draw Event code for outline rendering
   - Add the Clean Up Event code for proper memory management

## Usage Examples

### Basic Hover Outline
```gml
// Draw Event - Simple red outline on mouse hover
if (!isHovering) {
    draw_self();
    return;
}
// ... outline shader code ...
```

### Static Grey Outline
```gml
// Set both colors to grey for solid outline
var grey_color = make_color_rgb(128, 128, 128);
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour1"), grey_color, 1.0);
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour2"), grey_color, 1.0);

// Disable pulsing by setting min = max thickness
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vPulse"), 2.0, 2.0, 1.0, 0.0);
```

### Animated Pulsing Outline
```gml
// Red to yellow pulsing outline
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour1"), make_color_rgb(255, 0, 0), 1.0);
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour2"), make_color_rgb(255, 255, 0), 1.0);

// Pulse from 2 to 5 pixels over 2 seconds
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vPulse"), 2.0, 5.0, 2.0, current_time * 0.001);
```

## Shader Parameters

### u_vTexel
Surface texel size for proper sampling
```gml
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vTexel"), 
    1.0/surface_get_width(sprite_surface), 
    1.0/surface_get_height(sprite_surface));
```

### u_vOutlineColour1 / u_vOutlineColour2
Outline colors (GameMaker packed format)
```gml
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vOutlineColour1"), color, alpha);
```

### u_vThickness
- **x**: Outline thickness (1.0 - 10.0)
- **y**: Alpha fading toggle (1.0 = enabled, 0.0 = disabled)
```gml
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vThickness"), 3.0, 1.0);
```

### u_vPulse
Animation parameters
- **x**: Minimum thickness
- **y**: Maximum thickness  
- **z**: Frequency (seconds for full cycle)
- **w**: Current time (use `current_time * 0.001`)
```gml
shader_set_uniform_f(shader_get_uniform(shaderOutline, "u_vPulse"), 2.0, 5.0, 2.0, current_time * 0.001);
```

## HTML5 Compatibility Notes

The original shader had coordinate flipping issues on HTML5. This version fixes the problem by:

- Using `in_TextureCoord` directly instead of converting screen coordinates
- Proper surface handling for WebGL compatibility
- Tested on both Desktop and HTML5 targets

## Performance Considerations

- Surface creation is expensive - only recreate when necessary
- The shader uses fixed loops for WebGL compatibility (max 10 pixel outline)
- Alpha fading mode is more expensive than solid outlines
- Consider using object pooling for many outlined objects

## Credits

- Original selective outline shader by **Juju Adams** (2019)
- Variable thickness improvements by **coldrock.games** (@grisgram, 2022)
- HTML5 compatibility fixes and documentation
- GrafxKid's publicly released pixel art assets fall under the CC0 1.0 Universal Public Domain License.
- CC0 1.0 terms - https://creativecommons.org/publicdomain/zero/1.0/

## License
MIT
