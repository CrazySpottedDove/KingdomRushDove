extern vec4 door;
extern vec4 wall;

vec4 effect(vec4 color, Image tex, vec2 uv, vec2 screen_coords)
{
    vec4 rect = (uv.x >= door.x && uv.x <= door.z) ? door : wall;
    float y = (uv.y - rect.y) / (rect.w - rect.y);
    vec4 pixel = Texel(tex, uv) * color;
    pixel.a *= smoothstep(0.0, 0.22, y) * (1.0 - smoothstep(0.94, 1.0, y));
    return pixel;
}
