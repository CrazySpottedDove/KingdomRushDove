extern vec4 uv_bounds;

vec4 effect(vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords)
{
    return color * Texel(texture, clamp(texture_coords, uv_bounds.xy, uv_bounds.zw));
}
