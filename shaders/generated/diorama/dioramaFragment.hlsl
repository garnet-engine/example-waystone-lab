struct _Array_std140_matrix_float_4_4_32
{
    column_major float4x4 data[32];
};

struct _Array_std140_vector_float_4_23
{
    float4 data[23];
};

struct _Array_std140_matrix_float_4_4_128
{
    column_major float4x4 data[128];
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

static const int _102[168] = { 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 1, 1, 0, 0, 0, 0, 0, 0, 1, 2, 2, 2, 2, 1, 0, 0, 0, 0, 0, 0, 1, 2, 3, 2, 3, 1, 0, 0, 0, 0, 0, 0, 1, 1, 2, 2, 1, 1, 0, 0, 0, 0, 0, 1, 4, 4, 4, 4, 4, 1, 0, 0, 0, 0, 1, 1, 5, 5, 5, 5, 5, 4, 1, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 4, 1, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 4, 4, 0, 0, 0, 0, 1, 5, 5, 1, 5, 5, 1, 4, 0, 0, 0, 0, 1, 5, 5, 1, 5, 5, 1, 0, 0, 0, 0, 1, 5, 5, 5, 1, 5, 5, 5, 1, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0 };
static const float3 _114[6] = { 0.0f.xxx, float3(0.070000000298023223876953125f, 0.02500000037252902984619140625f, 0.14000000059604644775390625f), float3(0.939999997615814208984375f, 0.5299999713897705078125f, 0.2899999916553497314453125f), float3(0.02500000037252902984619140625f, 0.017999999225139617919921875f, 0.064999997615814208984375f), float3(0.980000019073486328125f, 0.5f, 0.100000001490116119384765625f), float3(0.62000000476837158203125f, 0.17000000178813934326171875f, 0.7200000286102294921875f) };

cbuffer Draw3D_std140 : register(b2, space0)
{
    column_major float4x4 draw_viewProjection : packoffset(c0);
    _Array_std140_matrix_float_4_4_32 draw_models : packoffset(c4);
    float4 draw_tint : packoffset(c132);
    float4 draw_material : packoffset(c133);
    float4 draw_attributes : packoffset(c134);
    float4 draw_uvU : packoffset(c135);
    float4 draw_uvV : packoffset(c136);
    _Array_std140_vector_float_4_23 draw_environment : packoffset(c137);
    float4 draw_options : packoffset(c160);
    column_major float4x4 draw_shadowView : packoffset(c161);
    float4 draw_shadow : packoffset(c165);
    _Array_std140_matrix_float_4_4_128 draw_joints : packoffset(c166);
    float4 draw_physical : packoffset(c678);
    float4 draw_emission : packoffset(c679);
    float4 draw_mapFlags : packoffset(c680);
    _Array_std140_vector_float_4_6 draw_diffuseProbe : packoffset(c681);
    _Array_std140_vector_float_4_8 draw_spotCones : packoffset(c687);
    _Array_std140_vector_float_4_48 draw_boundShadow : packoffset(c695);
    float4 draw_outline : packoffset(c743);
    float4 draw_clipPlane : packoffset(c744);
    column_major float4x4 draw_inverseViewProjection : packoffset(c745);
    float4 draw_sceneDepthParams : packoffset(c749);
    _Array_std140_vector_float_4_15 draw_cascadeShadow : packoffset(c750);
    _Array_std140_vector_float_4_2 draw_sceneEnv : packoffset(c765);
    float4 draw_lightmap : packoffset(c767);
    float4 draw_lightmapRect : packoffset(c768);
    column_major float4x4 draw_previousViewProjection : packoffset(c769);
    column_major float4x4 draw_previousModel : packoffset(c773);
    float4 draw_probeBoundsMin : packoffset(c777);
    float4 draw_probeBoundsMax : packoffset(c778);
    float4 draw_probeGrid : packoffset(c779);
    float4 draw_clusterParams : packoffset(c780);
    float4 draw_reflectionBoundsMin : packoffset(c781);
    float4 draw_reflectionBoundsMax : packoffset(c782);
    float4 draw_reflectionOrigin : packoffset(c783);
    _Array_std140_vector_float_4_2 draw_morphWeights : packoffset(c784);
    float4 draw_morphParams : packoffset(c786);
    float4 draw_clusterGridParams : packoffset(c787);
    float4 draw_clusterDepthParams : packoffset(c788);
    float4 draw_clusterViewZ : packoffset(c789);
    float4 draw_instanceParams : packoffset(c790);
};


static float3 input_objectPosition;
static float4 entryPointParam_dioramaFragment;
static float3 input_worldPosition;

struct SPIRV_Cross_Input
{
    float3 input_worldPosition : TEXCOORD0;
    float3 garnet_link1 : TEXCOORD1;
    float2 garnet_link2 : TEXCOORD2;
    float4 garnet_link3 : TEXCOORD3;
    float3 input_objectPosition : TEXCOORD4;
    float2 garnet_link5 : TEXCOORD5;
    float2 garnet_link6 : TEXCOORD6;
    float2 garnet_link7 : TEXCOORD7;
    float4 garnet_link8 : TEXCOORD8;
    float4 garnet_link9 : TEXCOORD9;
    float4 garnet_link10 : TEXCOORD10;
    float4 garnet_link_position : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 entryPointParam_dioramaFragment : SV_Target0;
};

void frag_main()
{
    do
    {
        bool _7;
        if (draw_tint.x == 1.0f)
        {
            _7 = draw_tint.z == 1.0f;
        }
        else
        {
            _7 = false;
        }
        if (_7)
        {
            int2 _91 = clamp(int2(floor(float2(input_objectPosition.x + 0.5f, 0.5f - input_objectPosition.y) * float2(12.0f, 14.0f))), int2(0, 0), int2(11, 13));
            int _101 = (_91.y * 12) + _91.x;
            if (_102[_101] == 0)
            {
                discard;
            }
            entryPointParam_dioramaFragment = float4(_114[_102[_101]], 1.0f);
            break;
        }
        float3 _238 = ddx(input_worldPosition);
        float3 _245 = ddy(input_worldPosition);
        float _178 = max(dot(normalize(cross(_238, -_245)), normalize(float3(-0.60000002384185791015625f, 0.949999988079071044921875f, 0.449999988079071044921875f))), 0.0f);
        if (draw_tint.y > 0.89999997615814208984375f)
        {
            entryPointParam_dioramaFragment = float4(draw_tint.xyz * ((0.579999983310699462890625f + (0.36000001430511474609375f * _178)) + (0.0599999986588954925537109375f * sin((38.0f * input_objectPosition.y) + (7.0f * input_objectPosition.x)))), 1.0f);
            break;
        }
        entryPointParam_dioramaFragment = float4(draw_tint.xyz * ((0.36000001430511474609375f + (0.62000000476837158203125f * _178)) + (0.0599999986588954925537109375f * frac(sin(dot(floor(input_worldPosition.xz * 16.0f), float2(23.1100006103515625f, 57.310001373291015625f))) * 4375.85009765625f))), 1.0f);
        break;
    } while(false);
}

SPIRV_Cross_Output main(SPIRV_Cross_Input stage_input)
{
    input_objectPosition = stage_input.input_objectPosition;
    input_worldPosition = stage_input.input_worldPosition;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output.entryPointParam_dioramaFragment = entryPointParam_dioramaFragment;
    return stage_output;
}
