#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _51
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _56
{
    float4 _m0;
    float4 _m1;
    float4 _m2[2];
    int _m3;
    int _m4;
    float _m5;
    float _m6;
    float4x4 _m7[8];
};

struct _58
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _51 _m5;
    float4 _m6;
    float4 _m7;
    float4 _m8;
    float2 _m9;
    int _m10;
    int _m11;
    packed_float3 _m12;
    float _m13;
    float _m14;
    float _m15;
    float _m16;
    float _m17;
    int _m18;
    int _m19;
    float _m20;
    float _m21;
    int _m22;
    int _m23;
    int _m24;
    int _m25;
    int _m26;
    int _m27;
    float2 _m28;
    _56 _m29[2];
    float4 _m30;
    float4 _m31;
    float4 _m32;
    float4 _m33;
    float _m34;
    float _m35;
    float _m36;
    float _m37;
    float4 _m38;
    float4 _m39;
    float4 _m40;
    float4 _m41;
};

struct _590
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _592
{
    float4x4 _m0;
    float4x4 _m1;
    float _m2;
    float _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    _590 _m7[4];
};

struct main0_out
{
    float2 m_584 [[user(locn0)]];
    float m_589 [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_622 [[attribute(0)]];
    float3 m_624 [[attribute(1)]];
    float2 m_586 [[attribute(2)]];
    float4 m_217 [[attribute(9)]];
    float3 m_215 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _58& _60 [[buffer(0)]], constant _592& _594 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        out.m_584 = in.m_586;
        float _1300;
        do
        {
            if (_594._m4.x <= 0.0)
            {
                _1300 = 0.0;
                break;
            }
            _1300 = fast::clamp((distance(in.m_217.xyz, -(transpose(float3x3(_60._m2[0].xyz, _60._m2[1].xyz, _60._m2[2].xyz)) * _60._m2[3].xyz)) - (_594._m4.x - _594._m4.y)) / _594._m4.y, 0.0, 1.0);
            break;
        } while(false);
        out.m_589 = _1300;
        if (out.m_589 >= 1.0)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _790 = in.m_215 * 0.01745329238474369049072265625;
        float _792 = _790.x;
        float _793 = sin(_792);
        float _796 = cos(_792);
        float _798 = _790.y;
        float _799 = sin(_798);
        float _802 = cos(_798);
        float _804 = _790.z;
        float _805 = sin(_804);
        float _808 = cos(_804);
        float _826 = _805 * _793;
        float _854 = _808 * _793;
        float4 _635 = (float4x4(float4((_796 * _802) * in.m_217.w, (_796 * _799) * in.m_217.w, (-_793) * in.m_217.w, 0.0), float4(((_826 * _802) - (_808 * _799)) * in.m_217.w, ((_826 * _799) + (_808 * _802)) * in.m_217.w, (_805 * _796) * in.m_217.w, 0.0), float4(((_854 * _802) + (_805 * _799)) * in.m_217.w, ((_854 * _799) - (_805 * _802)) * in.m_217.w, (_808 * _796) * in.m_217.w, 0.0), float4(in.m_217.xyz, 1.0)) * _594._m0) * float4(mix(in.m_622, in.m_624, float3(_594._m2)), 1.0);
        float3 _641 = _635.xyz;
        float3 _1305;
        do
        {
            float _930 = _635.z - in.m_217.z;
            if ((_594._m6.w <= 0.0) || (_930 <= 0.0))
            {
                _1305 = float3(0.0);
                break;
            }
            float _950 = (dot(in.m_217.xy, _594._m5.xy) - _594._m6.y) * _594._m6.x;
            float _961 = dot(in.m_217.xy, float2(-_594._m5.y, _594._m5.x)) * _594._m6.x;
            float _996 = float(_60._m11);
            float2 _1302;
            _1302 = float2(0.0);
            float2 _1357;
            for (int _1301 = 0; _1301 < 4; _1302 = _1357, _1301++)
            {
                if (_594._m7[_1301]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _1112 = _594._m7[_1301]._m1.xyz - _594._m7[_1301]._m0.xyz;
                float _1125 = fast::clamp(dot(_641 - _594._m7[_1301]._m0.xyz, _1112) / fast::max(dot(_1112, _1112), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _1134 = _641 - (_594._m7[_1301]._m0.xyz + (_1112 * _1125));
                float _1140 = mix(_594._m7[_1301]._m0.w, _594._m7[_1301]._m1.w, _1125);
                float _1147 = dot(_1134, _1134) / (_1140 * _1140);
                float _1150 = exp(-_1147);
                float _1155 = fast::max(1.0 - (sqrt(_1147) * 0.3333333432674407958984375), 0.0);
                float2 _1191 = ((((_594._m7[_1301]._m2.xyz * mix(_594._m7[_1301]._m3.x, _594._m7[_1301]._m3.y, _1125)) * _1150) * _1155) - (cross(_594._m7[_1301]._m2.xyz, _1134) * ((((_594._m7[_1301]._m2.w * (1.0 - _1150)) / fast::max(_1147, 9.9999997473787516355514526367188e-05)) * _1155) * _1155))).xy;
                _1357 = select(_1302, _1191, bool2(dot(_1191, _1191) > dot(_1302, _1302)));
            }
            float2 _1035 = ((_594._m5.xy * fast::max(_594._m5.z + (_594._m5.w * (((sin((_950 + (0.300000011920928955078125 * _961)) + _594._m6.z) + sin((((0.430000007152557373046875 * _950) - (0.699999988079071044921875 * _961)) + (0.589999973773956298828125 * _594._m6.z)) + 1.0)) + sin((((1.89999997615814208984375 * _950) + (0.20000000298023223876953125 * _961)) - (1.60000002384185791015625 * _594._m6.z)) + 2.0)) * 0.3333333432674407958984375)), 0.0)) * (1.0 + (0.300000011920928955078125 * sin(((_996 * 0.001000000047497451305389404296875) * _594._m4.w) + dot(in.m_217.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))))) + (_1302 * (1.0 + (0.4000000059604644775390625 * sin(((_996 * 0.0040000001899898052215576171875) * _594._m4.w) + dot(in.m_217.xy, float2(2.2999999523162841796875, 1.7000000476837158203125))))));
            float _1037 = length(_1035);
            if (_1037 <= 0.0)
            {
                _1305 = float3(0.0);
                break;
            }
            float _1043 = 0.699999988079071044921875 * _930;
            float _1061 = _1043 * (1.0 - exp((((((-_594._m6.w) * _1037) * _930) * _930) / in.m_217.w) / _1043));
            _1305 = float3((_1035 / float2(_1037)) * _1061, (((-0.5) * _1061) * _1061) / _930);
            break;
        } while(false);
        float3 _698 = _641 + _1305;
        _635.x = _698.x;
        _635.y = _698.y;
        _635.z = _698.z;
        float4 _708 = _594._m1 * _635;
        out.gl_Position = _708;
        break;
    } while(false);
    return out;
}

