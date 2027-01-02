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

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

struct _263
{
    float3 _m0;
    float3 _m1;
    float3 _m2;
    float3 _m3;
    float3 _m4;
    float3 _m5;
    float2 _m6;
    float3 _m7;
    float4 _m8;
    float3 _m9;
    float3 _m10;
    float _m11;
};

struct _331
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _336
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

struct _338
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _331 _m5;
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
    _336 _m29[2];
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

struct _1061
{
    float4 _m0;
    float2 _m1;
    float2 _m2;
    float2 _m3;
    float2 _m4;
    float2 _m5;
    float2 _m6;
    int _m7;
    float _m8;
    float _m9;
    float _m10;
    float _m11;
    float _m12;
    int _m13;
    float _m14;
    float _m15;
    float _m16;
    float _m17;
    float _m18;
    float _m19;
    float _m20;
    float _m21;
    float _m22;
    float _m23;
    float _m24;
    float _m25;
    float _m26;
    float _m27;
    float _m28;
    float _m29;
    int _m30;
    float4 _m31[2];
    float4 _m32[3];
};

struct _1385
{
    int _m0[1];
};

struct _1402
{
    int _m0[1];
};

struct _2948
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2950
{
    int _m0;
    _2948 _m1[1];
};

struct _2980
{
    int _m0;
    _2948 _m1[1];
};

struct _2987
{
    uint4 _m0[4];
    float _m1;
};

constant float _16436 = {};
constant float3 _16445 = {};
constant float4 _16470 = {};
constant float4 _18339 = {};

constant spvUnsafeArray<float2, 16> _2467 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3571 [[color(0)]];
    float m_3530 [[color(1)]];
};

struct main0_in
{
    float3 m_3577_m0 [[user(locn0)]];
    float3 m_3577_m1 [[user(locn1)]];
    float3 m_3577_m2 [[user(locn2)]];
    float3 m_3577_m3 [[user(locn3)]];
    float3 m_3577_m4 [[user(locn4)]];
    float3 m_3577_m5 [[user(locn5)]];
    float2 m_3577_m6 [[user(locn6)]];
    float3 m_3577_m7 [[user(locn7)]];
    float4 m_3577_m8 [[user(locn8)]];
    float3 m_3577_m9 [[user(locn9)]];
    float3 m_3577_m10 [[user(locn10)]];
    float m_3577_m11 [[user(locn11)]];
    float m_3535 [[user(locn12), flat]];
    float m_3519 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _338& _340 [[buffer(0)]], constant _2987& _2989 [[buffer(1)]], constant _1061& _1063 [[buffer(2)]], const device _2950& _2952 [[buffer(3)]], const device _2980& _2982 [[buffer(4)]], const device _1385& _1387 [[buffer(5)]], const device _1402& _1404 [[buffer(6)]], texture2d_array<float> _1038 [[texture(0)]], depth2d<float> _2200 [[texture(1)]], depth2d<float> _2211 [[texture(2)]], depth2d<float> _2222 [[texture(3)]], depth2d<float> _2233 [[texture(4)]], depth2d<float> _2244 [[texture(5)]], depth2d<float> _2251 [[texture(6)]], texture3d<float> _1461 [[texture(7)]], texture3d<float> _1476 [[texture(8)]], texturecube<float> _933 [[texture(9)]], texture2d<float> _1179 [[texture(10)]], texture2d<float> _1183 [[texture(11)]], depth2d_array<float> _1770 [[texture(12)]], texture2d<float> _1655 [[texture(13)]], sampler _1038Smplr [[sampler(0)]], sampler _2200Smplr [[sampler(1)]], sampler _2211Smplr [[sampler(2)]], sampler _2222Smplr [[sampler(3)]], sampler _2233Smplr [[sampler(4)]], sampler _2244Smplr [[sampler(5)]], sampler _2251Smplr [[sampler(6)]], sampler _1461Smplr [[sampler(7)]], sampler _1476Smplr [[sampler(8)]], sampler _933Smplr [[sampler(9)]], sampler _1179Smplr [[sampler(10)]], sampler _1183Smplr [[sampler(11)]], sampler _1770Smplr [[sampler(12)]], sampler _1655Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3577 = {};
    _3577._m0 = in.m_3577_m0;
    _3577._m1 = in.m_3577_m1;
    _3577._m2 = in.m_3577_m2;
    _3577._m3 = in.m_3577_m3;
    _3577._m4 = in.m_3577_m4;
    _3577._m5 = in.m_3577_m5;
    _3577._m6 = in.m_3577_m6;
    _3577._m7 = in.m_3577_m7;
    _3577._m8 = in.m_3577_m8;
    _3577._m9 = in.m_3577_m9;
    _3577._m10 = in.m_3577_m10;
    _3577._m11 = in.m_3577_m11;
    do
    {
        out.m_3530 = gl_FragCoord.z;
        bool _3537 = in.m_3535 > 0.0;
        bool _3546;
        if (_3537)
        {
            _3546 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3535;
        }
        else
        {
            _3546 = _3537;
        }
        if (_3546)
        {
            discard_fragment();
        }
        bool _3551 = in.m_3535 < 0.0;
        bool _3561;
        if (_3551)
        {
            _3561 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3535);
        }
        else
        {
            _3561 = _3551;
        }
        if (_3561)
        {
            discard_fragment();
        }
        if (_340._m25 != 0)
        {
            out.m_3571 = float4(1.0);
            break;
        }
        float3 _3582 = fast::normalize(-_3577._m2);
        float _3587 = length(_3577._m2);
        bool _3597 = _1063._m13 == 0;
        if (_3597)
        {
            float3 _4043 = float3(_3577._m6, 0.0);
            float4 _4044 = _1038.sample(_1038Smplr, _4043.xy, uint(rint(_4043.z)));
            float4 _17205;
            do
            {
                if (int3(_1038.get_width(), _1038.get_height(), _1038.get_array_size()).z < 4)
                {
                    _17205 = float4(0.0);
                    break;
                }
                float3 _4061 = float3(_3577._m6, 3.0);
                _17205 = _1038.sample(_1038Smplr, _4061.xy, uint(rint(_4061.z)));
                break;
            } while(false);
            float3 _3617 = _4044.xyz * (1.0 - _17205.w);
            _4044.x = _3617.x;
            _4044.y = _3617.y;
            _4044.z = _3617.z;
            float3 _3637 = _4044.xyz + ((_1063._m32[0] * _17205.x).xyz * _17205.w);
            float4 _15813 = _4044;
            _15813.x = _3637.x;
            _15813.y = _3637.y;
            _15813.z = _3637.z;
            float3 _3656 = _15813.xyz + ((_1063._m32[1] * _17205.y).xyz * _17205.w);
            float4 _15821 = _15813;
            _15821.x = _3656.x;
            _15821.y = _3656.y;
            _15821.z = _3656.z;
            float3 _3675 = _15821.xyz + ((_1063._m32[2] * _17205.z).xyz * _17205.w);
            float4 _15829 = _15821;
            _15829.x = _3675.x;
            _15829.y = _3675.y;
            _15829.z = _3675.z;
            float4 _17209;
            if (_340._m26 == 2)
            {
                float3 _17207;
                do
                {
                    int3 _4124 = clamp(int3(floor(((_3577._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _4151 = (((((_4124.z * int(_340._m5._m3.y)) + _4124.y) * int(_340._m5._m3.x)) + _4124.x) * 2) + 1;
                    if (_1387._m0[_4151] < 3)
                    {
                        _17207 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1387._m0[_4151] < 6)
                        {
                            _17207 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1387._m0[_4151] < 9)
                            {
                                _17207 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17207 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4073 = _17207 * (0.5 + dot(_15829.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15838 = _15829;
                _15838.x = _4073.x;
                _15838.y = _4073.y;
                _15838.z = _4073.z;
                _17209 = _15838;
            }
            else
            {
                _17209 = _15829;
            }
            out.m_3571 = _17209 * _3577._m8;
            float _4188 = fast::clamp((_3587 - _340._m17) * 0.0078125, 0.0, 1.0);
            float3 _17327;
            float3 _17328;
            float3 _17333;
            float4 _17348;
            float3 _17352;
            if (_4188 < 1.0)
            {
                float4 _17255;
                float3 _17256;
                if ((_1063._m13 & 131072) == 131072)
                {
                    float _4265 = powr(1.0 + _1063._m10, 4.0);
                    _17256 = fast::normalize(_3577._m3);
                    _17255 = float4(_17209.xyz * powr(8.0 / (_4265 + 2.0), 0.4545454680919647216796875), _4265);
                }
                else
                {
                    float3 _4327 = float3(_3577._m6, 1.0);
                    float3 _4338 = float3(_1063._m9, _1063._m9, 1.0);
                    float3 _4365 = float3(_3577._m6, 2.0);
                    float4 _4366 = _1038.sample(_1038Smplr, _4365.xy, uint(rint(_4365.z)));
                    float2 _4375;
                    _4375.x = _1038.calculate_clamped_lod(_1038Smplr, _3577._m6);
                    _4375.y = _1038.calculate_unclamped_lod(_1038Smplr, _3577._m6);
                    float3 _4386 = (_1038.sample(_1038Smplr, _4327.xy, uint(rint(_4327.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4398 = (_1038.sample(_1038Smplr, _4327.xy, uint(rint(_4327.z)), level(fast::max(1.0, _4375.x))).xyz * 2.0) - float3(1.0);
                    float _4436 = length(_4386);
                    float _4442 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4375.x, 0.0, 1.0);
                    float _4459 = length(_4398);
                    float _4415 = powr(1.0 + (_1063._m10 * _4366.w), 4.0);
                    _17256 = fast::normalize(float3x3(_3577._m4, _3577._m5, _3577._m3) * (((_1038.sample(_1038Smplr, _4327.xy, uint(rint(_4327.z))).xyz * 2.0) - float3(1.0)) * _4338));
                    _17255 = float4(_4366.xyz, _4415 * fast::min(1.0 / (1.0 + (_4415 * ((1.0 / fast::clamp(length((_4386 * (fast::min(_4436 + _4442, fast::max(_4436, 1.0)) / _4436)) * _4338), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4415 * ((1.0 / fast::clamp(length((_4398 * (fast::min(_4459 + _4442, fast::max(_4459, 1.0)) / _4459)) * _4338), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4517 = powr(fast::max(_17255.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4314 = _4517.x;
                float4 _15845 = _17255;
                _15845.x = _4314;
                float _4316 = _4517.y;
                _15845.y = _4316;
                float _4318 = _4517.z;
                _15845.z = _4318;
                float _4525 = fract(sin(dot(_3577._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4200 = sin(_4525);
                float _4202 = cos(_4525);
                float3 _4640 = fast::normalize(_3577._m1);
                float _4661 = 0.5 * _4640.z;
                float4 _4700 = _1476.sample(_1476Smplr, _3577._m7);
                float4 _4706 = _1476.sample(_1476Smplr, _3577._m7);
                float _4672 = fast::max(0.25, _4700.y) * (1.0 - (_4706.x * _340._m16));
                float3 _17258;
                _17258 = float3(0.0);
                for (int _17257 = 0; _17257 < _340._m27; )
                {
                    float3 _4759 = (_340._m29[_17257]._m1.xyz * _340._m29[_17257]._m1.w) * _340._m13;
                    _17258 += (powr(fast::max(mix(float3(dot(_4759, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4759, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_17257]._m0.z, 0.0));
                    _17257++;
                    continue;
                }
                float3 _4695 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _4640, level(6.0)).xyz, float3(2.0)) * float3(_340._m12)) * _4672, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4661)) + (((_17258 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4672), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4661));
                float3 _17270;
                float3 _17273;
                if (_340._m23 == 0)
                {
                    int3 _4800 = clamp(int3(floor(((_3577._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _4821 = ((((_4800.z * int(_340._m5._m3.y)) + _4800.y) * int(_340._m5._m3.x)) + _4800.x) * 2;
                    int _4827 = _4821 + 1;
                    float3 _17271;
                    float3 _17274;
                    _17274 = float3(0.0);
                    _17271 = float3(0.0);
                    float3 _17880;
                    float3 _17881;
                    for (int _17259 = 0; _17259 < _1387._m0[_4827]; _17274 = _17881, _17271 = _17880, _17259++)
                    {
                        int _4570 = _1387._m0[_4821] + _17259;
                        do
                        {
                            float3 _4864 = _2952._m1[_1404._m0[_4570]]._m0.xyz - _3577._m0;
                            float _4873 = fast::clamp(1.0 - (length(_4864) / _2952._m1[_1404._m0[_4570]]._m0.w), 0.0, 1.0);
                            if (_4873 <= 0.0)
                            {
                                _17881 = _17274;
                                _17880 = _17271;
                                break;
                            }
                            float3 _4887 = fast::normalize(_340._m2 * float4(_4864, 0.0)).xyz;
                            float _4902 = dot(_4887, _17256);
                            float _17728;
                            if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                            {
                                _17728 = abs(_4902);
                            }
                            else
                            {
                                _17728 = fast::max(0.0, _4902);
                            }
                            if ((_4873 * _17728) <= 0.0)
                            {
                                _17881 = _17274;
                                _17880 = _17271;
                                break;
                            }
                            float3 _4974 = (_2952._m1[_1404._m0[_4570]]._m1.xyz * _2952._m1[_1404._m0[_4570]]._m1.w) * _340._m13;
                            float3 _4987 = powr(fast::max(mix(float3(dot(_4974, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4974, float3(_340._m14)) * _4873, float3(0.0)), float3(2.2000000476837158203125));
                            float _17786;
                            do
                            {
                                if (_2952._m1[_1404._m0[_4570]]._m2.x < 0.0)
                                {
                                    _17786 = 1.0;
                                    break;
                                }
                                float2 _5050 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _5057 = _2952._m1[_1404._m0[_4570]]._m2 / _5050;
                                float3 _5067 = _3577._m0 - _2952._m1[_1404._m0[_4570]]._m0.xyz;
                                float _5079 = ((_2952._m1[_1404._m0[_4570]]._m0.w * 3.0) * (length(_5067) / _2952._m1[_1404._m0[_4570]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5101 = (_3577._m0 + ((_3577._m1 * _5079) * (1.0 - fast::max(dot(_3577._m1, fast::normalize(-_5067)), 0.0)))) - _2952._m1[_1404._m0[_4570]]._m0.xyz;
                                float _5107 = length(_5101) / _2952._m1[_1404._m0[_4570]]._m0.w;
                                float3 _5238 = abs(_5101);
                                float _5240 = _5238.x;
                                float _5242 = _5238.y;
                                bool _5243 = _5240 >= _5242;
                                bool _5251;
                                if (_5243)
                                {
                                    _5251 = _5240 >= _5238.z;
                                }
                                else
                                {
                                    _5251 = _5243;
                                }
                                int _17731;
                                if (_5251)
                                {
                                    _17731 = (_5101.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5277 = _5242 >= _5240;
                                    bool _5285;
                                    if (_5277)
                                    {
                                        _5285 = _5242 >= _5238.z;
                                    }
                                    else
                                    {
                                        _5285 = _5277;
                                    }
                                    int _17733;
                                    if (_5285)
                                    {
                                        _17733 = (_5101.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17733 = (_5101.z > 0.0) ? 4 : 5;
                                    }
                                    _17731 = _17733;
                                }
                                float3 _17736;
                                float3 _17741;
                                if (_17731 == 0)
                                {
                                    _17741 = float3(0.0, -1.0, 0.0);
                                    _17736 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17737;
                                    float3 _17742;
                                    if (_17731 == 1)
                                    {
                                        _17742 = float3(0.0, -1.0, 0.0);
                                        _17737 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17738;
                                        float3 _17743;
                                        if (_17731 == 2)
                                        {
                                            _17743 = float3(0.0, 0.0, 1.0);
                                            _17738 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5349 = _17731 == 3;
                                            float3 _17739;
                                            if (_5349)
                                            {
                                                _17739 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17739 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17731 == 4));
                                            }
                                            _17743 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5349));
                                            _17738 = _17739;
                                        }
                                        _17742 = _17743;
                                        _17737 = _17738;
                                    }
                                    _17741 = _17742;
                                    _17736 = _17737;
                                }
                                float2 _5119 = float2(0.5) / _5050;
                                float2 _5122 = _5057 + _5119;
                                float2 _5128 = (_5057 + float2(0.03125)) - _5119;
                                float _5135 = _4873 * fast::clamp(1.0 - (_3587 * 0.00048828125), 0.0, 1.0);
                                int _17746;
                                if (_5135 > 0.300000011920928955078125)
                                {
                                    _17746 = 1;
                                }
                                else
                                {
                                    _17746 = (_5135 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5148 = max(1, (_340._m18 / _17746));
                                float _17748;
                                _17748 = 0.0;
                                float _5222;
                                for (int _17747 = 0; _17747 < _5148; _17748 = _5222, _17747++)
                                {
                                    float3 _5194 = _5101 + (((_17736 * ((_4202 * _2467[_17747].x) - (_4200 * _2467[_17747].y))) - (_17741 * ((_4200 * _2467[_17747].x) + (_4202 * _2467[_17747].y)))) * _5079);
                                    float3 _5366 = abs(_5194);
                                    float _5368 = _5366.x;
                                    float _5370 = _5366.y;
                                    bool _5371 = _5368 >= _5370;
                                    bool _5379;
                                    if (_5371)
                                    {
                                        _5379 = _5368 >= _5366.z;
                                    }
                                    else
                                    {
                                        _5379 = _5371;
                                    }
                                    float _17749;
                                    float _17754;
                                    float _17759;
                                    int _17764;
                                    if (_5379)
                                    {
                                        bool _5385 = _5194.x > 0.0;
                                        float _17750;
                                        if (_5385)
                                        {
                                            _17750 = -_5194.z;
                                        }
                                        else
                                        {
                                            _17750 = _5194.z;
                                        }
                                        _17764 = _5385 ? 0 : 1;
                                        _17759 = _5368;
                                        _17754 = -_5194.y;
                                        _17749 = _17750;
                                    }
                                    else
                                    {
                                        bool _5405 = _5370 >= _5368;
                                        bool _5413;
                                        if (_5405)
                                        {
                                            _5413 = _5370 >= _5366.z;
                                        }
                                        else
                                        {
                                            _5413 = _5405;
                                        }
                                        float _17751;
                                        float _17756;
                                        float _17761;
                                        int _17766;
                                        if (_5413)
                                        {
                                            bool _5419 = _5194.y > 0.0;
                                            float _17757;
                                            if (_5419)
                                            {
                                                _17757 = _5194.z;
                                            }
                                            else
                                            {
                                                _17757 = -_5194.z;
                                            }
                                            _17766 = _5419 ? 2 : 3;
                                            _17761 = _5370;
                                            _17756 = _17757;
                                            _17751 = _5194.x;
                                        }
                                        else
                                        {
                                            bool _5437 = _5194.z > 0.0;
                                            float _17753;
                                            if (_5437)
                                            {
                                                _17753 = _5194.x;
                                            }
                                            else
                                            {
                                                _17753 = -_5194.x;
                                            }
                                            _17766 = _5437 ? 4 : 5;
                                            _17761 = _5366.z;
                                            _17756 = -_5194.y;
                                            _17751 = _17753;
                                        }
                                        _17764 = _17766;
                                        _17759 = _17761;
                                        _17754 = _17756;
                                        _17749 = _17751;
                                    }
                                    float2 _5462 = (float2(_17749, _17754) / float2(2.0 * _17759)) + float2(0.5);
                                    _5462.y = 1.0 - _5462.y;
                                    float3 _5218 = float3(fast::clamp(_5057 + (_5462 * float2(0.03125)), _5122, _5128), _5107);
                                    float _17769;
                                    do
                                    {
                                        if (_17764 == 0)
                                        {
                                            _17769 = _2200.sample_compare(_2200Smplr, _5218.xy, _5107);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17764 == 1)
                                            {
                                                _17769 = _2211.sample_compare(_2211Smplr, _5218.xy, _5107);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17764 == 2)
                                                {
                                                    _17769 = _2222.sample_compare(_2222Smplr, _5218.xy, _5107);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17764 == 3)
                                                    {
                                                        _17769 = _2233.sample_compare(_2233Smplr, _5218.xy, _5107);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17764 == 4)
                                                        {
                                                            _17769 = _2244.sample_compare(_2244Smplr, _5218.xy, _5107);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17769 = _2251.sample_compare(_2251Smplr, _5218.xy, _5107);
                                                            break;
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        }
                                        break; // unreachable workaround
                                    } while(false);
                                    _5222 = _17748 + _17769;
                                }
                                _17786 = _17748 / float(_5148);
                                break;
                            } while(false);
                            if (_17786 <= 0.0)
                            {
                                _17881 = _17274;
                                _17880 = _17271;
                                break;
                            }
                            float _5537 = fast::max(0.0, _4902);
                            float3 _5542 = fast::normalize(_4887 + _3582);
                            float _5555 = fast::max(0.0, dot(_3582, _17256));
                            float _5557 = _17255.w + 2.0;
                            float _5558 = 2.0 / _5557;
                            float _5564 = 1.0 - _5558;
                            float _5617 = 1.0 - fast::clamp(fast::max(0.0, dot(_5542, _3582)), 0.0, 1.0);
                            float _5620 = _5617 * _5617;
                            _17881 = _17274 + ((_4987 * _17728) * _17786);
                            _17880 = _17271 + (((_4987 * _17786) * (_15845.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4314, fast::max(_4316, _4318)), 0.0, 1.0)) - _15845.xyz) * ((_5620 * _5620) * _5617)))) * ((((_5557 * 0.5) * powr(fast::max(0.0, dot(_5542, _17256)), _17255.w)) * (0.5 / fast::max((_5555 * sqrt(((_5537 * _5537) * _5564) + _5558)) + (_5537 * sqrt(((_5555 * _5555) * _5564) + _5558)), 9.9999997473787516355514526367188e-05))) * _5537));
                            break;
                        } while(false);
                    }
                    _17273 = _17274;
                    _17270 = _17271;
                }
                else
                {
                    _17273 = float3(0.0);
                    _17270 = float3(0.0);
                }
                float3 _17269;
                float3 _17272;
                _17272 = _17273;
                _17269 = _17270;
                spvUnsafeArray<uint4, 4> _4538;
                float3 _18073;
                float3 _18074;
                for (int _17260 = 0; _17260 < _2982._m0; _17272 = _18074, _17269 = _18073, _17260++)
                {
                    _4538[0] = _2989._m0[0u];
                    _4538[1] = _2989._m0[1u];
                    _4538[2] = _2989._m0[2u];
                    _4538[3] = _2989._m0[3u];
                    if ((_4538[_17260 >> 7][(_17260 >> 5) & 3] & (1u << uint(_17260 & 31))) != 0u)
                    {
                        float3 _17700;
                        float3 _17701;
                        do
                        {
                            float3 _5686 = _2982._m1[_17260]._m0.xyz - _3577._m0;
                            float _5695 = fast::clamp(1.0 - (length(_5686) / _2982._m1[_17260]._m0.w), 0.0, 1.0);
                            if (_5695 <= 0.0)
                            {
                                _17701 = _17272;
                                _17700 = _17269;
                                break;
                            }
                            float3 _5709 = fast::normalize(_340._m2 * float4(_5686, 0.0)).xyz;
                            float _5724 = dot(_5709, _17256);
                            float _17548;
                            if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                            {
                                _17548 = abs(_5724);
                            }
                            else
                            {
                                _17548 = fast::max(0.0, _5724);
                            }
                            if ((_5695 * _17548) <= 0.0)
                            {
                                _17701 = _17272;
                                _17700 = _17269;
                                break;
                            }
                            float3 _5796 = (_2982._m1[_17260]._m1.xyz * _2982._m1[_17260]._m1.w) * _340._m13;
                            float3 _5809 = powr(fast::max(mix(float3(dot(_5796, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5796, float3(_340._m14)) * _5695, float3(0.0)), float3(2.2000000476837158203125));
                            float _17606;
                            do
                            {
                                if (_2982._m1[_17260]._m2.x < 0.0)
                                {
                                    _17606 = 1.0;
                                    break;
                                }
                                float2 _5872 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _5879 = _2982._m1[_17260]._m2 / _5872;
                                float3 _5889 = _3577._m0 - _2982._m1[_17260]._m0.xyz;
                                float _5901 = ((_2982._m1[_17260]._m0.w * 3.0) * (length(_5889) / _2982._m1[_17260]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5923 = (_3577._m0 + ((_3577._m1 * _5901) * (1.0 - fast::max(dot(_3577._m1, fast::normalize(-_5889)), 0.0)))) - _2982._m1[_17260]._m0.xyz;
                                float _5929 = length(_5923) / _2982._m1[_17260]._m0.w;
                                float3 _6060 = abs(_5923);
                                float _6062 = _6060.x;
                                float _6064 = _6060.y;
                                bool _6065 = _6062 >= _6064;
                                bool _6073;
                                if (_6065)
                                {
                                    _6073 = _6062 >= _6060.z;
                                }
                                else
                                {
                                    _6073 = _6065;
                                }
                                int _17551;
                                if (_6073)
                                {
                                    _17551 = (_5923.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6099 = _6064 >= _6062;
                                    bool _6107;
                                    if (_6099)
                                    {
                                        _6107 = _6064 >= _6060.z;
                                    }
                                    else
                                    {
                                        _6107 = _6099;
                                    }
                                    int _17553;
                                    if (_6107)
                                    {
                                        _17553 = (_5923.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17553 = (_5923.z > 0.0) ? 4 : 5;
                                    }
                                    _17551 = _17553;
                                }
                                float3 _17556;
                                float3 _17561;
                                if (_17551 == 0)
                                {
                                    _17561 = float3(0.0, -1.0, 0.0);
                                    _17556 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17557;
                                    float3 _17562;
                                    if (_17551 == 1)
                                    {
                                        _17562 = float3(0.0, -1.0, 0.0);
                                        _17557 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17558;
                                        float3 _17563;
                                        if (_17551 == 2)
                                        {
                                            _17563 = float3(0.0, 0.0, 1.0);
                                            _17558 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6171 = _17551 == 3;
                                            float3 _17559;
                                            if (_6171)
                                            {
                                                _17559 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17559 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17551 == 4));
                                            }
                                            _17563 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6171));
                                            _17558 = _17559;
                                        }
                                        _17562 = _17563;
                                        _17557 = _17558;
                                    }
                                    _17561 = _17562;
                                    _17556 = _17557;
                                }
                                float2 _5941 = float2(0.5) / _5872;
                                float2 _5944 = _5879 + _5941;
                                float2 _5950 = (_5879 + float2(0.03125)) - _5941;
                                float _5957 = _5695 * fast::clamp(1.0 - (_3587 * 0.00048828125), 0.0, 1.0);
                                int _17566;
                                if (_5957 > 0.300000011920928955078125)
                                {
                                    _17566 = 1;
                                }
                                else
                                {
                                    _17566 = (_5957 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5970 = max(1, (_340._m18 / _17566));
                                float _17568;
                                _17568 = 0.0;
                                float _6044;
                                for (int _17567 = 0; _17567 < _5970; _17568 = _6044, _17567++)
                                {
                                    float3 _6016 = _5923 + (((_17556 * ((_4202 * _2467[_17567].x) - (_4200 * _2467[_17567].y))) - (_17561 * ((_4200 * _2467[_17567].x) + (_4202 * _2467[_17567].y)))) * _5901);
                                    float3 _6188 = abs(_6016);
                                    float _6190 = _6188.x;
                                    float _6192 = _6188.y;
                                    bool _6193 = _6190 >= _6192;
                                    bool _6201;
                                    if (_6193)
                                    {
                                        _6201 = _6190 >= _6188.z;
                                    }
                                    else
                                    {
                                        _6201 = _6193;
                                    }
                                    float _17569;
                                    float _17574;
                                    float _17579;
                                    int _17584;
                                    if (_6201)
                                    {
                                        bool _6207 = _6016.x > 0.0;
                                        float _17570;
                                        if (_6207)
                                        {
                                            _17570 = -_6016.z;
                                        }
                                        else
                                        {
                                            _17570 = _6016.z;
                                        }
                                        _17584 = _6207 ? 0 : 1;
                                        _17579 = _6190;
                                        _17574 = -_6016.y;
                                        _17569 = _17570;
                                    }
                                    else
                                    {
                                        bool _6227 = _6192 >= _6190;
                                        bool _6235;
                                        if (_6227)
                                        {
                                            _6235 = _6192 >= _6188.z;
                                        }
                                        else
                                        {
                                            _6235 = _6227;
                                        }
                                        float _17571;
                                        float _17576;
                                        float _17581;
                                        int _17586;
                                        if (_6235)
                                        {
                                            bool _6241 = _6016.y > 0.0;
                                            float _17577;
                                            if (_6241)
                                            {
                                                _17577 = _6016.z;
                                            }
                                            else
                                            {
                                                _17577 = -_6016.z;
                                            }
                                            _17586 = _6241 ? 2 : 3;
                                            _17581 = _6192;
                                            _17576 = _17577;
                                            _17571 = _6016.x;
                                        }
                                        else
                                        {
                                            bool _6259 = _6016.z > 0.0;
                                            float _17573;
                                            if (_6259)
                                            {
                                                _17573 = _6016.x;
                                            }
                                            else
                                            {
                                                _17573 = -_6016.x;
                                            }
                                            _17586 = _6259 ? 4 : 5;
                                            _17581 = _6188.z;
                                            _17576 = -_6016.y;
                                            _17571 = _17573;
                                        }
                                        _17584 = _17586;
                                        _17579 = _17581;
                                        _17574 = _17576;
                                        _17569 = _17571;
                                    }
                                    float2 _6284 = (float2(_17569, _17574) / float2(2.0 * _17579)) + float2(0.5);
                                    _6284.y = 1.0 - _6284.y;
                                    float3 _6040 = float3(fast::clamp(_5879 + (_6284 * float2(0.03125)), _5944, _5950), _5929);
                                    float _17589;
                                    do
                                    {
                                        if (_17584 == 0)
                                        {
                                            _17589 = _2200.sample_compare(_2200Smplr, _6040.xy, _5929);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17584 == 1)
                                            {
                                                _17589 = _2211.sample_compare(_2211Smplr, _6040.xy, _5929);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17584 == 2)
                                                {
                                                    _17589 = _2222.sample_compare(_2222Smplr, _6040.xy, _5929);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17584 == 3)
                                                    {
                                                        _17589 = _2233.sample_compare(_2233Smplr, _6040.xy, _5929);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17584 == 4)
                                                        {
                                                            _17589 = _2244.sample_compare(_2244Smplr, _6040.xy, _5929);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17589 = _2251.sample_compare(_2251Smplr, _6040.xy, _5929);
                                                            break;
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        }
                                        break; // unreachable workaround
                                    } while(false);
                                    _6044 = _17568 + _17589;
                                }
                                _17606 = _17568 / float(_5970);
                                break;
                            } while(false);
                            if (_17606 <= 0.0)
                            {
                                _17701 = _17272;
                                _17700 = _17269;
                                break;
                            }
                            float _6359 = fast::max(0.0, _5724);
                            float3 _6364 = fast::normalize(_5709 + _3582);
                            float _6377 = fast::max(0.0, dot(_3582, _17256));
                            float _6379 = _17255.w + 2.0;
                            float _6380 = 2.0 / _6379;
                            float _6386 = 1.0 - _6380;
                            float _6439 = 1.0 - fast::clamp(fast::max(0.0, dot(_6364, _3582)), 0.0, 1.0);
                            float _6442 = _6439 * _6439;
                            _17701 = _17272 + ((_5809 * _17548) * _17606);
                            _17700 = _17269 + (((_5809 * _17606) * (_15845.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4314, fast::max(_4316, _4318)), 0.0, 1.0)) - _15845.xyz) * ((_6442 * _6442) * _6439)))) * ((((_6379 * 0.5) * powr(fast::max(0.0, dot(_6364, _17256)), _17255.w)) * (0.5 / fast::max((_6377 * sqrt(((_6359 * _6359) * _6386) + _6380)) + (_6359 * sqrt(((_6377 * _6377) * _6386) + _6380)), 9.9999997473787516355514526367188e-05))) * _6359));
                            break;
                        } while(false);
                        _18074 = _17701;
                        _18073 = _17700;
                    }
                    else
                    {
                        _18074 = _17272;
                        _18073 = _17269;
                    }
                }
                float3 _17323;
                do
                {
                    float4 _6558 = _1461.sample(_1461Smplr, _3577._m7);
                    float3 _6566 = ((_6558.xyz * 2.0) - float3(1.0)) * _340._m15;
                    float _6484 = length(_6566);
                    if (_6484 == 0.0)
                    {
                        _17323 = _17272;
                        break;
                    }
                    float _6510 = _6484 * ((dot(_3577._m3, fast::normalize(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz) * _6566)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6510 == 0.0)
                    {
                        _17323 = _17272;
                        break;
                    }
                    float3 _6526 = (_3577._m0 * 0.0500000007450580596923828125) + float3(float(_340._m11) * 0.0005000000237487256526947021484375);
                    float3 _6581 = floor(_6526);
                    float3 _6584 = _6526 - _6581;
                    float3 _6592 = (_6584 * _6584) * (float3(3.0) - (_6584 * 2.0));
                    float3 _6666 = fract(_6581 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6675 = _6666 + float3(dot(_6666, _6666.yxz + float3(19.1900005340576171875)));
                    float _6677 = _6675.x;
                    float _6679 = _6675.y;
                    float _6682 = _6675.z;
                    float3 _6709 = fract((_6581 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6718 = _6709 + float3(dot(_6709, _6709.yxz + float3(19.1900005340576171875)));
                    float _6720 = _6718.x;
                    float _6722 = _6718.y;
                    float _6725 = _6718.z;
                    float _6606 = _6592.x;
                    float3 _6752 = fract((_6581 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6761 = _6752 + float3(dot(_6752, _6752.yxz + float3(19.1900005340576171875)));
                    float _6763 = _6761.x;
                    float _6765 = _6761.y;
                    float _6768 = _6761.z;
                    float3 _6795 = fract((_6581 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6804 = _6795 + float3(dot(_6795, _6795.yxz + float3(19.1900005340576171875)));
                    float _6806 = _6804.x;
                    float _6808 = _6804.y;
                    float _6811 = _6804.z;
                    float _6624 = _6592.z;
                    float3 _6838 = fract((_6581 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6847 = _6838 + float3(dot(_6838, _6838.yxz + float3(19.1900005340576171875)));
                    float _6849 = _6847.x;
                    float _6851 = _6847.y;
                    float _6854 = _6847.z;
                    float3 _6881 = fract((_6581 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6890 = _6881 + float3(dot(_6881, _6881.yxz + float3(19.1900005340576171875)));
                    float _6892 = _6890.x;
                    float _6894 = _6890.y;
                    float _6897 = _6890.z;
                    float3 _6924 = fract((_6581 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6933 = _6924 + float3(dot(_6924, _6924.yxz + float3(19.1900005340576171875)));
                    float _6935 = _6933.x;
                    float _6937 = _6933.y;
                    float _6940 = _6933.z;
                    float3 _6967 = fract((_6581 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6976 = _6967 + float3(dot(_6967, _6967.yxz + float3(19.1900005340576171875)));
                    float _6978 = _6976.x;
                    float _6980 = _6976.y;
                    float _6983 = _6976.z;
                    float _6661 = mix(mix(mix(dot(_6584, float3(-1.0) + (fract(float3((_6677 + _6679) * _6682, (_6677 + _6682) * _6679, (_6679 + _6682) * _6677)) * 2.0)), dot(_6584 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6720 + _6722) * _6725, (_6720 + _6725) * _6722, (_6722 + _6725) * _6720)) * 2.0)), _6606), mix(dot(_6584 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6763 + _6765) * _6768, (_6763 + _6768) * _6765, (_6765 + _6768) * _6763)) * 2.0)), dot(_6584 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6806 + _6808) * _6811, (_6806 + _6811) * _6808, (_6808 + _6811) * _6806)) * 2.0)), _6606), _6624), mix(mix(dot(_6584 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6849 + _6851) * _6854, (_6849 + _6854) * _6851, (_6851 + _6854) * _6849)) * 2.0)), dot(_6584 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6892 + _6894) * _6897, (_6892 + _6897) * _6894, (_6894 + _6897) * _6892)) * 2.0)), _6606), mix(dot(_6584 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6935 + _6937) * _6940, (_6935 + _6940) * _6937, (_6937 + _6940) * _6935)) * 2.0)), dot(_6584 - float3(1.0), float3(-1.0) + (fract(float3((_6978 + _6980) * _6983, (_6978 + _6983) * _6980, (_6980 + _6983) * _6978)) * 2.0)), _6606), _6624), _6592.y);
                    _17323 = _17272 + fast::max(float3(0.0), ((_4695 + _17272) * _6510) * fast::clamp(powr(1.019999980926513671875 - abs(_6661), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7028 = (_1063._m7 & 112) != int(0u);
                bool _7032 = (_1063._m7 & 8) != int(0u);
                bool _7035 = _1063._m13 != 0;
                float3 _17325;
                float3 _17326;
                _17326 = _17323;
                _17325 = _17269;
                float3 _18087;
                float3 _18088;
                float _18233;
                float _17464;
                for (int _17324 = 0; _17324 < _340._m27; _17464 = _18233, _17326 = _18088, _17325 = _18087, _17324++)
                {
                    float3 _7055 = fast::normalize(_340._m2 * float4(_340._m29[_17324]._m0.xyz, 0.0)).xyz;
                    float _7059 = dot(_7055, _17256);
                    float _17432;
                    if ((_7028 || _7032) || _7035)
                    {
                        _17432 = abs(_7059);
                    }
                    else
                    {
                        _17432 = fast::max(0.0, _7059);
                    }
                    if (_17432 <= 0.0)
                    {
                        _18233 = _17464;
                        _18088 = _17326;
                        _18087 = _17325;
                        continue;
                    }
                    float _17477;
                    if (_340._m29[_17324]._m5 > 0.0)
                    {
                        float _7174 = mix(1.0, _1655.sample(_1655Smplr, (((_3577._m0.xy + (_340._m41.xy * (_340._m41.z - _3577._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_17324]._m5 * fast::clamp(1.0 - ((_3577._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                        if (_7174 <= 0.0)
                        {
                            _18233 = _17464;
                            _18088 = _17326;
                            _18087 = _17325;
                            continue;
                        }
                        _17477 = _7174;
                    }
                    else
                    {
                        _17477 = 1.0;
                    }
                    float _17459;
                    do
                    {
                        if (_340._m29[_17324]._m3 == 0)
                        {
                            _17459 = 1.0;
                            break;
                        }
                        float2 _7226 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                        bool _17451;
                        float _17460;
                        int _17435 = 0;
                        for (;;)
                        {
                            if (_17435 < _340._m29[_17324]._m3)
                            {
                                int _7309 = _17435 / 4;
                                int _7311 = spvSMod(_17435, 4);
                                float4 _7327 = _340._m29[_17324]._m7[_17435] * float4(_3577._m0 + (_4640 * _340._m29[_17324]._m2[_7309][_7311]), 1.0);
                                float _7330 = _7327.x * 0.5;
                                float _7331 = _7330 + 0.5;
                                float _7334 = _7327.y * 0.5;
                                float _7335 = 0.5 - _7334;
                                float _7337 = _7327.z;
                                float3 _7338 = float3(_7331, _7335, _7337);
                                float _7354 = _7226.x * 2.0;
                                float _7355 = fast::min(fast::min(_7331, _7335), fast::min(0.5 - _7330, _7334 + 0.5)) - _7354;
                                if ((isunordered(_7355, 0.0) || _7355 < 0.0))
                                {
                                    _17435++;
                                    continue;
                                }
                                float _7403 = float(_340._m29[_17324]._m4 + _17435);
                                int _17436;
                                float _17437;
                                _17437 = 0.0;
                                _17436 = -1;
                                float _17458;
                                for (; _17436 <= 1; _17437 = _17458, _17436++)
                                {
                                    _17458 = _17437;
                                    for (int _17456 = -1; _17456 <= 1; )
                                    {
                                        float4 _7430 = float4(_7338.xy + (float2(float(_17436), float(_17456)) * _7226), _7403, _7337);
                                        _17458 += _1770.sample_compare(_1770Smplr, _7430.xy, uint(rint(_7430.z)), _7337);
                                        _17456++;
                                        continue;
                                    }
                                }
                                float _7444 = _17437 * 0.111111111938953399658203125;
                                int _7375 = _17435 + 1;
                                bool _7381 = _340._m29[_17324]._m6 > 0.0;
                                float _17438;
                                if ((_7375 == _340._m29[_17324]._m3) && _7381)
                                {
                                    _17438 = mix(1.0, _7444, fast::clamp(_7355 / _340._m29[_17324]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17438 = _7444;
                                }
                                float _7251 = _7355 * 10.0;
                                bool _7253 = _7251 < 1.0;
                                bool _7260;
                                if (_7253)
                                {
                                    _7260 = _7375 < _340._m29[_17324]._m3;
                                }
                                else
                                {
                                    _7260 = _7253;
                                }
                                float _17448;
                                if (_7260)
                                {
                                    float4 _7469 = _340._m29[_17324]._m7[_7375] * float4(_3577._m0 + (_4640 * _340._m29[_17324]._m2[_7375 / 4][spvSMod(_7375, 4)]), 1.0);
                                    float _7472 = _7469.x * 0.5;
                                    float _7473 = _7472 + 0.5;
                                    float _7476 = _7469.y * 0.5;
                                    float _7477 = 0.5 - _7476;
                                    float _7479 = _7469.z;
                                    float3 _7480 = float3(_7473, _7477, _7479);
                                    float _7497 = fast::min(fast::min(_7473, _7477), fast::min(0.5 - _7472, _7476 + 0.5)) - _7354;
                                    float _17449;
                                    if (_7497 >= 0.0)
                                    {
                                        float _7545 = float(_340._m29[_17324]._m4 + _7375);
                                        int _17443;
                                        float _17444;
                                        _17444 = 0.0;
                                        _17443 = -1;
                                        float _17455;
                                        for (; _17443 <= 1; _17444 = _17455, _17443++)
                                        {
                                            _17455 = _17444;
                                            for (int _17453 = -1; _17453 <= 1; )
                                            {
                                                float4 _7572 = float4(_7480.xy + (float2(float(_17443), float(_17453)) * _7226), _7545, _7479);
                                                _17455 += _1770.sample_compare(_1770Smplr, _7572.xy, uint(rint(_7572.z)), _7479);
                                                _17453++;
                                                continue;
                                            }
                                        }
                                        float _7586 = _17444 * 0.111111111938953399658203125;
                                        float _17445;
                                        if (((_17435 + 2) == _340._m29[_17324]._m3) && _7381)
                                        {
                                            _17445 = mix(1.0, _7586, fast::clamp(_7497 / _340._m29[_17324]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17445 = _7586;
                                        }
                                        _17449 = mix(_17445, _17438, _7251);
                                    }
                                    else
                                    {
                                        float _17450;
                                        if (_7381)
                                        {
                                            _17450 = mix(1.0, _17438, _7251);
                                        }
                                        else
                                        {
                                            _17450 = _17438;
                                        }
                                        _17449 = _17450;
                                    }
                                    _17448 = _17449;
                                }
                                else
                                {
                                    _17448 = _17438;
                                }
                                _17460 = _17448;
                                _17451 = true;
                                break;
                            }
                            else
                            {
                                _17460 = _17464;
                                _17451 = false;
                                break;
                            }
                        }
                        if (_17451)
                        {
                            _17459 = _17460;
                            break;
                        }
                        _17459 = 1.0;
                        break;
                    } while(false);
                    float _7101 = _17477 * _17459;
                    if (_7101 <= 0.0)
                    {
                        _18233 = _17459;
                        _18088 = _17326;
                        _18087 = _17325;
                        continue;
                    }
                    float3 _7606 = (_340._m29[_17324]._m1.xyz * _340._m29[_17324]._m1.w) * _340._m13;
                    float3 _7619 = powr(fast::max(mix(float3(dot(_7606, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7606, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7638 = fast::max(0.0, _7059);
                    float3 _7643 = fast::normalize(_7055 + _3582);
                    float _7656 = fast::max(0.0, dot(_3582, _17256));
                    float _7658 = _17255.w + 2.0;
                    float _7659 = 2.0 / _7658;
                    float _7665 = 1.0 - _7659;
                    float _7718 = 1.0 - fast::clamp(fast::max(0.0, dot(_7643, _3582)), 0.0, 1.0);
                    float _7721 = _7718 * _7718;
                    _18233 = _17459;
                    _18088 = _17326 + ((_7619 * _17432) * _7101);
                    _18087 = _17325 + (((_7619 * _7101) * (_15845.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4314, fast::max(_4316, _4318)), 0.0, 1.0)) - _15845.xyz) * ((_7721 * _7721) * _7718)))) * ((((_7658 * 0.5) * powr(fast::max(0.0, dot(_7643, _17256)), _17255.w)) * (0.5 / fast::max((_7656 * sqrt(((_7638 * _7638) * _7665) + _7659)) + (_7638 * sqrt(((_7656 * _7656) * _7665) + _7659)), 9.9999997473787516355514526367188e-05))) * _7638));
                }
                _17352 = _17256;
                _17348 = _15845;
                _17333 = _17325;
                _17328 = _17326;
                _17327 = _4695;
            }
            else
            {
                _17352 = _16445;
                _17348 = _16470;
                _17333 = float3(0.0);
                _17328 = float3(0.0);
                _17327 = float3(0.0);
            }
            float3 _17342;
            float3 _17343;
            float3 _17344;
            if (_4188 > 0.0)
            {
                float3 _4226 = float3(_4188);
                bool _7769;
                if (_3597)
                {
                    _7769 = (_1063._m7 & 120) == 0;
                }
                else
                {
                    _7769 = _3597;
                }
                float3 _7772 = fast::normalize(_3577._m1);
                float3 _17330;
                _17330 = float3(0.0);
                float3 _18089;
                for (int _17329 = 0; _17329 < _340._m27; _17330 = _18089, _17329++)
                {
                    float _7785 = dot(_340._m29[_17329]._m0.xyz, _7772);
                    float _17410;
                    if (_7769)
                    {
                        _17410 = fast::max(0.0, _7785);
                    }
                    else
                    {
                        _17410 = abs(_7785);
                    }
                    if (_17410 <= 0.0)
                    {
                        _18089 = _17330;
                        continue;
                    }
                    float _17412;
                    if (_340._m29[_17329]._m5 > 0.0)
                    {
                        _17412 = mix(1.0, _1655.sample(_1655Smplr, (((_3577._m0.xy + (_340._m41.xy * (_340._m41.z - _3577._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_17329]._m5 * fast::clamp(1.0 - ((_3577._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17412 = 1.0;
                    }
                    float _17425;
                    if (_17412 > 0.0)
                    {
                        float _17415;
                        do
                        {
                            int _7901 = _340._m29[_17329]._m3 - 1;
                            if (_7901 < 0)
                            {
                                _17415 = 1.0;
                                break;
                            }
                            float4 _7982 = _340._m29[_17329]._m7[_7901] * float4(_3577._m0 + (_7772 * _340._m29[_17329]._m2[_7901 / 4][spvSMod(_7901, 4)]), 1.0);
                            float _7985 = _7982.x * 0.5;
                            float _7986 = _7985 + 0.5;
                            float _7989 = _7982.y * 0.5;
                            float _7990 = 0.5 - _7989;
                            float _7992 = _7982.z;
                            float _8010 = fast::min(fast::min(_7986, _7990), fast::min(0.5 - _7985, _7989 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8010, 0.0) || _8010 < 0.0))
                            {
                                _17415 = 1.0;
                                break;
                            }
                            float4 _7937 = float4(_7986, _7990, float(_340._m29[_17329]._m4 + _7901), _7992);
                            float _7939 = _1770.sample_compare(_1770Smplr, _7937.xy, uint(rint(_7937.z)), _7992);
                            float _17414;
                            if (_340._m29[_17329]._m6 > 0.0)
                            {
                                _17414 = mix(1.0, _7939, fast::clamp(_8010 / _340._m29[_17329]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17414 = _7939;
                            }
                            _17415 = _17414;
                            break;
                        } while(false);
                        _17425 = _17412 * _17415;
                    }
                    else
                    {
                        _17425 = _17412;
                    }
                    float3 _8032 = (_340._m29[_17329]._m1.xyz * _340._m29[_17329]._m1.w) * _340._m13;
                    _18089 = _17330 + ((powr(fast::max(mix(float3(dot(_8032, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8032, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17410) * _17425);
                }
                _17344 = mix(_17327, _3577._m9, _4226);
                _17343 = mix(_17328, _3577._m10 + _17330, _4226);
                _17342 = _17333 * (1.0 - _4188);
            }
            else
            {
                _17344 = _17327;
                _17343 = _17328;
                _17342 = _17333;
            }
            float _4166 = 1.0 - (in.m_3519 * _340._m16);
            float4 _3718 = out.m_3571;
            float3 _8066 = powr(fast::max((powr(fast::max(_3718.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17344 * _4166) + _17343)) + _17342, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3571.x = _8066.x;
            out.m_3571.y = _8066.y;
            out.m_3571.z = _8066.z;
            if ((_1063._m7 & 65536) != int(0u))
            {
                float4 _8071 = _1476.sample(_1476Smplr, _3577._m7);
                float3 _17395;
                do
                {
                    float _8100 = 1.0 - _4188;
                    if (_8100 <= 0.0)
                    {
                        _17395 = out.m_3571.xyz;
                        break;
                    }
                    float3 _8111 = float3(_3577._m6, 2.0);
                    float4 _8112 = _1038.sample(_1038Smplr, _8111.xy, uint(rint(_8111.z)));
                    float3x3 _8124 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz));
                    float3 _8131 = _8124 * reflect(-_3582, _17352);
                    float _8199 = _8131.z;
                    float _8225 = fast::max(dot(_8131, _340._m31.xyz), 0.0);
                    float _8229 = 1.0 - abs(_8199);
                    float _17392;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _17392 = 0.0;
                            break;
                        }
                        float3 _8284 = fast::normalize(_8131);
                        float _8286 = _8284.z;
                        float _17391;
                        if (_8286 > 0.0)
                        {
                            float3 _8350 = -(_8124 * _340._m2[3].xyz);
                            float _8290 = _8350.z;
                            _17391 = fast::clamp((fast::max(_340._m35 - _8290, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_8290, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_8286 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17391 = 1.0;
                        }
                        _17392 = ((_340._m6.w * _340._m34) * (1.0 - smoothstep(0.0, _340._m7.z, _8286))) * mix(_17391, 1.0, _340._m36);
                        break;
                    } while(false);
                    float3 _17394;
                    _17394 = float3(0.0);
                    for (int _17393 = 0; _17393 < _340._m27; )
                    {
                        float3 _8414 = (_340._m29[_17393]._m1.xyz * _340._m29[_17393]._m1.w) * _340._m13;
                        _17394 += (powr(fast::max(mix(float3(dot(_8414, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8414, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_17393]._m0.z, 0.0));
                        _17393++;
                        continue;
                    }
                    float3 _8148 = mix(_17394 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_933.sample(_933Smplr, float3(-_8131.x, _8131.y, _8199), level(fast::clamp(7.0 - log2(_17348.w + 1.0), 0.0, 6.0))).xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_8225 * _8225) * _8225) * _8225) * _8229) * _8229) + (0.5 * powr(_8225, 64.0)))), _340._m6.xyz, float3(fast::max(_17392, _340._m6.w * _340._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8199)));
                    float _8435 = 1.0 - fast::clamp(dot(_17352, _3582), 0.0, 1.0);
                    float _8438 = _8435 * _8435;
                    _17395 = powr(fast::max(powr(fast::max(out.m_3571.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((((_17348.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17348.x, fast::max(_17348.y, _17348.z)), 0.0, 1.0)) - _17348.xyz) * ((_8438 * _8438) * _8435))) * mix(float3(dot(_8148, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8148, float3(0.1500000059604644775390625))) * powr(_8112.w, 4.0)) * _8071.y) * _4166) * _8100), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3571.x = _17395.x;
                out.m_3571.y = _17395.y;
                out.m_3571.z = _17395.z;
            }
            float4 _3757 = out.m_3571;
            float _8479 = _340._m6.w * _340._m34;
            float3 _8553 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
            float3 _8554 = -_8553;
            float _8506 = _8554.z;
            float _8510 = fast::min(_8506, _3577._m0.z);
            float _8514 = fast::max(_8506, _3577._m0.z);
            float _8517 = _8514 - _8510;
            float _17401;
            if (_8517 > 1.0)
            {
                _17401 = ((fast::min(_8514, _340._m35) - fast::min(_8510, _340._m35)) + (_340._m37 * (exp((-fast::max(fast::max(_8510, _340._m35) - _340._m35, 0.0)) / _340._m37) - exp((-fast::max(fast::max(_8514, _340._m35) - _340._m35, 0.0)) / _340._m37)))) / _8517;
            }
            else
            {
                _17401 = exp((-fast::max((0.5 * (_8510 + _8514)) - _340._m35, 0.0)) / _340._m37);
            }
            float3 _3770 = mix(_3757.xyz, _340._m6.xyz, float3(_8479 * smoothstep(_340._m7.x, fast::max(_340._m7.y, _340._m7.x + 1.0), _3587 * mix(_17401, 1.0, _340._m36))));
            out.m_3571.x = _3770.x;
            out.m_3571.y = _3770.y;
            out.m_3571.z = _3770.z;
            float _17406;
            do
            {
                if (_340._m6.w <= 0.0)
                {
                    _17406 = 0.0;
                    break;
                }
                float _17402;
                do
                {
                    if (_340._m28.y <= 0.0)
                    {
                        _17402 = 0.0;
                        break;
                    }
                    _17402 = smoothstep(_340._m28.x, fast::max(_340._m28.y, _340._m28.x + 1.0), distance(_8554, _3577._m0));
                    break;
                } while(false);
                float _17405;
                do
                {
                    if (_340._m7.w <= 0.0)
                    {
                        _17405 = 0.0;
                        break;
                    }
                    float _17404;
                    _17404 = 0.0;
                    for (int _17403 = 0; _17403 < 16; )
                    {
                        float2 _8721 = mix(_8554.xy, _3577._m0.xy, float2((float(_17403) + 0.5) * 0.0625));
                        float2 _8732 = fast::min(_8721 - _340._m8.xy, _340._m8.zw - _8721);
                        _17404 += (1.0 - smoothstep(0.0, _340._m7.w, fast::min(_8732.x, _8732.y)));
                        _17403++;
                        continue;
                    }
                    _17405 = 1.0 - exp(-(((_17404 * 0.375) * distance(_8554.xy, _3577._m0.xy)) / _340._m7.w));
                    break;
                } while(false);
                _17406 = _340._m6.w * fast::max(_17402, _17405);
                break;
            } while(false);
            if (_17406 > 0.0)
            {
                float4 _3786 = out.m_3571;
                float3 _8772 = fast::normalize(_3577._m0 + _8553);
                float4 _8806 = _933.sample(_933Smplr, float3(-_8772.x, _8772.yz));
                float _8829 = fast::max(dot(_8772, _340._m31.xyz), 0.0);
                float _8833 = 1.0 - abs(_8772.z);
                float _17408;
                do
                {
                    if (_340._m7.z <= 0.0)
                    {
                        _17408 = 0.0;
                        break;
                    }
                    float3 _8888 = fast::normalize(_8772);
                    float _8890 = _8888.z;
                    float _17407;
                    if (_8890 > 0.0)
                    {
                        _17407 = fast::clamp((fast::max(_340._m35 - _8506, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_8506, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_8890 * _340._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17407 = 1.0;
                    }
                    _17408 = (_8479 * (1.0 - smoothstep(0.0, _340._m7.z, _8890))) * mix(_17407, 1.0, _340._m36);
                    break;
                } while(false);
                float3 _3794 = mix(_3786.xyz, mix((_8806.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_8829 * _8829) * _8829) * _8829) * _8833) * _8833) + (0.5 * powr(_8829, 64.0)))), _340._m6.xyz, float3(fast::max(_17408, _340._m6.w * _340._m30.w))), float3(_17406));
                out.m_3571.x = _3794.x;
                out.m_3571.y = _3794.y;
                out.m_3571.z = _3794.z;
            }
        }
        else
        {
            float4 _16418;
            if ((_1063._m13 & 33554432) == 33554432)
            {
                float3 _9020 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
                float3 _9021 = -_9020;
                float3 _8976 = fast::normalize(_3577._m0 + _9020);
                float3 _8981 = faceforward(fast::normalize(_3577._m1), _8976, _3577._m1);
                float _8986 = fast::clamp(1.0 + dot(_8981, _8976), 0.0, 1.0);
                float3 _8989 = reflect(_8976, _8981);
                float4 _9037 = _933.sample(_933Smplr, float3(-_8989.x, _8989.yz));
                float _9060 = fast::max(dot(_8989, _340._m31.xyz), 0.0);
                float _9064 = 1.0 - abs(_8989.z);
                float _16417;
                do
                {
                    if (_340._m7.z <= 0.0)
                    {
                        _16417 = 0.0;
                        break;
                    }
                    float3 _9119 = fast::normalize(_8989);
                    float _9121 = _9119.z;
                    float _16416;
                    if (_9121 > 0.0)
                    {
                        float _9125 = _9021.z;
                        _16416 = fast::clamp((fast::max(_340._m35 - _9125, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_9125, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_9121 * _340._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16416 = 1.0;
                    }
                    _16417 = ((_340._m6.w * _340._m34) * (1.0 - smoothstep(0.0, _340._m7.z, _9121))) * mix(_16416, 1.0, _340._m36);
                    break;
                } while(false);
                float3 _9048 = mix((_9037.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_9060 * _9060) * _9060) * _9060) * _9064) * _9064) + (0.5 * powr(_9060, 64.0)))), _340._m6.xyz, float3(fast::max(_16417, _340._m6.w * _340._m30.w)));
                _16418 = float4(_9048, mix(0.07999999821186065673828125, 1.0, (((_8986 * _8986) * _8986) * _8986) * _8986)) * _3577._m8;
            }
            else
            {
                float4 _16415;
                do
                {
                    if ((_1063._m13 & 2048) == 2048)
                    {
                        _16415 = mix(_1179.sample(_1179Smplr, _3577._m6), _1183.sample(_1183Smplr, _3577._m6), float4(_1063._m20));
                        break;
                    }
                    _16415 = _1179.sample(_1179Smplr, _3577._m6);
                    break;
                } while(false);
                _16418 = _16415 * _3577._m8;
            }
            float4 _16421;
            if (_340._m26 == 2)
            {
                float3 _16419;
                do
                {
                    int3 _9283 = clamp(int3(floor(((_3577._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _9310 = (((((_9283.z * int(_340._m5._m3.y)) + _9283.y) * int(_340._m5._m3.x)) + _9283.x) * 2) + 1;
                    if (_1387._m0[_9310] < 3)
                    {
                        _16419 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1387._m0[_9310] < 6)
                        {
                            _16419 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1387._m0[_9310] < 9)
                            {
                                _16419 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16419 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9232 = _16419 * (0.5 + dot(_16418.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16120 = _16418;
                _16120.x = _9232.x;
                _16120.y = _9232.y;
                _16120.z = _9232.z;
                _16421 = _16120;
            }
            else
            {
                _16421 = _16418;
            }
            out.m_3571 = _16421;
            if ((_1063._m13 & 65536) == 65536)
            {
                float _9347 = fast::clamp((_3587 - _340._m17) * 0.0078125, 0.0, 1.0);
                float3 _16613;
                float3 _16614;
                float3 _16619;
                if (_9347 < 1.0)
                {
                    float4 _16541;
                    float3 _16542;
                    if ((_1063._m13 & 131072) == 131072)
                    {
                        float _9424 = powr(1.0 + _1063._m10, 4.0);
                        _16542 = fast::normalize(_3577._m3);
                        _16541 = float4(_16421.xyz * powr(8.0 / (_9424 + 2.0), 0.4545454680919647216796875), _9424);
                    }
                    else
                    {
                        float3 _9486 = float3(_3577._m6, 1.0);
                        float3 _9497 = float3(_1063._m9, _1063._m9, 1.0);
                        float3 _9524 = float3(_3577._m6, 2.0);
                        float4 _9525 = _1038.sample(_1038Smplr, _9524.xy, uint(rint(_9524.z)));
                        float2 _9534;
                        _9534.x = _1038.calculate_clamped_lod(_1038Smplr, _3577._m6);
                        _9534.y = _1038.calculate_unclamped_lod(_1038Smplr, _3577._m6);
                        float3 _9545 = (_1038.sample(_1038Smplr, _9486.xy, uint(rint(_9486.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9557 = (_1038.sample(_1038Smplr, _9486.xy, uint(rint(_9486.z)), level(fast::max(1.0, _9534.x))).xyz * 2.0) - float3(1.0);
                        float _9595 = length(_9545);
                        float _9601 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9534.x, 0.0, 1.0);
                        float _9618 = length(_9557);
                        float _9574 = powr(1.0 + (_1063._m10 * _9525.w), 4.0);
                        _16542 = fast::normalize(float3x3(_3577._m4, _3577._m5, _3577._m3) * (((_1038.sample(_1038Smplr, _9486.xy, uint(rint(_9486.z))).xyz * 2.0) - float3(1.0)) * _9497));
                        _16541 = float4(_9525.xyz, _9574 * fast::min(1.0 / (1.0 + (_9574 * ((1.0 / fast::clamp(length((_9545 * (fast::min(_9595 + _9601, fast::max(_9595, 1.0)) / _9595)) * _9497), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9574 * ((1.0 / fast::clamp(length((_9557 * (fast::min(_9618 + _9601, fast::max(_9618, 1.0)) / _9618)) * _9497), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9676 = powr(fast::max(_16541.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9473 = _9676.x;
                    float4 _16127;
                    _16127.x = _9473;
                    float _9475 = _9676.y;
                    _16127.y = _9475;
                    float _9477 = _9676.z;
                    _16127.z = _9477;
                    float _9684 = fract(sin(dot(_3577._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9359 = sin(_9684);
                    float _9361 = cos(_9684);
                    float3 _9799 = fast::normalize(_3577._m1);
                    float _9820 = 0.5 * _9799.z;
                    float4 _9859 = _1476.sample(_1476Smplr, _3577._m7);
                    float4 _9865 = _1476.sample(_1476Smplr, _3577._m7);
                    float _9831 = fast::max(0.25, _9859.y) * (1.0 - (_9865.x * _340._m16));
                    float3 _16544;
                    _16544 = float3(0.0);
                    for (int _16543 = 0; _16543 < _340._m27; )
                    {
                        float3 _9918 = (_340._m29[_16543]._m1.xyz * _340._m29[_16543]._m1.w) * _340._m13;
                        _16544 += (powr(fast::max(mix(float3(dot(_9918, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9918, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_16543]._m0.z, 0.0));
                        _16543++;
                        continue;
                    }
                    float3 _9854 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _9799, level(6.0)).xyz, float3(2.0)) * float3(_340._m12)) * _9831, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9820)) + (((_16544 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9831), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9820));
                    float3 _16556;
                    float3 _16559;
                    if (_340._m23 == 0)
                    {
                        int3 _9959 = clamp(int3(floor(((_3577._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                        int _9980 = ((((_9959.z * int(_340._m5._m3.y)) + _9959.y) * int(_340._m5._m3.x)) + _9959.x) * 2;
                        int _9986 = _9980 + 1;
                        float3 _16557;
                        float3 _16560;
                        _16560 = float3(0.0);
                        _16557 = float3(0.0);
                        float3 _17178;
                        float3 _17179;
                        for (int _16545 = 0; _16545 < _1387._m0[_9986]; _16560 = _17179, _16557 = _17178, _16545++)
                        {
                            int _9729 = _1387._m0[_9980] + _16545;
                            do
                            {
                                float3 _10023 = _2952._m1[_1404._m0[_9729]]._m0.xyz - _3577._m0;
                                float _10032 = fast::clamp(1.0 - (length(_10023) / _2952._m1[_1404._m0[_9729]]._m0.w), 0.0, 1.0);
                                if (_10032 <= 0.0)
                                {
                                    _17179 = _16560;
                                    _17178 = _16557;
                                    break;
                                }
                                float3 _10046 = fast::normalize(_340._m2 * float4(_10023, 0.0)).xyz;
                                float _10061 = dot(_10046, _16542);
                                float _17026;
                                if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                                {
                                    _17026 = abs(_10061);
                                }
                                else
                                {
                                    _17026 = fast::max(0.0, _10061);
                                }
                                if ((_10032 * _17026) <= 0.0)
                                {
                                    _17179 = _16560;
                                    _17178 = _16557;
                                    break;
                                }
                                float3 _10133 = (_2952._m1[_1404._m0[_9729]]._m1.xyz * _2952._m1[_1404._m0[_9729]]._m1.w) * _340._m13;
                                float3 _10146 = powr(fast::max(mix(float3(dot(_10133, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10133, float3(_340._m14)) * _10032, float3(0.0)), float3(2.2000000476837158203125));
                                float _17084;
                                do
                                {
                                    if (_2952._m1[_1404._m0[_9729]]._m2.x < 0.0)
                                    {
                                        _17084 = 1.0;
                                        break;
                                    }
                                    float2 _10209 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _10216 = _2952._m1[_1404._m0[_9729]]._m2 / _10209;
                                    float3 _10226 = _3577._m0 - _2952._m1[_1404._m0[_9729]]._m0.xyz;
                                    float _10238 = ((_2952._m1[_1404._m0[_9729]]._m0.w * 3.0) * (length(_10226) / _2952._m1[_1404._m0[_9729]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10260 = (_3577._m0 + ((_3577._m1 * _10238) * (1.0 - fast::max(dot(_3577._m1, fast::normalize(-_10226)), 0.0)))) - _2952._m1[_1404._m0[_9729]]._m0.xyz;
                                    float _10266 = length(_10260) / _2952._m1[_1404._m0[_9729]]._m0.w;
                                    float3 _10397 = abs(_10260);
                                    float _10399 = _10397.x;
                                    float _10401 = _10397.y;
                                    bool _10402 = _10399 >= _10401;
                                    bool _10410;
                                    if (_10402)
                                    {
                                        _10410 = _10399 >= _10397.z;
                                    }
                                    else
                                    {
                                        _10410 = _10402;
                                    }
                                    int _17029;
                                    if (_10410)
                                    {
                                        _17029 = (_10260.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10436 = _10401 >= _10399;
                                        bool _10444;
                                        if (_10436)
                                        {
                                            _10444 = _10401 >= _10397.z;
                                        }
                                        else
                                        {
                                            _10444 = _10436;
                                        }
                                        int _17031;
                                        if (_10444)
                                        {
                                            _17031 = (_10260.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17031 = (_10260.z > 0.0) ? 4 : 5;
                                        }
                                        _17029 = _17031;
                                    }
                                    float3 _17034;
                                    float3 _17039;
                                    if (_17029 == 0)
                                    {
                                        _17039 = float3(0.0, -1.0, 0.0);
                                        _17034 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17035;
                                        float3 _17040;
                                        if (_17029 == 1)
                                        {
                                            _17040 = float3(0.0, -1.0, 0.0);
                                            _17035 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17036;
                                            float3 _17041;
                                            if (_17029 == 2)
                                            {
                                                _17041 = float3(0.0, 0.0, 1.0);
                                                _17036 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10508 = _17029 == 3;
                                                float3 _17037;
                                                if (_10508)
                                                {
                                                    _17037 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17037 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17029 == 4));
                                                }
                                                _17041 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10508));
                                                _17036 = _17037;
                                            }
                                            _17040 = _17041;
                                            _17035 = _17036;
                                        }
                                        _17039 = _17040;
                                        _17034 = _17035;
                                    }
                                    float2 _10278 = float2(0.5) / _10209;
                                    float2 _10281 = _10216 + _10278;
                                    float2 _10287 = (_10216 + float2(0.03125)) - _10278;
                                    float _10294 = _10032 * fast::clamp(1.0 - (_3587 * 0.00048828125), 0.0, 1.0);
                                    int _17044;
                                    if (_10294 > 0.300000011920928955078125)
                                    {
                                        _17044 = 1;
                                    }
                                    else
                                    {
                                        _17044 = (_10294 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10307 = max(1, (_340._m18 / _17044));
                                    float _17046;
                                    _17046 = 0.0;
                                    float _10381;
                                    for (int _17045 = 0; _17045 < _10307; _17046 = _10381, _17045++)
                                    {
                                        float3 _10353 = _10260 + (((_17034 * ((_9361 * _2467[_17045].x) - (_9359 * _2467[_17045].y))) - (_17039 * ((_9359 * _2467[_17045].x) + (_9361 * _2467[_17045].y)))) * _10238);
                                        float3 _10525 = abs(_10353);
                                        float _10527 = _10525.x;
                                        float _10529 = _10525.y;
                                        bool _10530 = _10527 >= _10529;
                                        bool _10538;
                                        if (_10530)
                                        {
                                            _10538 = _10527 >= _10525.z;
                                        }
                                        else
                                        {
                                            _10538 = _10530;
                                        }
                                        float _17047;
                                        float _17052;
                                        float _17057;
                                        int _17062;
                                        if (_10538)
                                        {
                                            bool _10544 = _10353.x > 0.0;
                                            float _17048;
                                            if (_10544)
                                            {
                                                _17048 = -_10353.z;
                                            }
                                            else
                                            {
                                                _17048 = _10353.z;
                                            }
                                            _17062 = _10544 ? 0 : 1;
                                            _17057 = _10527;
                                            _17052 = -_10353.y;
                                            _17047 = _17048;
                                        }
                                        else
                                        {
                                            bool _10564 = _10529 >= _10527;
                                            bool _10572;
                                            if (_10564)
                                            {
                                                _10572 = _10529 >= _10525.z;
                                            }
                                            else
                                            {
                                                _10572 = _10564;
                                            }
                                            float _17049;
                                            float _17054;
                                            float _17059;
                                            int _17064;
                                            if (_10572)
                                            {
                                                bool _10578 = _10353.y > 0.0;
                                                float _17055;
                                                if (_10578)
                                                {
                                                    _17055 = _10353.z;
                                                }
                                                else
                                                {
                                                    _17055 = -_10353.z;
                                                }
                                                _17064 = _10578 ? 2 : 3;
                                                _17059 = _10529;
                                                _17054 = _17055;
                                                _17049 = _10353.x;
                                            }
                                            else
                                            {
                                                bool _10596 = _10353.z > 0.0;
                                                float _17051;
                                                if (_10596)
                                                {
                                                    _17051 = _10353.x;
                                                }
                                                else
                                                {
                                                    _17051 = -_10353.x;
                                                }
                                                _17064 = _10596 ? 4 : 5;
                                                _17059 = _10525.z;
                                                _17054 = -_10353.y;
                                                _17049 = _17051;
                                            }
                                            _17062 = _17064;
                                            _17057 = _17059;
                                            _17052 = _17054;
                                            _17047 = _17049;
                                        }
                                        float2 _10621 = (float2(_17047, _17052) / float2(2.0 * _17057)) + float2(0.5);
                                        _10621.y = 1.0 - _10621.y;
                                        float3 _10377 = float3(fast::clamp(_10216 + (_10621 * float2(0.03125)), _10281, _10287), _10266);
                                        float _17067;
                                        do
                                        {
                                            if (_17062 == 0)
                                            {
                                                _17067 = _2200.sample_compare(_2200Smplr, _10377.xy, _10266);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17062 == 1)
                                                {
                                                    _17067 = _2211.sample_compare(_2211Smplr, _10377.xy, _10266);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17062 == 2)
                                                    {
                                                        _17067 = _2222.sample_compare(_2222Smplr, _10377.xy, _10266);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17062 == 3)
                                                        {
                                                            _17067 = _2233.sample_compare(_2233Smplr, _10377.xy, _10266);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17062 == 4)
                                                            {
                                                                _17067 = _2244.sample_compare(_2244Smplr, _10377.xy, _10266);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17067 = _2251.sample_compare(_2251Smplr, _10377.xy, _10266);
                                                                break;
                                                            }
                                                            break; // unreachable workaround
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        } while(false);
                                        _10381 = _17046 + _17067;
                                    }
                                    _17084 = _17046 / float(_10307);
                                    break;
                                } while(false);
                                if (_17084 <= 0.0)
                                {
                                    _17179 = _16560;
                                    _17178 = _16557;
                                    break;
                                }
                                float _10696 = fast::max(0.0, _10061);
                                float3 _10701 = fast::normalize(_10046 + _3582);
                                float _10714 = fast::max(0.0, dot(_3582, _16542));
                                float _10716 = _16541.w + 2.0;
                                float _10717 = 2.0 / _10716;
                                float _10723 = 1.0 - _10717;
                                float _10776 = 1.0 - fast::clamp(fast::max(0.0, dot(_10701, _3582)), 0.0, 1.0);
                                float _10779 = _10776 * _10776;
                                _17179 = _16560 + ((_10146 * _17026) * _17084);
                                _17178 = _16557 + (((_10146 * _17084) * (_16127.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9473, fast::max(_9475, _9477)), 0.0, 1.0)) - _16127.xyz) * ((_10779 * _10779) * _10776)))) * ((((_10716 * 0.5) * powr(fast::max(0.0, dot(_10701, _16542)), _16541.w)) * (0.5 / fast::max((_10714 * sqrt(((_10696 * _10696) * _10723) + _10717)) + (_10696 * sqrt(((_10714 * _10714) * _10723) + _10717)), 9.9999997473787516355514526367188e-05))) * _10696));
                                break;
                            } while(false);
                        }
                        _16559 = _16560;
                        _16556 = _16557;
                    }
                    else
                    {
                        _16559 = float3(0.0);
                        _16556 = float3(0.0);
                    }
                    float3 _16555;
                    float3 _16558;
                    _16558 = _16559;
                    _16555 = _16556;
                    spvUnsafeArray<uint4, 4> _9697;
                    float3 _17909;
                    float3 _17910;
                    for (int _16546 = 0; _16546 < _2982._m0; _16558 = _17910, _16555 = _17909, _16546++)
                    {
                        _9697[0] = _2989._m0[0u];
                        _9697[1] = _2989._m0[1u];
                        _9697[2] = _2989._m0[2u];
                        _9697[3] = _2989._m0[3u];
                        if ((_9697[_16546 >> 7][(_16546 >> 5) & 3] & (1u << uint(_16546 & 31))) != 0u)
                        {
                            float3 _16998;
                            float3 _16999;
                            do
                            {
                                float3 _10845 = _2982._m1[_16546]._m0.xyz - _3577._m0;
                                float _10854 = fast::clamp(1.0 - (length(_10845) / _2982._m1[_16546]._m0.w), 0.0, 1.0);
                                if (_10854 <= 0.0)
                                {
                                    _16999 = _16558;
                                    _16998 = _16555;
                                    break;
                                }
                                float3 _10868 = fast::normalize(_340._m2 * float4(_10845, 0.0)).xyz;
                                float _10883 = dot(_10868, _16542);
                                float _16846;
                                if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                                {
                                    _16846 = abs(_10883);
                                }
                                else
                                {
                                    _16846 = fast::max(0.0, _10883);
                                }
                                if ((_10854 * _16846) <= 0.0)
                                {
                                    _16999 = _16558;
                                    _16998 = _16555;
                                    break;
                                }
                                float3 _10955 = (_2982._m1[_16546]._m1.xyz * _2982._m1[_16546]._m1.w) * _340._m13;
                                float3 _10968 = powr(fast::max(mix(float3(dot(_10955, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10955, float3(_340._m14)) * _10854, float3(0.0)), float3(2.2000000476837158203125));
                                float _16904;
                                do
                                {
                                    if (_2982._m1[_16546]._m2.x < 0.0)
                                    {
                                        _16904 = 1.0;
                                        break;
                                    }
                                    float2 _11031 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _11038 = _2982._m1[_16546]._m2 / _11031;
                                    float3 _11048 = _3577._m0 - _2982._m1[_16546]._m0.xyz;
                                    float _11060 = ((_2982._m1[_16546]._m0.w * 3.0) * (length(_11048) / _2982._m1[_16546]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11082 = (_3577._m0 + ((_3577._m1 * _11060) * (1.0 - fast::max(dot(_3577._m1, fast::normalize(-_11048)), 0.0)))) - _2982._m1[_16546]._m0.xyz;
                                    float _11088 = length(_11082) / _2982._m1[_16546]._m0.w;
                                    float3 _11219 = abs(_11082);
                                    float _11221 = _11219.x;
                                    float _11223 = _11219.y;
                                    bool _11224 = _11221 >= _11223;
                                    bool _11232;
                                    if (_11224)
                                    {
                                        _11232 = _11221 >= _11219.z;
                                    }
                                    else
                                    {
                                        _11232 = _11224;
                                    }
                                    int _16849;
                                    if (_11232)
                                    {
                                        _16849 = (_11082.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11258 = _11223 >= _11221;
                                        bool _11266;
                                        if (_11258)
                                        {
                                            _11266 = _11223 >= _11219.z;
                                        }
                                        else
                                        {
                                            _11266 = _11258;
                                        }
                                        int _16851;
                                        if (_11266)
                                        {
                                            _16851 = (_11082.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16851 = (_11082.z > 0.0) ? 4 : 5;
                                        }
                                        _16849 = _16851;
                                    }
                                    float3 _16854;
                                    float3 _16859;
                                    if (_16849 == 0)
                                    {
                                        _16859 = float3(0.0, -1.0, 0.0);
                                        _16854 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16855;
                                        float3 _16860;
                                        if (_16849 == 1)
                                        {
                                            _16860 = float3(0.0, -1.0, 0.0);
                                            _16855 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16856;
                                            float3 _16861;
                                            if (_16849 == 2)
                                            {
                                                _16861 = float3(0.0, 0.0, 1.0);
                                                _16856 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11330 = _16849 == 3;
                                                float3 _16857;
                                                if (_11330)
                                                {
                                                    _16857 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16857 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16849 == 4));
                                                }
                                                _16861 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11330));
                                                _16856 = _16857;
                                            }
                                            _16860 = _16861;
                                            _16855 = _16856;
                                        }
                                        _16859 = _16860;
                                        _16854 = _16855;
                                    }
                                    float2 _11100 = float2(0.5) / _11031;
                                    float2 _11103 = _11038 + _11100;
                                    float2 _11109 = (_11038 + float2(0.03125)) - _11100;
                                    float _11116 = _10854 * fast::clamp(1.0 - (_3587 * 0.00048828125), 0.0, 1.0);
                                    int _16864;
                                    if (_11116 > 0.300000011920928955078125)
                                    {
                                        _16864 = 1;
                                    }
                                    else
                                    {
                                        _16864 = (_11116 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11129 = max(1, (_340._m18 / _16864));
                                    float _16866;
                                    _16866 = 0.0;
                                    float _11203;
                                    for (int _16865 = 0; _16865 < _11129; _16866 = _11203, _16865++)
                                    {
                                        float3 _11175 = _11082 + (((_16854 * ((_9361 * _2467[_16865].x) - (_9359 * _2467[_16865].y))) - (_16859 * ((_9359 * _2467[_16865].x) + (_9361 * _2467[_16865].y)))) * _11060);
                                        float3 _11347 = abs(_11175);
                                        float _11349 = _11347.x;
                                        float _11351 = _11347.y;
                                        bool _11352 = _11349 >= _11351;
                                        bool _11360;
                                        if (_11352)
                                        {
                                            _11360 = _11349 >= _11347.z;
                                        }
                                        else
                                        {
                                            _11360 = _11352;
                                        }
                                        float _16867;
                                        float _16872;
                                        float _16877;
                                        int _16882;
                                        if (_11360)
                                        {
                                            bool _11366 = _11175.x > 0.0;
                                            float _16868;
                                            if (_11366)
                                            {
                                                _16868 = -_11175.z;
                                            }
                                            else
                                            {
                                                _16868 = _11175.z;
                                            }
                                            _16882 = _11366 ? 0 : 1;
                                            _16877 = _11349;
                                            _16872 = -_11175.y;
                                            _16867 = _16868;
                                        }
                                        else
                                        {
                                            bool _11386 = _11351 >= _11349;
                                            bool _11394;
                                            if (_11386)
                                            {
                                                _11394 = _11351 >= _11347.z;
                                            }
                                            else
                                            {
                                                _11394 = _11386;
                                            }
                                            float _16869;
                                            float _16874;
                                            float _16879;
                                            int _16884;
                                            if (_11394)
                                            {
                                                bool _11400 = _11175.y > 0.0;
                                                float _16875;
                                                if (_11400)
                                                {
                                                    _16875 = _11175.z;
                                                }
                                                else
                                                {
                                                    _16875 = -_11175.z;
                                                }
                                                _16884 = _11400 ? 2 : 3;
                                                _16879 = _11351;
                                                _16874 = _16875;
                                                _16869 = _11175.x;
                                            }
                                            else
                                            {
                                                bool _11418 = _11175.z > 0.0;
                                                float _16871;
                                                if (_11418)
                                                {
                                                    _16871 = _11175.x;
                                                }
                                                else
                                                {
                                                    _16871 = -_11175.x;
                                                }
                                                _16884 = _11418 ? 4 : 5;
                                                _16879 = _11347.z;
                                                _16874 = -_11175.y;
                                                _16869 = _16871;
                                            }
                                            _16882 = _16884;
                                            _16877 = _16879;
                                            _16872 = _16874;
                                            _16867 = _16869;
                                        }
                                        float2 _11443 = (float2(_16867, _16872) / float2(2.0 * _16877)) + float2(0.5);
                                        _11443.y = 1.0 - _11443.y;
                                        float3 _11199 = float3(fast::clamp(_11038 + (_11443 * float2(0.03125)), _11103, _11109), _11088);
                                        float _16887;
                                        do
                                        {
                                            if (_16882 == 0)
                                            {
                                                _16887 = _2200.sample_compare(_2200Smplr, _11199.xy, _11088);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16882 == 1)
                                                {
                                                    _16887 = _2211.sample_compare(_2211Smplr, _11199.xy, _11088);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16882 == 2)
                                                    {
                                                        _16887 = _2222.sample_compare(_2222Smplr, _11199.xy, _11088);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16882 == 3)
                                                        {
                                                            _16887 = _2233.sample_compare(_2233Smplr, _11199.xy, _11088);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16882 == 4)
                                                            {
                                                                _16887 = _2244.sample_compare(_2244Smplr, _11199.xy, _11088);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16887 = _2251.sample_compare(_2251Smplr, _11199.xy, _11088);
                                                                break;
                                                            }
                                                            break; // unreachable workaround
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        } while(false);
                                        _11203 = _16866 + _16887;
                                    }
                                    _16904 = _16866 / float(_11129);
                                    break;
                                } while(false);
                                if (_16904 <= 0.0)
                                {
                                    _16999 = _16558;
                                    _16998 = _16555;
                                    break;
                                }
                                float _11518 = fast::max(0.0, _10883);
                                float3 _11523 = fast::normalize(_10868 + _3582);
                                float _11536 = fast::max(0.0, dot(_3582, _16542));
                                float _11538 = _16541.w + 2.0;
                                float _11539 = 2.0 / _11538;
                                float _11545 = 1.0 - _11539;
                                float _11598 = 1.0 - fast::clamp(fast::max(0.0, dot(_11523, _3582)), 0.0, 1.0);
                                float _11601 = _11598 * _11598;
                                _16999 = _16558 + ((_10968 * _16846) * _16904);
                                _16998 = _16555 + (((_10968 * _16904) * (_16127.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9473, fast::max(_9475, _9477)), 0.0, 1.0)) - _16127.xyz) * ((_11601 * _11601) * _11598)))) * ((((_11538 * 0.5) * powr(fast::max(0.0, dot(_11523, _16542)), _16541.w)) * (0.5 / fast::max((_11536 * sqrt(((_11518 * _11518) * _11545) + _11539)) + (_11518 * sqrt(((_11536 * _11536) * _11545) + _11539)), 9.9999997473787516355514526367188e-05))) * _11518));
                                break;
                            } while(false);
                            _17910 = _16999;
                            _17909 = _16998;
                        }
                        else
                        {
                            _17910 = _16558;
                            _17909 = _16555;
                        }
                    }
                    float3 _16609;
                    do
                    {
                        float4 _11717 = _1461.sample(_1461Smplr, _3577._m7);
                        float3 _11725 = ((_11717.xyz * 2.0) - float3(1.0)) * _340._m15;
                        float _11643 = length(_11725);
                        if (_11643 == 0.0)
                        {
                            _16609 = _16558;
                            break;
                        }
                        float _11669 = _11643 * ((dot(_3577._m3, fast::normalize(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz) * _11725)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11669 == 0.0)
                        {
                            _16609 = _16558;
                            break;
                        }
                        float3 _11685 = (_3577._m0 * 0.0500000007450580596923828125) + float3(float(_340._m11) * 0.0005000000237487256526947021484375);
                        float3 _11740 = floor(_11685);
                        float3 _11743 = _11685 - _11740;
                        float3 _11751 = (_11743 * _11743) * (float3(3.0) - (_11743 * 2.0));
                        float3 _11825 = fract(_11740 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11834 = _11825 + float3(dot(_11825, _11825.yxz + float3(19.1900005340576171875)));
                        float _11836 = _11834.x;
                        float _11838 = _11834.y;
                        float _11841 = _11834.z;
                        float3 _11868 = fract((_11740 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11877 = _11868 + float3(dot(_11868, _11868.yxz + float3(19.1900005340576171875)));
                        float _11879 = _11877.x;
                        float _11881 = _11877.y;
                        float _11884 = _11877.z;
                        float _11765 = _11751.x;
                        float3 _11911 = fract((_11740 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11920 = _11911 + float3(dot(_11911, _11911.yxz + float3(19.1900005340576171875)));
                        float _11922 = _11920.x;
                        float _11924 = _11920.y;
                        float _11927 = _11920.z;
                        float3 _11954 = fract((_11740 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11963 = _11954 + float3(dot(_11954, _11954.yxz + float3(19.1900005340576171875)));
                        float _11965 = _11963.x;
                        float _11967 = _11963.y;
                        float _11970 = _11963.z;
                        float _11783 = _11751.z;
                        float3 _11997 = fract((_11740 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12006 = _11997 + float3(dot(_11997, _11997.yxz + float3(19.1900005340576171875)));
                        float _12008 = _12006.x;
                        float _12010 = _12006.y;
                        float _12013 = _12006.z;
                        float3 _12040 = fract((_11740 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12049 = _12040 + float3(dot(_12040, _12040.yxz + float3(19.1900005340576171875)));
                        float _12051 = _12049.x;
                        float _12053 = _12049.y;
                        float _12056 = _12049.z;
                        float3 _12083 = fract((_11740 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12092 = _12083 + float3(dot(_12083, _12083.yxz + float3(19.1900005340576171875)));
                        float _12094 = _12092.x;
                        float _12096 = _12092.y;
                        float _12099 = _12092.z;
                        float3 _12126 = fract((_11740 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12135 = _12126 + float3(dot(_12126, _12126.yxz + float3(19.1900005340576171875)));
                        float _12137 = _12135.x;
                        float _12139 = _12135.y;
                        float _12142 = _12135.z;
                        float _11820 = mix(mix(mix(dot(_11743, float3(-1.0) + (fract(float3((_11836 + _11838) * _11841, (_11836 + _11841) * _11838, (_11838 + _11841) * _11836)) * 2.0)), dot(_11743 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11879 + _11881) * _11884, (_11879 + _11884) * _11881, (_11881 + _11884) * _11879)) * 2.0)), _11765), mix(dot(_11743 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11922 + _11924) * _11927, (_11922 + _11927) * _11924, (_11924 + _11927) * _11922)) * 2.0)), dot(_11743 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11965 + _11967) * _11970, (_11965 + _11970) * _11967, (_11967 + _11970) * _11965)) * 2.0)), _11765), _11783), mix(mix(dot(_11743 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12008 + _12010) * _12013, (_12008 + _12013) * _12010, (_12010 + _12013) * _12008)) * 2.0)), dot(_11743 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12051 + _12053) * _12056, (_12051 + _12056) * _12053, (_12053 + _12056) * _12051)) * 2.0)), _11765), mix(dot(_11743 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12094 + _12096) * _12099, (_12094 + _12099) * _12096, (_12096 + _12099) * _12094)) * 2.0)), dot(_11743 - float3(1.0), float3(-1.0) + (fract(float3((_12137 + _12139) * _12142, (_12137 + _12142) * _12139, (_12139 + _12142) * _12137)) * 2.0)), _11765), _11783), _11751.y);
                        _16609 = _16558 + fast::max(float3(0.0), ((_9854 + _16558) * _11669) * fast::clamp(powr(1.019999980926513671875 - abs(_11820), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12187 = (_1063._m7 & 112) != int(0u);
                    bool _12191 = (_1063._m7 & 8) != int(0u);
                    bool _12194 = _1063._m13 != 0;
                    float3 _16611;
                    float3 _16612;
                    _16612 = _16609;
                    _16611 = _16555;
                    float3 _17923;
                    float3 _17924;
                    float _18069;
                    float _16759;
                    for (int _16610 = 0; _16610 < _340._m27; _16759 = _18069, _16612 = _17924, _16611 = _17923, _16610++)
                    {
                        float3 _12214 = fast::normalize(_340._m2 * float4(_340._m29[_16610]._m0.xyz, 0.0)).xyz;
                        float _12218 = dot(_12214, _16542);
                        float _16727;
                        if ((_12187 || _12191) || _12194)
                        {
                            _16727 = abs(_12218);
                        }
                        else
                        {
                            _16727 = fast::max(0.0, _12218);
                        }
                        if (_16727 <= 0.0)
                        {
                            _18069 = _16759;
                            _17924 = _16612;
                            _17923 = _16611;
                            continue;
                        }
                        float _16775;
                        if (_340._m29[_16610]._m5 > 0.0)
                        {
                            float _12333 = mix(1.0, _1655.sample(_1655Smplr, (((_3577._m0.xy + (_340._m41.xy * (_340._m41.z - _3577._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_16610]._m5 * fast::clamp(1.0 - ((_3577._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                            if (_12333 <= 0.0)
                            {
                                _18069 = _16759;
                                _17924 = _16612;
                                _17923 = _16611;
                                continue;
                            }
                            _16775 = _12333;
                        }
                        else
                        {
                            _16775 = 1.0;
                        }
                        float _16754;
                        do
                        {
                            if (_340._m29[_16610]._m3 == 0)
                            {
                                _16754 = 1.0;
                                break;
                            }
                            float2 _12385 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                            bool _16746;
                            float _16755;
                            int _16730 = 0;
                            for (;;)
                            {
                                if (_16730 < _340._m29[_16610]._m3)
                                {
                                    int _12468 = _16730 / 4;
                                    int _12470 = spvSMod(_16730, 4);
                                    float4 _12486 = _340._m29[_16610]._m7[_16730] * float4(_3577._m0 + (_9799 * _340._m29[_16610]._m2[_12468][_12470]), 1.0);
                                    float _12489 = _12486.x * 0.5;
                                    float _12490 = _12489 + 0.5;
                                    float _12493 = _12486.y * 0.5;
                                    float _12494 = 0.5 - _12493;
                                    float _12496 = _12486.z;
                                    float3 _12497 = float3(_12490, _12494, _12496);
                                    float _12513 = _12385.x * 2.0;
                                    float _12514 = fast::min(fast::min(_12490, _12494), fast::min(0.5 - _12489, _12493 + 0.5)) - _12513;
                                    if ((isunordered(_12514, 0.0) || _12514 < 0.0))
                                    {
                                        _16730++;
                                        continue;
                                    }
                                    float _12562 = float(_340._m29[_16610]._m4 + _16730);
                                    int _16731;
                                    float _16732;
                                    _16732 = 0.0;
                                    _16731 = -1;
                                    float _16753;
                                    for (; _16731 <= 1; _16732 = _16753, _16731++)
                                    {
                                        _16753 = _16732;
                                        for (int _16751 = -1; _16751 <= 1; )
                                        {
                                            float4 _12589 = float4(_12497.xy + (float2(float(_16731), float(_16751)) * _12385), _12562, _12496);
                                            _16753 += _1770.sample_compare(_1770Smplr, _12589.xy, uint(rint(_12589.z)), _12496);
                                            _16751++;
                                            continue;
                                        }
                                    }
                                    float _12603 = _16732 * 0.111111111938953399658203125;
                                    int _12534 = _16730 + 1;
                                    bool _12540 = _340._m29[_16610]._m6 > 0.0;
                                    float _16733;
                                    if ((_12534 == _340._m29[_16610]._m3) && _12540)
                                    {
                                        _16733 = mix(1.0, _12603, fast::clamp(_12514 / _340._m29[_16610]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16733 = _12603;
                                    }
                                    float _12410 = _12514 * 10.0;
                                    bool _12412 = _12410 < 1.0;
                                    bool _12419;
                                    if (_12412)
                                    {
                                        _12419 = _12534 < _340._m29[_16610]._m3;
                                    }
                                    else
                                    {
                                        _12419 = _12412;
                                    }
                                    float _16743;
                                    if (_12419)
                                    {
                                        float4 _12628 = _340._m29[_16610]._m7[_12534] * float4(_3577._m0 + (_9799 * _340._m29[_16610]._m2[_12534 / 4][spvSMod(_12534, 4)]), 1.0);
                                        float _12631 = _12628.x * 0.5;
                                        float _12632 = _12631 + 0.5;
                                        float _12635 = _12628.y * 0.5;
                                        float _12636 = 0.5 - _12635;
                                        float _12638 = _12628.z;
                                        float3 _12639 = float3(_12632, _12636, _12638);
                                        float _12656 = fast::min(fast::min(_12632, _12636), fast::min(0.5 - _12631, _12635 + 0.5)) - _12513;
                                        float _16744;
                                        if (_12656 >= 0.0)
                                        {
                                            float _12704 = float(_340._m29[_16610]._m4 + _12534);
                                            int _16738;
                                            float _16739;
                                            _16739 = 0.0;
                                            _16738 = -1;
                                            float _16750;
                                            for (; _16738 <= 1; _16739 = _16750, _16738++)
                                            {
                                                _16750 = _16739;
                                                for (int _16748 = -1; _16748 <= 1; )
                                                {
                                                    float4 _12731 = float4(_12639.xy + (float2(float(_16738), float(_16748)) * _12385), _12704, _12638);
                                                    _16750 += _1770.sample_compare(_1770Smplr, _12731.xy, uint(rint(_12731.z)), _12638);
                                                    _16748++;
                                                    continue;
                                                }
                                            }
                                            float _12745 = _16739 * 0.111111111938953399658203125;
                                            float _16740;
                                            if (((_16730 + 2) == _340._m29[_16610]._m3) && _12540)
                                            {
                                                _16740 = mix(1.0, _12745, fast::clamp(_12656 / _340._m29[_16610]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16740 = _12745;
                                            }
                                            _16744 = mix(_16740, _16733, _12410);
                                        }
                                        else
                                        {
                                            float _16745;
                                            if (_12540)
                                            {
                                                _16745 = mix(1.0, _16733, _12410);
                                            }
                                            else
                                            {
                                                _16745 = _16733;
                                            }
                                            _16744 = _16745;
                                        }
                                        _16743 = _16744;
                                    }
                                    else
                                    {
                                        _16743 = _16733;
                                    }
                                    _16755 = _16743;
                                    _16746 = true;
                                    break;
                                }
                                else
                                {
                                    _16755 = _16759;
                                    _16746 = false;
                                    break;
                                }
                            }
                            if (_16746)
                            {
                                _16754 = _16755;
                                break;
                            }
                            _16754 = 1.0;
                            break;
                        } while(false);
                        float _12260 = _16775 * _16754;
                        if (_12260 <= 0.0)
                        {
                            _18069 = _16754;
                            _17924 = _16612;
                            _17923 = _16611;
                            continue;
                        }
                        float3 _12765 = (_340._m29[_16610]._m1.xyz * _340._m29[_16610]._m1.w) * _340._m13;
                        float3 _12778 = powr(fast::max(mix(float3(dot(_12765, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12765, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12797 = fast::max(0.0, _12218);
                        float3 _12802 = fast::normalize(_12214 + _3582);
                        float _12815 = fast::max(0.0, dot(_3582, _16542));
                        float _12817 = _16541.w + 2.0;
                        float _12818 = 2.0 / _12817;
                        float _12824 = 1.0 - _12818;
                        float _12877 = 1.0 - fast::clamp(fast::max(0.0, dot(_12802, _3582)), 0.0, 1.0);
                        float _12880 = _12877 * _12877;
                        _18069 = _16754;
                        _17924 = _16612 + ((_12778 * _16727) * _12260);
                        _17923 = _16611 + (((_12778 * _12260) * (_16127.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9473, fast::max(_9475, _9477)), 0.0, 1.0)) - _16127.xyz) * ((_12880 * _12880) * _12877)))) * ((((_12817 * 0.5) * powr(fast::max(0.0, dot(_12802, _16542)), _16541.w)) * (0.5 / fast::max((_12815 * sqrt(((_12797 * _12797) * _12824) + _12818)) + (_12797 * sqrt(((_12815 * _12815) * _12824) + _12818)), 9.9999997473787516355514526367188e-05))) * _12797));
                    }
                    _16619 = _16611;
                    _16614 = _16612;
                    _16613 = _9854;
                }
                else
                {
                    _16619 = float3(0.0);
                    _16614 = float3(0.0);
                    _16613 = float3(0.0);
                }
                float3 _16628;
                float3 _16629;
                float3 _16630;
                if (_9347 > 0.0)
                {
                    float3 _9385 = float3(_9347);
                    bool _12928;
                    if (_3597)
                    {
                        _12928 = (_1063._m7 & 120) == 0;
                    }
                    else
                    {
                        _12928 = _3597;
                    }
                    float3 _12931 = fast::normalize(_3577._m1);
                    float3 _16616;
                    _16616 = float3(0.0);
                    float3 _17925;
                    for (int _16615 = 0; _16615 < _340._m27; _16616 = _17925, _16615++)
                    {
                        float _12944 = dot(_340._m29[_16615]._m0.xyz, _12931);
                        float _16705;
                        if (_12928)
                        {
                            _16705 = fast::max(0.0, _12944);
                        }
                        else
                        {
                            _16705 = abs(_12944);
                        }
                        if (_16705 <= 0.0)
                        {
                            _17925 = _16616;
                            continue;
                        }
                        float _16707;
                        if (_340._m29[_16615]._m5 > 0.0)
                        {
                            _16707 = mix(1.0, _1655.sample(_1655Smplr, (((_3577._m0.xy + (_340._m41.xy * (_340._m41.z - _3577._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_16615]._m5 * fast::clamp(1.0 - ((_3577._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16707 = 1.0;
                        }
                        float _16720;
                        if (_16707 > 0.0)
                        {
                            float _16710;
                            do
                            {
                                int _13060 = _340._m29[_16615]._m3 - 1;
                                if (_13060 < 0)
                                {
                                    _16710 = 1.0;
                                    break;
                                }
                                float4 _13141 = _340._m29[_16615]._m7[_13060] * float4(_3577._m0 + (_12931 * _340._m29[_16615]._m2[_13060 / 4][spvSMod(_13060, 4)]), 1.0);
                                float _13144 = _13141.x * 0.5;
                                float _13145 = _13144 + 0.5;
                                float _13148 = _13141.y * 0.5;
                                float _13149 = 0.5 - _13148;
                                float _13151 = _13141.z;
                                float _13169 = fast::min(fast::min(_13145, _13149), fast::min(0.5 - _13144, _13148 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13169, 0.0) || _13169 < 0.0))
                                {
                                    _16710 = 1.0;
                                    break;
                                }
                                float4 _13096 = float4(_13145, _13149, float(_340._m29[_16615]._m4 + _13060), _13151);
                                float _13098 = _1770.sample_compare(_1770Smplr, _13096.xy, uint(rint(_13096.z)), _13151);
                                float _16709;
                                if (_340._m29[_16615]._m6 > 0.0)
                                {
                                    _16709 = mix(1.0, _13098, fast::clamp(_13169 / _340._m29[_16615]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16709 = _13098;
                                }
                                _16710 = _16709;
                                break;
                            } while(false);
                            _16720 = _16707 * _16710;
                        }
                        else
                        {
                            _16720 = _16707;
                        }
                        float3 _13191 = (_340._m29[_16615]._m1.xyz * _340._m29[_16615]._m1.w) * _340._m13;
                        _17925 = _16616 + ((powr(fast::max(mix(float3(dot(_13191, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13191, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16705) * _16720);
                    }
                    _16630 = mix(_16613, _3577._m9, _9385);
                    _16629 = mix(_16614, _3577._m10 + _16616, _9385);
                    _16628 = _16619 * (1.0 - _9347);
                }
                else
                {
                    _16630 = _16613;
                    _16629 = _16614;
                    _16628 = _16619;
                }
                float4 _3878 = out.m_3571;
                float3 _13225 = powr(fast::max((powr(fast::max(_3878.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16630 * (1.0 - (in.m_3519 * _340._m16))) + _16629, float3(_1063._m18))) + (_16628 * _1063._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3571.x = _13225.x;
                out.m_3571.y = _13225.y;
                out.m_3571.z = _13225.z;
            }
            if ((_1063._m13 & 262144) == 262144)
            {
                float4 _3904 = out.m_3571;
                float3 _3906 = _3904.xyz + (_16421.xyz * _1063._m19);
                out.m_3571.x = _3906.x;
                out.m_3571.y = _3906.y;
                out.m_3571.z = _3906.z;
            }
            float4 _3914 = out.m_3571;
            float4 _16703;
            do
            {
                float _13353 = _340._m6.w * _340._m34;
                float3 _13427 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
                float3 _13428 = -_13427;
                float _13380 = _13428.z;
                float _13384 = fast::min(_13380, _3577._m0.z);
                float _13388 = fast::max(_13380, _3577._m0.z);
                float _13391 = _13388 - _13384;
                float _16680;
                if (_13391 > 1.0)
                {
                    _16680 = ((fast::min(_13388, _340._m35) - fast::min(_13384, _340._m35)) + (_340._m37 * (exp((-fast::max(fast::max(_13384, _340._m35) - _340._m35, 0.0)) / _340._m37) - exp((-fast::max(fast::max(_13388, _340._m35) - _340._m35, 0.0)) / _340._m37)))) / _13391;
                }
                else
                {
                    _16680 = exp((-fast::max((0.5 * (_13384 + _13388)) - _340._m35, 0.0)) / _340._m37);
                }
                float _13367 = _13353 * smoothstep(_340._m7.x, fast::max(_340._m7.y, _340._m7.x + 1.0), _3587 * mix(_16680, 1.0, _340._m36));
                float _16685;
                do
                {
                    if (_340._m6.w <= 0.0)
                    {
                        _16685 = 0.0;
                        break;
                    }
                    float _16681;
                    do
                    {
                        if (_340._m28.y <= 0.0)
                        {
                            _16681 = 0.0;
                            break;
                        }
                        _16681 = smoothstep(_340._m28.x, fast::max(_340._m28.y, _340._m28.x + 1.0), distance(_13428, _3577._m0));
                        break;
                    } while(false);
                    float _16684;
                    do
                    {
                        if (_340._m7.w <= 0.0)
                        {
                            _16684 = 0.0;
                            break;
                        }
                        float _16683;
                        _16683 = 0.0;
                        for (int _16682 = 0; _16682 < 16; )
                        {
                            float2 _13595 = mix(_13428.xy, _3577._m0.xy, float2((float(_16682) + 0.5) * 0.0625));
                            float2 _13606 = fast::min(_13595 - _340._m8.xy, _340._m8.zw - _13595);
                            _16683 += (1.0 - smoothstep(0.0, _340._m7.w, fast::min(_13606.x, _13606.y)));
                            _16682++;
                            continue;
                        }
                        _16684 = 1.0 - exp(-(((_16683 * 0.375) * distance(_13428.xy, _3577._m0.xy)) / _340._m7.w));
                        break;
                    } while(false);
                    _16685 = _340._m6.w * fast::max(_16681, _16684);
                    break;
                } while(false);
                float _16692;
                if ((_1063._m13 & 16777216) == 16777216)
                {
                    _16692 = 1.0 - smoothstep(_1063._m23, _1063._m24, _3587);
                }
                else
                {
                    _16692 = 1.0;
                }
                if ((_1063._m13 & 67108864) == 67108864)
                {
                    float3 _13267 = mix(_3914.xyz, _340._m6.xyz, float3(_13367));
                    float4 _16372;
                    _16372.x = _13267.x;
                    _16372.y = _13267.y;
                    _16372.z = _13267.z;
                    float3 _13646 = fast::normalize(_3577._m0 + _13427);
                    float4 _13680 = _933.sample(_933Smplr, float3(-_13646.x, _13646.yz));
                    float _13703 = fast::max(dot(_13646, _340._m31.xyz), 0.0);
                    float _13707 = 1.0 - abs(_13646.z);
                    float _16698;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _16698 = 0.0;
                            break;
                        }
                        float3 _13762 = fast::normalize(_13646);
                        float _13764 = _13762.z;
                        float _16697;
                        if (_13764 > 0.0)
                        {
                            _16697 = fast::clamp((fast::max(_340._m35 - _13380, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_13380, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_13764 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16697 = 1.0;
                        }
                        _16698 = (_13353 * (1.0 - smoothstep(0.0, _340._m7.z, _13764))) * mix(_16697, 1.0, _340._m36);
                        break;
                    } while(false);
                    _16703 = float4(mix(_16372.xyz, mix((_13680.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_13703 * _13703) * _13703) * _13703) * _13707) * _13707) + (0.5 * powr(_13703, 64.0)))), _340._m6.xyz, float3(fast::max(_16698, _340._m6.w * _340._m30.w))), float3(_16685)), _3914.w * _16692);
                    break;
                }
                float4 _16704;
                if (_1063._m25 < 0.0)
                {
                    float3 _13304 = mix(_3914.xyz, _340._m6.xyz, float3(_13367));
                    float4 _16394 = _3914;
                    _16394.x = _13304.x;
                    _16394.y = _13304.y;
                    _16394.z = _13304.z;
                    float3 _13847 = fast::normalize(_3577._m0 + _13427);
                    float4 _13881 = _933.sample(_933Smplr, float3(-_13847.x, _13847.yz));
                    float _13904 = fast::max(dot(_13847, _340._m31.xyz), 0.0);
                    float _13908 = 1.0 - abs(_13847.z);
                    float _16694;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _16694 = 0.0;
                            break;
                        }
                        float3 _13963 = fast::normalize(_13847);
                        float _13965 = _13963.z;
                        float _16693;
                        if (_13965 > 0.0)
                        {
                            _16693 = fast::clamp((fast::max(_340._m35 - _13380, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_13380, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_13965 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16693 = 1.0;
                        }
                        _16694 = (_13353 * (1.0 - smoothstep(0.0, _340._m7.z, _13965))) * mix(_16693, 1.0, _340._m36);
                        break;
                    } while(false);
                    float3 _13317 = mix(_16394.xyz, mix((_13881.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_13904 * _13904) * _13904) * _13904) * _13908) * _13908) + (0.5 * powr(_13904, 64.0)))), _340._m6.xyz, float3(fast::max(_16694, _340._m6.w * _340._m30.w))), float3(_16685));
                    float4 _16407 = _16394;
                    _16407.x = _13317.x;
                    _16407.y = _13317.y;
                    _16407.z = _13317.z;
                    _16704 = _16407;
                }
                else
                {
                    _16704 = mix(float4(_1063._m25, _1063._m25, _1063._m25, _1063._m26), _3914, float4(((1.0 - _13367) * (1.0 - _16685)) * _16692));
                }
                _16703 = _16704;
                break;
            } while(false);
            out.m_3571 = _16703;
        }
        if (_340._m26 == 1)
        {
            float3 _17409;
            do
            {
                int3 _14092 = clamp(int3(floor(((_3577._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                int _14119 = (((((_14092.z * int(_340._m5._m3.y)) + _14092.y) * int(_340._m5._m3.x)) + _14092.x) * 2) + 1;
                if (_1387._m0[_14119] < 3)
                {
                    _17409 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1387._m0[_14119] < 6)
                    {
                        _17409 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1387._m0[_14119] < 9)
                        {
                            _17409 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17409 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3571.x = _17409.x;
            out.m_3571.y = _17409.y;
            out.m_3571.z = _17409.z;
        }
        break;
    } while(false);
    return out;
}

