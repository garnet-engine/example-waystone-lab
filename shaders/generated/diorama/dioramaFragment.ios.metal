#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

struct _Array_std140_matrix_float_4_4_32
{
    float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    float4x4 data[128];
};

struct _Array_std140_vector_float_4_6
{
    float4 data[6];
};

struct _Array_std140_vector_float_4_8
{
    float4 data[8];
};

struct _Array_std140_vector_float_4_48
{
    float4 data[48];
};

struct _Array_std140_vector_float_4_15
{
    float4 data[15];
};

struct _Array_std140_vector_float_4_2
{
    float4 data[2];
};

struct Draw3D_std140
{
    float4x4 viewProjection;
    _Array_std140_matrix_float_4_4_32 models;
    float4 tint;
    float4 material;
    float4 attributes;
    float4 uvU;
    float4 uvV;
    _Array_std140_vector_float_4_23 environment;
    float4 options;
    float4x4 shadowView;
    float4 shadow;
    _Array_std140_matrix_float_4_4_128 joints;
    float4 physical;
    float4 emission;
    float4 mapFlags;
    _Array_std140_vector_float_4_6 diffuseProbe;
    _Array_std140_vector_float_4_8 spotCones;
    _Array_std140_vector_float_4_48 boundShadow;
    float4 outline;
    float4 clipPlane;
    float4x4 inverseViewProjection;
    float4 sceneDepthParams;
    _Array_std140_vector_float_4_15 cascadeShadow;
    _Array_std140_vector_float_4_2 sceneEnv;
    float4 lightmap;
    float4 lightmapRect;
    float4x4 previousViewProjection;
    float4x4 previousModel;
    float4 probeBoundsMin;
    float4 probeBoundsMax;
    float4 probeGrid;
    float4 clusterParams;
    float4 reflectionBoundsMin;
    float4 reflectionBoundsMax;
    float4 reflectionOrigin;
    _Array_std140_vector_float_4_2 morphWeights;
    float4 morphParams;
    float4 clusterGridParams;
    float4 clusterDepthParams;
    float4 clusterViewZ;
    float4 instanceParams;
};

constant spvUnsafeArray<int, 168> _102 = spvUnsafeArray<int, 168>({ 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 1, 1, 0, 0, 0, 0, 0, 0, 1, 2, 2, 2, 2, 1, 0, 0, 0, 0, 0, 0, 1, 2, 3, 2, 3, 1, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 1, 1, 0, 0, 0, 0, 0, 1, 4, 4, 4, 4, 4, 1, 0, 0, 0, 0, 1, 1, 5, 5, 5, 5, 5, 4, 1, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 4, 1, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 4, 4, 0, 0, 0, 0, 1, 5, 5, 1, 5, 5, 1, 4, 0, 0, 0, 0, 1, 5, 5, 1, 5, 5, 1, 0, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 5, 1, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0 });
constant spvUnsafeArray<float3, 6> _114 = spvUnsafeArray<float3, 6>({ float3(0.0), float3(0.070000000298023223876953125, 0.02500000037252902984619140625, 0.14000000059604644775390625), float3(0.939999997615814208984375, 0.5299999713897705078125, 0.2899999916553497314453125), float3(0.02500000037252902984619140625, 0.017999999225139617919921875, 0.064999997615814208984375), float3(0.980000019073486328125, 0.5, 0.100000001490116119384765625), float3(0.62000000476837158203125, 0.17000000178813934326171875, 0.7200000286102294921875) });

struct dioramaFragment_out
{
    float4 entryPointParam_dioramaFragment [[color(0)]];
};

struct dioramaFragment_in
{
    float3 input_worldPosition [[user(locn0)]];
    float3 input_objectPosition [[user(locn4)]];
};

fragment dioramaFragment_out dioramaFragment(dioramaFragment_in in [[stage_in]], constant Draw3D_std140& draw [[buffer(2)]])
{
    dioramaFragment_out out = {};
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
            int2 _91 = clamp(int2(floor(float2(in.input_objectPosition.x + 0.5, 0.5 - in.input_objectPosition.y) * float2(12.0, 14.0))), int2(0), int2(11, 13));
            int _101 = (_91.y * 12) + _91.x;
            if (_102[_101] == 0)
            {
                discard_fragment();
            }
            out.entryPointParam_dioramaFragment = float4(_114[_102[_101]], 1.0);
            break;
        }
        float3 _238 = dfdx(in.input_worldPosition);
        float3 _245 = dfdy(in.input_worldPosition);
        float _178 = precise::max(dot(fast::normalize(cross(_238, -_245)), fast::normalize(float3(-0.60000002384185791015625, 0.949999988079071044921875, 0.449999988079071044921875))), 0.0);
        if (draw.tint.y > 0.89999997615814208984375)
        {
            out.entryPointParam_dioramaFragment = float4(draw.tint.xyz * ((0.579999983310699462890625 + (0.36000001430511474609375 * _178)) + (0.0599999986588954925537109375 * sin((38.0 * in.input_objectPosition.y) + (7.0 * in.input_objectPosition.x)))), 1.0);
            break;
        }
        out.entryPointParam_dioramaFragment = float4(draw.tint.xyz * ((0.36000001430511474609375 + (0.62000000476837158203125 * _178)) + (0.0599999986588954925537109375 * fract(sin(dot(floor(in.input_worldPosition.xz * 16.0), float2(23.1100006103515625, 57.310001373291015625))) * 4375.85009765625))), 1.0);
        break;
    } while(false);
    return out;
}

