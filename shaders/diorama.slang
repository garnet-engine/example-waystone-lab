// Terrain, crystal and traveler shading for the diorama. The tint picks the
// look: magenta paints the pixel-art traveler on its billboard, a strong green
// channel adds the crystal's facet pattern, and anything else is flecked stone.
import garnet.mesh3d;

// The 12 x 14 traveler sprite, row by row from the top, as palette indices
// (0 = transparent). A flat array: GLSL 330 and ESSL 300 have no arrays of arrays.
static const int TRAVELER[168] = {
    0,0,0,0,1,1,1,1,0,0,0,0,
    0,0,0,1,1,2,2,1,1,0,0,0,
    0,0,0,1,2,2,2,2,1,0,0,0,
    0,0,0,1,2,3,2,3,1,0,0,0,
    0,0,0,1,1,2,2,1,1,0,0,0,
    0,0,1,4,4,4,4,4,1,0,0,0,
    0,1,1,5,5,5,5,5,4,1,0,0,
    0,1,5,5,5,1,5,5,4,1,0,0,
    0,1,5,5,5,1,5,5,4,4,0,0,
    0,0,1,5,5,1,5,5,1,4,0,0,
    0,0,1,5,5,1,5,5,1,0,0,0,
    0,1,5,5,5,1,5,5,5,1,0,0,
    0,1,1,1,1,1,1,1,1,1,0,0,
    0,0,1,1,1,0,1,1,1,0,0,0,
};

static const float3 TRAVELER_PALETTE[6] = {
    float3(0.0), float3(0.07, 0.025, 0.14), float3(0.94, 0.53, 0.29),
    float3(0.025, 0.018, 0.065), float3(0.98, 0.50, 0.10), float3(0.62, 0.17, 0.72),
};

[shader("fragment")]
float4 dioramaFragment(Varyings input) : SV_Target {
    float3 color = draw.tint.rgb;
    if (color.r == 1.0 && color.b == 1.0) {
        float3 local = input.objectPosition;
        float2 uv = float2(local.x + 0.5, 0.5 - local.y);
        int2 texel = clamp(int2(floor(uv * float2(12.0, 14.0))), int2(0), int2(11, 13));
        int ink = TRAVELER[texel.y * 12 + texel.x];
        if (ink == 0) discard;
        return float4(TRAVELER_PALETTE[ink], 1.0);
    }

    float3 normal = flatNormal(input.worldPosition);
    float diffuse = max(dot(normal, normalize(float3(-0.6, 0.95, 0.45))), 0.0);
    if (color.g > 0.9) {
        float3 local = input.objectPosition;
        float pattern = sin(38.0 * local.y + 7.0 * local.x);
        return float4(color * (0.58 + 0.36 * diffuse + 0.06 * pattern), 1.0);
    }
    float2 stoneCell = floor(input.worldPosition.xz * 16.0);
    float fleck = frac(sin(dot(stoneCell, float2(23.11, 57.31))) * 4375.85);
    float brightness = 0.36 + 0.62 * diffuse + 0.06 * fleck;
    return float4(color * brightness, 1.0);
}
