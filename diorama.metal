constant uchar traveler[14][12] = {
    {0,0,0,0,1,1,1,1,0,0,0,0},
    {0,0,0,1,1,2,2,1,1,0,0,0},
    {0,0,0,1,2,2,2,2,1,0,0,0},
    {0,0,0,1,2,3,2,3,1,0,0,0},
    {0,0,0,1,1,2,2,1,1,0,0,0},
    {0,0,1,4,4,4,4,4,1,0,0,0},
    {0,1,1,5,5,5,5,5,4,1,0,0},
    {0,1,5,5,5,1,5,5,4,1,0,0},
    {0,1,5,5,5,1,5,5,4,4,0,0},
    {0,0,1,5,5,1,5,5,1,4,0,0},
    {0,0,1,5,5,1,5,5,1,0,0,0},
    {0,1,5,5,5,1,5,5,5,1,0,0},
    {0,1,1,1,1,1,1,1,1,1,0,0},
    {0,0,1,1,1,0,1,1,1,0,0,0},
};

constant float3 traveler_palette[] = {
    float3(0.0), float3(0.07, 0.025, 0.14), float3(0.94, 0.53, 0.29),
    float3(0.025, 0.018, 0.065), float3(0.98, 0.50, 0.10), float3(0.62, 0.17, 0.72),
};

fragment float4 mesh3d_fragment(Mesh3DVertex input [[stage_in]]) {
    if (input.color.r == 1.0 && input.color.b == 1.0) {
        float2 uv = float2(input.object_position.x + 0.5, 0.5 - input.object_position.y);
        int2 texel = clamp(int2(floor(uv * float2(12.0, 14.0))), int2(0), int2(11, 13));
        uchar ink = traveler[texel.y][texel.x];
        if (ink == 0) discard_fragment();
        return float4(traveler_palette[ink], 1.0);
    }

    float3 normal = mesh3d_normal(input);
    float diffuse = max(dot(normal, normalize(float3(-0.6, 0.95, 0.45))), 0.0);
    if (input.color.g > 0.9) {
        float pattern = sin(38.0 * input.object_position.y + 7.0 * input.object_position.x);
        return float4(input.color * (0.58 + 0.36 * diffuse + 0.06 * pattern), 1.0);
    }
    float2 stone_cell = floor(input.world_position.xz * 16.0);
    float fleck = fract(sin(dot(stone_cell, float2(23.11, 57.31))) * 4375.85);
    float brightness = 0.36 + 0.62 * diffuse + 0.06 * fleck;
    return float4(input.color * brightness, 1.0);
}
