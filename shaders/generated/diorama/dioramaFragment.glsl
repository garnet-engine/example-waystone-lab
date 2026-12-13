#version 330

struct _Array_std140_matrix_float_4_4_32
{
    mat4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    vec4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    mat4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    vec4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    vec4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    vec4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    vec4 data[2];
};

const int _102[168] = int[](0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 1, 1, 0, 0, 0, 0, 0, 0, 1, 2, 2, 2, 2, 1, 0, 0, 0, 0, 0, 0, 1, 2, 3, 2, 3, 1, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 1, 1, 0, 0, 0, 0, 0, 1, 4, 4, 4, 4, 4, 1, 0, 0, 0, 0, 1, 1, 5, 5, 5, 5, 5, 4, 1, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 4, 1, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 4, 4, 0, 0, 0, 0, 1, 5, 5, 1, 5, 5, 1, 4, 0, 0, 0, 0, 1, 5, 5, 1, 5, 5, 1, 0, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 5, 1, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0);
const vec3 _114[6] = vec3[](vec3(0.0), vec3(0.070000000298023223876953125, 0.02500000037252902984619140625, 0.14000000059604644775390625), vec3(0.939999997615814208984375, 0.5299999713897705078125, 0.2899999916553497314453125), vec3(0.02500000037252902984619140625, 0.017999999225139617919921875, 0.064999997615814208984375), vec3(0.980000019073486328125, 0.5, 0.100000001490116119384765625), vec3(0.62000000476837158203125, 0.17000000178813934326171875, 0.7200000286102294921875));

layout(std140) uniform garnet_block2
{
    layout(row_major) mat4 viewProjection;
    layout(row_major) _Array_std140_matrix_float_4_4_32 models;
    vec4 tint;
    vec4 material;
    vec4 attributes;
    vec4 uvU;
    vec4 uvV;
    _Array_std140_vector_float_4_23 environment;
    vec4 options;
    layout(row_major) mat4 shadowView;
    vec4 shadow;
    layout(row_major) _Array_std140_matrix_float_4_4_128 joints;
    vec4 physical;
    vec4 emission;
    vec4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    vec4 outline;
    vec4 clipPlane;
    layout(row_major) mat4 inverseViewProjection;
    vec4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    vec4 lightmap;
    vec4 lightmapRect;
    layout(row_major) mat4 previousViewProjection;
    layout(row_major) mat4 previousModel;
    vec4 probeBoundsMin;
    vec4 probeBoundsMax;
    vec4 probeGrid;
    vec4 clusterParams;
    vec4 reflectionBoundsMin;
    vec4 reflectionBoundsMax;
    vec4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    vec4 morphParams;
    vec4 clusterGridParams;
    vec4 clusterDepthParams;
    vec4 clusterViewZ;
    vec4 instanceParams;
} draw;

in vec3 garnet_varying4;
layout(location = 0) out vec4 entryPointParam_dioramaFragment;
in vec3 garnet_varying0;

void main()
{
    do
    {
        bool _7;
        if (draw.tint.x == 1.0)
        {
            _7 = draw.tint.z == 1.0;
        }
        else
        {
            _7 = false;
        }
        if (_7)
        {
            ivec2 _91 = clamp(ivec2(floor(vec2(garnet_varying4.x + 0.5, 0.5 - garnet_varying4.y) * vec2(12.0, 14.0))), ivec2(0), ivec2(11, 13));
            int _101 = (_91.y * 12) + _91.x;
            if (_102[_101] == 0)
            {
                discard;
            }
            entryPointParam_dioramaFragment = vec4(_114[_102[_101]], 1.0);
            break;
        }
        vec3 _237 = dFdx(garnet_varying0);
        vec3 _243 = dFdy(garnet_varying0);
        float _177 = max(dot(normalize(cross(_237, _243)), normalize(vec3(-0.60000002384185791015625, 0.949999988079071044921875, 0.449999988079071044921875))), 0.0);
        if (draw.tint.y > 0.89999997615814208984375)
        {
            entryPointParam_dioramaFragment = vec4(draw.tint.xyz * ((0.579999983310699462890625 + (0.36000001430511474609375 * _177)) + (0.0599999986588954925537109375 * sin((38.0 * garnet_varying4.y) + (7.0 * garnet_varying4.x)))), 1.0);
            break;
        }
        entryPointParam_dioramaFragment = vec4(draw.tint.xyz * ((0.36000001430511474609375 + (0.62000000476837158203125 * _177)) + (0.0599999986588954925537109375 * fract(sin(dot(floor(garnet_varying0.xz * 16.0), vec2(23.1100006103515625, 57.310001373291015625))) * 4375.85009765625))), 1.0);
        break;
    } while(false);
}

