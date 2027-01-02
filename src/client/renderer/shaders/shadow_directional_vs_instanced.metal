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

struct _585
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _587
{
    float4x4 _m0;
    float4x4 _m1;
    float _m2;
    float _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    _585 _m7[4];
};

struct main0_out
{
    float m_584 [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_617 [[attribute(0)]];
    float3 m_619 [[attribute(1)]];
    float4 m_217 [[attribute(9)]];
    float3 m_215 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _58& _60 [[buffer(0)]], constant _587& _589 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        float _1295;
        do
        {
            if (_589._m4.x <= 0.0)
            {
                _1295 = 0.0;
                break;
            }
            _1295 = fast::clamp((distance(in.m_217.xyz, -(transpose(float3x3(_60._m2[0].xyz, _60._m2[1].xyz, _60._m2[2].xyz)) * _60._m2[3].xyz)) - (_589._m4.x - _589._m4.y)) / _589._m4.y, 0.0, 1.0);
            break;
        } while(false);
        out.m_584 = _1295;
        if (out.m_584 >= 1.0)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _785 = in.m_215 * 0.01745329238474369049072265625;
        float _787 = _785.x;
        float _788 = sin(_787);
        float _791 = cos(_787);
        float _793 = _785.y;
        float _794 = sin(_793);
        float _797 = cos(_793);
        float _799 = _785.z;
        float _800 = sin(_799);
        float _803 = cos(_799);
        float _821 = _800 * _788;
        float _849 = _803 * _788;
        float4 _630 = (float4x4(float4((_791 * _797) * in.m_217.w, (_791 * _794) * in.m_217.w, (-_788) * in.m_217.w, 0.0), float4(((_821 * _797) - (_803 * _794)) * in.m_217.w, ((_821 * _794) + (_803 * _797)) * in.m_217.w, (_800 * _791) * in.m_217.w, 0.0), float4(((_849 * _797) + (_800 * _794)) * in.m_217.w, ((_849 * _794) - (_800 * _797)) * in.m_217.w, (_803 * _791) * in.m_217.w, 0.0), float4(in.m_217.xyz, 1.0)) * _589._m0) * float4(mix(in.m_617, in.m_619, float3(_589._m2)), 1.0);
        float3 _636 = _630.xyz;
        float3 _1300;
        do
        {
            float _925 = _630.z - in.m_217.z;
            if ((_589._m6.w <= 0.0) || (_925 <= 0.0))
            {
                _1300 = float3(0.0);
                break;
            }
            float _945 = (dot(in.m_217.xy, _589._m5.xy) - _589._m6.y) * _589._m6.x;
            float _956 = dot(in.m_217.xy, float2(-_589._m5.y, _589._m5.x)) * _589._m6.x;
            float _991 = float(_60._m11);
            float2 _1297;
            _1297 = float2(0.0);
            float2 _1352;
            for (int _1296 = 0; _1296 < 4; _1297 = _1352, _1296++)
            {
                if (_589._m7[_1296]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _1107 = _589._m7[_1296]._m1.xyz - _589._m7[_1296]._m0.xyz;
                float _1120 = fast::clamp(dot(_636 - _589._m7[_1296]._m0.xyz, _1107) / fast::max(dot(_1107, _1107), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _1129 = _636 - (_589._m7[_1296]._m0.xyz + (_1107 * _1120));
                float _1135 = mix(_589._m7[_1296]._m0.w, _589._m7[_1296]._m1.w, _1120);
                float _1142 = dot(_1129, _1129) / (_1135 * _1135);
                float _1145 = exp(-_1142);
                float _1150 = fast::max(1.0 - (sqrt(_1142) * 0.3333333432674407958984375), 0.0);
                float2 _1186 = ((((_589._m7[_1296]._m2.xyz * mix(_589._m7[_1296]._m3.x, _589._m7[_1296]._m3.y, _1120)) * _1145) * _1150) - (cross(_589._m7[_1296]._m2.xyz, _1129) * ((((_589._m7[_1296]._m2.w * (1.0 - _1145)) / fast::max(_1142, 9.9999997473787516355514526367188e-05)) * _1150) * _1150))).xy;
                _1352 = select(_1297, _1186, bool2(dot(_1186, _1186) > dot(_1297, _1297)));
            }
            float2 _1030 = ((_589._m5.xy * fast::max(_589._m5.z + (_589._m5.w * (((sin((_945 + (0.300000011920928955078125 * _956)) + _589._m6.z) + sin((((0.430000007152557373046875 * _945) - (0.699999988079071044921875 * _956)) + (0.589999973773956298828125 * _589._m6.z)) + 1.0)) + sin((((1.89999997615814208984375 * _945) + (0.20000000298023223876953125 * _956)) - (1.60000002384185791015625 * _589._m6.z)) + 2.0)) * 0.3333333432674407958984375)), 0.0)) * (1.0 + (0.300000011920928955078125 * sin(((_991 * 0.001000000047497451305389404296875) * _589._m4.w) + dot(in.m_217.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))))) + (_1297 * (1.0 + (0.4000000059604644775390625 * sin(((_991 * 0.0040000001899898052215576171875) * _589._m4.w) + dot(in.m_217.xy, float2(2.2999999523162841796875, 1.7000000476837158203125))))));
            float _1032 = length(_1030);
            if (_1032 <= 0.0)
            {
                _1300 = float3(0.0);
                break;
            }
            float _1038 = 0.699999988079071044921875 * _925;
            float _1056 = _1038 * (1.0 - exp((((((-_589._m6.w) * _1032) * _925) * _925) / in.m_217.w) / _1038));
            _1300 = float3((_1030 / float2(_1032)) * _1056, (((-0.5) * _1056) * _1056) / _925);
            break;
        } while(false);
        float3 _693 = _636 + _1300;
        _630.x = _693.x;
        _630.y = _693.y;
        _630.z = _693.z;
        float4 _703 = _589._m1 * _630;
        out.gl_Position = _703;
        break;
    } while(false);
    return out;
}

