// 颜色混合着色器
extern vec4 tint_color;
extern number tint_factor;

vec4 apply_effect(vec4 texcolor, vec2 screen_coords)
{
    // default values
    vec4 _tint_color = vec4(1.0,1.0,1.0,1.0);
    number _tint_factor = 0.5;
    if (tint_color != vec4(0.0,0.0,0.0,0.0)) { _tint_color = tint_color; }
    if (tint_factor != 0.0) { _tint_factor = tint_factor; }

    vec4 c = mix(texcolor, _tint_color, vec4(vec3(_tint_factor), 0.0));
    c[3] = texcolor[3];

    return c;
}

#ifndef KRD_COMPOSE
vec4 effect(vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords)
{
    return apply_effect(Texel(texture,texture_coords), screen_coords);
}
#endif
