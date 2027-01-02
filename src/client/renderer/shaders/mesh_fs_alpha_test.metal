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

struct _1390
{
    int _m0[1];
};

struct _1407
{
    int _m0[1];
};

struct _2953
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2955
{
    int _m0;
    _2953 _m1[1];
};

struct _2985
{
    int _m0;
    _2953 _m1[1];
};

struct _2992
{
    uint4 _m0[4];
    float _m1;
};

constant float _16466 = {};
constant float3 _16475 = {};
constant float4 _16500 = {};
constant float4 _18386 = {};

constant spvUnsafeArray<float2, 16> _2472 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3579 [[color(0)]];
    float m_3535 [[color(1)]];
};

struct main0_in
{
    float3 m_3585_m0 [[user(locn0)]];
    float3 m_3585_m1 [[user(locn1)]];
    float3 m_3585_m2 [[user(locn2)]];
    float3 m_3585_m3 [[user(locn3)]];
    float3 m_3585_m4 [[user(locn4)]];
    float3 m_3585_m5 [[user(locn5)]];
    float2 m_3585_m6 [[user(locn6)]];
    float3 m_3585_m7 [[user(locn7)]];
    float4 m_3585_m8 [[user(locn8)]];
    float3 m_3585_m9 [[user(locn9)]];
    float3 m_3585_m10 [[user(locn10)]];
    float m_3585_m11 [[user(locn11)]];
    float m_3524 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _338& _340 [[buffer(0)]], constant _2992& _2994 [[buffer(1)]], constant _1061& _1063 [[buffer(2)]], const device _2955& _2957 [[buffer(3)]], const device _2985& _2987 [[buffer(4)]], const device _1390& _1392 [[buffer(5)]], const device _1407& _1409 [[buffer(6)]], texture2d_array<float> _1038 [[texture(0)]], depth2d<float> _2205 [[texture(1)]], depth2d<float> _2216 [[texture(2)]], depth2d<float> _2227 [[texture(3)]], depth2d<float> _2238 [[texture(4)]], depth2d<float> _2249 [[texture(5)]], depth2d<float> _2256 [[texture(6)]], texture3d<float> _1466 [[texture(7)]], texture3d<float> _1481 [[texture(8)]], texturecube<float> _933 [[texture(9)]], texture2d<float> _1179 [[texture(10)]], texture2d<float> _1183 [[texture(11)]], depth2d_array<float> _1775 [[texture(12)]], texture2d<float> _1660 [[texture(13)]], sampler _1038Smplr [[sampler(0)]], sampler _2205Smplr [[sampler(1)]], sampler _2216Smplr [[sampler(2)]], sampler _2227Smplr [[sampler(3)]], sampler _2238Smplr [[sampler(4)]], sampler _2249Smplr [[sampler(5)]], sampler _2256Smplr [[sampler(6)]], sampler _1466Smplr [[sampler(7)]], sampler _1481Smplr [[sampler(8)]], sampler _933Smplr [[sampler(9)]], sampler _1179Smplr [[sampler(10)]], sampler _1183Smplr [[sampler(11)]], sampler _1775Smplr [[sampler(12)]], sampler _1660Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3585 = {};
    _3585._m0 = in.m_3585_m0;
    _3585._m1 = in.m_3585_m1;
    _3585._m2 = in.m_3585_m2;
    _3585._m3 = in.m_3585_m3;
    _3585._m4 = in.m_3585_m4;
    _3585._m5 = in.m_3585_m5;
    _3585._m6 = in.m_3585_m6;
    _3585._m7 = in.m_3585_m7;
    _3585._m8 = in.m_3585_m8;
    _3585._m9 = in.m_3585_m9;
    _3585._m10 = in.m_3585_m10;
    _3585._m11 = in.m_3585_m11;
    do
    {
        out.m_3535 = gl_FragCoord.z;
        bool _3542 = _2994._m1 > 0.0;
        bool _3552;
        if (_3542)
        {
            _3552 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2994._m1;
        }
        else
        {
            _3552 = _3542;
        }
        if (_3552)
        {
            discard_fragment();
        }
        bool _3558 = _2994._m1 < 0.0;
        bool _3569;
        if (_3558)
        {
            _3569 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2994._m1);
        }
        else
        {
            _3569 = _3558;
        }
        if (_3569)
        {
            discard_fragment();
        }
        if (_340._m25 != 0)
        {
            out.m_3579 = float4(1.0);
            break;
        }
        float3 _3590 = fast::normalize(-_3585._m2);
        float _3595 = length(_3585._m2);
        bool _3605 = _1063._m13 == 0;
        if (_3605)
        {
            float3 _4066 = float3(_3585._m6, 0.0);
            float4 _4067 = _1038.sample(_1038Smplr, _4066.xy, uint(rint(_4066.z)));
            if ((_1063._m7 & 1024) == 1024)
            {
                if (_4067.w < _1063._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17236;
            do
            {
                if (int3(_1038.get_width(), _1038.get_height(), _1038.get_array_size()).z < 4)
                {
                    _17236 = float4(0.0);
                    break;
                }
                float3 _4084 = float3(_3585._m6, 3.0);
                _17236 = _1038.sample(_1038Smplr, _4084.xy, uint(rint(_4084.z)));
                break;
            } while(false);
            float3 _3640 = _4067.xyz * (1.0 - _17236.w);
            _4067.x = _3640.x;
            _4067.y = _3640.y;
            _4067.z = _3640.z;
            float3 _3660 = _4067.xyz + ((_1063._m32[0] * _17236.x).xyz * _17236.w);
            float4 _15843 = _4067;
            _15843.x = _3660.x;
            _15843.y = _3660.y;
            _15843.z = _3660.z;
            float3 _3679 = _15843.xyz + ((_1063._m32[1] * _17236.y).xyz * _17236.w);
            float4 _15851 = _15843;
            _15851.x = _3679.x;
            _15851.y = _3679.y;
            _15851.z = _3679.z;
            float3 _3698 = _15851.xyz + ((_1063._m32[2] * _17236.z).xyz * _17236.w);
            float4 _15859 = _15851;
            _15859.x = _3698.x;
            _15859.y = _3698.y;
            _15859.z = _3698.z;
            float4 _17241;
            if (_340._m26 == 2)
            {
                float3 _17239;
                do
                {
                    int3 _4147 = clamp(int3(floor(((_3585._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _4174 = (((((_4147.z * int(_340._m5._m3.y)) + _4147.y) * int(_340._m5._m3.x)) + _4147.x) * 2) + 1;
                    if (_1392._m0[_4174] < 3)
                    {
                        _17239 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1392._m0[_4174] < 6)
                        {
                            _17239 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1392._m0[_4174] < 9)
                            {
                                _17239 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17239 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4096 = _17239 * (0.5 + dot(_15859.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15868 = _15859;
                _15868.x = _4096.x;
                _15868.y = _4096.y;
                _15868.z = _4096.z;
                _17241 = _15868;
            }
            else
            {
                _17241 = _15859;
            }
            out.m_3579 = _17241 * _3585._m8;
            float _4211 = fast::clamp((_3595 - _340._m17) * 0.0078125, 0.0, 1.0);
            float3 _17373;
            float3 _17374;
            float3 _17379;
            float4 _17394;
            float3 _17398;
            if (_4211 < 1.0)
            {
                float4 _17301;
                float3 _17302;
                if ((_1063._m13 & 131072) == 131072)
                {
                    float _4288 = powr(1.0 + _1063._m10, 4.0);
                    _17302 = fast::normalize(_3585._m3);
                    _17301 = float4(_17241.xyz * powr(8.0 / (_4288 + 2.0), 0.4545454680919647216796875), _4288);
                }
                else
                {
                    float3 _4350 = float3(_3585._m6, 1.0);
                    float3 _4361 = float3(_1063._m9, _1063._m9, 1.0);
                    float3 _4388 = float3(_3585._m6, 2.0);
                    float4 _4389 = _1038.sample(_1038Smplr, _4388.xy, uint(rint(_4388.z)));
                    float2 _4398;
                    _4398.x = _1038.calculate_clamped_lod(_1038Smplr, _3585._m6);
                    _4398.y = _1038.calculate_unclamped_lod(_1038Smplr, _3585._m6);
                    float3 _4409 = (_1038.sample(_1038Smplr, _4350.xy, uint(rint(_4350.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4421 = (_1038.sample(_1038Smplr, _4350.xy, uint(rint(_4350.z)), level(fast::max(1.0, _4398.x))).xyz * 2.0) - float3(1.0);
                    float _4459 = length(_4409);
                    float _4465 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4398.x, 0.0, 1.0);
                    float _4482 = length(_4421);
                    float _4438 = powr(1.0 + (_1063._m10 * _4389.w), 4.0);
                    _17302 = fast::normalize(float3x3(_3585._m4, _3585._m5, _3585._m3) * (((_1038.sample(_1038Smplr, _4350.xy, uint(rint(_4350.z))).xyz * 2.0) - float3(1.0)) * _4361));
                    _17301 = float4(_4389.xyz, _4438 * fast::min(1.0 / (1.0 + (_4438 * ((1.0 / fast::clamp(length((_4409 * (fast::min(_4459 + _4465, fast::max(_4459, 1.0)) / _4459)) * _4361), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4438 * ((1.0 / fast::clamp(length((_4421 * (fast::min(_4482 + _4465, fast::max(_4482, 1.0)) / _4482)) * _4361), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4540 = powr(fast::max(_17301.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4337 = _4540.x;
                float4 _15875 = _17301;
                _15875.x = _4337;
                float _4339 = _4540.y;
                _15875.y = _4339;
                float _4341 = _4540.z;
                _15875.z = _4341;
                float _4548 = fract(sin(dot(_3585._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4223 = sin(_4548);
                float _4225 = cos(_4548);
                float3 _4663 = fast::normalize(_3585._m1);
                float _4684 = 0.5 * _4663.z;
                float4 _4723 = _1481.sample(_1481Smplr, _3585._m7);
                float4 _4729 = _1481.sample(_1481Smplr, _3585._m7);
                float _4695 = fast::max(0.25, _4723.y) * (1.0 - (_4729.x * _340._m16));
                float3 _17304;
                _17304 = float3(0.0);
                for (int _17303 = 0; _17303 < _340._m27; )
                {
                    float3 _4782 = (_340._m29[_17303]._m1.xyz * _340._m29[_17303]._m1.w) * _340._m13;
                    _17304 += (powr(fast::max(mix(float3(dot(_4782, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4782, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_17303]._m0.z, 0.0));
                    _17303++;
                    continue;
                }
                float3 _4718 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _4663, level(6.0)).xyz, float3(2.0)) * float3(_340._m12)) * _4695, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4684)) + (((_17304 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4695), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4684));
                float3 _17316;
                float3 _17319;
                if (_340._m23 == 0)
                {
                    int3 _4823 = clamp(int3(floor(((_3585._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _4844 = ((((_4823.z * int(_340._m5._m3.y)) + _4823.y) * int(_340._m5._m3.x)) + _4823.x) * 2;
                    int _4850 = _4844 + 1;
                    float3 _17317;
                    float3 _17320;
                    _17320 = float3(0.0);
                    _17317 = float3(0.0);
                    float3 _17927;
                    float3 _17928;
                    for (int _17305 = 0; _17305 < _1392._m0[_4850]; _17320 = _17928, _17317 = _17927, _17305++)
                    {
                        int _4593 = _1392._m0[_4844] + _17305;
                        do
                        {
                            float3 _4887 = _2957._m1[_1409._m0[_4593]]._m0.xyz - _3585._m0;
                            float _4896 = fast::clamp(1.0 - (length(_4887) / _2957._m1[_1409._m0[_4593]]._m0.w), 0.0, 1.0);
                            if (_4896 <= 0.0)
                            {
                                _17928 = _17320;
                                _17927 = _17317;
                                break;
                            }
                            float3 _4910 = fast::normalize(_340._m2 * float4(_4887, 0.0)).xyz;
                            float _4925 = dot(_4910, _17302);
                            float _17775;
                            if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                            {
                                _17775 = abs(_4925);
                            }
                            else
                            {
                                _17775 = fast::max(0.0, _4925);
                            }
                            if ((_4896 * _17775) <= 0.0)
                            {
                                _17928 = _17320;
                                _17927 = _17317;
                                break;
                            }
                            float3 _4997 = (_2957._m1[_1409._m0[_4593]]._m1.xyz * _2957._m1[_1409._m0[_4593]]._m1.w) * _340._m13;
                            float3 _5010 = powr(fast::max(mix(float3(dot(_4997, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4997, float3(_340._m14)) * _4896, float3(0.0)), float3(2.2000000476837158203125));
                            float _17833;
                            do
                            {
                                if (_2957._m1[_1409._m0[_4593]]._m2.x < 0.0)
                                {
                                    _17833 = 1.0;
                                    break;
                                }
                                float2 _5073 = float2(int2(_2205.get_width(), _2205.get_height()));
                                float2 _5080 = _2957._m1[_1409._m0[_4593]]._m2 / _5073;
                                float3 _5090 = _3585._m0 - _2957._m1[_1409._m0[_4593]]._m0.xyz;
                                float _5102 = ((_2957._m1[_1409._m0[_4593]]._m0.w * 3.0) * (length(_5090) / _2957._m1[_1409._m0[_4593]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5124 = (_3585._m0 + ((_3585._m1 * _5102) * (1.0 - fast::max(dot(_3585._m1, fast::normalize(-_5090)), 0.0)))) - _2957._m1[_1409._m0[_4593]]._m0.xyz;
                                float _5130 = length(_5124) / _2957._m1[_1409._m0[_4593]]._m0.w;
                                float3 _5261 = abs(_5124);
                                float _5263 = _5261.x;
                                float _5265 = _5261.y;
                                bool _5266 = _5263 >= _5265;
                                bool _5274;
                                if (_5266)
                                {
                                    _5274 = _5263 >= _5261.z;
                                }
                                else
                                {
                                    _5274 = _5266;
                                }
                                int _17778;
                                if (_5274)
                                {
                                    _17778 = (_5124.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5300 = _5265 >= _5263;
                                    bool _5308;
                                    if (_5300)
                                    {
                                        _5308 = _5265 >= _5261.z;
                                    }
                                    else
                                    {
                                        _5308 = _5300;
                                    }
                                    int _17780;
                                    if (_5308)
                                    {
                                        _17780 = (_5124.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17780 = (_5124.z > 0.0) ? 4 : 5;
                                    }
                                    _17778 = _17780;
                                }
                                float3 _17783;
                                float3 _17788;
                                if (_17778 == 0)
                                {
                                    _17788 = float3(0.0, -1.0, 0.0);
                                    _17783 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17784;
                                    float3 _17789;
                                    if (_17778 == 1)
                                    {
                                        _17789 = float3(0.0, -1.0, 0.0);
                                        _17784 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17785;
                                        float3 _17790;
                                        if (_17778 == 2)
                                        {
                                            _17790 = float3(0.0, 0.0, 1.0);
                                            _17785 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5372 = _17778 == 3;
                                            float3 _17786;
                                            if (_5372)
                                            {
                                                _17786 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17786 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17778 == 4));
                                            }
                                            _17790 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5372));
                                            _17785 = _17786;
                                        }
                                        _17789 = _17790;
                                        _17784 = _17785;
                                    }
                                    _17788 = _17789;
                                    _17783 = _17784;
                                }
                                float2 _5142 = float2(0.5) / _5073;
                                float2 _5145 = _5080 + _5142;
                                float2 _5151 = (_5080 + float2(0.03125)) - _5142;
                                float _5158 = _4896 * fast::clamp(1.0 - (_3595 * 0.00048828125), 0.0, 1.0);
                                int _17793;
                                if (_5158 > 0.300000011920928955078125)
                                {
                                    _17793 = 1;
                                }
                                else
                                {
                                    _17793 = (_5158 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5171 = max(1, (_340._m18 / _17793));
                                float _17795;
                                _17795 = 0.0;
                                float _5245;
                                for (int _17794 = 0; _17794 < _5171; _17795 = _5245, _17794++)
                                {
                                    float3 _5217 = _5124 + (((_17783 * ((_4225 * _2472[_17794].x) - (_4223 * _2472[_17794].y))) - (_17788 * ((_4223 * _2472[_17794].x) + (_4225 * _2472[_17794].y)))) * _5102);
                                    float3 _5389 = abs(_5217);
                                    float _5391 = _5389.x;
                                    float _5393 = _5389.y;
                                    bool _5394 = _5391 >= _5393;
                                    bool _5402;
                                    if (_5394)
                                    {
                                        _5402 = _5391 >= _5389.z;
                                    }
                                    else
                                    {
                                        _5402 = _5394;
                                    }
                                    float _17796;
                                    float _17801;
                                    float _17806;
                                    int _17811;
                                    if (_5402)
                                    {
                                        bool _5408 = _5217.x > 0.0;
                                        float _17797;
                                        if (_5408)
                                        {
                                            _17797 = -_5217.z;
                                        }
                                        else
                                        {
                                            _17797 = _5217.z;
                                        }
                                        _17811 = _5408 ? 0 : 1;
                                        _17806 = _5391;
                                        _17801 = -_5217.y;
                                        _17796 = _17797;
                                    }
                                    else
                                    {
                                        bool _5428 = _5393 >= _5391;
                                        bool _5436;
                                        if (_5428)
                                        {
                                            _5436 = _5393 >= _5389.z;
                                        }
                                        else
                                        {
                                            _5436 = _5428;
                                        }
                                        float _17798;
                                        float _17803;
                                        float _17808;
                                        int _17813;
                                        if (_5436)
                                        {
                                            bool _5442 = _5217.y > 0.0;
                                            float _17804;
                                            if (_5442)
                                            {
                                                _17804 = _5217.z;
                                            }
                                            else
                                            {
                                                _17804 = -_5217.z;
                                            }
                                            _17813 = _5442 ? 2 : 3;
                                            _17808 = _5393;
                                            _17803 = _17804;
                                            _17798 = _5217.x;
                                        }
                                        else
                                        {
                                            bool _5460 = _5217.z > 0.0;
                                            float _17800;
                                            if (_5460)
                                            {
                                                _17800 = _5217.x;
                                            }
                                            else
                                            {
                                                _17800 = -_5217.x;
                                            }
                                            _17813 = _5460 ? 4 : 5;
                                            _17808 = _5389.z;
                                            _17803 = -_5217.y;
                                            _17798 = _17800;
                                        }
                                        _17811 = _17813;
                                        _17806 = _17808;
                                        _17801 = _17803;
                                        _17796 = _17798;
                                    }
                                    float2 _5485 = (float2(_17796, _17801) / float2(2.0 * _17806)) + float2(0.5);
                                    _5485.y = 1.0 - _5485.y;
                                    float3 _5241 = float3(fast::clamp(_5080 + (_5485 * float2(0.03125)), _5145, _5151), _5130);
                                    float _17816;
                                    do
                                    {
                                        if (_17811 == 0)
                                        {
                                            _17816 = _2205.sample_compare(_2205Smplr, _5241.xy, _5130);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17811 == 1)
                                            {
                                                _17816 = _2216.sample_compare(_2216Smplr, _5241.xy, _5130);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17811 == 2)
                                                {
                                                    _17816 = _2227.sample_compare(_2227Smplr, _5241.xy, _5130);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17811 == 3)
                                                    {
                                                        _17816 = _2238.sample_compare(_2238Smplr, _5241.xy, _5130);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17811 == 4)
                                                        {
                                                            _17816 = _2249.sample_compare(_2249Smplr, _5241.xy, _5130);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17816 = _2256.sample_compare(_2256Smplr, _5241.xy, _5130);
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
                                    _5245 = _17795 + _17816;
                                }
                                _17833 = _17795 / float(_5171);
                                break;
                            } while(false);
                            if (_17833 <= 0.0)
                            {
                                _17928 = _17320;
                                _17927 = _17317;
                                break;
                            }
                            float _5560 = fast::max(0.0, _4925);
                            float3 _5565 = fast::normalize(_4910 + _3590);
                            float _5578 = fast::max(0.0, dot(_3590, _17302));
                            float _5580 = _17301.w + 2.0;
                            float _5581 = 2.0 / _5580;
                            float _5587 = 1.0 - _5581;
                            float _5640 = 1.0 - fast::clamp(fast::max(0.0, dot(_5565, _3590)), 0.0, 1.0);
                            float _5643 = _5640 * _5640;
                            _17928 = _17320 + ((_5010 * _17775) * _17833);
                            _17927 = _17317 + (((_5010 * _17833) * (_15875.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4337, fast::max(_4339, _4341)), 0.0, 1.0)) - _15875.xyz) * ((_5643 * _5643) * _5640)))) * ((((_5580 * 0.5) * powr(fast::max(0.0, dot(_5565, _17302)), _17301.w)) * (0.5 / fast::max((_5578 * sqrt(((_5560 * _5560) * _5587) + _5581)) + (_5560 * sqrt(((_5578 * _5578) * _5587) + _5581)), 9.9999997473787516355514526367188e-05))) * _5560));
                            break;
                        } while(false);
                    }
                    _17319 = _17320;
                    _17316 = _17317;
                }
                else
                {
                    _17319 = float3(0.0);
                    _17316 = float3(0.0);
                }
                float3 _17315;
                float3 _17318;
                _17318 = _17319;
                _17315 = _17316;
                spvUnsafeArray<uint4, 4> _4561;
                float3 _18120;
                float3 _18121;
                for (int _17306 = 0; _17306 < _2987._m0; _17318 = _18121, _17315 = _18120, _17306++)
                {
                    _4561[0] = _2994._m0[0u];
                    _4561[1] = _2994._m0[1u];
                    _4561[2] = _2994._m0[2u];
                    _4561[3] = _2994._m0[3u];
                    if ((_4561[_17306 >> 7][(_17306 >> 5) & 3] & (1u << uint(_17306 & 31))) != 0u)
                    {
                        float3 _17747;
                        float3 _17748;
                        do
                        {
                            float3 _5709 = _2987._m1[_17306]._m0.xyz - _3585._m0;
                            float _5718 = fast::clamp(1.0 - (length(_5709) / _2987._m1[_17306]._m0.w), 0.0, 1.0);
                            if (_5718 <= 0.0)
                            {
                                _17748 = _17318;
                                _17747 = _17315;
                                break;
                            }
                            float3 _5732 = fast::normalize(_340._m2 * float4(_5709, 0.0)).xyz;
                            float _5747 = dot(_5732, _17302);
                            float _17595;
                            if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                            {
                                _17595 = abs(_5747);
                            }
                            else
                            {
                                _17595 = fast::max(0.0, _5747);
                            }
                            if ((_5718 * _17595) <= 0.0)
                            {
                                _17748 = _17318;
                                _17747 = _17315;
                                break;
                            }
                            float3 _5819 = (_2987._m1[_17306]._m1.xyz * _2987._m1[_17306]._m1.w) * _340._m13;
                            float3 _5832 = powr(fast::max(mix(float3(dot(_5819, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5819, float3(_340._m14)) * _5718, float3(0.0)), float3(2.2000000476837158203125));
                            float _17653;
                            do
                            {
                                if (_2987._m1[_17306]._m2.x < 0.0)
                                {
                                    _17653 = 1.0;
                                    break;
                                }
                                float2 _5895 = float2(int2(_2205.get_width(), _2205.get_height()));
                                float2 _5902 = _2987._m1[_17306]._m2 / _5895;
                                float3 _5912 = _3585._m0 - _2987._m1[_17306]._m0.xyz;
                                float _5924 = ((_2987._m1[_17306]._m0.w * 3.0) * (length(_5912) / _2987._m1[_17306]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5946 = (_3585._m0 + ((_3585._m1 * _5924) * (1.0 - fast::max(dot(_3585._m1, fast::normalize(-_5912)), 0.0)))) - _2987._m1[_17306]._m0.xyz;
                                float _5952 = length(_5946) / _2987._m1[_17306]._m0.w;
                                float3 _6083 = abs(_5946);
                                float _6085 = _6083.x;
                                float _6087 = _6083.y;
                                bool _6088 = _6085 >= _6087;
                                bool _6096;
                                if (_6088)
                                {
                                    _6096 = _6085 >= _6083.z;
                                }
                                else
                                {
                                    _6096 = _6088;
                                }
                                int _17598;
                                if (_6096)
                                {
                                    _17598 = (_5946.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6122 = _6087 >= _6085;
                                    bool _6130;
                                    if (_6122)
                                    {
                                        _6130 = _6087 >= _6083.z;
                                    }
                                    else
                                    {
                                        _6130 = _6122;
                                    }
                                    int _17600;
                                    if (_6130)
                                    {
                                        _17600 = (_5946.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17600 = (_5946.z > 0.0) ? 4 : 5;
                                    }
                                    _17598 = _17600;
                                }
                                float3 _17603;
                                float3 _17608;
                                if (_17598 == 0)
                                {
                                    _17608 = float3(0.0, -1.0, 0.0);
                                    _17603 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17604;
                                    float3 _17609;
                                    if (_17598 == 1)
                                    {
                                        _17609 = float3(0.0, -1.0, 0.0);
                                        _17604 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17605;
                                        float3 _17610;
                                        if (_17598 == 2)
                                        {
                                            _17610 = float3(0.0, 0.0, 1.0);
                                            _17605 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6194 = _17598 == 3;
                                            float3 _17606;
                                            if (_6194)
                                            {
                                                _17606 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17606 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17598 == 4));
                                            }
                                            _17610 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6194));
                                            _17605 = _17606;
                                        }
                                        _17609 = _17610;
                                        _17604 = _17605;
                                    }
                                    _17608 = _17609;
                                    _17603 = _17604;
                                }
                                float2 _5964 = float2(0.5) / _5895;
                                float2 _5967 = _5902 + _5964;
                                float2 _5973 = (_5902 + float2(0.03125)) - _5964;
                                float _5980 = _5718 * fast::clamp(1.0 - (_3595 * 0.00048828125), 0.0, 1.0);
                                int _17613;
                                if (_5980 > 0.300000011920928955078125)
                                {
                                    _17613 = 1;
                                }
                                else
                                {
                                    _17613 = (_5980 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5993 = max(1, (_340._m18 / _17613));
                                float _17615;
                                _17615 = 0.0;
                                float _6067;
                                for (int _17614 = 0; _17614 < _5993; _17615 = _6067, _17614++)
                                {
                                    float3 _6039 = _5946 + (((_17603 * ((_4225 * _2472[_17614].x) - (_4223 * _2472[_17614].y))) - (_17608 * ((_4223 * _2472[_17614].x) + (_4225 * _2472[_17614].y)))) * _5924);
                                    float3 _6211 = abs(_6039);
                                    float _6213 = _6211.x;
                                    float _6215 = _6211.y;
                                    bool _6216 = _6213 >= _6215;
                                    bool _6224;
                                    if (_6216)
                                    {
                                        _6224 = _6213 >= _6211.z;
                                    }
                                    else
                                    {
                                        _6224 = _6216;
                                    }
                                    float _17616;
                                    float _17621;
                                    float _17626;
                                    int _17631;
                                    if (_6224)
                                    {
                                        bool _6230 = _6039.x > 0.0;
                                        float _17617;
                                        if (_6230)
                                        {
                                            _17617 = -_6039.z;
                                        }
                                        else
                                        {
                                            _17617 = _6039.z;
                                        }
                                        _17631 = _6230 ? 0 : 1;
                                        _17626 = _6213;
                                        _17621 = -_6039.y;
                                        _17616 = _17617;
                                    }
                                    else
                                    {
                                        bool _6250 = _6215 >= _6213;
                                        bool _6258;
                                        if (_6250)
                                        {
                                            _6258 = _6215 >= _6211.z;
                                        }
                                        else
                                        {
                                            _6258 = _6250;
                                        }
                                        float _17618;
                                        float _17623;
                                        float _17628;
                                        int _17633;
                                        if (_6258)
                                        {
                                            bool _6264 = _6039.y > 0.0;
                                            float _17624;
                                            if (_6264)
                                            {
                                                _17624 = _6039.z;
                                            }
                                            else
                                            {
                                                _17624 = -_6039.z;
                                            }
                                            _17633 = _6264 ? 2 : 3;
                                            _17628 = _6215;
                                            _17623 = _17624;
                                            _17618 = _6039.x;
                                        }
                                        else
                                        {
                                            bool _6282 = _6039.z > 0.0;
                                            float _17620;
                                            if (_6282)
                                            {
                                                _17620 = _6039.x;
                                            }
                                            else
                                            {
                                                _17620 = -_6039.x;
                                            }
                                            _17633 = _6282 ? 4 : 5;
                                            _17628 = _6211.z;
                                            _17623 = -_6039.y;
                                            _17618 = _17620;
                                        }
                                        _17631 = _17633;
                                        _17626 = _17628;
                                        _17621 = _17623;
                                        _17616 = _17618;
                                    }
                                    float2 _6307 = (float2(_17616, _17621) / float2(2.0 * _17626)) + float2(0.5);
                                    _6307.y = 1.0 - _6307.y;
                                    float3 _6063 = float3(fast::clamp(_5902 + (_6307 * float2(0.03125)), _5967, _5973), _5952);
                                    float _17636;
                                    do
                                    {
                                        if (_17631 == 0)
                                        {
                                            _17636 = _2205.sample_compare(_2205Smplr, _6063.xy, _5952);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17631 == 1)
                                            {
                                                _17636 = _2216.sample_compare(_2216Smplr, _6063.xy, _5952);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17631 == 2)
                                                {
                                                    _17636 = _2227.sample_compare(_2227Smplr, _6063.xy, _5952);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17631 == 3)
                                                    {
                                                        _17636 = _2238.sample_compare(_2238Smplr, _6063.xy, _5952);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17631 == 4)
                                                        {
                                                            _17636 = _2249.sample_compare(_2249Smplr, _6063.xy, _5952);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17636 = _2256.sample_compare(_2256Smplr, _6063.xy, _5952);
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
                                    _6067 = _17615 + _17636;
                                }
                                _17653 = _17615 / float(_5993);
                                break;
                            } while(false);
                            if (_17653 <= 0.0)
                            {
                                _17748 = _17318;
                                _17747 = _17315;
                                break;
                            }
                            float _6382 = fast::max(0.0, _5747);
                            float3 _6387 = fast::normalize(_5732 + _3590);
                            float _6400 = fast::max(0.0, dot(_3590, _17302));
                            float _6402 = _17301.w + 2.0;
                            float _6403 = 2.0 / _6402;
                            float _6409 = 1.0 - _6403;
                            float _6462 = 1.0 - fast::clamp(fast::max(0.0, dot(_6387, _3590)), 0.0, 1.0);
                            float _6465 = _6462 * _6462;
                            _17748 = _17318 + ((_5832 * _17595) * _17653);
                            _17747 = _17315 + (((_5832 * _17653) * (_15875.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4337, fast::max(_4339, _4341)), 0.0, 1.0)) - _15875.xyz) * ((_6465 * _6465) * _6462)))) * ((((_6402 * 0.5) * powr(fast::max(0.0, dot(_6387, _17302)), _17301.w)) * (0.5 / fast::max((_6400 * sqrt(((_6382 * _6382) * _6409) + _6403)) + (_6382 * sqrt(((_6400 * _6400) * _6409) + _6403)), 9.9999997473787516355514526367188e-05))) * _6382));
                            break;
                        } while(false);
                        _18121 = _17748;
                        _18120 = _17747;
                    }
                    else
                    {
                        _18121 = _17318;
                        _18120 = _17315;
                    }
                }
                float3 _17369;
                do
                {
                    float4 _6581 = _1466.sample(_1466Smplr, _3585._m7);
                    float3 _6589 = ((_6581.xyz * 2.0) - float3(1.0)) * _340._m15;
                    float _6507 = length(_6589);
                    if (_6507 == 0.0)
                    {
                        _17369 = _17318;
                        break;
                    }
                    float _6533 = _6507 * ((dot(_3585._m3, fast::normalize(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz) * _6589)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6533 == 0.0)
                    {
                        _17369 = _17318;
                        break;
                    }
                    float3 _6549 = (_3585._m0 * 0.0500000007450580596923828125) + float3(float(_340._m11) * 0.0005000000237487256526947021484375);
                    float3 _6604 = floor(_6549);
                    float3 _6607 = _6549 - _6604;
                    float3 _6615 = (_6607 * _6607) * (float3(3.0) - (_6607 * 2.0));
                    float3 _6689 = fract(_6604 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6698 = _6689 + float3(dot(_6689, _6689.yxz + float3(19.1900005340576171875)));
                    float _6700 = _6698.x;
                    float _6702 = _6698.y;
                    float _6705 = _6698.z;
                    float3 _6732 = fract((_6604 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6741 = _6732 + float3(dot(_6732, _6732.yxz + float3(19.1900005340576171875)));
                    float _6743 = _6741.x;
                    float _6745 = _6741.y;
                    float _6748 = _6741.z;
                    float _6629 = _6615.x;
                    float3 _6775 = fract((_6604 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6784 = _6775 + float3(dot(_6775, _6775.yxz + float3(19.1900005340576171875)));
                    float _6786 = _6784.x;
                    float _6788 = _6784.y;
                    float _6791 = _6784.z;
                    float3 _6818 = fract((_6604 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6827 = _6818 + float3(dot(_6818, _6818.yxz + float3(19.1900005340576171875)));
                    float _6829 = _6827.x;
                    float _6831 = _6827.y;
                    float _6834 = _6827.z;
                    float _6647 = _6615.z;
                    float3 _6861 = fract((_6604 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6870 = _6861 + float3(dot(_6861, _6861.yxz + float3(19.1900005340576171875)));
                    float _6872 = _6870.x;
                    float _6874 = _6870.y;
                    float _6877 = _6870.z;
                    float3 _6904 = fract((_6604 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6913 = _6904 + float3(dot(_6904, _6904.yxz + float3(19.1900005340576171875)));
                    float _6915 = _6913.x;
                    float _6917 = _6913.y;
                    float _6920 = _6913.z;
                    float3 _6947 = fract((_6604 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6956 = _6947 + float3(dot(_6947, _6947.yxz + float3(19.1900005340576171875)));
                    float _6958 = _6956.x;
                    float _6960 = _6956.y;
                    float _6963 = _6956.z;
                    float3 _6990 = fract((_6604 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6999 = _6990 + float3(dot(_6990, _6990.yxz + float3(19.1900005340576171875)));
                    float _7001 = _6999.x;
                    float _7003 = _6999.y;
                    float _7006 = _6999.z;
                    float _6684 = mix(mix(mix(dot(_6607, float3(-1.0) + (fract(float3((_6700 + _6702) * _6705, (_6700 + _6705) * _6702, (_6702 + _6705) * _6700)) * 2.0)), dot(_6607 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6743 + _6745) * _6748, (_6743 + _6748) * _6745, (_6745 + _6748) * _6743)) * 2.0)), _6629), mix(dot(_6607 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6786 + _6788) * _6791, (_6786 + _6791) * _6788, (_6788 + _6791) * _6786)) * 2.0)), dot(_6607 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6829 + _6831) * _6834, (_6829 + _6834) * _6831, (_6831 + _6834) * _6829)) * 2.0)), _6629), _6647), mix(mix(dot(_6607 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6872 + _6874) * _6877, (_6872 + _6877) * _6874, (_6874 + _6877) * _6872)) * 2.0)), dot(_6607 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6915 + _6917) * _6920, (_6915 + _6920) * _6917, (_6917 + _6920) * _6915)) * 2.0)), _6629), mix(dot(_6607 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6958 + _6960) * _6963, (_6958 + _6963) * _6960, (_6960 + _6963) * _6958)) * 2.0)), dot(_6607 - float3(1.0), float3(-1.0) + (fract(float3((_7001 + _7003) * _7006, (_7001 + _7006) * _7003, (_7003 + _7006) * _7001)) * 2.0)), _6629), _6647), _6615.y);
                    _17369 = _17318 + fast::max(float3(0.0), ((_4718 + _17318) * _6533) * fast::clamp(powr(1.019999980926513671875 - abs(_6684), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7051 = (_1063._m7 & 112) != int(0u);
                bool _7055 = (_1063._m7 & 8) != int(0u);
                bool _7058 = _1063._m13 != 0;
                float3 _17371;
                float3 _17372;
                _17372 = _17369;
                _17371 = _17315;
                float3 _18134;
                float3 _18135;
                float _18280;
                float _17510;
                for (int _17370 = 0; _17370 < _340._m27; _17510 = _18280, _17372 = _18135, _17371 = _18134, _17370++)
                {
                    float3 _7078 = fast::normalize(_340._m2 * float4(_340._m29[_17370]._m0.xyz, 0.0)).xyz;
                    float _7082 = dot(_7078, _17302);
                    float _17478;
                    if ((_7051 || _7055) || _7058)
                    {
                        _17478 = abs(_7082);
                    }
                    else
                    {
                        _17478 = fast::max(0.0, _7082);
                    }
                    if (_17478 <= 0.0)
                    {
                        _18280 = _17510;
                        _18135 = _17372;
                        _18134 = _17371;
                        continue;
                    }
                    float _17524;
                    if (_340._m29[_17370]._m5 > 0.0)
                    {
                        float _7197 = mix(1.0, _1660.sample(_1660Smplr, (((_3585._m0.xy + (_340._m41.xy * (_340._m41.z - _3585._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_17370]._m5 * fast::clamp(1.0 - ((_3585._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                        if (_7197 <= 0.0)
                        {
                            _18280 = _17510;
                            _18135 = _17372;
                            _18134 = _17371;
                            continue;
                        }
                        _17524 = _7197;
                    }
                    else
                    {
                        _17524 = 1.0;
                    }
                    float _17505;
                    do
                    {
                        if (_340._m29[_17370]._m3 == 0)
                        {
                            _17505 = 1.0;
                            break;
                        }
                        float2 _7249 = float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy);
                        bool _17497;
                        float _17506;
                        int _17481 = 0;
                        for (;;)
                        {
                            if (_17481 < _340._m29[_17370]._m3)
                            {
                                int _7332 = _17481 / 4;
                                int _7334 = spvSMod(_17481, 4);
                                float4 _7350 = _340._m29[_17370]._m7[_17481] * float4(_3585._m0 + (_4663 * _340._m29[_17370]._m2[_7332][_7334]), 1.0);
                                float _7353 = _7350.x * 0.5;
                                float _7354 = _7353 + 0.5;
                                float _7357 = _7350.y * 0.5;
                                float _7358 = 0.5 - _7357;
                                float _7360 = _7350.z;
                                float3 _7361 = float3(_7354, _7358, _7360);
                                float _7377 = _7249.x * 2.0;
                                float _7378 = fast::min(fast::min(_7354, _7358), fast::min(0.5 - _7353, _7357 + 0.5)) - _7377;
                                if ((isunordered(_7378, 0.0) || _7378 < 0.0))
                                {
                                    _17481++;
                                    continue;
                                }
                                float _7426 = float(_340._m29[_17370]._m4 + _17481);
                                int _17482;
                                float _17483;
                                _17483 = 0.0;
                                _17482 = -1;
                                float _17504;
                                for (; _17482 <= 1; _17483 = _17504, _17482++)
                                {
                                    _17504 = _17483;
                                    for (int _17502 = -1; _17502 <= 1; )
                                    {
                                        float4 _7453 = float4(_7361.xy + (float2(float(_17482), float(_17502)) * _7249), _7426, _7360);
                                        _17504 += _1775.sample_compare(_1775Smplr, _7453.xy, uint(rint(_7453.z)), _7360);
                                        _17502++;
                                        continue;
                                    }
                                }
                                float _7467 = _17483 * 0.111111111938953399658203125;
                                int _7398 = _17481 + 1;
                                bool _7404 = _340._m29[_17370]._m6 > 0.0;
                                float _17484;
                                if ((_7398 == _340._m29[_17370]._m3) && _7404)
                                {
                                    _17484 = mix(1.0, _7467, fast::clamp(_7378 / _340._m29[_17370]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17484 = _7467;
                                }
                                float _7274 = _7378 * 10.0;
                                bool _7276 = _7274 < 1.0;
                                bool _7283;
                                if (_7276)
                                {
                                    _7283 = _7398 < _340._m29[_17370]._m3;
                                }
                                else
                                {
                                    _7283 = _7276;
                                }
                                float _17494;
                                if (_7283)
                                {
                                    float4 _7492 = _340._m29[_17370]._m7[_7398] * float4(_3585._m0 + (_4663 * _340._m29[_17370]._m2[_7398 / 4][spvSMod(_7398, 4)]), 1.0);
                                    float _7495 = _7492.x * 0.5;
                                    float _7496 = _7495 + 0.5;
                                    float _7499 = _7492.y * 0.5;
                                    float _7500 = 0.5 - _7499;
                                    float _7502 = _7492.z;
                                    float3 _7503 = float3(_7496, _7500, _7502);
                                    float _7520 = fast::min(fast::min(_7496, _7500), fast::min(0.5 - _7495, _7499 + 0.5)) - _7377;
                                    float _17495;
                                    if (_7520 >= 0.0)
                                    {
                                        float _7568 = float(_340._m29[_17370]._m4 + _7398);
                                        int _17489;
                                        float _17490;
                                        _17490 = 0.0;
                                        _17489 = -1;
                                        float _17501;
                                        for (; _17489 <= 1; _17490 = _17501, _17489++)
                                        {
                                            _17501 = _17490;
                                            for (int _17499 = -1; _17499 <= 1; )
                                            {
                                                float4 _7595 = float4(_7503.xy + (float2(float(_17489), float(_17499)) * _7249), _7568, _7502);
                                                _17501 += _1775.sample_compare(_1775Smplr, _7595.xy, uint(rint(_7595.z)), _7502);
                                                _17499++;
                                                continue;
                                            }
                                        }
                                        float _7609 = _17490 * 0.111111111938953399658203125;
                                        float _17491;
                                        if (((_17481 + 2) == _340._m29[_17370]._m3) && _7404)
                                        {
                                            _17491 = mix(1.0, _7609, fast::clamp(_7520 / _340._m29[_17370]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17491 = _7609;
                                        }
                                        _17495 = mix(_17491, _17484, _7274);
                                    }
                                    else
                                    {
                                        float _17496;
                                        if (_7404)
                                        {
                                            _17496 = mix(1.0, _17484, _7274);
                                        }
                                        else
                                        {
                                            _17496 = _17484;
                                        }
                                        _17495 = _17496;
                                    }
                                    _17494 = _17495;
                                }
                                else
                                {
                                    _17494 = _17484;
                                }
                                _17506 = _17494;
                                _17497 = true;
                                break;
                            }
                            else
                            {
                                _17506 = _17510;
                                _17497 = false;
                                break;
                            }
                        }
                        if (_17497)
                        {
                            _17505 = _17506;
                            break;
                        }
                        _17505 = 1.0;
                        break;
                    } while(false);
                    float _7124 = _17524 * _17505;
                    if (_7124 <= 0.0)
                    {
                        _18280 = _17505;
                        _18135 = _17372;
                        _18134 = _17371;
                        continue;
                    }
                    float3 _7629 = (_340._m29[_17370]._m1.xyz * _340._m29[_17370]._m1.w) * _340._m13;
                    float3 _7642 = powr(fast::max(mix(float3(dot(_7629, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7629, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7661 = fast::max(0.0, _7082);
                    float3 _7666 = fast::normalize(_7078 + _3590);
                    float _7679 = fast::max(0.0, dot(_3590, _17302));
                    float _7681 = _17301.w + 2.0;
                    float _7682 = 2.0 / _7681;
                    float _7688 = 1.0 - _7682;
                    float _7741 = 1.0 - fast::clamp(fast::max(0.0, dot(_7666, _3590)), 0.0, 1.0);
                    float _7744 = _7741 * _7741;
                    _18280 = _17505;
                    _18135 = _17372 + ((_7642 * _17478) * _7124);
                    _18134 = _17371 + (((_7642 * _7124) * (_15875.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4337, fast::max(_4339, _4341)), 0.0, 1.0)) - _15875.xyz) * ((_7744 * _7744) * _7741)))) * ((((_7681 * 0.5) * powr(fast::max(0.0, dot(_7666, _17302)), _17301.w)) * (0.5 / fast::max((_7679 * sqrt(((_7661 * _7661) * _7688) + _7682)) + (_7661 * sqrt(((_7679 * _7679) * _7688) + _7682)), 9.9999997473787516355514526367188e-05))) * _7661));
                }
                _17398 = _17302;
                _17394 = _15875;
                _17379 = _17371;
                _17374 = _17372;
                _17373 = _4718;
            }
            else
            {
                _17398 = _16475;
                _17394 = _16500;
                _17379 = float3(0.0);
                _17374 = float3(0.0);
                _17373 = float3(0.0);
            }
            float3 _17388;
            float3 _17389;
            float3 _17390;
            if (_4211 > 0.0)
            {
                float3 _4249 = float3(_4211);
                bool _7792;
                if (_3605)
                {
                    _7792 = (_1063._m7 & 120) == 0;
                }
                else
                {
                    _7792 = _3605;
                }
                float3 _7795 = fast::normalize(_3585._m1);
                float3 _17376;
                _17376 = float3(0.0);
                float3 _18136;
                for (int _17375 = 0; _17375 < _340._m27; _17376 = _18136, _17375++)
                {
                    float _7808 = dot(_340._m29[_17375]._m0.xyz, _7795);
                    float _17456;
                    if (_7792)
                    {
                        _17456 = fast::max(0.0, _7808);
                    }
                    else
                    {
                        _17456 = abs(_7808);
                    }
                    if (_17456 <= 0.0)
                    {
                        _18136 = _17376;
                        continue;
                    }
                    float _17458;
                    if (_340._m29[_17375]._m5 > 0.0)
                    {
                        _17458 = mix(1.0, _1660.sample(_1660Smplr, (((_3585._m0.xy + (_340._m41.xy * (_340._m41.z - _3585._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_17375]._m5 * fast::clamp(1.0 - ((_3585._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17458 = 1.0;
                    }
                    float _17471;
                    if (_17458 > 0.0)
                    {
                        float _17461;
                        do
                        {
                            int _7924 = _340._m29[_17375]._m3 - 1;
                            if (_7924 < 0)
                            {
                                _17461 = 1.0;
                                break;
                            }
                            float4 _8005 = _340._m29[_17375]._m7[_7924] * float4(_3585._m0 + (_7795 * _340._m29[_17375]._m2[_7924 / 4][spvSMod(_7924, 4)]), 1.0);
                            float _8008 = _8005.x * 0.5;
                            float _8009 = _8008 + 0.5;
                            float _8012 = _8005.y * 0.5;
                            float _8013 = 0.5 - _8012;
                            float _8015 = _8005.z;
                            float _8033 = fast::min(fast::min(_8009, _8013), fast::min(0.5 - _8008, _8012 + 0.5)) - ((float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8033, 0.0) || _8033 < 0.0))
                            {
                                _17461 = 1.0;
                                break;
                            }
                            float4 _7960 = float4(_8009, _8013, float(_340._m29[_17375]._m4 + _7924), _8015);
                            float _7962 = _1775.sample_compare(_1775Smplr, _7960.xy, uint(rint(_7960.z)), _8015);
                            float _17460;
                            if (_340._m29[_17375]._m6 > 0.0)
                            {
                                _17460 = mix(1.0, _7962, fast::clamp(_8033 / _340._m29[_17375]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17460 = _7962;
                            }
                            _17461 = _17460;
                            break;
                        } while(false);
                        _17471 = _17458 * _17461;
                    }
                    else
                    {
                        _17471 = _17458;
                    }
                    float3 _8055 = (_340._m29[_17375]._m1.xyz * _340._m29[_17375]._m1.w) * _340._m13;
                    _18136 = _17376 + ((powr(fast::max(mix(float3(dot(_8055, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8055, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17456) * _17471);
                }
                _17390 = mix(_17373, _3585._m9, _4249);
                _17389 = mix(_17374, _3585._m10 + _17376, _4249);
                _17388 = _17379 * (1.0 - _4211);
            }
            else
            {
                _17390 = _17373;
                _17389 = _17374;
                _17388 = _17379;
            }
            float _4189 = 1.0 - (in.m_3524 * _340._m16);
            float4 _3741 = out.m_3579;
            float3 _8089 = powr(fast::max((powr(fast::max(_3741.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17390 * _4189) + _17389)) + _17388, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3579.x = _8089.x;
            out.m_3579.y = _8089.y;
            out.m_3579.z = _8089.z;
            if ((_1063._m7 & 65536) != int(0u))
            {
                float4 _8094 = _1481.sample(_1481Smplr, _3585._m7);
                float3 _17441;
                do
                {
                    float _8123 = 1.0 - _4211;
                    if (_8123 <= 0.0)
                    {
                        _17441 = out.m_3579.xyz;
                        break;
                    }
                    float3 _8134 = float3(_3585._m6, 2.0);
                    float4 _8135 = _1038.sample(_1038Smplr, _8134.xy, uint(rint(_8134.z)));
                    float3x3 _8147 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz));
                    float3 _8154 = _8147 * reflect(-_3590, _17398);
                    float _8222 = _8154.z;
                    float _8248 = fast::max(dot(_8154, _340._m31.xyz), 0.0);
                    float _8252 = 1.0 - abs(_8222);
                    float _17438;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _17438 = 0.0;
                            break;
                        }
                        float3 _8307 = fast::normalize(_8154);
                        float _8309 = _8307.z;
                        float _17437;
                        if (_8309 > 0.0)
                        {
                            float3 _8373 = -(_8147 * _340._m2[3].xyz);
                            float _8313 = _8373.z;
                            _17437 = fast::clamp((fast::max(_340._m35 - _8313, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_8313, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_8309 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17437 = 1.0;
                        }
                        _17438 = ((_340._m6.w * _340._m34) * (1.0 - smoothstep(0.0, _340._m7.z, _8309))) * mix(_17437, 1.0, _340._m36);
                        break;
                    } while(false);
                    float3 _17440;
                    _17440 = float3(0.0);
                    for (int _17439 = 0; _17439 < _340._m27; )
                    {
                        float3 _8437 = (_340._m29[_17439]._m1.xyz * _340._m29[_17439]._m1.w) * _340._m13;
                        _17440 += (powr(fast::max(mix(float3(dot(_8437, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8437, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_17439]._m0.z, 0.0));
                        _17439++;
                        continue;
                    }
                    float3 _8171 = mix(_17440 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_933.sample(_933Smplr, float3(-_8154.x, _8154.y, _8222), level(fast::clamp(7.0 - log2(_17394.w + 1.0), 0.0, 6.0))).xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_8248 * _8248) * _8248) * _8248) * _8252) * _8252) + (0.5 * powr(_8248, 64.0)))), _340._m6.xyz, float3(fast::max(_17438, _340._m6.w * _340._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8222)));
                    float _8458 = 1.0 - fast::clamp(dot(_17398, _3590), 0.0, 1.0);
                    float _8461 = _8458 * _8458;
                    _17441 = powr(fast::max(powr(fast::max(out.m_3579.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((((_17394.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17394.x, fast::max(_17394.y, _17394.z)), 0.0, 1.0)) - _17394.xyz) * ((_8461 * _8461) * _8458))) * mix(float3(dot(_8171, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8171, float3(0.1500000059604644775390625))) * powr(_8135.w, 4.0)) * _8094.y) * _4189) * _8123), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3579.x = _17441.x;
                out.m_3579.y = _17441.y;
                out.m_3579.z = _17441.z;
            }
            float4 _3780 = out.m_3579;
            float _8502 = _340._m6.w * _340._m34;
            float3 _8576 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
            float3 _8577 = -_8576;
            float _8529 = _8577.z;
            float _8533 = fast::min(_8529, _3585._m0.z);
            float _8537 = fast::max(_8529, _3585._m0.z);
            float _8540 = _8537 - _8533;
            float _17447;
            if (_8540 > 1.0)
            {
                _17447 = ((fast::min(_8537, _340._m35) - fast::min(_8533, _340._m35)) + (_340._m37 * (exp((-fast::max(fast::max(_8533, _340._m35) - _340._m35, 0.0)) / _340._m37) - exp((-fast::max(fast::max(_8537, _340._m35) - _340._m35, 0.0)) / _340._m37)))) / _8540;
            }
            else
            {
                _17447 = exp((-fast::max((0.5 * (_8533 + _8537)) - _340._m35, 0.0)) / _340._m37);
            }
            float3 _3793 = mix(_3780.xyz, _340._m6.xyz, float3(_8502 * smoothstep(_340._m7.x, fast::max(_340._m7.y, _340._m7.x + 1.0), _3595 * mix(_17447, 1.0, _340._m36))));
            out.m_3579.x = _3793.x;
            out.m_3579.y = _3793.y;
            out.m_3579.z = _3793.z;
            float _17452;
            do
            {
                if (_340._m6.w <= 0.0)
                {
                    _17452 = 0.0;
                    break;
                }
                float _17448;
                do
                {
                    if (_340._m28.y <= 0.0)
                    {
                        _17448 = 0.0;
                        break;
                    }
                    _17448 = smoothstep(_340._m28.x, fast::max(_340._m28.y, _340._m28.x + 1.0), distance(_8577, _3585._m0));
                    break;
                } while(false);
                float _17451;
                do
                {
                    if (_340._m7.w <= 0.0)
                    {
                        _17451 = 0.0;
                        break;
                    }
                    float _17450;
                    _17450 = 0.0;
                    for (int _17449 = 0; _17449 < 16; )
                    {
                        float2 _8744 = mix(_8577.xy, _3585._m0.xy, float2((float(_17449) + 0.5) * 0.0625));
                        float2 _8755 = fast::min(_8744 - _340._m8.xy, _340._m8.zw - _8744);
                        _17450 += (1.0 - smoothstep(0.0, _340._m7.w, fast::min(_8755.x, _8755.y)));
                        _17449++;
                        continue;
                    }
                    _17451 = 1.0 - exp(-(((_17450 * 0.375) * distance(_8577.xy, _3585._m0.xy)) / _340._m7.w));
                    break;
                } while(false);
                _17452 = _340._m6.w * fast::max(_17448, _17451);
                break;
            } while(false);
            if (_17452 > 0.0)
            {
                float4 _3809 = out.m_3579;
                float3 _8795 = fast::normalize(_3585._m0 + _8576);
                float4 _8829 = _933.sample(_933Smplr, float3(-_8795.x, _8795.yz));
                float _8852 = fast::max(dot(_8795, _340._m31.xyz), 0.0);
                float _8856 = 1.0 - abs(_8795.z);
                float _17454;
                do
                {
                    if (_340._m7.z <= 0.0)
                    {
                        _17454 = 0.0;
                        break;
                    }
                    float3 _8911 = fast::normalize(_8795);
                    float _8913 = _8911.z;
                    float _17453;
                    if (_8913 > 0.0)
                    {
                        _17453 = fast::clamp((fast::max(_340._m35 - _8529, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_8529, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_8913 * _340._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17453 = 1.0;
                    }
                    _17454 = (_8502 * (1.0 - smoothstep(0.0, _340._m7.z, _8913))) * mix(_17453, 1.0, _340._m36);
                    break;
                } while(false);
                float3 _3817 = mix(_3809.xyz, mix((_8829.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_8852 * _8852) * _8852) * _8852) * _8856) * _8856) + (0.5 * powr(_8852, 64.0)))), _340._m6.xyz, float3(fast::max(_17454, _340._m6.w * _340._m30.w))), float3(_17452));
                out.m_3579.x = _3817.x;
                out.m_3579.y = _3817.y;
                out.m_3579.z = _3817.z;
            }
        }
        else
        {
            float4 _16448;
            if ((_1063._m13 & 33554432) == 33554432)
            {
                float3 _9043 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
                float3 _9044 = -_9043;
                float3 _8999 = fast::normalize(_3585._m0 + _9043);
                float3 _9004 = faceforward(fast::normalize(_3585._m1), _8999, _3585._m1);
                float _9009 = fast::clamp(1.0 + dot(_9004, _8999), 0.0, 1.0);
                float3 _9012 = reflect(_8999, _9004);
                float4 _9060 = _933.sample(_933Smplr, float3(-_9012.x, _9012.yz));
                float _9083 = fast::max(dot(_9012, _340._m31.xyz), 0.0);
                float _9087 = 1.0 - abs(_9012.z);
                float _16447;
                do
                {
                    if (_340._m7.z <= 0.0)
                    {
                        _16447 = 0.0;
                        break;
                    }
                    float3 _9142 = fast::normalize(_9012);
                    float _9144 = _9142.z;
                    float _16446;
                    if (_9144 > 0.0)
                    {
                        float _9148 = _9044.z;
                        _16446 = fast::clamp((fast::max(_340._m35 - _9148, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_9148, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_9144 * _340._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16446 = 1.0;
                    }
                    _16447 = ((_340._m6.w * _340._m34) * (1.0 - smoothstep(0.0, _340._m7.z, _9144))) * mix(_16446, 1.0, _340._m36);
                    break;
                } while(false);
                float3 _9071 = mix((_9060.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_9083 * _9083) * _9083) * _9083) * _9087) * _9087) + (0.5 * powr(_9083, 64.0)))), _340._m6.xyz, float3(fast::max(_16447, _340._m6.w * _340._m30.w)));
                _16448 = float4(_9071, mix(0.07999999821186065673828125, 1.0, (((_9009 * _9009) * _9009) * _9009) * _9009)) * _3585._m8;
            }
            else
            {
                float4 _16445;
                do
                {
                    if ((_1063._m13 & 2048) == 2048)
                    {
                        _16445 = mix(_1179.sample(_1179Smplr, _3585._m6), _1183.sample(_1183Smplr, _3585._m6), float4(_1063._m20));
                        break;
                    }
                    _16445 = _1179.sample(_1179Smplr, _3585._m6);
                    break;
                } while(false);
                _16448 = _16445 * _3585._m8;
            }
            float4 _16451;
            if (_340._m26 == 2)
            {
                float3 _16449;
                do
                {
                    int3 _9306 = clamp(int3(floor(((_3585._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _9333 = (((((_9306.z * int(_340._m5._m3.y)) + _9306.y) * int(_340._m5._m3.x)) + _9306.x) * 2) + 1;
                    if (_1392._m0[_9333] < 3)
                    {
                        _16449 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1392._m0[_9333] < 6)
                        {
                            _16449 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1392._m0[_9333] < 9)
                            {
                                _16449 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16449 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9255 = _16449 * (0.5 + dot(_16448.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16150 = _16448;
                _16150.x = _9255.x;
                _16150.y = _9255.y;
                _16150.z = _9255.z;
                _16451 = _16150;
            }
            else
            {
                _16451 = _16448;
            }
            out.m_3579 = _16451;
            if ((_1063._m13 & 65536) == 65536)
            {
                float _9370 = fast::clamp((_3595 - _340._m17) * 0.0078125, 0.0, 1.0);
                float3 _16643;
                float3 _16644;
                float3 _16649;
                if (_9370 < 1.0)
                {
                    float4 _16571;
                    float3 _16572;
                    if ((_1063._m13 & 131072) == 131072)
                    {
                        float _9447 = powr(1.0 + _1063._m10, 4.0);
                        _16572 = fast::normalize(_3585._m3);
                        _16571 = float4(_16451.xyz * powr(8.0 / (_9447 + 2.0), 0.4545454680919647216796875), _9447);
                    }
                    else
                    {
                        float3 _9509 = float3(_3585._m6, 1.0);
                        float3 _9520 = float3(_1063._m9, _1063._m9, 1.0);
                        float3 _9547 = float3(_3585._m6, 2.0);
                        float4 _9548 = _1038.sample(_1038Smplr, _9547.xy, uint(rint(_9547.z)));
                        float2 _9557;
                        _9557.x = _1038.calculate_clamped_lod(_1038Smplr, _3585._m6);
                        _9557.y = _1038.calculate_unclamped_lod(_1038Smplr, _3585._m6);
                        float3 _9568 = (_1038.sample(_1038Smplr, _9509.xy, uint(rint(_9509.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9580 = (_1038.sample(_1038Smplr, _9509.xy, uint(rint(_9509.z)), level(fast::max(1.0, _9557.x))).xyz * 2.0) - float3(1.0);
                        float _9618 = length(_9568);
                        float _9624 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9557.x, 0.0, 1.0);
                        float _9641 = length(_9580);
                        float _9597 = powr(1.0 + (_1063._m10 * _9548.w), 4.0);
                        _16572 = fast::normalize(float3x3(_3585._m4, _3585._m5, _3585._m3) * (((_1038.sample(_1038Smplr, _9509.xy, uint(rint(_9509.z))).xyz * 2.0) - float3(1.0)) * _9520));
                        _16571 = float4(_9548.xyz, _9597 * fast::min(1.0 / (1.0 + (_9597 * ((1.0 / fast::clamp(length((_9568 * (fast::min(_9618 + _9624, fast::max(_9618, 1.0)) / _9618)) * _9520), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9597 * ((1.0 / fast::clamp(length((_9580 * (fast::min(_9641 + _9624, fast::max(_9641, 1.0)) / _9641)) * _9520), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9699 = powr(fast::max(_16571.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9496 = _9699.x;
                    float4 _16157;
                    _16157.x = _9496;
                    float _9498 = _9699.y;
                    _16157.y = _9498;
                    float _9500 = _9699.z;
                    _16157.z = _9500;
                    float _9707 = fract(sin(dot(_3585._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9382 = sin(_9707);
                    float _9384 = cos(_9707);
                    float3 _9822 = fast::normalize(_3585._m1);
                    float _9843 = 0.5 * _9822.z;
                    float4 _9882 = _1481.sample(_1481Smplr, _3585._m7);
                    float4 _9888 = _1481.sample(_1481Smplr, _3585._m7);
                    float _9854 = fast::max(0.25, _9882.y) * (1.0 - (_9888.x * _340._m16));
                    float3 _16574;
                    _16574 = float3(0.0);
                    for (int _16573 = 0; _16573 < _340._m27; )
                    {
                        float3 _9941 = (_340._m29[_16573]._m1.xyz * _340._m29[_16573]._m1.w) * _340._m13;
                        _16574 += (powr(fast::max(mix(float3(dot(_9941, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9941, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_16573]._m0.z, 0.0));
                        _16573++;
                        continue;
                    }
                    float3 _9877 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _9822, level(6.0)).xyz, float3(2.0)) * float3(_340._m12)) * _9854, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9843)) + (((_16574 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9854), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9843));
                    float3 _16586;
                    float3 _16589;
                    if (_340._m23 == 0)
                    {
                        int3 _9982 = clamp(int3(floor(((_3585._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                        int _10003 = ((((_9982.z * int(_340._m5._m3.y)) + _9982.y) * int(_340._m5._m3.x)) + _9982.x) * 2;
                        int _10009 = _10003 + 1;
                        float3 _16587;
                        float3 _16590;
                        _16590 = float3(0.0);
                        _16587 = float3(0.0);
                        float3 _17208;
                        float3 _17209;
                        for (int _16575 = 0; _16575 < _1392._m0[_10009]; _16590 = _17209, _16587 = _17208, _16575++)
                        {
                            int _9752 = _1392._m0[_10003] + _16575;
                            do
                            {
                                float3 _10046 = _2957._m1[_1409._m0[_9752]]._m0.xyz - _3585._m0;
                                float _10055 = fast::clamp(1.0 - (length(_10046) / _2957._m1[_1409._m0[_9752]]._m0.w), 0.0, 1.0);
                                if (_10055 <= 0.0)
                                {
                                    _17209 = _16590;
                                    _17208 = _16587;
                                    break;
                                }
                                float3 _10069 = fast::normalize(_340._m2 * float4(_10046, 0.0)).xyz;
                                float _10084 = dot(_10069, _16572);
                                float _17056;
                                if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                                {
                                    _17056 = abs(_10084);
                                }
                                else
                                {
                                    _17056 = fast::max(0.0, _10084);
                                }
                                if ((_10055 * _17056) <= 0.0)
                                {
                                    _17209 = _16590;
                                    _17208 = _16587;
                                    break;
                                }
                                float3 _10156 = (_2957._m1[_1409._m0[_9752]]._m1.xyz * _2957._m1[_1409._m0[_9752]]._m1.w) * _340._m13;
                                float3 _10169 = powr(fast::max(mix(float3(dot(_10156, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10156, float3(_340._m14)) * _10055, float3(0.0)), float3(2.2000000476837158203125));
                                float _17114;
                                do
                                {
                                    if (_2957._m1[_1409._m0[_9752]]._m2.x < 0.0)
                                    {
                                        _17114 = 1.0;
                                        break;
                                    }
                                    float2 _10232 = float2(int2(_2205.get_width(), _2205.get_height()));
                                    float2 _10239 = _2957._m1[_1409._m0[_9752]]._m2 / _10232;
                                    float3 _10249 = _3585._m0 - _2957._m1[_1409._m0[_9752]]._m0.xyz;
                                    float _10261 = ((_2957._m1[_1409._m0[_9752]]._m0.w * 3.0) * (length(_10249) / _2957._m1[_1409._m0[_9752]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10283 = (_3585._m0 + ((_3585._m1 * _10261) * (1.0 - fast::max(dot(_3585._m1, fast::normalize(-_10249)), 0.0)))) - _2957._m1[_1409._m0[_9752]]._m0.xyz;
                                    float _10289 = length(_10283) / _2957._m1[_1409._m0[_9752]]._m0.w;
                                    float3 _10420 = abs(_10283);
                                    float _10422 = _10420.x;
                                    float _10424 = _10420.y;
                                    bool _10425 = _10422 >= _10424;
                                    bool _10433;
                                    if (_10425)
                                    {
                                        _10433 = _10422 >= _10420.z;
                                    }
                                    else
                                    {
                                        _10433 = _10425;
                                    }
                                    int _17059;
                                    if (_10433)
                                    {
                                        _17059 = (_10283.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10459 = _10424 >= _10422;
                                        bool _10467;
                                        if (_10459)
                                        {
                                            _10467 = _10424 >= _10420.z;
                                        }
                                        else
                                        {
                                            _10467 = _10459;
                                        }
                                        int _17061;
                                        if (_10467)
                                        {
                                            _17061 = (_10283.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17061 = (_10283.z > 0.0) ? 4 : 5;
                                        }
                                        _17059 = _17061;
                                    }
                                    float3 _17064;
                                    float3 _17069;
                                    if (_17059 == 0)
                                    {
                                        _17069 = float3(0.0, -1.0, 0.0);
                                        _17064 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17065;
                                        float3 _17070;
                                        if (_17059 == 1)
                                        {
                                            _17070 = float3(0.0, -1.0, 0.0);
                                            _17065 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17066;
                                            float3 _17071;
                                            if (_17059 == 2)
                                            {
                                                _17071 = float3(0.0, 0.0, 1.0);
                                                _17066 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10531 = _17059 == 3;
                                                float3 _17067;
                                                if (_10531)
                                                {
                                                    _17067 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17067 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17059 == 4));
                                                }
                                                _17071 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10531));
                                                _17066 = _17067;
                                            }
                                            _17070 = _17071;
                                            _17065 = _17066;
                                        }
                                        _17069 = _17070;
                                        _17064 = _17065;
                                    }
                                    float2 _10301 = float2(0.5) / _10232;
                                    float2 _10304 = _10239 + _10301;
                                    float2 _10310 = (_10239 + float2(0.03125)) - _10301;
                                    float _10317 = _10055 * fast::clamp(1.0 - (_3595 * 0.00048828125), 0.0, 1.0);
                                    int _17074;
                                    if (_10317 > 0.300000011920928955078125)
                                    {
                                        _17074 = 1;
                                    }
                                    else
                                    {
                                        _17074 = (_10317 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10330 = max(1, (_340._m18 / _17074));
                                    float _17076;
                                    _17076 = 0.0;
                                    float _10404;
                                    for (int _17075 = 0; _17075 < _10330; _17076 = _10404, _17075++)
                                    {
                                        float3 _10376 = _10283 + (((_17064 * ((_9384 * _2472[_17075].x) - (_9382 * _2472[_17075].y))) - (_17069 * ((_9382 * _2472[_17075].x) + (_9384 * _2472[_17075].y)))) * _10261);
                                        float3 _10548 = abs(_10376);
                                        float _10550 = _10548.x;
                                        float _10552 = _10548.y;
                                        bool _10553 = _10550 >= _10552;
                                        bool _10561;
                                        if (_10553)
                                        {
                                            _10561 = _10550 >= _10548.z;
                                        }
                                        else
                                        {
                                            _10561 = _10553;
                                        }
                                        float _17077;
                                        float _17082;
                                        float _17087;
                                        int _17092;
                                        if (_10561)
                                        {
                                            bool _10567 = _10376.x > 0.0;
                                            float _17078;
                                            if (_10567)
                                            {
                                                _17078 = -_10376.z;
                                            }
                                            else
                                            {
                                                _17078 = _10376.z;
                                            }
                                            _17092 = _10567 ? 0 : 1;
                                            _17087 = _10550;
                                            _17082 = -_10376.y;
                                            _17077 = _17078;
                                        }
                                        else
                                        {
                                            bool _10587 = _10552 >= _10550;
                                            bool _10595;
                                            if (_10587)
                                            {
                                                _10595 = _10552 >= _10548.z;
                                            }
                                            else
                                            {
                                                _10595 = _10587;
                                            }
                                            float _17079;
                                            float _17084;
                                            float _17089;
                                            int _17094;
                                            if (_10595)
                                            {
                                                bool _10601 = _10376.y > 0.0;
                                                float _17085;
                                                if (_10601)
                                                {
                                                    _17085 = _10376.z;
                                                }
                                                else
                                                {
                                                    _17085 = -_10376.z;
                                                }
                                                _17094 = _10601 ? 2 : 3;
                                                _17089 = _10552;
                                                _17084 = _17085;
                                                _17079 = _10376.x;
                                            }
                                            else
                                            {
                                                bool _10619 = _10376.z > 0.0;
                                                float _17081;
                                                if (_10619)
                                                {
                                                    _17081 = _10376.x;
                                                }
                                                else
                                                {
                                                    _17081 = -_10376.x;
                                                }
                                                _17094 = _10619 ? 4 : 5;
                                                _17089 = _10548.z;
                                                _17084 = -_10376.y;
                                                _17079 = _17081;
                                            }
                                            _17092 = _17094;
                                            _17087 = _17089;
                                            _17082 = _17084;
                                            _17077 = _17079;
                                        }
                                        float2 _10644 = (float2(_17077, _17082) / float2(2.0 * _17087)) + float2(0.5);
                                        _10644.y = 1.0 - _10644.y;
                                        float3 _10400 = float3(fast::clamp(_10239 + (_10644 * float2(0.03125)), _10304, _10310), _10289);
                                        float _17097;
                                        do
                                        {
                                            if (_17092 == 0)
                                            {
                                                _17097 = _2205.sample_compare(_2205Smplr, _10400.xy, _10289);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17092 == 1)
                                                {
                                                    _17097 = _2216.sample_compare(_2216Smplr, _10400.xy, _10289);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17092 == 2)
                                                    {
                                                        _17097 = _2227.sample_compare(_2227Smplr, _10400.xy, _10289);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17092 == 3)
                                                        {
                                                            _17097 = _2238.sample_compare(_2238Smplr, _10400.xy, _10289);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17092 == 4)
                                                            {
                                                                _17097 = _2249.sample_compare(_2249Smplr, _10400.xy, _10289);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17097 = _2256.sample_compare(_2256Smplr, _10400.xy, _10289);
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
                                        _10404 = _17076 + _17097;
                                    }
                                    _17114 = _17076 / float(_10330);
                                    break;
                                } while(false);
                                if (_17114 <= 0.0)
                                {
                                    _17209 = _16590;
                                    _17208 = _16587;
                                    break;
                                }
                                float _10719 = fast::max(0.0, _10084);
                                float3 _10724 = fast::normalize(_10069 + _3590);
                                float _10737 = fast::max(0.0, dot(_3590, _16572));
                                float _10739 = _16571.w + 2.0;
                                float _10740 = 2.0 / _10739;
                                float _10746 = 1.0 - _10740;
                                float _10799 = 1.0 - fast::clamp(fast::max(0.0, dot(_10724, _3590)), 0.0, 1.0);
                                float _10802 = _10799 * _10799;
                                _17209 = _16590 + ((_10169 * _17056) * _17114);
                                _17208 = _16587 + (((_10169 * _17114) * (_16157.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9496, fast::max(_9498, _9500)), 0.0, 1.0)) - _16157.xyz) * ((_10802 * _10802) * _10799)))) * ((((_10739 * 0.5) * powr(fast::max(0.0, dot(_10724, _16572)), _16571.w)) * (0.5 / fast::max((_10737 * sqrt(((_10719 * _10719) * _10746) + _10740)) + (_10719 * sqrt(((_10737 * _10737) * _10746) + _10740)), 9.9999997473787516355514526367188e-05))) * _10719));
                                break;
                            } while(false);
                        }
                        _16589 = _16590;
                        _16586 = _16587;
                    }
                    else
                    {
                        _16589 = float3(0.0);
                        _16586 = float3(0.0);
                    }
                    float3 _16585;
                    float3 _16588;
                    _16588 = _16589;
                    _16585 = _16586;
                    spvUnsafeArray<uint4, 4> _9720;
                    float3 _17956;
                    float3 _17957;
                    for (int _16576 = 0; _16576 < _2987._m0; _16588 = _17957, _16585 = _17956, _16576++)
                    {
                        _9720[0] = _2994._m0[0u];
                        _9720[1] = _2994._m0[1u];
                        _9720[2] = _2994._m0[2u];
                        _9720[3] = _2994._m0[3u];
                        if ((_9720[_16576 >> 7][(_16576 >> 5) & 3] & (1u << uint(_16576 & 31))) != 0u)
                        {
                            float3 _17028;
                            float3 _17029;
                            do
                            {
                                float3 _10868 = _2987._m1[_16576]._m0.xyz - _3585._m0;
                                float _10877 = fast::clamp(1.0 - (length(_10868) / _2987._m1[_16576]._m0.w), 0.0, 1.0);
                                if (_10877 <= 0.0)
                                {
                                    _17029 = _16588;
                                    _17028 = _16585;
                                    break;
                                }
                                float3 _10891 = fast::normalize(_340._m2 * float4(_10868, 0.0)).xyz;
                                float _10906 = dot(_10891, _16572);
                                float _16876;
                                if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                                {
                                    _16876 = abs(_10906);
                                }
                                else
                                {
                                    _16876 = fast::max(0.0, _10906);
                                }
                                if ((_10877 * _16876) <= 0.0)
                                {
                                    _17029 = _16588;
                                    _17028 = _16585;
                                    break;
                                }
                                float3 _10978 = (_2987._m1[_16576]._m1.xyz * _2987._m1[_16576]._m1.w) * _340._m13;
                                float3 _10991 = powr(fast::max(mix(float3(dot(_10978, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10978, float3(_340._m14)) * _10877, float3(0.0)), float3(2.2000000476837158203125));
                                float _16934;
                                do
                                {
                                    if (_2987._m1[_16576]._m2.x < 0.0)
                                    {
                                        _16934 = 1.0;
                                        break;
                                    }
                                    float2 _11054 = float2(int2(_2205.get_width(), _2205.get_height()));
                                    float2 _11061 = _2987._m1[_16576]._m2 / _11054;
                                    float3 _11071 = _3585._m0 - _2987._m1[_16576]._m0.xyz;
                                    float _11083 = ((_2987._m1[_16576]._m0.w * 3.0) * (length(_11071) / _2987._m1[_16576]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11105 = (_3585._m0 + ((_3585._m1 * _11083) * (1.0 - fast::max(dot(_3585._m1, fast::normalize(-_11071)), 0.0)))) - _2987._m1[_16576]._m0.xyz;
                                    float _11111 = length(_11105) / _2987._m1[_16576]._m0.w;
                                    float3 _11242 = abs(_11105);
                                    float _11244 = _11242.x;
                                    float _11246 = _11242.y;
                                    bool _11247 = _11244 >= _11246;
                                    bool _11255;
                                    if (_11247)
                                    {
                                        _11255 = _11244 >= _11242.z;
                                    }
                                    else
                                    {
                                        _11255 = _11247;
                                    }
                                    int _16879;
                                    if (_11255)
                                    {
                                        _16879 = (_11105.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11281 = _11246 >= _11244;
                                        bool _11289;
                                        if (_11281)
                                        {
                                            _11289 = _11246 >= _11242.z;
                                        }
                                        else
                                        {
                                            _11289 = _11281;
                                        }
                                        int _16881;
                                        if (_11289)
                                        {
                                            _16881 = (_11105.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16881 = (_11105.z > 0.0) ? 4 : 5;
                                        }
                                        _16879 = _16881;
                                    }
                                    float3 _16884;
                                    float3 _16889;
                                    if (_16879 == 0)
                                    {
                                        _16889 = float3(0.0, -1.0, 0.0);
                                        _16884 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16885;
                                        float3 _16890;
                                        if (_16879 == 1)
                                        {
                                            _16890 = float3(0.0, -1.0, 0.0);
                                            _16885 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16886;
                                            float3 _16891;
                                            if (_16879 == 2)
                                            {
                                                _16891 = float3(0.0, 0.0, 1.0);
                                                _16886 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11353 = _16879 == 3;
                                                float3 _16887;
                                                if (_11353)
                                                {
                                                    _16887 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16887 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16879 == 4));
                                                }
                                                _16891 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11353));
                                                _16886 = _16887;
                                            }
                                            _16890 = _16891;
                                            _16885 = _16886;
                                        }
                                        _16889 = _16890;
                                        _16884 = _16885;
                                    }
                                    float2 _11123 = float2(0.5) / _11054;
                                    float2 _11126 = _11061 + _11123;
                                    float2 _11132 = (_11061 + float2(0.03125)) - _11123;
                                    float _11139 = _10877 * fast::clamp(1.0 - (_3595 * 0.00048828125), 0.0, 1.0);
                                    int _16894;
                                    if (_11139 > 0.300000011920928955078125)
                                    {
                                        _16894 = 1;
                                    }
                                    else
                                    {
                                        _16894 = (_11139 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11152 = max(1, (_340._m18 / _16894));
                                    float _16896;
                                    _16896 = 0.0;
                                    float _11226;
                                    for (int _16895 = 0; _16895 < _11152; _16896 = _11226, _16895++)
                                    {
                                        float3 _11198 = _11105 + (((_16884 * ((_9384 * _2472[_16895].x) - (_9382 * _2472[_16895].y))) - (_16889 * ((_9382 * _2472[_16895].x) + (_9384 * _2472[_16895].y)))) * _11083);
                                        float3 _11370 = abs(_11198);
                                        float _11372 = _11370.x;
                                        float _11374 = _11370.y;
                                        bool _11375 = _11372 >= _11374;
                                        bool _11383;
                                        if (_11375)
                                        {
                                            _11383 = _11372 >= _11370.z;
                                        }
                                        else
                                        {
                                            _11383 = _11375;
                                        }
                                        float _16897;
                                        float _16902;
                                        float _16907;
                                        int _16912;
                                        if (_11383)
                                        {
                                            bool _11389 = _11198.x > 0.0;
                                            float _16898;
                                            if (_11389)
                                            {
                                                _16898 = -_11198.z;
                                            }
                                            else
                                            {
                                                _16898 = _11198.z;
                                            }
                                            _16912 = _11389 ? 0 : 1;
                                            _16907 = _11372;
                                            _16902 = -_11198.y;
                                            _16897 = _16898;
                                        }
                                        else
                                        {
                                            bool _11409 = _11374 >= _11372;
                                            bool _11417;
                                            if (_11409)
                                            {
                                                _11417 = _11374 >= _11370.z;
                                            }
                                            else
                                            {
                                                _11417 = _11409;
                                            }
                                            float _16899;
                                            float _16904;
                                            float _16909;
                                            int _16914;
                                            if (_11417)
                                            {
                                                bool _11423 = _11198.y > 0.0;
                                                float _16905;
                                                if (_11423)
                                                {
                                                    _16905 = _11198.z;
                                                }
                                                else
                                                {
                                                    _16905 = -_11198.z;
                                                }
                                                _16914 = _11423 ? 2 : 3;
                                                _16909 = _11374;
                                                _16904 = _16905;
                                                _16899 = _11198.x;
                                            }
                                            else
                                            {
                                                bool _11441 = _11198.z > 0.0;
                                                float _16901;
                                                if (_11441)
                                                {
                                                    _16901 = _11198.x;
                                                }
                                                else
                                                {
                                                    _16901 = -_11198.x;
                                                }
                                                _16914 = _11441 ? 4 : 5;
                                                _16909 = _11370.z;
                                                _16904 = -_11198.y;
                                                _16899 = _16901;
                                            }
                                            _16912 = _16914;
                                            _16907 = _16909;
                                            _16902 = _16904;
                                            _16897 = _16899;
                                        }
                                        float2 _11466 = (float2(_16897, _16902) / float2(2.0 * _16907)) + float2(0.5);
                                        _11466.y = 1.0 - _11466.y;
                                        float3 _11222 = float3(fast::clamp(_11061 + (_11466 * float2(0.03125)), _11126, _11132), _11111);
                                        float _16917;
                                        do
                                        {
                                            if (_16912 == 0)
                                            {
                                                _16917 = _2205.sample_compare(_2205Smplr, _11222.xy, _11111);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16912 == 1)
                                                {
                                                    _16917 = _2216.sample_compare(_2216Smplr, _11222.xy, _11111);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16912 == 2)
                                                    {
                                                        _16917 = _2227.sample_compare(_2227Smplr, _11222.xy, _11111);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16912 == 3)
                                                        {
                                                            _16917 = _2238.sample_compare(_2238Smplr, _11222.xy, _11111);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16912 == 4)
                                                            {
                                                                _16917 = _2249.sample_compare(_2249Smplr, _11222.xy, _11111);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16917 = _2256.sample_compare(_2256Smplr, _11222.xy, _11111);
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
                                        _11226 = _16896 + _16917;
                                    }
                                    _16934 = _16896 / float(_11152);
                                    break;
                                } while(false);
                                if (_16934 <= 0.0)
                                {
                                    _17029 = _16588;
                                    _17028 = _16585;
                                    break;
                                }
                                float _11541 = fast::max(0.0, _10906);
                                float3 _11546 = fast::normalize(_10891 + _3590);
                                float _11559 = fast::max(0.0, dot(_3590, _16572));
                                float _11561 = _16571.w + 2.0;
                                float _11562 = 2.0 / _11561;
                                float _11568 = 1.0 - _11562;
                                float _11621 = 1.0 - fast::clamp(fast::max(0.0, dot(_11546, _3590)), 0.0, 1.0);
                                float _11624 = _11621 * _11621;
                                _17029 = _16588 + ((_10991 * _16876) * _16934);
                                _17028 = _16585 + (((_10991 * _16934) * (_16157.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9496, fast::max(_9498, _9500)), 0.0, 1.0)) - _16157.xyz) * ((_11624 * _11624) * _11621)))) * ((((_11561 * 0.5) * powr(fast::max(0.0, dot(_11546, _16572)), _16571.w)) * (0.5 / fast::max((_11559 * sqrt(((_11541 * _11541) * _11568) + _11562)) + (_11541 * sqrt(((_11559 * _11559) * _11568) + _11562)), 9.9999997473787516355514526367188e-05))) * _11541));
                                break;
                            } while(false);
                            _17957 = _17029;
                            _17956 = _17028;
                        }
                        else
                        {
                            _17957 = _16588;
                            _17956 = _16585;
                        }
                    }
                    float3 _16639;
                    do
                    {
                        float4 _11740 = _1466.sample(_1466Smplr, _3585._m7);
                        float3 _11748 = ((_11740.xyz * 2.0) - float3(1.0)) * _340._m15;
                        float _11666 = length(_11748);
                        if (_11666 == 0.0)
                        {
                            _16639 = _16588;
                            break;
                        }
                        float _11692 = _11666 * ((dot(_3585._m3, fast::normalize(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz) * _11748)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11692 == 0.0)
                        {
                            _16639 = _16588;
                            break;
                        }
                        float3 _11708 = (_3585._m0 * 0.0500000007450580596923828125) + float3(float(_340._m11) * 0.0005000000237487256526947021484375);
                        float3 _11763 = floor(_11708);
                        float3 _11766 = _11708 - _11763;
                        float3 _11774 = (_11766 * _11766) * (float3(3.0) - (_11766 * 2.0));
                        float3 _11848 = fract(_11763 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11857 = _11848 + float3(dot(_11848, _11848.yxz + float3(19.1900005340576171875)));
                        float _11859 = _11857.x;
                        float _11861 = _11857.y;
                        float _11864 = _11857.z;
                        float3 _11891 = fract((_11763 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11900 = _11891 + float3(dot(_11891, _11891.yxz + float3(19.1900005340576171875)));
                        float _11902 = _11900.x;
                        float _11904 = _11900.y;
                        float _11907 = _11900.z;
                        float _11788 = _11774.x;
                        float3 _11934 = fract((_11763 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11943 = _11934 + float3(dot(_11934, _11934.yxz + float3(19.1900005340576171875)));
                        float _11945 = _11943.x;
                        float _11947 = _11943.y;
                        float _11950 = _11943.z;
                        float3 _11977 = fract((_11763 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11986 = _11977 + float3(dot(_11977, _11977.yxz + float3(19.1900005340576171875)));
                        float _11988 = _11986.x;
                        float _11990 = _11986.y;
                        float _11993 = _11986.z;
                        float _11806 = _11774.z;
                        float3 _12020 = fract((_11763 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12029 = _12020 + float3(dot(_12020, _12020.yxz + float3(19.1900005340576171875)));
                        float _12031 = _12029.x;
                        float _12033 = _12029.y;
                        float _12036 = _12029.z;
                        float3 _12063 = fract((_11763 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12072 = _12063 + float3(dot(_12063, _12063.yxz + float3(19.1900005340576171875)));
                        float _12074 = _12072.x;
                        float _12076 = _12072.y;
                        float _12079 = _12072.z;
                        float3 _12106 = fract((_11763 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12115 = _12106 + float3(dot(_12106, _12106.yxz + float3(19.1900005340576171875)));
                        float _12117 = _12115.x;
                        float _12119 = _12115.y;
                        float _12122 = _12115.z;
                        float3 _12149 = fract((_11763 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12158 = _12149 + float3(dot(_12149, _12149.yxz + float3(19.1900005340576171875)));
                        float _12160 = _12158.x;
                        float _12162 = _12158.y;
                        float _12165 = _12158.z;
                        float _11843 = mix(mix(mix(dot(_11766, float3(-1.0) + (fract(float3((_11859 + _11861) * _11864, (_11859 + _11864) * _11861, (_11861 + _11864) * _11859)) * 2.0)), dot(_11766 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11902 + _11904) * _11907, (_11902 + _11907) * _11904, (_11904 + _11907) * _11902)) * 2.0)), _11788), mix(dot(_11766 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11945 + _11947) * _11950, (_11945 + _11950) * _11947, (_11947 + _11950) * _11945)) * 2.0)), dot(_11766 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11988 + _11990) * _11993, (_11988 + _11993) * _11990, (_11990 + _11993) * _11988)) * 2.0)), _11788), _11806), mix(mix(dot(_11766 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12031 + _12033) * _12036, (_12031 + _12036) * _12033, (_12033 + _12036) * _12031)) * 2.0)), dot(_11766 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12074 + _12076) * _12079, (_12074 + _12079) * _12076, (_12076 + _12079) * _12074)) * 2.0)), _11788), mix(dot(_11766 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12117 + _12119) * _12122, (_12117 + _12122) * _12119, (_12119 + _12122) * _12117)) * 2.0)), dot(_11766 - float3(1.0), float3(-1.0) + (fract(float3((_12160 + _12162) * _12165, (_12160 + _12165) * _12162, (_12162 + _12165) * _12160)) * 2.0)), _11788), _11806), _11774.y);
                        _16639 = _16588 + fast::max(float3(0.0), ((_9877 + _16588) * _11692) * fast::clamp(powr(1.019999980926513671875 - abs(_11843), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12210 = (_1063._m7 & 112) != int(0u);
                    bool _12214 = (_1063._m7 & 8) != int(0u);
                    bool _12217 = _1063._m13 != 0;
                    float3 _16641;
                    float3 _16642;
                    _16642 = _16639;
                    _16641 = _16585;
                    float3 _17970;
                    float3 _17971;
                    float _18116;
                    float _16789;
                    for (int _16640 = 0; _16640 < _340._m27; _16789 = _18116, _16642 = _17971, _16641 = _17970, _16640++)
                    {
                        float3 _12237 = fast::normalize(_340._m2 * float4(_340._m29[_16640]._m0.xyz, 0.0)).xyz;
                        float _12241 = dot(_12237, _16572);
                        float _16757;
                        if ((_12210 || _12214) || _12217)
                        {
                            _16757 = abs(_12241);
                        }
                        else
                        {
                            _16757 = fast::max(0.0, _12241);
                        }
                        if (_16757 <= 0.0)
                        {
                            _18116 = _16789;
                            _17971 = _16642;
                            _17970 = _16641;
                            continue;
                        }
                        float _16805;
                        if (_340._m29[_16640]._m5 > 0.0)
                        {
                            float _12356 = mix(1.0, _1660.sample(_1660Smplr, (((_3585._m0.xy + (_340._m41.xy * (_340._m41.z - _3585._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_16640]._m5 * fast::clamp(1.0 - ((_3585._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                            if (_12356 <= 0.0)
                            {
                                _18116 = _16789;
                                _17971 = _16642;
                                _17970 = _16641;
                                continue;
                            }
                            _16805 = _12356;
                        }
                        else
                        {
                            _16805 = 1.0;
                        }
                        float _16784;
                        do
                        {
                            if (_340._m29[_16640]._m3 == 0)
                            {
                                _16784 = 1.0;
                                break;
                            }
                            float2 _12408 = float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy);
                            bool _16776;
                            float _16785;
                            int _16760 = 0;
                            for (;;)
                            {
                                if (_16760 < _340._m29[_16640]._m3)
                                {
                                    int _12491 = _16760 / 4;
                                    int _12493 = spvSMod(_16760, 4);
                                    float4 _12509 = _340._m29[_16640]._m7[_16760] * float4(_3585._m0 + (_9822 * _340._m29[_16640]._m2[_12491][_12493]), 1.0);
                                    float _12512 = _12509.x * 0.5;
                                    float _12513 = _12512 + 0.5;
                                    float _12516 = _12509.y * 0.5;
                                    float _12517 = 0.5 - _12516;
                                    float _12519 = _12509.z;
                                    float3 _12520 = float3(_12513, _12517, _12519);
                                    float _12536 = _12408.x * 2.0;
                                    float _12537 = fast::min(fast::min(_12513, _12517), fast::min(0.5 - _12512, _12516 + 0.5)) - _12536;
                                    if ((isunordered(_12537, 0.0) || _12537 < 0.0))
                                    {
                                        _16760++;
                                        continue;
                                    }
                                    float _12585 = float(_340._m29[_16640]._m4 + _16760);
                                    int _16761;
                                    float _16762;
                                    _16762 = 0.0;
                                    _16761 = -1;
                                    float _16783;
                                    for (; _16761 <= 1; _16762 = _16783, _16761++)
                                    {
                                        _16783 = _16762;
                                        for (int _16781 = -1; _16781 <= 1; )
                                        {
                                            float4 _12612 = float4(_12520.xy + (float2(float(_16761), float(_16781)) * _12408), _12585, _12519);
                                            _16783 += _1775.sample_compare(_1775Smplr, _12612.xy, uint(rint(_12612.z)), _12519);
                                            _16781++;
                                            continue;
                                        }
                                    }
                                    float _12626 = _16762 * 0.111111111938953399658203125;
                                    int _12557 = _16760 + 1;
                                    bool _12563 = _340._m29[_16640]._m6 > 0.0;
                                    float _16763;
                                    if ((_12557 == _340._m29[_16640]._m3) && _12563)
                                    {
                                        _16763 = mix(1.0, _12626, fast::clamp(_12537 / _340._m29[_16640]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16763 = _12626;
                                    }
                                    float _12433 = _12537 * 10.0;
                                    bool _12435 = _12433 < 1.0;
                                    bool _12442;
                                    if (_12435)
                                    {
                                        _12442 = _12557 < _340._m29[_16640]._m3;
                                    }
                                    else
                                    {
                                        _12442 = _12435;
                                    }
                                    float _16773;
                                    if (_12442)
                                    {
                                        float4 _12651 = _340._m29[_16640]._m7[_12557] * float4(_3585._m0 + (_9822 * _340._m29[_16640]._m2[_12557 / 4][spvSMod(_12557, 4)]), 1.0);
                                        float _12654 = _12651.x * 0.5;
                                        float _12655 = _12654 + 0.5;
                                        float _12658 = _12651.y * 0.5;
                                        float _12659 = 0.5 - _12658;
                                        float _12661 = _12651.z;
                                        float3 _12662 = float3(_12655, _12659, _12661);
                                        float _12679 = fast::min(fast::min(_12655, _12659), fast::min(0.5 - _12654, _12658 + 0.5)) - _12536;
                                        float _16774;
                                        if (_12679 >= 0.0)
                                        {
                                            float _12727 = float(_340._m29[_16640]._m4 + _12557);
                                            int _16768;
                                            float _16769;
                                            _16769 = 0.0;
                                            _16768 = -1;
                                            float _16780;
                                            for (; _16768 <= 1; _16769 = _16780, _16768++)
                                            {
                                                _16780 = _16769;
                                                for (int _16778 = -1; _16778 <= 1; )
                                                {
                                                    float4 _12754 = float4(_12662.xy + (float2(float(_16768), float(_16778)) * _12408), _12727, _12661);
                                                    _16780 += _1775.sample_compare(_1775Smplr, _12754.xy, uint(rint(_12754.z)), _12661);
                                                    _16778++;
                                                    continue;
                                                }
                                            }
                                            float _12768 = _16769 * 0.111111111938953399658203125;
                                            float _16770;
                                            if (((_16760 + 2) == _340._m29[_16640]._m3) && _12563)
                                            {
                                                _16770 = mix(1.0, _12768, fast::clamp(_12679 / _340._m29[_16640]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16770 = _12768;
                                            }
                                            _16774 = mix(_16770, _16763, _12433);
                                        }
                                        else
                                        {
                                            float _16775;
                                            if (_12563)
                                            {
                                                _16775 = mix(1.0, _16763, _12433);
                                            }
                                            else
                                            {
                                                _16775 = _16763;
                                            }
                                            _16774 = _16775;
                                        }
                                        _16773 = _16774;
                                    }
                                    else
                                    {
                                        _16773 = _16763;
                                    }
                                    _16785 = _16773;
                                    _16776 = true;
                                    break;
                                }
                                else
                                {
                                    _16785 = _16789;
                                    _16776 = false;
                                    break;
                                }
                            }
                            if (_16776)
                            {
                                _16784 = _16785;
                                break;
                            }
                            _16784 = 1.0;
                            break;
                        } while(false);
                        float _12283 = _16805 * _16784;
                        if (_12283 <= 0.0)
                        {
                            _18116 = _16784;
                            _17971 = _16642;
                            _17970 = _16641;
                            continue;
                        }
                        float3 _12788 = (_340._m29[_16640]._m1.xyz * _340._m29[_16640]._m1.w) * _340._m13;
                        float3 _12801 = powr(fast::max(mix(float3(dot(_12788, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12788, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12820 = fast::max(0.0, _12241);
                        float3 _12825 = fast::normalize(_12237 + _3590);
                        float _12838 = fast::max(0.0, dot(_3590, _16572));
                        float _12840 = _16571.w + 2.0;
                        float _12841 = 2.0 / _12840;
                        float _12847 = 1.0 - _12841;
                        float _12900 = 1.0 - fast::clamp(fast::max(0.0, dot(_12825, _3590)), 0.0, 1.0);
                        float _12903 = _12900 * _12900;
                        _18116 = _16784;
                        _17971 = _16642 + ((_12801 * _16757) * _12283);
                        _17970 = _16641 + (((_12801 * _12283) * (_16157.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9496, fast::max(_9498, _9500)), 0.0, 1.0)) - _16157.xyz) * ((_12903 * _12903) * _12900)))) * ((((_12840 * 0.5) * powr(fast::max(0.0, dot(_12825, _16572)), _16571.w)) * (0.5 / fast::max((_12838 * sqrt(((_12820 * _12820) * _12847) + _12841)) + (_12820 * sqrt(((_12838 * _12838) * _12847) + _12841)), 9.9999997473787516355514526367188e-05))) * _12820));
                    }
                    _16649 = _16641;
                    _16644 = _16642;
                    _16643 = _9877;
                }
                else
                {
                    _16649 = float3(0.0);
                    _16644 = float3(0.0);
                    _16643 = float3(0.0);
                }
                float3 _16658;
                float3 _16659;
                float3 _16660;
                if (_9370 > 0.0)
                {
                    float3 _9408 = float3(_9370);
                    bool _12951;
                    if (_3605)
                    {
                        _12951 = (_1063._m7 & 120) == 0;
                    }
                    else
                    {
                        _12951 = _3605;
                    }
                    float3 _12954 = fast::normalize(_3585._m1);
                    float3 _16646;
                    _16646 = float3(0.0);
                    float3 _17972;
                    for (int _16645 = 0; _16645 < _340._m27; _16646 = _17972, _16645++)
                    {
                        float _12967 = dot(_340._m29[_16645]._m0.xyz, _12954);
                        float _16735;
                        if (_12951)
                        {
                            _16735 = fast::max(0.0, _12967);
                        }
                        else
                        {
                            _16735 = abs(_12967);
                        }
                        if (_16735 <= 0.0)
                        {
                            _17972 = _16646;
                            continue;
                        }
                        float _16737;
                        if (_340._m29[_16645]._m5 > 0.0)
                        {
                            _16737 = mix(1.0, _1660.sample(_1660Smplr, (((_3585._m0.xy + (_340._m41.xy * (_340._m41.z - _3585._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_16645]._m5 * fast::clamp(1.0 - ((_3585._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16737 = 1.0;
                        }
                        float _16750;
                        if (_16737 > 0.0)
                        {
                            float _16740;
                            do
                            {
                                int _13083 = _340._m29[_16645]._m3 - 1;
                                if (_13083 < 0)
                                {
                                    _16740 = 1.0;
                                    break;
                                }
                                float4 _13164 = _340._m29[_16645]._m7[_13083] * float4(_3585._m0 + (_12954 * _340._m29[_16645]._m2[_13083 / 4][spvSMod(_13083, 4)]), 1.0);
                                float _13167 = _13164.x * 0.5;
                                float _13168 = _13167 + 0.5;
                                float _13171 = _13164.y * 0.5;
                                float _13172 = 0.5 - _13171;
                                float _13174 = _13164.z;
                                float _13192 = fast::min(fast::min(_13168, _13172), fast::min(0.5 - _13167, _13171 + 0.5)) - ((float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13192, 0.0) || _13192 < 0.0))
                                {
                                    _16740 = 1.0;
                                    break;
                                }
                                float4 _13119 = float4(_13168, _13172, float(_340._m29[_16645]._m4 + _13083), _13174);
                                float _13121 = _1775.sample_compare(_1775Smplr, _13119.xy, uint(rint(_13119.z)), _13174);
                                float _16739;
                                if (_340._m29[_16645]._m6 > 0.0)
                                {
                                    _16739 = mix(1.0, _13121, fast::clamp(_13192 / _340._m29[_16645]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16739 = _13121;
                                }
                                _16740 = _16739;
                                break;
                            } while(false);
                            _16750 = _16737 * _16740;
                        }
                        else
                        {
                            _16750 = _16737;
                        }
                        float3 _13214 = (_340._m29[_16645]._m1.xyz * _340._m29[_16645]._m1.w) * _340._m13;
                        _17972 = _16646 + ((powr(fast::max(mix(float3(dot(_13214, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13214, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16735) * _16750);
                    }
                    _16660 = mix(_16643, _3585._m9, _9408);
                    _16659 = mix(_16644, _3585._m10 + _16646, _9408);
                    _16658 = _16649 * (1.0 - _9370);
                }
                else
                {
                    _16660 = _16643;
                    _16659 = _16644;
                    _16658 = _16649;
                }
                float4 _3901 = out.m_3579;
                float3 _13248 = powr(fast::max((powr(fast::max(_3901.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16660 * (1.0 - (in.m_3524 * _340._m16))) + _16659, float3(_1063._m18))) + (_16658 * _1063._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3579.x = _13248.x;
                out.m_3579.y = _13248.y;
                out.m_3579.z = _13248.z;
            }
            if ((_1063._m13 & 262144) == 262144)
            {
                float4 _3927 = out.m_3579;
                float3 _3929 = _3927.xyz + (_16451.xyz * _1063._m19);
                out.m_3579.x = _3929.x;
                out.m_3579.y = _3929.y;
                out.m_3579.z = _3929.z;
            }
            float4 _3937 = out.m_3579;
            float4 _16733;
            do
            {
                float _13381 = _340._m6.w * _340._m34;
                float3 _13455 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
                float3 _13456 = -_13455;
                float _13408 = _13456.z;
                float _13412 = fast::min(_13408, _3585._m0.z);
                float _13416 = fast::max(_13408, _3585._m0.z);
                float _13419 = _13416 - _13412;
                float _16710;
                if (_13419 > 1.0)
                {
                    _16710 = ((fast::min(_13416, _340._m35) - fast::min(_13412, _340._m35)) + (_340._m37 * (exp((-fast::max(fast::max(_13412, _340._m35) - _340._m35, 0.0)) / _340._m37) - exp((-fast::max(fast::max(_13416, _340._m35) - _340._m35, 0.0)) / _340._m37)))) / _13419;
                }
                else
                {
                    _16710 = exp((-fast::max((0.5 * (_13412 + _13416)) - _340._m35, 0.0)) / _340._m37);
                }
                float _13395 = _13381 * smoothstep(_340._m7.x, fast::max(_340._m7.y, _340._m7.x + 1.0), _3595 * mix(_16710, 1.0, _340._m36));
                float _16715;
                do
                {
                    if (_340._m6.w <= 0.0)
                    {
                        _16715 = 0.0;
                        break;
                    }
                    float _16711;
                    do
                    {
                        if (_340._m28.y <= 0.0)
                        {
                            _16711 = 0.0;
                            break;
                        }
                        _16711 = smoothstep(_340._m28.x, fast::max(_340._m28.y, _340._m28.x + 1.0), distance(_13456, _3585._m0));
                        break;
                    } while(false);
                    float _16714;
                    do
                    {
                        if (_340._m7.w <= 0.0)
                        {
                            _16714 = 0.0;
                            break;
                        }
                        float _16713;
                        _16713 = 0.0;
                        for (int _16712 = 0; _16712 < 16; )
                        {
                            float2 _13623 = mix(_13456.xy, _3585._m0.xy, float2((float(_16712) + 0.5) * 0.0625));
                            float2 _13634 = fast::min(_13623 - _340._m8.xy, _340._m8.zw - _13623);
                            _16713 += (1.0 - smoothstep(0.0, _340._m7.w, fast::min(_13634.x, _13634.y)));
                            _16712++;
                            continue;
                        }
                        _16714 = 1.0 - exp(-(((_16713 * 0.375) * distance(_13456.xy, _3585._m0.xy)) / _340._m7.w));
                        break;
                    } while(false);
                    _16715 = _340._m6.w * fast::max(_16711, _16714);
                    break;
                } while(false);
                float _16722;
                if ((_1063._m13 & 16777216) == 16777216)
                {
                    _16722 = 1.0 - smoothstep(_1063._m23, _1063._m24, _3595);
                }
                else
                {
                    _16722 = 1.0;
                }
                if ((_1063._m13 & 67108864) == 67108864)
                {
                    float3 _13290 = mix(_3937.xyz, _340._m6.xyz, float3(_13395));
                    float4 _16402;
                    _16402.x = _13290.x;
                    _16402.y = _13290.y;
                    _16402.z = _13290.z;
                    float3 _13674 = fast::normalize(_3585._m0 + _13455);
                    float4 _13708 = _933.sample(_933Smplr, float3(-_13674.x, _13674.yz));
                    float _13731 = fast::max(dot(_13674, _340._m31.xyz), 0.0);
                    float _13735 = 1.0 - abs(_13674.z);
                    float _16728;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _16728 = 0.0;
                            break;
                        }
                        float3 _13790 = fast::normalize(_13674);
                        float _13792 = _13790.z;
                        float _16727;
                        if (_13792 > 0.0)
                        {
                            _16727 = fast::clamp((fast::max(_340._m35 - _13408, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_13408, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_13792 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16727 = 1.0;
                        }
                        _16728 = (_13381 * (1.0 - smoothstep(0.0, _340._m7.z, _13792))) * mix(_16727, 1.0, _340._m36);
                        break;
                    } while(false);
                    _16733 = float4(mix(_16402.xyz, mix((_13708.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_13731 * _13731) * _13731) * _13731) * _13735) * _13735) + (0.5 * powr(_13731, 64.0)))), _340._m6.xyz, float3(fast::max(_16728, _340._m6.w * _340._m30.w))), float3(_16715)), _3937.w * _16722);
                    break;
                }
                float4 _16734;
                if (_1063._m25 < 0.0)
                {
                    if (_16722 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13331 = mix(_3937.xyz, _340._m6.xyz, float3(_13395));
                    float4 _16424 = _3937;
                    _16424.x = _13331.x;
                    _16424.y = _13331.y;
                    _16424.z = _13331.z;
                    float3 _13875 = fast::normalize(_3585._m0 + _13455);
                    float4 _13909 = _933.sample(_933Smplr, float3(-_13875.x, _13875.yz));
                    float _13932 = fast::max(dot(_13875, _340._m31.xyz), 0.0);
                    float _13936 = 1.0 - abs(_13875.z);
                    float _16724;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _16724 = 0.0;
                            break;
                        }
                        float3 _13991 = fast::normalize(_13875);
                        float _13993 = _13991.z;
                        float _16723;
                        if (_13993 > 0.0)
                        {
                            _16723 = fast::clamp((fast::max(_340._m35 - _13408, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_13408, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_13993 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16723 = 1.0;
                        }
                        _16724 = (_13381 * (1.0 - smoothstep(0.0, _340._m7.z, _13993))) * mix(_16723, 1.0, _340._m36);
                        break;
                    } while(false);
                    float3 _13344 = mix(_16424.xyz, mix((_13909.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_13932 * _13932) * _13932) * _13932) * _13936) * _13936) + (0.5 * powr(_13932, 64.0)))), _340._m6.xyz, float3(fast::max(_16724, _340._m6.w * _340._m30.w))), float3(_16715));
                    float4 _16437 = _16424;
                    _16437.x = _13344.x;
                    _16437.y = _13344.y;
                    _16437.z = _13344.z;
                    _16734 = _16437;
                }
                else
                {
                    _16734 = mix(float4(_1063._m25, _1063._m25, _1063._m25, _1063._m26), _3937, float4(((1.0 - _13395) * (1.0 - _16715)) * _16722));
                }
                _16733 = _16734;
                break;
            } while(false);
            out.m_3579 = _16733;
        }
        if (_340._m26 == 1)
        {
            float3 _17455;
            do
            {
                int3 _14120 = clamp(int3(floor(((_3585._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                int _14147 = (((((_14120.z * int(_340._m5._m3.y)) + _14120.y) * int(_340._m5._m3.x)) + _14120.x) * 2) + 1;
                if (_1392._m0[_14147] < 3)
                {
                    _17455 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1392._m0[_14147] < 6)
                    {
                        _17455 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1392._m0[_14147] < 9)
                        {
                            _17455 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17455 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3579.x = _17455.x;
            out.m_3579.y = _17455.y;
            out.m_3579.z = _17455.z;
        }
        break;
    } while(false);
    return out;
}

