extern vec2 pixel;

vec4 apply_effect(vec4 src, vec2 screen, Image mask, vec2 uv, vec4 color)
{
    if (src.a == 1.0) return src;
    float edge = 0.0;
    float glow = 0.0;
    for (int i = 0; i < 8; i++) {
        float angle = float(i) * 0.78539816;
        vec2 stepUV = vec2(cos(angle), sin(angle)) * pixel;
        edge = max(edge, Texel(mask, uv + stepUV * 1.45).a);
        glow += Texel(mask, uv + stepUV * 2.7).a;
    }
    float halo = min(1.0, edge * 0.52 + glow * 0.085) * max(0.0, color.a - src.a);
    float alpha = src.a + halo;
    vec3 rgb = src.rgb * src.a + vec3(1.0, 0.9, 0.39) * color.rgb * halo;
    return vec4(rgb / max(alpha, 0.00001), alpha);
}

#ifndef KRD_COMPOSE
vec4 effect(vec4 color, Image mask, vec2 uv, vec2 screen)
{
    return apply_effect(Texel(mask, uv) * color, screen, mask, uv, color);
}
#endif
