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

constant float _16463 = {};
constant float3 _16472 = {};
constant float4 _16497 = {};
constant float4 _18383 = {};

constant spvUnsafeArray<float2, 16> _2472 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3576 [[color(0)]];
    float m_3535 [[color(1)]];
};

struct main0_in
{
    float3 m_3582_m0 [[user(locn0)]];
    float3 m_3582_m1 [[user(locn1)]];
    float3 m_3582_m2 [[user(locn2)]];
    float3 m_3582_m3 [[user(locn3)]];
    float3 m_3582_m4 [[user(locn4)]];
    float3 m_3582_m5 [[user(locn5)]];
    float2 m_3582_m6 [[user(locn6)]];
    float3 m_3582_m7 [[user(locn7)]];
    float4 m_3582_m8 [[user(locn8)]];
    float3 m_3582_m9 [[user(locn9)]];
    float3 m_3582_m10 [[user(locn10)]];
    float m_3582_m11 [[user(locn11)]];
    float m_3540 [[user(locn12), flat]];
    float m_3524 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _338& _340 [[buffer(0)]], constant _2992& _2994 [[buffer(1)]], constant _1061& _1063 [[buffer(2)]], const device _2955& _2957 [[buffer(3)]], const device _2985& _2987 [[buffer(4)]], const device _1390& _1392 [[buffer(5)]], const device _1407& _1409 [[buffer(6)]], texture2d_array<float> _1038 [[texture(0)]], depth2d<float> _2205 [[texture(1)]], depth2d<float> _2216 [[texture(2)]], depth2d<float> _2227 [[texture(3)]], depth2d<float> _2238 [[texture(4)]], depth2d<float> _2249 [[texture(5)]], depth2d<float> _2256 [[texture(6)]], texture3d<float> _1466 [[texture(7)]], texture3d<float> _1481 [[texture(8)]], texturecube<float> _933 [[texture(9)]], texture2d<float> _1179 [[texture(10)]], texture2d<float> _1183 [[texture(11)]], depth2d_array<float> _1775 [[texture(12)]], texture2d<float> _1660 [[texture(13)]], sampler _1038Smplr [[sampler(0)]], sampler _2205Smplr [[sampler(1)]], sampler _2216Smplr [[sampler(2)]], sampler _2227Smplr [[sampler(3)]], sampler _2238Smplr [[sampler(4)]], sampler _2249Smplr [[sampler(5)]], sampler _2256Smplr [[sampler(6)]], sampler _1466Smplr [[sampler(7)]], sampler _1481Smplr [[sampler(8)]], sampler _933Smplr [[sampler(9)]], sampler _1179Smplr [[sampler(10)]], sampler _1183Smplr [[sampler(11)]], sampler _1775Smplr [[sampler(12)]], sampler _1660Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _263 _3582 = {};
    _3582._m0 = in.m_3582_m0;
    _3582._m1 = in.m_3582_m1;
    _3582._m2 = in.m_3582_m2;
    _3582._m3 = in.m_3582_m3;
    _3582._m4 = in.m_3582_m4;
    _3582._m5 = in.m_3582_m5;
    _3582._m6 = in.m_3582_m6;
    _3582._m7 = in.m_3582_m7;
    _3582._m8 = in.m_3582_m8;
    _3582._m9 = in.m_3582_m9;
    _3582._m10 = in.m_3582_m10;
    _3582._m11 = in.m_3582_m11;
    do
    {
        out.m_3535 = gl_FragCoord.z;
        bool _3542 = in.m_3540 > 0.0;
        bool _3551;
        if (_3542)
        {
            _3551 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3540;
        }
        else
        {
            _3551 = _3542;
        }
        if (_3551)
        {
            discard_fragment();
        }
        bool _3556 = in.m_3540 < 0.0;
        bool _3566;
        if (_3556)
        {
            _3566 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3540);
        }
        else
        {
            _3566 = _3556;
        }
        if (_3566)
        {
            discard_fragment();
        }
        if (_340._m25 != 0)
        {
            out.m_3576 = float4(1.0);
            break;
        }
        float3 _3587 = fast::normalize(-_3582._m2);
        float _3592 = length(_3582._m2);
        bool _3602 = _1063._m13 == 0;
        if (_3602)
        {
            float3 _4063 = float3(_3582._m6, 0.0);
            float4 _4064 = _1038.sample(_1038Smplr, _4063.xy, uint(rint(_4063.z)));
            if ((_1063._m7 & 1024) == 1024)
            {
                if (_4064.w < _1063._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17233;
            do
            {
                if (int3(_1038.get_width(), _1038.get_height(), _1038.get_array_size()).z < 4)
                {
                    _17233 = float4(0.0);
                    break;
                }
                float3 _4081 = float3(_3582._m6, 3.0);
                _17233 = _1038.sample(_1038Smplr, _4081.xy, uint(rint(_4081.z)));
                break;
            } while(false);
            float3 _3637 = _4064.xyz * (1.0 - _17233.w);
            _4064.x = _3637.x;
            _4064.y = _3637.y;
            _4064.z = _3637.z;
            float3 _3657 = _4064.xyz + ((_1063._m32[0] * _17233.x).xyz * _17233.w);
            float4 _15840 = _4064;
            _15840.x = _3657.x;
            _15840.y = _3657.y;
            _15840.z = _3657.z;
            float3 _3676 = _15840.xyz + ((_1063._m32[1] * _17233.y).xyz * _17233.w);
            float4 _15848 = _15840;
            _15848.x = _3676.x;
            _15848.y = _3676.y;
            _15848.z = _3676.z;
            float3 _3695 = _15848.xyz + ((_1063._m32[2] * _17233.z).xyz * _17233.w);
            float4 _15856 = _15848;
            _15856.x = _3695.x;
            _15856.y = _3695.y;
            _15856.z = _3695.z;
            float4 _17238;
            if (_340._m26 == 2)
            {
                float3 _17236;
                do
                {
                    int3 _4144 = clamp(int3(floor(((_3582._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _4171 = (((((_4144.z * int(_340._m5._m3.y)) + _4144.y) * int(_340._m5._m3.x)) + _4144.x) * 2) + 1;
                    if (_1392._m0[_4171] < 3)
                    {
                        _17236 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1392._m0[_4171] < 6)
                        {
                            _17236 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1392._m0[_4171] < 9)
                            {
                                _17236 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17236 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4093 = _17236 * (0.5 + dot(_15856.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15865 = _15856;
                _15865.x = _4093.x;
                _15865.y = _4093.y;
                _15865.z = _4093.z;
                _17238 = _15865;
            }
            else
            {
                _17238 = _15856;
            }
            out.m_3576 = _17238 * _3582._m8;
            float _4208 = fast::clamp((_3592 - _340._m17) * 0.0078125, 0.0, 1.0);
            float3 _17370;
            float3 _17371;
            float3 _17376;
            float4 _17391;
            float3 _17395;
            if (_4208 < 1.0)
            {
                float4 _17298;
                float3 _17299;
                if ((_1063._m13 & 131072) == 131072)
                {
                    float _4285 = powr(1.0 + _1063._m10, 4.0);
                    _17299 = fast::normalize(_3582._m3);
                    _17298 = float4(_17238.xyz * powr(8.0 / (_4285 + 2.0), 0.4545454680919647216796875), _4285);
                }
                else
                {
                    float3 _4347 = float3(_3582._m6, 1.0);
                    float3 _4358 = float3(_1063._m9, _1063._m9, 1.0);
                    float3 _4385 = float3(_3582._m6, 2.0);
                    float4 _4386 = _1038.sample(_1038Smplr, _4385.xy, uint(rint(_4385.z)));
                    float2 _4395;
                    _4395.x = _1038.calculate_clamped_lod(_1038Smplr, _3582._m6);
                    _4395.y = _1038.calculate_unclamped_lod(_1038Smplr, _3582._m6);
                    float3 _4406 = (_1038.sample(_1038Smplr, _4347.xy, uint(rint(_4347.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4418 = (_1038.sample(_1038Smplr, _4347.xy, uint(rint(_4347.z)), level(fast::max(1.0, _4395.x))).xyz * 2.0) - float3(1.0);
                    float _4456 = length(_4406);
                    float _4462 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4395.x, 0.0, 1.0);
                    float _4479 = length(_4418);
                    float _4435 = powr(1.0 + (_1063._m10 * _4386.w), 4.0);
                    _17299 = fast::normalize(float3x3(_3582._m4, _3582._m5, _3582._m3) * (((_1038.sample(_1038Smplr, _4347.xy, uint(rint(_4347.z))).xyz * 2.0) - float3(1.0)) * _4358));
                    _17298 = float4(_4386.xyz, _4435 * fast::min(1.0 / (1.0 + (_4435 * ((1.0 / fast::clamp(length((_4406 * (fast::min(_4456 + _4462, fast::max(_4456, 1.0)) / _4456)) * _4358), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4435 * ((1.0 / fast::clamp(length((_4418 * (fast::min(_4479 + _4462, fast::max(_4479, 1.0)) / _4479)) * _4358), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4537 = powr(fast::max(_17298.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4334 = _4537.x;
                float4 _15872 = _17298;
                _15872.x = _4334;
                float _4336 = _4537.y;
                _15872.y = _4336;
                float _4338 = _4537.z;
                _15872.z = _4338;
                float _4545 = fract(sin(dot(_3582._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4220 = sin(_4545);
                float _4222 = cos(_4545);
                float3 _4660 = fast::normalize(_3582._m1);
                float _4681 = 0.5 * _4660.z;
                float4 _4720 = _1481.sample(_1481Smplr, _3582._m7);
                float4 _4726 = _1481.sample(_1481Smplr, _3582._m7);
                float _4692 = fast::max(0.25, _4720.y) * (1.0 - (_4726.x * _340._m16));
                float3 _17301;
                _17301 = float3(0.0);
                for (int _17300 = 0; _17300 < _340._m27; )
                {
                    float3 _4779 = (_340._m29[_17300]._m1.xyz * _340._m29[_17300]._m1.w) * _340._m13;
                    _17301 += (powr(fast::max(mix(float3(dot(_4779, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4779, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_17300]._m0.z, 0.0));
                    _17300++;
                    continue;
                }
                float3 _4715 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _4660, level(6.0)).xyz, float3(2.0)) * float3(_340._m12)) * _4692, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4681)) + (((_17301 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4692), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4681));
                float3 _17313;
                float3 _17316;
                if (_340._m23 == 0)
                {
                    int3 _4820 = clamp(int3(floor(((_3582._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _4841 = ((((_4820.z * int(_340._m5._m3.y)) + _4820.y) * int(_340._m5._m3.x)) + _4820.x) * 2;
                    int _4847 = _4841 + 1;
                    float3 _17314;
                    float3 _17317;
                    _17317 = float3(0.0);
                    _17314 = float3(0.0);
                    float3 _17924;
                    float3 _17925;
                    for (int _17302 = 0; _17302 < _1392._m0[_4847]; _17317 = _17925, _17314 = _17924, _17302++)
                    {
                        int _4590 = _1392._m0[_4841] + _17302;
                        do
                        {
                            float3 _4884 = _2957._m1[_1409._m0[_4590]]._m0.xyz - _3582._m0;
                            float _4893 = fast::clamp(1.0 - (length(_4884) / _2957._m1[_1409._m0[_4590]]._m0.w), 0.0, 1.0);
                            if (_4893 <= 0.0)
                            {
                                _17925 = _17317;
                                _17924 = _17314;
                                break;
                            }
                            float3 _4907 = fast::normalize(_340._m2 * float4(_4884, 0.0)).xyz;
                            float _4922 = dot(_4907, _17299);
                            float _17772;
                            if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                            {
                                _17772 = abs(_4922);
                            }
                            else
                            {
                                _17772 = fast::max(0.0, _4922);
                            }
                            if ((_4893 * _17772) <= 0.0)
                            {
                                _17925 = _17317;
                                _17924 = _17314;
                                break;
                            }
                            float3 _4994 = (_2957._m1[_1409._m0[_4590]]._m1.xyz * _2957._m1[_1409._m0[_4590]]._m1.w) * _340._m13;
                            float3 _5007 = powr(fast::max(mix(float3(dot(_4994, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4994, float3(_340._m14)) * _4893, float3(0.0)), float3(2.2000000476837158203125));
                            float _17830;
                            do
                            {
                                if (_2957._m1[_1409._m0[_4590]]._m2.x < 0.0)
                                {
                                    _17830 = 1.0;
                                    break;
                                }
                                float2 _5070 = float2(int2(_2205.get_width(), _2205.get_height()));
                                float2 _5077 = _2957._m1[_1409._m0[_4590]]._m2 / _5070;
                                float3 _5087 = _3582._m0 - _2957._m1[_1409._m0[_4590]]._m0.xyz;
                                float _5099 = ((_2957._m1[_1409._m0[_4590]]._m0.w * 3.0) * (length(_5087) / _2957._m1[_1409._m0[_4590]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5121 = (_3582._m0 + ((_3582._m1 * _5099) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_5087)), 0.0)))) - _2957._m1[_1409._m0[_4590]]._m0.xyz;
                                float _5127 = length(_5121) / _2957._m1[_1409._m0[_4590]]._m0.w;
                                float3 _5258 = abs(_5121);
                                float _5260 = _5258.x;
                                float _5262 = _5258.y;
                                bool _5263 = _5260 >= _5262;
                                bool _5271;
                                if (_5263)
                                {
                                    _5271 = _5260 >= _5258.z;
                                }
                                else
                                {
                                    _5271 = _5263;
                                }
                                int _17775;
                                if (_5271)
                                {
                                    _17775 = (_5121.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5297 = _5262 >= _5260;
                                    bool _5305;
                                    if (_5297)
                                    {
                                        _5305 = _5262 >= _5258.z;
                                    }
                                    else
                                    {
                                        _5305 = _5297;
                                    }
                                    int _17777;
                                    if (_5305)
                                    {
                                        _17777 = (_5121.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17777 = (_5121.z > 0.0) ? 4 : 5;
                                    }
                                    _17775 = _17777;
                                }
                                float3 _17780;
                                float3 _17785;
                                if (_17775 == 0)
                                {
                                    _17785 = float3(0.0, -1.0, 0.0);
                                    _17780 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17781;
                                    float3 _17786;
                                    if (_17775 == 1)
                                    {
                                        _17786 = float3(0.0, -1.0, 0.0);
                                        _17781 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17782;
                                        float3 _17787;
                                        if (_17775 == 2)
                                        {
                                            _17787 = float3(0.0, 0.0, 1.0);
                                            _17782 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5369 = _17775 == 3;
                                            float3 _17783;
                                            if (_5369)
                                            {
                                                _17783 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17783 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17775 == 4));
                                            }
                                            _17787 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5369));
                                            _17782 = _17783;
                                        }
                                        _17786 = _17787;
                                        _17781 = _17782;
                                    }
                                    _17785 = _17786;
                                    _17780 = _17781;
                                }
                                float2 _5139 = float2(0.5) / _5070;
                                float2 _5142 = _5077 + _5139;
                                float2 _5148 = (_5077 + float2(0.03125)) - _5139;
                                float _5155 = _4893 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                int _17790;
                                if (_5155 > 0.300000011920928955078125)
                                {
                                    _17790 = 1;
                                }
                                else
                                {
                                    _17790 = (_5155 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5168 = max(1, (_340._m18 / _17790));
                                float _17792;
                                _17792 = 0.0;
                                float _5242;
                                for (int _17791 = 0; _17791 < _5168; _17792 = _5242, _17791++)
                                {
                                    float3 _5214 = _5121 + (((_17780 * ((_4222 * _2472[_17791].x) - (_4220 * _2472[_17791].y))) - (_17785 * ((_4220 * _2472[_17791].x) + (_4222 * _2472[_17791].y)))) * _5099);
                                    float3 _5386 = abs(_5214);
                                    float _5388 = _5386.x;
                                    float _5390 = _5386.y;
                                    bool _5391 = _5388 >= _5390;
                                    bool _5399;
                                    if (_5391)
                                    {
                                        _5399 = _5388 >= _5386.z;
                                    }
                                    else
                                    {
                                        _5399 = _5391;
                                    }
                                    float _17793;
                                    float _17798;
                                    float _17803;
                                    int _17808;
                                    if (_5399)
                                    {
                                        bool _5405 = _5214.x > 0.0;
                                        float _17794;
                                        if (_5405)
                                        {
                                            _17794 = -_5214.z;
                                        }
                                        else
                                        {
                                            _17794 = _5214.z;
                                        }
                                        _17808 = _5405 ? 0 : 1;
                                        _17803 = _5388;
                                        _17798 = -_5214.y;
                                        _17793 = _17794;
                                    }
                                    else
                                    {
                                        bool _5425 = _5390 >= _5388;
                                        bool _5433;
                                        if (_5425)
                                        {
                                            _5433 = _5390 >= _5386.z;
                                        }
                                        else
                                        {
                                            _5433 = _5425;
                                        }
                                        float _17795;
                                        float _17800;
                                        float _17805;
                                        int _17810;
                                        if (_5433)
                                        {
                                            bool _5439 = _5214.y > 0.0;
                                            float _17801;
                                            if (_5439)
                                            {
                                                _17801 = _5214.z;
                                            }
                                            else
                                            {
                                                _17801 = -_5214.z;
                                            }
                                            _17810 = _5439 ? 2 : 3;
                                            _17805 = _5390;
                                            _17800 = _17801;
                                            _17795 = _5214.x;
                                        }
                                        else
                                        {
                                            bool _5457 = _5214.z > 0.0;
                                            float _17797;
                                            if (_5457)
                                            {
                                                _17797 = _5214.x;
                                            }
                                            else
                                            {
                                                _17797 = -_5214.x;
                                            }
                                            _17810 = _5457 ? 4 : 5;
                                            _17805 = _5386.z;
                                            _17800 = -_5214.y;
                                            _17795 = _17797;
                                        }
                                        _17808 = _17810;
                                        _17803 = _17805;
                                        _17798 = _17800;
                                        _17793 = _17795;
                                    }
                                    float2 _5482 = (float2(_17793, _17798) / float2(2.0 * _17803)) + float2(0.5);
                                    _5482.y = 1.0 - _5482.y;
                                    float3 _5238 = float3(fast::clamp(_5077 + (_5482 * float2(0.03125)), _5142, _5148), _5127);
                                    float _17813;
                                    do
                                    {
                                        if (_17808 == 0)
                                        {
                                            _17813 = _2205.sample_compare(_2205Smplr, _5238.xy, _5127);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17808 == 1)
                                            {
                                                _17813 = _2216.sample_compare(_2216Smplr, _5238.xy, _5127);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17808 == 2)
                                                {
                                                    _17813 = _2227.sample_compare(_2227Smplr, _5238.xy, _5127);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17808 == 3)
                                                    {
                                                        _17813 = _2238.sample_compare(_2238Smplr, _5238.xy, _5127);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17808 == 4)
                                                        {
                                                            _17813 = _2249.sample_compare(_2249Smplr, _5238.xy, _5127);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17813 = _2256.sample_compare(_2256Smplr, _5238.xy, _5127);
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
                                    _5242 = _17792 + _17813;
                                }
                                _17830 = _17792 / float(_5168);
                                break;
                            } while(false);
                            if (_17830 <= 0.0)
                            {
                                _17925 = _17317;
                                _17924 = _17314;
                                break;
                            }
                            float _5557 = fast::max(0.0, _4922);
                            float3 _5562 = fast::normalize(_4907 + _3587);
                            float _5575 = fast::max(0.0, dot(_3587, _17299));
                            float _5577 = _17298.w + 2.0;
                            float _5578 = 2.0 / _5577;
                            float _5584 = 1.0 - _5578;
                            float _5637 = 1.0 - fast::clamp(fast::max(0.0, dot(_5562, _3587)), 0.0, 1.0);
                            float _5640 = _5637 * _5637;
                            _17925 = _17317 + ((_5007 * _17772) * _17830);
                            _17924 = _17314 + (((_5007 * _17830) * (_15872.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4334, fast::max(_4336, _4338)), 0.0, 1.0)) - _15872.xyz) * ((_5640 * _5640) * _5637)))) * ((((_5577 * 0.5) * powr(fast::max(0.0, dot(_5562, _17299)), _17298.w)) * (0.5 / fast::max((_5575 * sqrt(((_5557 * _5557) * _5584) + _5578)) + (_5557 * sqrt(((_5575 * _5575) * _5584) + _5578)), 9.9999997473787516355514526367188e-05))) * _5557));
                            break;
                        } while(false);
                    }
                    _17316 = _17317;
                    _17313 = _17314;
                }
                else
                {
                    _17316 = float3(0.0);
                    _17313 = float3(0.0);
                }
                float3 _17312;
                float3 _17315;
                _17315 = _17316;
                _17312 = _17313;
                spvUnsafeArray<uint4, 4> _4558;
                float3 _18117;
                float3 _18118;
                for (int _17303 = 0; _17303 < _2987._m0; _17315 = _18118, _17312 = _18117, _17303++)
                {
                    _4558[0] = _2994._m0[0u];
                    _4558[1] = _2994._m0[1u];
                    _4558[2] = _2994._m0[2u];
                    _4558[3] = _2994._m0[3u];
                    if ((_4558[_17303 >> 7][(_17303 >> 5) & 3] & (1u << uint(_17303 & 31))) != 0u)
                    {
                        float3 _17744;
                        float3 _17745;
                        do
                        {
                            float3 _5706 = _2987._m1[_17303]._m0.xyz - _3582._m0;
                            float _5715 = fast::clamp(1.0 - (length(_5706) / _2987._m1[_17303]._m0.w), 0.0, 1.0);
                            if (_5715 <= 0.0)
                            {
                                _17745 = _17315;
                                _17744 = _17312;
                                break;
                            }
                            float3 _5729 = fast::normalize(_340._m2 * float4(_5706, 0.0)).xyz;
                            float _5744 = dot(_5729, _17299);
                            float _17592;
                            if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                            {
                                _17592 = abs(_5744);
                            }
                            else
                            {
                                _17592 = fast::max(0.0, _5744);
                            }
                            if ((_5715 * _17592) <= 0.0)
                            {
                                _17745 = _17315;
                                _17744 = _17312;
                                break;
                            }
                            float3 _5816 = (_2987._m1[_17303]._m1.xyz * _2987._m1[_17303]._m1.w) * _340._m13;
                            float3 _5829 = powr(fast::max(mix(float3(dot(_5816, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5816, float3(_340._m14)) * _5715, float3(0.0)), float3(2.2000000476837158203125));
                            float _17650;
                            do
                            {
                                if (_2987._m1[_17303]._m2.x < 0.0)
                                {
                                    _17650 = 1.0;
                                    break;
                                }
                                float2 _5892 = float2(int2(_2205.get_width(), _2205.get_height()));
                                float2 _5899 = _2987._m1[_17303]._m2 / _5892;
                                float3 _5909 = _3582._m0 - _2987._m1[_17303]._m0.xyz;
                                float _5921 = ((_2987._m1[_17303]._m0.w * 3.0) * (length(_5909) / _2987._m1[_17303]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5943 = (_3582._m0 + ((_3582._m1 * _5921) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_5909)), 0.0)))) - _2987._m1[_17303]._m0.xyz;
                                float _5949 = length(_5943) / _2987._m1[_17303]._m0.w;
                                float3 _6080 = abs(_5943);
                                float _6082 = _6080.x;
                                float _6084 = _6080.y;
                                bool _6085 = _6082 >= _6084;
                                bool _6093;
                                if (_6085)
                                {
                                    _6093 = _6082 >= _6080.z;
                                }
                                else
                                {
                                    _6093 = _6085;
                                }
                                int _17595;
                                if (_6093)
                                {
                                    _17595 = (_5943.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6119 = _6084 >= _6082;
                                    bool _6127;
                                    if (_6119)
                                    {
                                        _6127 = _6084 >= _6080.z;
                                    }
                                    else
                                    {
                                        _6127 = _6119;
                                    }
                                    int _17597;
                                    if (_6127)
                                    {
                                        _17597 = (_5943.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17597 = (_5943.z > 0.0) ? 4 : 5;
                                    }
                                    _17595 = _17597;
                                }
                                float3 _17600;
                                float3 _17605;
                                if (_17595 == 0)
                                {
                                    _17605 = float3(0.0, -1.0, 0.0);
                                    _17600 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17601;
                                    float3 _17606;
                                    if (_17595 == 1)
                                    {
                                        _17606 = float3(0.0, -1.0, 0.0);
                                        _17601 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17602;
                                        float3 _17607;
                                        if (_17595 == 2)
                                        {
                                            _17607 = float3(0.0, 0.0, 1.0);
                                            _17602 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6191 = _17595 == 3;
                                            float3 _17603;
                                            if (_6191)
                                            {
                                                _17603 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17603 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17595 == 4));
                                            }
                                            _17607 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6191));
                                            _17602 = _17603;
                                        }
                                        _17606 = _17607;
                                        _17601 = _17602;
                                    }
                                    _17605 = _17606;
                                    _17600 = _17601;
                                }
                                float2 _5961 = float2(0.5) / _5892;
                                float2 _5964 = _5899 + _5961;
                                float2 _5970 = (_5899 + float2(0.03125)) - _5961;
                                float _5977 = _5715 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                int _17610;
                                if (_5977 > 0.300000011920928955078125)
                                {
                                    _17610 = 1;
                                }
                                else
                                {
                                    _17610 = (_5977 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5990 = max(1, (_340._m18 / _17610));
                                float _17612;
                                _17612 = 0.0;
                                float _6064;
                                for (int _17611 = 0; _17611 < _5990; _17612 = _6064, _17611++)
                                {
                                    float3 _6036 = _5943 + (((_17600 * ((_4222 * _2472[_17611].x) - (_4220 * _2472[_17611].y))) - (_17605 * ((_4220 * _2472[_17611].x) + (_4222 * _2472[_17611].y)))) * _5921);
                                    float3 _6208 = abs(_6036);
                                    float _6210 = _6208.x;
                                    float _6212 = _6208.y;
                                    bool _6213 = _6210 >= _6212;
                                    bool _6221;
                                    if (_6213)
                                    {
                                        _6221 = _6210 >= _6208.z;
                                    }
                                    else
                                    {
                                        _6221 = _6213;
                                    }
                                    float _17613;
                                    float _17618;
                                    float _17623;
                                    int _17628;
                                    if (_6221)
                                    {
                                        bool _6227 = _6036.x > 0.0;
                                        float _17614;
                                        if (_6227)
                                        {
                                            _17614 = -_6036.z;
                                        }
                                        else
                                        {
                                            _17614 = _6036.z;
                                        }
                                        _17628 = _6227 ? 0 : 1;
                                        _17623 = _6210;
                                        _17618 = -_6036.y;
                                        _17613 = _17614;
                                    }
                                    else
                                    {
                                        bool _6247 = _6212 >= _6210;
                                        bool _6255;
                                        if (_6247)
                                        {
                                            _6255 = _6212 >= _6208.z;
                                        }
                                        else
                                        {
                                            _6255 = _6247;
                                        }
                                        float _17615;
                                        float _17620;
                                        float _17625;
                                        int _17630;
                                        if (_6255)
                                        {
                                            bool _6261 = _6036.y > 0.0;
                                            float _17621;
                                            if (_6261)
                                            {
                                                _17621 = _6036.z;
                                            }
                                            else
                                            {
                                                _17621 = -_6036.z;
                                            }
                                            _17630 = _6261 ? 2 : 3;
                                            _17625 = _6212;
                                            _17620 = _17621;
                                            _17615 = _6036.x;
                                        }
                                        else
                                        {
                                            bool _6279 = _6036.z > 0.0;
                                            float _17617;
                                            if (_6279)
                                            {
                                                _17617 = _6036.x;
                                            }
                                            else
                                            {
                                                _17617 = -_6036.x;
                                            }
                                            _17630 = _6279 ? 4 : 5;
                                            _17625 = _6208.z;
                                            _17620 = -_6036.y;
                                            _17615 = _17617;
                                        }
                                        _17628 = _17630;
                                        _17623 = _17625;
                                        _17618 = _17620;
                                        _17613 = _17615;
                                    }
                                    float2 _6304 = (float2(_17613, _17618) / float2(2.0 * _17623)) + float2(0.5);
                                    _6304.y = 1.0 - _6304.y;
                                    float3 _6060 = float3(fast::clamp(_5899 + (_6304 * float2(0.03125)), _5964, _5970), _5949);
                                    float _17633;
                                    do
                                    {
                                        if (_17628 == 0)
                                        {
                                            _17633 = _2205.sample_compare(_2205Smplr, _6060.xy, _5949);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17628 == 1)
                                            {
                                                _17633 = _2216.sample_compare(_2216Smplr, _6060.xy, _5949);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17628 == 2)
                                                {
                                                    _17633 = _2227.sample_compare(_2227Smplr, _6060.xy, _5949);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17628 == 3)
                                                    {
                                                        _17633 = _2238.sample_compare(_2238Smplr, _6060.xy, _5949);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17628 == 4)
                                                        {
                                                            _17633 = _2249.sample_compare(_2249Smplr, _6060.xy, _5949);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17633 = _2256.sample_compare(_2256Smplr, _6060.xy, _5949);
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
                                    _6064 = _17612 + _17633;
                                }
                                _17650 = _17612 / float(_5990);
                                break;
                            } while(false);
                            if (_17650 <= 0.0)
                            {
                                _17745 = _17315;
                                _17744 = _17312;
                                break;
                            }
                            float _6379 = fast::max(0.0, _5744);
                            float3 _6384 = fast::normalize(_5729 + _3587);
                            float _6397 = fast::max(0.0, dot(_3587, _17299));
                            float _6399 = _17298.w + 2.0;
                            float _6400 = 2.0 / _6399;
                            float _6406 = 1.0 - _6400;
                            float _6459 = 1.0 - fast::clamp(fast::max(0.0, dot(_6384, _3587)), 0.0, 1.0);
                            float _6462 = _6459 * _6459;
                            _17745 = _17315 + ((_5829 * _17592) * _17650);
                            _17744 = _17312 + (((_5829 * _17650) * (_15872.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4334, fast::max(_4336, _4338)), 0.0, 1.0)) - _15872.xyz) * ((_6462 * _6462) * _6459)))) * ((((_6399 * 0.5) * powr(fast::max(0.0, dot(_6384, _17299)), _17298.w)) * (0.5 / fast::max((_6397 * sqrt(((_6379 * _6379) * _6406) + _6400)) + (_6379 * sqrt(((_6397 * _6397) * _6406) + _6400)), 9.9999997473787516355514526367188e-05))) * _6379));
                            break;
                        } while(false);
                        _18118 = _17745;
                        _18117 = _17744;
                    }
                    else
                    {
                        _18118 = _17315;
                        _18117 = _17312;
                    }
                }
                float3 _17366;
                do
                {
                    float4 _6578 = _1466.sample(_1466Smplr, _3582._m7);
                    float3 _6586 = ((_6578.xyz * 2.0) - float3(1.0)) * _340._m15;
                    float _6504 = length(_6586);
                    if (_6504 == 0.0)
                    {
                        _17366 = _17315;
                        break;
                    }
                    float _6530 = _6504 * ((dot(_3582._m3, fast::normalize(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz) * _6586)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6530 == 0.0)
                    {
                        _17366 = _17315;
                        break;
                    }
                    float3 _6546 = (_3582._m0 * 0.0500000007450580596923828125) + float3(float(_340._m11) * 0.0005000000237487256526947021484375);
                    float3 _6601 = floor(_6546);
                    float3 _6604 = _6546 - _6601;
                    float3 _6612 = (_6604 * _6604) * (float3(3.0) - (_6604 * 2.0));
                    float3 _6686 = fract(_6601 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6695 = _6686 + float3(dot(_6686, _6686.yxz + float3(19.1900005340576171875)));
                    float _6697 = _6695.x;
                    float _6699 = _6695.y;
                    float _6702 = _6695.z;
                    float3 _6729 = fract((_6601 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6738 = _6729 + float3(dot(_6729, _6729.yxz + float3(19.1900005340576171875)));
                    float _6740 = _6738.x;
                    float _6742 = _6738.y;
                    float _6745 = _6738.z;
                    float _6626 = _6612.x;
                    float3 _6772 = fract((_6601 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6781 = _6772 + float3(dot(_6772, _6772.yxz + float3(19.1900005340576171875)));
                    float _6783 = _6781.x;
                    float _6785 = _6781.y;
                    float _6788 = _6781.z;
                    float3 _6815 = fract((_6601 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6824 = _6815 + float3(dot(_6815, _6815.yxz + float3(19.1900005340576171875)));
                    float _6826 = _6824.x;
                    float _6828 = _6824.y;
                    float _6831 = _6824.z;
                    float _6644 = _6612.z;
                    float3 _6858 = fract((_6601 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6867 = _6858 + float3(dot(_6858, _6858.yxz + float3(19.1900005340576171875)));
                    float _6869 = _6867.x;
                    float _6871 = _6867.y;
                    float _6874 = _6867.z;
                    float3 _6901 = fract((_6601 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6910 = _6901 + float3(dot(_6901, _6901.yxz + float3(19.1900005340576171875)));
                    float _6912 = _6910.x;
                    float _6914 = _6910.y;
                    float _6917 = _6910.z;
                    float3 _6944 = fract((_6601 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6953 = _6944 + float3(dot(_6944, _6944.yxz + float3(19.1900005340576171875)));
                    float _6955 = _6953.x;
                    float _6957 = _6953.y;
                    float _6960 = _6953.z;
                    float3 _6987 = fract((_6601 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6996 = _6987 + float3(dot(_6987, _6987.yxz + float3(19.1900005340576171875)));
                    float _6998 = _6996.x;
                    float _7000 = _6996.y;
                    float _7003 = _6996.z;
                    float _6681 = mix(mix(mix(dot(_6604, float3(-1.0) + (fract(float3((_6697 + _6699) * _6702, (_6697 + _6702) * _6699, (_6699 + _6702) * _6697)) * 2.0)), dot(_6604 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6740 + _6742) * _6745, (_6740 + _6745) * _6742, (_6742 + _6745) * _6740)) * 2.0)), _6626), mix(dot(_6604 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6783 + _6785) * _6788, (_6783 + _6788) * _6785, (_6785 + _6788) * _6783)) * 2.0)), dot(_6604 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6826 + _6828) * _6831, (_6826 + _6831) * _6828, (_6828 + _6831) * _6826)) * 2.0)), _6626), _6644), mix(mix(dot(_6604 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6869 + _6871) * _6874, (_6869 + _6874) * _6871, (_6871 + _6874) * _6869)) * 2.0)), dot(_6604 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6912 + _6914) * _6917, (_6912 + _6917) * _6914, (_6914 + _6917) * _6912)) * 2.0)), _6626), mix(dot(_6604 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6955 + _6957) * _6960, (_6955 + _6960) * _6957, (_6957 + _6960) * _6955)) * 2.0)), dot(_6604 - float3(1.0), float3(-1.0) + (fract(float3((_6998 + _7000) * _7003, (_6998 + _7003) * _7000, (_7000 + _7003) * _6998)) * 2.0)), _6626), _6644), _6612.y);
                    _17366 = _17315 + fast::max(float3(0.0), ((_4715 + _17315) * _6530) * fast::clamp(powr(1.019999980926513671875 - abs(_6681), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7048 = (_1063._m7 & 112) != int(0u);
                bool _7052 = (_1063._m7 & 8) != int(0u);
                bool _7055 = _1063._m13 != 0;
                float3 _17368;
                float3 _17369;
                _17369 = _17366;
                _17368 = _17312;
                float3 _18131;
                float3 _18132;
                float _18277;
                float _17507;
                for (int _17367 = 0; _17367 < _340._m27; _17507 = _18277, _17369 = _18132, _17368 = _18131, _17367++)
                {
                    float3 _7075 = fast::normalize(_340._m2 * float4(_340._m29[_17367]._m0.xyz, 0.0)).xyz;
                    float _7079 = dot(_7075, _17299);
                    float _17475;
                    if ((_7048 || _7052) || _7055)
                    {
                        _17475 = abs(_7079);
                    }
                    else
                    {
                        _17475 = fast::max(0.0, _7079);
                    }
                    if (_17475 <= 0.0)
                    {
                        _18277 = _17507;
                        _18132 = _17369;
                        _18131 = _17368;
                        continue;
                    }
                    float _17521;
                    if (_340._m29[_17367]._m5 > 0.0)
                    {
                        float _7194 = mix(1.0, _1660.sample(_1660Smplr, (((_3582._m0.xy + (_340._m41.xy * (_340._m41.z - _3582._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_17367]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                        if (_7194 <= 0.0)
                        {
                            _18277 = _17507;
                            _18132 = _17369;
                            _18131 = _17368;
                            continue;
                        }
                        _17521 = _7194;
                    }
                    else
                    {
                        _17521 = 1.0;
                    }
                    float _17502;
                    do
                    {
                        if (_340._m29[_17367]._m3 == 0)
                        {
                            _17502 = 1.0;
                            break;
                        }
                        float2 _7246 = float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy);
                        bool _17494;
                        float _17503;
                        int _17478 = 0;
                        for (;;)
                        {
                            if (_17478 < _340._m29[_17367]._m3)
                            {
                                int _7329 = _17478 / 4;
                                int _7331 = spvSMod(_17478, 4);
                                float4 _7347 = _340._m29[_17367]._m7[_17478] * float4(_3582._m0 + (_4660 * _340._m29[_17367]._m2[_7329][_7331]), 1.0);
                                float _7350 = _7347.x * 0.5;
                                float _7351 = _7350 + 0.5;
                                float _7354 = _7347.y * 0.5;
                                float _7355 = 0.5 - _7354;
                                float _7357 = _7347.z;
                                float3 _7358 = float3(_7351, _7355, _7357);
                                float _7374 = _7246.x * 2.0;
                                float _7375 = fast::min(fast::min(_7351, _7355), fast::min(0.5 - _7350, _7354 + 0.5)) - _7374;
                                if ((isunordered(_7375, 0.0) || _7375 < 0.0))
                                {
                                    _17478++;
                                    continue;
                                }
                                float _7423 = float(_340._m29[_17367]._m4 + _17478);
                                int _17479;
                                float _17480;
                                _17480 = 0.0;
                                _17479 = -1;
                                float _17501;
                                for (; _17479 <= 1; _17480 = _17501, _17479++)
                                {
                                    _17501 = _17480;
                                    for (int _17499 = -1; _17499 <= 1; )
                                    {
                                        float4 _7450 = float4(_7358.xy + (float2(float(_17479), float(_17499)) * _7246), _7423, _7357);
                                        _17501 += _1775.sample_compare(_1775Smplr, _7450.xy, uint(rint(_7450.z)), _7357);
                                        _17499++;
                                        continue;
                                    }
                                }
                                float _7464 = _17480 * 0.111111111938953399658203125;
                                int _7395 = _17478 + 1;
                                bool _7401 = _340._m29[_17367]._m6 > 0.0;
                                float _17481;
                                if ((_7395 == _340._m29[_17367]._m3) && _7401)
                                {
                                    _17481 = mix(1.0, _7464, fast::clamp(_7375 / _340._m29[_17367]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17481 = _7464;
                                }
                                float _7271 = _7375 * 10.0;
                                bool _7273 = _7271 < 1.0;
                                bool _7280;
                                if (_7273)
                                {
                                    _7280 = _7395 < _340._m29[_17367]._m3;
                                }
                                else
                                {
                                    _7280 = _7273;
                                }
                                float _17491;
                                if (_7280)
                                {
                                    float4 _7489 = _340._m29[_17367]._m7[_7395] * float4(_3582._m0 + (_4660 * _340._m29[_17367]._m2[_7395 / 4][spvSMod(_7395, 4)]), 1.0);
                                    float _7492 = _7489.x * 0.5;
                                    float _7493 = _7492 + 0.5;
                                    float _7496 = _7489.y * 0.5;
                                    float _7497 = 0.5 - _7496;
                                    float _7499 = _7489.z;
                                    float3 _7500 = float3(_7493, _7497, _7499);
                                    float _7517 = fast::min(fast::min(_7493, _7497), fast::min(0.5 - _7492, _7496 + 0.5)) - _7374;
                                    float _17492;
                                    if (_7517 >= 0.0)
                                    {
                                        float _7565 = float(_340._m29[_17367]._m4 + _7395);
                                        int _17486;
                                        float _17487;
                                        _17487 = 0.0;
                                        _17486 = -1;
                                        float _17498;
                                        for (; _17486 <= 1; _17487 = _17498, _17486++)
                                        {
                                            _17498 = _17487;
                                            for (int _17496 = -1; _17496 <= 1; )
                                            {
                                                float4 _7592 = float4(_7500.xy + (float2(float(_17486), float(_17496)) * _7246), _7565, _7499);
                                                _17498 += _1775.sample_compare(_1775Smplr, _7592.xy, uint(rint(_7592.z)), _7499);
                                                _17496++;
                                                continue;
                                            }
                                        }
                                        float _7606 = _17487 * 0.111111111938953399658203125;
                                        float _17488;
                                        if (((_17478 + 2) == _340._m29[_17367]._m3) && _7401)
                                        {
                                            _17488 = mix(1.0, _7606, fast::clamp(_7517 / _340._m29[_17367]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17488 = _7606;
                                        }
                                        _17492 = mix(_17488, _17481, _7271);
                                    }
                                    else
                                    {
                                        float _17493;
                                        if (_7401)
                                        {
                                            _17493 = mix(1.0, _17481, _7271);
                                        }
                                        else
                                        {
                                            _17493 = _17481;
                                        }
                                        _17492 = _17493;
                                    }
                                    _17491 = _17492;
                                }
                                else
                                {
                                    _17491 = _17481;
                                }
                                _17503 = _17491;
                                _17494 = true;
                                break;
                            }
                            else
                            {
                                _17503 = _17507;
                                _17494 = false;
                                break;
                            }
                        }
                        if (_17494)
                        {
                            _17502 = _17503;
                            break;
                        }
                        _17502 = 1.0;
                        break;
                    } while(false);
                    float _7121 = _17521 * _17502;
                    if (_7121 <= 0.0)
                    {
                        _18277 = _17502;
                        _18132 = _17369;
                        _18131 = _17368;
                        continue;
                    }
                    float3 _7626 = (_340._m29[_17367]._m1.xyz * _340._m29[_17367]._m1.w) * _340._m13;
                    float3 _7639 = powr(fast::max(mix(float3(dot(_7626, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7626, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7658 = fast::max(0.0, _7079);
                    float3 _7663 = fast::normalize(_7075 + _3587);
                    float _7676 = fast::max(0.0, dot(_3587, _17299));
                    float _7678 = _17298.w + 2.0;
                    float _7679 = 2.0 / _7678;
                    float _7685 = 1.0 - _7679;
                    float _7738 = 1.0 - fast::clamp(fast::max(0.0, dot(_7663, _3587)), 0.0, 1.0);
                    float _7741 = _7738 * _7738;
                    _18277 = _17502;
                    _18132 = _17369 + ((_7639 * _17475) * _7121);
                    _18131 = _17368 + (((_7639 * _7121) * (_15872.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4334, fast::max(_4336, _4338)), 0.0, 1.0)) - _15872.xyz) * ((_7741 * _7741) * _7738)))) * ((((_7678 * 0.5) * powr(fast::max(0.0, dot(_7663, _17299)), _17298.w)) * (0.5 / fast::max((_7676 * sqrt(((_7658 * _7658) * _7685) + _7679)) + (_7658 * sqrt(((_7676 * _7676) * _7685) + _7679)), 9.9999997473787516355514526367188e-05))) * _7658));
                }
                _17395 = _17299;
                _17391 = _15872;
                _17376 = _17368;
                _17371 = _17369;
                _17370 = _4715;
            }
            else
            {
                _17395 = _16472;
                _17391 = _16497;
                _17376 = float3(0.0);
                _17371 = float3(0.0);
                _17370 = float3(0.0);
            }
            float3 _17385;
            float3 _17386;
            float3 _17387;
            if (_4208 > 0.0)
            {
                float3 _4246 = float3(_4208);
                bool _7789;
                if (_3602)
                {
                    _7789 = (_1063._m7 & 120) == 0;
                }
                else
                {
                    _7789 = _3602;
                }
                float3 _7792 = fast::normalize(_3582._m1);
                float3 _17373;
                _17373 = float3(0.0);
                float3 _18133;
                for (int _17372 = 0; _17372 < _340._m27; _17373 = _18133, _17372++)
                {
                    float _7805 = dot(_340._m29[_17372]._m0.xyz, _7792);
                    float _17453;
                    if (_7789)
                    {
                        _17453 = fast::max(0.0, _7805);
                    }
                    else
                    {
                        _17453 = abs(_7805);
                    }
                    if (_17453 <= 0.0)
                    {
                        _18133 = _17373;
                        continue;
                    }
                    float _17455;
                    if (_340._m29[_17372]._m5 > 0.0)
                    {
                        _17455 = mix(1.0, _1660.sample(_1660Smplr, (((_3582._m0.xy + (_340._m41.xy * (_340._m41.z - _3582._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_17372]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17455 = 1.0;
                    }
                    float _17468;
                    if (_17455 > 0.0)
                    {
                        float _17458;
                        do
                        {
                            int _7921 = _340._m29[_17372]._m3 - 1;
                            if (_7921 < 0)
                            {
                                _17458 = 1.0;
                                break;
                            }
                            float4 _8002 = _340._m29[_17372]._m7[_7921] * float4(_3582._m0 + (_7792 * _340._m29[_17372]._m2[_7921 / 4][spvSMod(_7921, 4)]), 1.0);
                            float _8005 = _8002.x * 0.5;
                            float _8006 = _8005 + 0.5;
                            float _8009 = _8002.y * 0.5;
                            float _8010 = 0.5 - _8009;
                            float _8012 = _8002.z;
                            float _8030 = fast::min(fast::min(_8006, _8010), fast::min(0.5 - _8005, _8009 + 0.5)) - ((float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8030, 0.0) || _8030 < 0.0))
                            {
                                _17458 = 1.0;
                                break;
                            }
                            float4 _7957 = float4(_8006, _8010, float(_340._m29[_17372]._m4 + _7921), _8012);
                            float _7959 = _1775.sample_compare(_1775Smplr, _7957.xy, uint(rint(_7957.z)), _8012);
                            float _17457;
                            if (_340._m29[_17372]._m6 > 0.0)
                            {
                                _17457 = mix(1.0, _7959, fast::clamp(_8030 / _340._m29[_17372]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17457 = _7959;
                            }
                            _17458 = _17457;
                            break;
                        } while(false);
                        _17468 = _17455 * _17458;
                    }
                    else
                    {
                        _17468 = _17455;
                    }
                    float3 _8052 = (_340._m29[_17372]._m1.xyz * _340._m29[_17372]._m1.w) * _340._m13;
                    _18133 = _17373 + ((powr(fast::max(mix(float3(dot(_8052, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8052, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17453) * _17468);
                }
                _17387 = mix(_17370, _3582._m9, _4246);
                _17386 = mix(_17371, _3582._m10 + _17373, _4246);
                _17385 = _17376 * (1.0 - _4208);
            }
            else
            {
                _17387 = _17370;
                _17386 = _17371;
                _17385 = _17376;
            }
            float _4186 = 1.0 - (in.m_3524 * _340._m16);
            float4 _3738 = out.m_3576;
            float3 _8086 = powr(fast::max((powr(fast::max(_3738.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17387 * _4186) + _17386)) + _17385, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3576.x = _8086.x;
            out.m_3576.y = _8086.y;
            out.m_3576.z = _8086.z;
            if ((_1063._m7 & 65536) != int(0u))
            {
                float4 _8091 = _1481.sample(_1481Smplr, _3582._m7);
                float3 _17438;
                do
                {
                    float _8120 = 1.0 - _4208;
                    if (_8120 <= 0.0)
                    {
                        _17438 = out.m_3576.xyz;
                        break;
                    }
                    float3 _8131 = float3(_3582._m6, 2.0);
                    float4 _8132 = _1038.sample(_1038Smplr, _8131.xy, uint(rint(_8131.z)));
                    float3x3 _8144 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz));
                    float3 _8151 = _8144 * reflect(-_3587, _17395);
                    float _8219 = _8151.z;
                    float _8245 = fast::max(dot(_8151, _340._m31.xyz), 0.0);
                    float _8249 = 1.0 - abs(_8219);
                    float _17435;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _17435 = 0.0;
                            break;
                        }
                        float3 _8304 = fast::normalize(_8151);
                        float _8306 = _8304.z;
                        float _17434;
                        if (_8306 > 0.0)
                        {
                            float3 _8370 = -(_8144 * _340._m2[3].xyz);
                            float _8310 = _8370.z;
                            _17434 = fast::clamp((fast::max(_340._m35 - _8310, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_8310, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_8306 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17434 = 1.0;
                        }
                        _17435 = ((_340._m6.w * _340._m34) * (1.0 - smoothstep(0.0, _340._m7.z, _8306))) * mix(_17434, 1.0, _340._m36);
                        break;
                    } while(false);
                    float3 _17437;
                    _17437 = float3(0.0);
                    for (int _17436 = 0; _17436 < _340._m27; )
                    {
                        float3 _8434 = (_340._m29[_17436]._m1.xyz * _340._m29[_17436]._m1.w) * _340._m13;
                        _17437 += (powr(fast::max(mix(float3(dot(_8434, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8434, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_17436]._m0.z, 0.0));
                        _17436++;
                        continue;
                    }
                    float3 _8168 = mix(_17437 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_933.sample(_933Smplr, float3(-_8151.x, _8151.y, _8219), level(fast::clamp(7.0 - log2(_17391.w + 1.0), 0.0, 6.0))).xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_8245 * _8245) * _8245) * _8245) * _8249) * _8249) + (0.5 * powr(_8245, 64.0)))), _340._m6.xyz, float3(fast::max(_17435, _340._m6.w * _340._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8219)));
                    float _8455 = 1.0 - fast::clamp(dot(_17395, _3587), 0.0, 1.0);
                    float _8458 = _8455 * _8455;
                    _17438 = powr(fast::max(powr(fast::max(out.m_3576.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((((_17391.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17391.x, fast::max(_17391.y, _17391.z)), 0.0, 1.0)) - _17391.xyz) * ((_8458 * _8458) * _8455))) * mix(float3(dot(_8168, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8168, float3(0.1500000059604644775390625))) * powr(_8132.w, 4.0)) * _8091.y) * _4186) * _8120), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3576.x = _17438.x;
                out.m_3576.y = _17438.y;
                out.m_3576.z = _17438.z;
            }
            float4 _3777 = out.m_3576;
            float _8499 = _340._m6.w * _340._m34;
            float3 _8573 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
            float3 _8574 = -_8573;
            float _8526 = _8574.z;
            float _8530 = fast::min(_8526, _3582._m0.z);
            float _8534 = fast::max(_8526, _3582._m0.z);
            float _8537 = _8534 - _8530;
            float _17444;
            if (_8537 > 1.0)
            {
                _17444 = ((fast::min(_8534, _340._m35) - fast::min(_8530, _340._m35)) + (_340._m37 * (exp((-fast::max(fast::max(_8530, _340._m35) - _340._m35, 0.0)) / _340._m37) - exp((-fast::max(fast::max(_8534, _340._m35) - _340._m35, 0.0)) / _340._m37)))) / _8537;
            }
            else
            {
                _17444 = exp((-fast::max((0.5 * (_8530 + _8534)) - _340._m35, 0.0)) / _340._m37);
            }
            float3 _3790 = mix(_3777.xyz, _340._m6.xyz, float3(_8499 * smoothstep(_340._m7.x, fast::max(_340._m7.y, _340._m7.x + 1.0), _3592 * mix(_17444, 1.0, _340._m36))));
            out.m_3576.x = _3790.x;
            out.m_3576.y = _3790.y;
            out.m_3576.z = _3790.z;
            float _17449;
            do
            {
                if (_340._m6.w <= 0.0)
                {
                    _17449 = 0.0;
                    break;
                }
                float _17445;
                do
                {
                    if (_340._m28.y <= 0.0)
                    {
                        _17445 = 0.0;
                        break;
                    }
                    _17445 = smoothstep(_340._m28.x, fast::max(_340._m28.y, _340._m28.x + 1.0), distance(_8574, _3582._m0));
                    break;
                } while(false);
                float _17448;
                do
                {
                    if (_340._m7.w <= 0.0)
                    {
                        _17448 = 0.0;
                        break;
                    }
                    float _17447;
                    _17447 = 0.0;
                    for (int _17446 = 0; _17446 < 16; )
                    {
                        float2 _8741 = mix(_8574.xy, _3582._m0.xy, float2((float(_17446) + 0.5) * 0.0625));
                        float2 _8752 = fast::min(_8741 - _340._m8.xy, _340._m8.zw - _8741);
                        _17447 += (1.0 - smoothstep(0.0, _340._m7.w, fast::min(_8752.x, _8752.y)));
                        _17446++;
                        continue;
                    }
                    _17448 = 1.0 - exp(-(((_17447 * 0.375) * distance(_8574.xy, _3582._m0.xy)) / _340._m7.w));
                    break;
                } while(false);
                _17449 = _340._m6.w * fast::max(_17445, _17448);
                break;
            } while(false);
            if (_17449 > 0.0)
            {
                float4 _3806 = out.m_3576;
                float3 _8792 = fast::normalize(_3582._m0 + _8573);
                float4 _8826 = _933.sample(_933Smplr, float3(-_8792.x, _8792.yz));
                float _8849 = fast::max(dot(_8792, _340._m31.xyz), 0.0);
                float _8853 = 1.0 - abs(_8792.z);
                float _17451;
                do
                {
                    if (_340._m7.z <= 0.0)
                    {
                        _17451 = 0.0;
                        break;
                    }
                    float3 _8908 = fast::normalize(_8792);
                    float _8910 = _8908.z;
                    float _17450;
                    if (_8910 > 0.0)
                    {
                        _17450 = fast::clamp((fast::max(_340._m35 - _8526, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_8526, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_8910 * _340._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17450 = 1.0;
                    }
                    _17451 = (_8499 * (1.0 - smoothstep(0.0, _340._m7.z, _8910))) * mix(_17450, 1.0, _340._m36);
                    break;
                } while(false);
                float3 _3814 = mix(_3806.xyz, mix((_8826.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_8849 * _8849) * _8849) * _8849) * _8853) * _8853) + (0.5 * powr(_8849, 64.0)))), _340._m6.xyz, float3(fast::max(_17451, _340._m6.w * _340._m30.w))), float3(_17449));
                out.m_3576.x = _3814.x;
                out.m_3576.y = _3814.y;
                out.m_3576.z = _3814.z;
            }
        }
        else
        {
            float4 _16445;
            if ((_1063._m13 & 33554432) == 33554432)
            {
                float3 _9040 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
                float3 _9041 = -_9040;
                float3 _8996 = fast::normalize(_3582._m0 + _9040);
                float3 _9001 = faceforward(fast::normalize(_3582._m1), _8996, _3582._m1);
                float _9006 = fast::clamp(1.0 + dot(_9001, _8996), 0.0, 1.0);
                float3 _9009 = reflect(_8996, _9001);
                float4 _9057 = _933.sample(_933Smplr, float3(-_9009.x, _9009.yz));
                float _9080 = fast::max(dot(_9009, _340._m31.xyz), 0.0);
                float _9084 = 1.0 - abs(_9009.z);
                float _16444;
                do
                {
                    if (_340._m7.z <= 0.0)
                    {
                        _16444 = 0.0;
                        break;
                    }
                    float3 _9139 = fast::normalize(_9009);
                    float _9141 = _9139.z;
                    float _16443;
                    if (_9141 > 0.0)
                    {
                        float _9145 = _9041.z;
                        _16443 = fast::clamp((fast::max(_340._m35 - _9145, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_9145, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_9141 * _340._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16443 = 1.0;
                    }
                    _16444 = ((_340._m6.w * _340._m34) * (1.0 - smoothstep(0.0, _340._m7.z, _9141))) * mix(_16443, 1.0, _340._m36);
                    break;
                } while(false);
                float3 _9068 = mix((_9057.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_9080 * _9080) * _9080) * _9080) * _9084) * _9084) + (0.5 * powr(_9080, 64.0)))), _340._m6.xyz, float3(fast::max(_16444, _340._m6.w * _340._m30.w)));
                _16445 = float4(_9068, mix(0.07999999821186065673828125, 1.0, (((_9006 * _9006) * _9006) * _9006) * _9006)) * _3582._m8;
            }
            else
            {
                float4 _16442;
                do
                {
                    if ((_1063._m13 & 2048) == 2048)
                    {
                        _16442 = mix(_1179.sample(_1179Smplr, _3582._m6), _1183.sample(_1183Smplr, _3582._m6), float4(_1063._m20));
                        break;
                    }
                    _16442 = _1179.sample(_1179Smplr, _3582._m6);
                    break;
                } while(false);
                _16445 = _16442 * _3582._m8;
            }
            float4 _16448;
            if (_340._m26 == 2)
            {
                float3 _16446;
                do
                {
                    int3 _9303 = clamp(int3(floor(((_3582._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                    int _9330 = (((((_9303.z * int(_340._m5._m3.y)) + _9303.y) * int(_340._m5._m3.x)) + _9303.x) * 2) + 1;
                    if (_1392._m0[_9330] < 3)
                    {
                        _16446 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1392._m0[_9330] < 6)
                        {
                            _16446 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1392._m0[_9330] < 9)
                            {
                                _16446 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16446 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9252 = _16446 * (0.5 + dot(_16445.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16147 = _16445;
                _16147.x = _9252.x;
                _16147.y = _9252.y;
                _16147.z = _9252.z;
                _16448 = _16147;
            }
            else
            {
                _16448 = _16445;
            }
            out.m_3576 = _16448;
            if ((_1063._m13 & 65536) == 65536)
            {
                float _9367 = fast::clamp((_3592 - _340._m17) * 0.0078125, 0.0, 1.0);
                float3 _16640;
                float3 _16641;
                float3 _16646;
                if (_9367 < 1.0)
                {
                    float4 _16568;
                    float3 _16569;
                    if ((_1063._m13 & 131072) == 131072)
                    {
                        float _9444 = powr(1.0 + _1063._m10, 4.0);
                        _16569 = fast::normalize(_3582._m3);
                        _16568 = float4(_16448.xyz * powr(8.0 / (_9444 + 2.0), 0.4545454680919647216796875), _9444);
                    }
                    else
                    {
                        float3 _9506 = float3(_3582._m6, 1.0);
                        float3 _9517 = float3(_1063._m9, _1063._m9, 1.0);
                        float3 _9544 = float3(_3582._m6, 2.0);
                        float4 _9545 = _1038.sample(_1038Smplr, _9544.xy, uint(rint(_9544.z)));
                        float2 _9554;
                        _9554.x = _1038.calculate_clamped_lod(_1038Smplr, _3582._m6);
                        _9554.y = _1038.calculate_unclamped_lod(_1038Smplr, _3582._m6);
                        float3 _9565 = (_1038.sample(_1038Smplr, _9506.xy, uint(rint(_9506.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9577 = (_1038.sample(_1038Smplr, _9506.xy, uint(rint(_9506.z)), level(fast::max(1.0, _9554.x))).xyz * 2.0) - float3(1.0);
                        float _9615 = length(_9565);
                        float _9621 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9554.x, 0.0, 1.0);
                        float _9638 = length(_9577);
                        float _9594 = powr(1.0 + (_1063._m10 * _9545.w), 4.0);
                        _16569 = fast::normalize(float3x3(_3582._m4, _3582._m5, _3582._m3) * (((_1038.sample(_1038Smplr, _9506.xy, uint(rint(_9506.z))).xyz * 2.0) - float3(1.0)) * _9517));
                        _16568 = float4(_9545.xyz, _9594 * fast::min(1.0 / (1.0 + (_9594 * ((1.0 / fast::clamp(length((_9565 * (fast::min(_9615 + _9621, fast::max(_9615, 1.0)) / _9615)) * _9517), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9594 * ((1.0 / fast::clamp(length((_9577 * (fast::min(_9638 + _9621, fast::max(_9638, 1.0)) / _9638)) * _9517), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9696 = powr(fast::max(_16568.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9493 = _9696.x;
                    float4 _16154;
                    _16154.x = _9493;
                    float _9495 = _9696.y;
                    _16154.y = _9495;
                    float _9497 = _9696.z;
                    _16154.z = _9497;
                    float _9704 = fract(sin(dot(_3582._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9379 = sin(_9704);
                    float _9381 = cos(_9704);
                    float3 _9819 = fast::normalize(_3582._m1);
                    float _9840 = 0.5 * _9819.z;
                    float4 _9879 = _1481.sample(_1481Smplr, _3582._m7);
                    float4 _9885 = _1481.sample(_1481Smplr, _3582._m7);
                    float _9851 = fast::max(0.25, _9879.y) * (1.0 - (_9885.x * _340._m16));
                    float3 _16571;
                    _16571 = float3(0.0);
                    for (int _16570 = 0; _16570 < _340._m27; )
                    {
                        float3 _9938 = (_340._m29[_16570]._m1.xyz * _340._m29[_16570]._m1.w) * _340._m13;
                        _16571 += (powr(fast::max(mix(float3(dot(_9938, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9938, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_340._m29[_16570]._m0.z, 0.0));
                        _16570++;
                        continue;
                    }
                    float3 _9874 = (powr(fast::max((powr(float3(2.0) + _933.sample(_933Smplr, _9819, level(6.0)).xyz, float3(2.0)) * float3(_340._m12)) * _9851, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9840)) + (((_16571 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9851), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9840));
                    float3 _16583;
                    float3 _16586;
                    if (_340._m23 == 0)
                    {
                        int3 _9979 = clamp(int3(floor(((_3582._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                        int _10000 = ((((_9979.z * int(_340._m5._m3.y)) + _9979.y) * int(_340._m5._m3.x)) + _9979.x) * 2;
                        int _10006 = _10000 + 1;
                        float3 _16584;
                        float3 _16587;
                        _16587 = float3(0.0);
                        _16584 = float3(0.0);
                        float3 _17205;
                        float3 _17206;
                        for (int _16572 = 0; _16572 < _1392._m0[_10006]; _16587 = _17206, _16584 = _17205, _16572++)
                        {
                            int _9749 = _1392._m0[_10000] + _16572;
                            do
                            {
                                float3 _10043 = _2957._m1[_1409._m0[_9749]]._m0.xyz - _3582._m0;
                                float _10052 = fast::clamp(1.0 - (length(_10043) / _2957._m1[_1409._m0[_9749]]._m0.w), 0.0, 1.0);
                                if (_10052 <= 0.0)
                                {
                                    _17206 = _16587;
                                    _17205 = _16584;
                                    break;
                                }
                                float3 _10066 = fast::normalize(_340._m2 * float4(_10043, 0.0)).xyz;
                                float _10081 = dot(_10066, _16569);
                                float _17053;
                                if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                                {
                                    _17053 = abs(_10081);
                                }
                                else
                                {
                                    _17053 = fast::max(0.0, _10081);
                                }
                                if ((_10052 * _17053) <= 0.0)
                                {
                                    _17206 = _16587;
                                    _17205 = _16584;
                                    break;
                                }
                                float3 _10153 = (_2957._m1[_1409._m0[_9749]]._m1.xyz * _2957._m1[_1409._m0[_9749]]._m1.w) * _340._m13;
                                float3 _10166 = powr(fast::max(mix(float3(dot(_10153, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10153, float3(_340._m14)) * _10052, float3(0.0)), float3(2.2000000476837158203125));
                                float _17111;
                                do
                                {
                                    if (_2957._m1[_1409._m0[_9749]]._m2.x < 0.0)
                                    {
                                        _17111 = 1.0;
                                        break;
                                    }
                                    float2 _10229 = float2(int2(_2205.get_width(), _2205.get_height()));
                                    float2 _10236 = _2957._m1[_1409._m0[_9749]]._m2 / _10229;
                                    float3 _10246 = _3582._m0 - _2957._m1[_1409._m0[_9749]]._m0.xyz;
                                    float _10258 = ((_2957._m1[_1409._m0[_9749]]._m0.w * 3.0) * (length(_10246) / _2957._m1[_1409._m0[_9749]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10280 = (_3582._m0 + ((_3582._m1 * _10258) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_10246)), 0.0)))) - _2957._m1[_1409._m0[_9749]]._m0.xyz;
                                    float _10286 = length(_10280) / _2957._m1[_1409._m0[_9749]]._m0.w;
                                    float3 _10417 = abs(_10280);
                                    float _10419 = _10417.x;
                                    float _10421 = _10417.y;
                                    bool _10422 = _10419 >= _10421;
                                    bool _10430;
                                    if (_10422)
                                    {
                                        _10430 = _10419 >= _10417.z;
                                    }
                                    else
                                    {
                                        _10430 = _10422;
                                    }
                                    int _17056;
                                    if (_10430)
                                    {
                                        _17056 = (_10280.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10456 = _10421 >= _10419;
                                        bool _10464;
                                        if (_10456)
                                        {
                                            _10464 = _10421 >= _10417.z;
                                        }
                                        else
                                        {
                                            _10464 = _10456;
                                        }
                                        int _17058;
                                        if (_10464)
                                        {
                                            _17058 = (_10280.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17058 = (_10280.z > 0.0) ? 4 : 5;
                                        }
                                        _17056 = _17058;
                                    }
                                    float3 _17061;
                                    float3 _17066;
                                    if (_17056 == 0)
                                    {
                                        _17066 = float3(0.0, -1.0, 0.0);
                                        _17061 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17062;
                                        float3 _17067;
                                        if (_17056 == 1)
                                        {
                                            _17067 = float3(0.0, -1.0, 0.0);
                                            _17062 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17063;
                                            float3 _17068;
                                            if (_17056 == 2)
                                            {
                                                _17068 = float3(0.0, 0.0, 1.0);
                                                _17063 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10528 = _17056 == 3;
                                                float3 _17064;
                                                if (_10528)
                                                {
                                                    _17064 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17064 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17056 == 4));
                                                }
                                                _17068 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10528));
                                                _17063 = _17064;
                                            }
                                            _17067 = _17068;
                                            _17062 = _17063;
                                        }
                                        _17066 = _17067;
                                        _17061 = _17062;
                                    }
                                    float2 _10298 = float2(0.5) / _10229;
                                    float2 _10301 = _10236 + _10298;
                                    float2 _10307 = (_10236 + float2(0.03125)) - _10298;
                                    float _10314 = _10052 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                    int _17071;
                                    if (_10314 > 0.300000011920928955078125)
                                    {
                                        _17071 = 1;
                                    }
                                    else
                                    {
                                        _17071 = (_10314 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10327 = max(1, (_340._m18 / _17071));
                                    float _17073;
                                    _17073 = 0.0;
                                    float _10401;
                                    for (int _17072 = 0; _17072 < _10327; _17073 = _10401, _17072++)
                                    {
                                        float3 _10373 = _10280 + (((_17061 * ((_9381 * _2472[_17072].x) - (_9379 * _2472[_17072].y))) - (_17066 * ((_9379 * _2472[_17072].x) + (_9381 * _2472[_17072].y)))) * _10258);
                                        float3 _10545 = abs(_10373);
                                        float _10547 = _10545.x;
                                        float _10549 = _10545.y;
                                        bool _10550 = _10547 >= _10549;
                                        bool _10558;
                                        if (_10550)
                                        {
                                            _10558 = _10547 >= _10545.z;
                                        }
                                        else
                                        {
                                            _10558 = _10550;
                                        }
                                        float _17074;
                                        float _17079;
                                        float _17084;
                                        int _17089;
                                        if (_10558)
                                        {
                                            bool _10564 = _10373.x > 0.0;
                                            float _17075;
                                            if (_10564)
                                            {
                                                _17075 = -_10373.z;
                                            }
                                            else
                                            {
                                                _17075 = _10373.z;
                                            }
                                            _17089 = _10564 ? 0 : 1;
                                            _17084 = _10547;
                                            _17079 = -_10373.y;
                                            _17074 = _17075;
                                        }
                                        else
                                        {
                                            bool _10584 = _10549 >= _10547;
                                            bool _10592;
                                            if (_10584)
                                            {
                                                _10592 = _10549 >= _10545.z;
                                            }
                                            else
                                            {
                                                _10592 = _10584;
                                            }
                                            float _17076;
                                            float _17081;
                                            float _17086;
                                            int _17091;
                                            if (_10592)
                                            {
                                                bool _10598 = _10373.y > 0.0;
                                                float _17082;
                                                if (_10598)
                                                {
                                                    _17082 = _10373.z;
                                                }
                                                else
                                                {
                                                    _17082 = -_10373.z;
                                                }
                                                _17091 = _10598 ? 2 : 3;
                                                _17086 = _10549;
                                                _17081 = _17082;
                                                _17076 = _10373.x;
                                            }
                                            else
                                            {
                                                bool _10616 = _10373.z > 0.0;
                                                float _17078;
                                                if (_10616)
                                                {
                                                    _17078 = _10373.x;
                                                }
                                                else
                                                {
                                                    _17078 = -_10373.x;
                                                }
                                                _17091 = _10616 ? 4 : 5;
                                                _17086 = _10545.z;
                                                _17081 = -_10373.y;
                                                _17076 = _17078;
                                            }
                                            _17089 = _17091;
                                            _17084 = _17086;
                                            _17079 = _17081;
                                            _17074 = _17076;
                                        }
                                        float2 _10641 = (float2(_17074, _17079) / float2(2.0 * _17084)) + float2(0.5);
                                        _10641.y = 1.0 - _10641.y;
                                        float3 _10397 = float3(fast::clamp(_10236 + (_10641 * float2(0.03125)), _10301, _10307), _10286);
                                        float _17094;
                                        do
                                        {
                                            if (_17089 == 0)
                                            {
                                                _17094 = _2205.sample_compare(_2205Smplr, _10397.xy, _10286);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17089 == 1)
                                                {
                                                    _17094 = _2216.sample_compare(_2216Smplr, _10397.xy, _10286);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17089 == 2)
                                                    {
                                                        _17094 = _2227.sample_compare(_2227Smplr, _10397.xy, _10286);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17089 == 3)
                                                        {
                                                            _17094 = _2238.sample_compare(_2238Smplr, _10397.xy, _10286);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17089 == 4)
                                                            {
                                                                _17094 = _2249.sample_compare(_2249Smplr, _10397.xy, _10286);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17094 = _2256.sample_compare(_2256Smplr, _10397.xy, _10286);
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
                                        _10401 = _17073 + _17094;
                                    }
                                    _17111 = _17073 / float(_10327);
                                    break;
                                } while(false);
                                if (_17111 <= 0.0)
                                {
                                    _17206 = _16587;
                                    _17205 = _16584;
                                    break;
                                }
                                float _10716 = fast::max(0.0, _10081);
                                float3 _10721 = fast::normalize(_10066 + _3587);
                                float _10734 = fast::max(0.0, dot(_3587, _16569));
                                float _10736 = _16568.w + 2.0;
                                float _10737 = 2.0 / _10736;
                                float _10743 = 1.0 - _10737;
                                float _10796 = 1.0 - fast::clamp(fast::max(0.0, dot(_10721, _3587)), 0.0, 1.0);
                                float _10799 = _10796 * _10796;
                                _17206 = _16587 + ((_10166 * _17053) * _17111);
                                _17205 = _16584 + (((_10166 * _17111) * (_16154.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9493, fast::max(_9495, _9497)), 0.0, 1.0)) - _16154.xyz) * ((_10799 * _10799) * _10796)))) * ((((_10736 * 0.5) * powr(fast::max(0.0, dot(_10721, _16569)), _16568.w)) * (0.5 / fast::max((_10734 * sqrt(((_10716 * _10716) * _10743) + _10737)) + (_10716 * sqrt(((_10734 * _10734) * _10743) + _10737)), 9.9999997473787516355514526367188e-05))) * _10716));
                                break;
                            } while(false);
                        }
                        _16586 = _16587;
                        _16583 = _16584;
                    }
                    else
                    {
                        _16586 = float3(0.0);
                        _16583 = float3(0.0);
                    }
                    float3 _16582;
                    float3 _16585;
                    _16585 = _16586;
                    _16582 = _16583;
                    spvUnsafeArray<uint4, 4> _9717;
                    float3 _17953;
                    float3 _17954;
                    for (int _16573 = 0; _16573 < _2987._m0; _16585 = _17954, _16582 = _17953, _16573++)
                    {
                        _9717[0] = _2994._m0[0u];
                        _9717[1] = _2994._m0[1u];
                        _9717[2] = _2994._m0[2u];
                        _9717[3] = _2994._m0[3u];
                        if ((_9717[_16573 >> 7][(_16573 >> 5) & 3] & (1u << uint(_16573 & 31))) != 0u)
                        {
                            float3 _17025;
                            float3 _17026;
                            do
                            {
                                float3 _10865 = _2987._m1[_16573]._m0.xyz - _3582._m0;
                                float _10874 = fast::clamp(1.0 - (length(_10865) / _2987._m1[_16573]._m0.w), 0.0, 1.0);
                                if (_10874 <= 0.0)
                                {
                                    _17026 = _16585;
                                    _17025 = _16582;
                                    break;
                                }
                                float3 _10888 = fast::normalize(_340._m2 * float4(_10865, 0.0)).xyz;
                                float _10903 = dot(_10888, _16569);
                                float _16873;
                                if ((((_1063._m7 & 112) != int(0u)) || ((_1063._m7 & 8) != int(0u))) || (_1063._m13 != 0))
                                {
                                    _16873 = abs(_10903);
                                }
                                else
                                {
                                    _16873 = fast::max(0.0, _10903);
                                }
                                if ((_10874 * _16873) <= 0.0)
                                {
                                    _17026 = _16585;
                                    _17025 = _16582;
                                    break;
                                }
                                float3 _10975 = (_2987._m1[_16573]._m1.xyz * _2987._m1[_16573]._m1.w) * _340._m13;
                                float3 _10988 = powr(fast::max(mix(float3(dot(_10975, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10975, float3(_340._m14)) * _10874, float3(0.0)), float3(2.2000000476837158203125));
                                float _16931;
                                do
                                {
                                    if (_2987._m1[_16573]._m2.x < 0.0)
                                    {
                                        _16931 = 1.0;
                                        break;
                                    }
                                    float2 _11051 = float2(int2(_2205.get_width(), _2205.get_height()));
                                    float2 _11058 = _2987._m1[_16573]._m2 / _11051;
                                    float3 _11068 = _3582._m0 - _2987._m1[_16573]._m0.xyz;
                                    float _11080 = ((_2987._m1[_16573]._m0.w * 3.0) * (length(_11068) / _2987._m1[_16573]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11102 = (_3582._m0 + ((_3582._m1 * _11080) * (1.0 - fast::max(dot(_3582._m1, fast::normalize(-_11068)), 0.0)))) - _2987._m1[_16573]._m0.xyz;
                                    float _11108 = length(_11102) / _2987._m1[_16573]._m0.w;
                                    float3 _11239 = abs(_11102);
                                    float _11241 = _11239.x;
                                    float _11243 = _11239.y;
                                    bool _11244 = _11241 >= _11243;
                                    bool _11252;
                                    if (_11244)
                                    {
                                        _11252 = _11241 >= _11239.z;
                                    }
                                    else
                                    {
                                        _11252 = _11244;
                                    }
                                    int _16876;
                                    if (_11252)
                                    {
                                        _16876 = (_11102.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11278 = _11243 >= _11241;
                                        bool _11286;
                                        if (_11278)
                                        {
                                            _11286 = _11243 >= _11239.z;
                                        }
                                        else
                                        {
                                            _11286 = _11278;
                                        }
                                        int _16878;
                                        if (_11286)
                                        {
                                            _16878 = (_11102.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16878 = (_11102.z > 0.0) ? 4 : 5;
                                        }
                                        _16876 = _16878;
                                    }
                                    float3 _16881;
                                    float3 _16886;
                                    if (_16876 == 0)
                                    {
                                        _16886 = float3(0.0, -1.0, 0.0);
                                        _16881 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16882;
                                        float3 _16887;
                                        if (_16876 == 1)
                                        {
                                            _16887 = float3(0.0, -1.0, 0.0);
                                            _16882 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16883;
                                            float3 _16888;
                                            if (_16876 == 2)
                                            {
                                                _16888 = float3(0.0, 0.0, 1.0);
                                                _16883 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11350 = _16876 == 3;
                                                float3 _16884;
                                                if (_11350)
                                                {
                                                    _16884 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16884 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16876 == 4));
                                                }
                                                _16888 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11350));
                                                _16883 = _16884;
                                            }
                                            _16887 = _16888;
                                            _16882 = _16883;
                                        }
                                        _16886 = _16887;
                                        _16881 = _16882;
                                    }
                                    float2 _11120 = float2(0.5) / _11051;
                                    float2 _11123 = _11058 + _11120;
                                    float2 _11129 = (_11058 + float2(0.03125)) - _11120;
                                    float _11136 = _10874 * fast::clamp(1.0 - (_3592 * 0.00048828125), 0.0, 1.0);
                                    int _16891;
                                    if (_11136 > 0.300000011920928955078125)
                                    {
                                        _16891 = 1;
                                    }
                                    else
                                    {
                                        _16891 = (_11136 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11149 = max(1, (_340._m18 / _16891));
                                    float _16893;
                                    _16893 = 0.0;
                                    float _11223;
                                    for (int _16892 = 0; _16892 < _11149; _16893 = _11223, _16892++)
                                    {
                                        float3 _11195 = _11102 + (((_16881 * ((_9381 * _2472[_16892].x) - (_9379 * _2472[_16892].y))) - (_16886 * ((_9379 * _2472[_16892].x) + (_9381 * _2472[_16892].y)))) * _11080);
                                        float3 _11367 = abs(_11195);
                                        float _11369 = _11367.x;
                                        float _11371 = _11367.y;
                                        bool _11372 = _11369 >= _11371;
                                        bool _11380;
                                        if (_11372)
                                        {
                                            _11380 = _11369 >= _11367.z;
                                        }
                                        else
                                        {
                                            _11380 = _11372;
                                        }
                                        float _16894;
                                        float _16899;
                                        float _16904;
                                        int _16909;
                                        if (_11380)
                                        {
                                            bool _11386 = _11195.x > 0.0;
                                            float _16895;
                                            if (_11386)
                                            {
                                                _16895 = -_11195.z;
                                            }
                                            else
                                            {
                                                _16895 = _11195.z;
                                            }
                                            _16909 = _11386 ? 0 : 1;
                                            _16904 = _11369;
                                            _16899 = -_11195.y;
                                            _16894 = _16895;
                                        }
                                        else
                                        {
                                            bool _11406 = _11371 >= _11369;
                                            bool _11414;
                                            if (_11406)
                                            {
                                                _11414 = _11371 >= _11367.z;
                                            }
                                            else
                                            {
                                                _11414 = _11406;
                                            }
                                            float _16896;
                                            float _16901;
                                            float _16906;
                                            int _16911;
                                            if (_11414)
                                            {
                                                bool _11420 = _11195.y > 0.0;
                                                float _16902;
                                                if (_11420)
                                                {
                                                    _16902 = _11195.z;
                                                }
                                                else
                                                {
                                                    _16902 = -_11195.z;
                                                }
                                                _16911 = _11420 ? 2 : 3;
                                                _16906 = _11371;
                                                _16901 = _16902;
                                                _16896 = _11195.x;
                                            }
                                            else
                                            {
                                                bool _11438 = _11195.z > 0.0;
                                                float _16898;
                                                if (_11438)
                                                {
                                                    _16898 = _11195.x;
                                                }
                                                else
                                                {
                                                    _16898 = -_11195.x;
                                                }
                                                _16911 = _11438 ? 4 : 5;
                                                _16906 = _11367.z;
                                                _16901 = -_11195.y;
                                                _16896 = _16898;
                                            }
                                            _16909 = _16911;
                                            _16904 = _16906;
                                            _16899 = _16901;
                                            _16894 = _16896;
                                        }
                                        float2 _11463 = (float2(_16894, _16899) / float2(2.0 * _16904)) + float2(0.5);
                                        _11463.y = 1.0 - _11463.y;
                                        float3 _11219 = float3(fast::clamp(_11058 + (_11463 * float2(0.03125)), _11123, _11129), _11108);
                                        float _16914;
                                        do
                                        {
                                            if (_16909 == 0)
                                            {
                                                _16914 = _2205.sample_compare(_2205Smplr, _11219.xy, _11108);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16909 == 1)
                                                {
                                                    _16914 = _2216.sample_compare(_2216Smplr, _11219.xy, _11108);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16909 == 2)
                                                    {
                                                        _16914 = _2227.sample_compare(_2227Smplr, _11219.xy, _11108);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16909 == 3)
                                                        {
                                                            _16914 = _2238.sample_compare(_2238Smplr, _11219.xy, _11108);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16909 == 4)
                                                            {
                                                                _16914 = _2249.sample_compare(_2249Smplr, _11219.xy, _11108);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16914 = _2256.sample_compare(_2256Smplr, _11219.xy, _11108);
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
                                        _11223 = _16893 + _16914;
                                    }
                                    _16931 = _16893 / float(_11149);
                                    break;
                                } while(false);
                                if (_16931 <= 0.0)
                                {
                                    _17026 = _16585;
                                    _17025 = _16582;
                                    break;
                                }
                                float _11538 = fast::max(0.0, _10903);
                                float3 _11543 = fast::normalize(_10888 + _3587);
                                float _11556 = fast::max(0.0, dot(_3587, _16569));
                                float _11558 = _16568.w + 2.0;
                                float _11559 = 2.0 / _11558;
                                float _11565 = 1.0 - _11559;
                                float _11618 = 1.0 - fast::clamp(fast::max(0.0, dot(_11543, _3587)), 0.0, 1.0);
                                float _11621 = _11618 * _11618;
                                _17026 = _16585 + ((_10988 * _16873) * _16931);
                                _17025 = _16582 + (((_10988 * _16931) * (_16154.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9493, fast::max(_9495, _9497)), 0.0, 1.0)) - _16154.xyz) * ((_11621 * _11621) * _11618)))) * ((((_11558 * 0.5) * powr(fast::max(0.0, dot(_11543, _16569)), _16568.w)) * (0.5 / fast::max((_11556 * sqrt(((_11538 * _11538) * _11565) + _11559)) + (_11538 * sqrt(((_11556 * _11556) * _11565) + _11559)), 9.9999997473787516355514526367188e-05))) * _11538));
                                break;
                            } while(false);
                            _17954 = _17026;
                            _17953 = _17025;
                        }
                        else
                        {
                            _17954 = _16585;
                            _17953 = _16582;
                        }
                    }
                    float3 _16636;
                    do
                    {
                        float4 _11737 = _1466.sample(_1466Smplr, _3582._m7);
                        float3 _11745 = ((_11737.xyz * 2.0) - float3(1.0)) * _340._m15;
                        float _11663 = length(_11745);
                        if (_11663 == 0.0)
                        {
                            _16636 = _16585;
                            break;
                        }
                        float _11689 = _11663 * ((dot(_3582._m3, fast::normalize(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz) * _11745)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11689 == 0.0)
                        {
                            _16636 = _16585;
                            break;
                        }
                        float3 _11705 = (_3582._m0 * 0.0500000007450580596923828125) + float3(float(_340._m11) * 0.0005000000237487256526947021484375);
                        float3 _11760 = floor(_11705);
                        float3 _11763 = _11705 - _11760;
                        float3 _11771 = (_11763 * _11763) * (float3(3.0) - (_11763 * 2.0));
                        float3 _11845 = fract(_11760 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11854 = _11845 + float3(dot(_11845, _11845.yxz + float3(19.1900005340576171875)));
                        float _11856 = _11854.x;
                        float _11858 = _11854.y;
                        float _11861 = _11854.z;
                        float3 _11888 = fract((_11760 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11897 = _11888 + float3(dot(_11888, _11888.yxz + float3(19.1900005340576171875)));
                        float _11899 = _11897.x;
                        float _11901 = _11897.y;
                        float _11904 = _11897.z;
                        float _11785 = _11771.x;
                        float3 _11931 = fract((_11760 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11940 = _11931 + float3(dot(_11931, _11931.yxz + float3(19.1900005340576171875)));
                        float _11942 = _11940.x;
                        float _11944 = _11940.y;
                        float _11947 = _11940.z;
                        float3 _11974 = fract((_11760 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11983 = _11974 + float3(dot(_11974, _11974.yxz + float3(19.1900005340576171875)));
                        float _11985 = _11983.x;
                        float _11987 = _11983.y;
                        float _11990 = _11983.z;
                        float _11803 = _11771.z;
                        float3 _12017 = fract((_11760 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12026 = _12017 + float3(dot(_12017, _12017.yxz + float3(19.1900005340576171875)));
                        float _12028 = _12026.x;
                        float _12030 = _12026.y;
                        float _12033 = _12026.z;
                        float3 _12060 = fract((_11760 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12069 = _12060 + float3(dot(_12060, _12060.yxz + float3(19.1900005340576171875)));
                        float _12071 = _12069.x;
                        float _12073 = _12069.y;
                        float _12076 = _12069.z;
                        float3 _12103 = fract((_11760 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12112 = _12103 + float3(dot(_12103, _12103.yxz + float3(19.1900005340576171875)));
                        float _12114 = _12112.x;
                        float _12116 = _12112.y;
                        float _12119 = _12112.z;
                        float3 _12146 = fract((_11760 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12155 = _12146 + float3(dot(_12146, _12146.yxz + float3(19.1900005340576171875)));
                        float _12157 = _12155.x;
                        float _12159 = _12155.y;
                        float _12162 = _12155.z;
                        float _11840 = mix(mix(mix(dot(_11763, float3(-1.0) + (fract(float3((_11856 + _11858) * _11861, (_11856 + _11861) * _11858, (_11858 + _11861) * _11856)) * 2.0)), dot(_11763 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11899 + _11901) * _11904, (_11899 + _11904) * _11901, (_11901 + _11904) * _11899)) * 2.0)), _11785), mix(dot(_11763 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11942 + _11944) * _11947, (_11942 + _11947) * _11944, (_11944 + _11947) * _11942)) * 2.0)), dot(_11763 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11985 + _11987) * _11990, (_11985 + _11990) * _11987, (_11987 + _11990) * _11985)) * 2.0)), _11785), _11803), mix(mix(dot(_11763 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12028 + _12030) * _12033, (_12028 + _12033) * _12030, (_12030 + _12033) * _12028)) * 2.0)), dot(_11763 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12071 + _12073) * _12076, (_12071 + _12076) * _12073, (_12073 + _12076) * _12071)) * 2.0)), _11785), mix(dot(_11763 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12114 + _12116) * _12119, (_12114 + _12119) * _12116, (_12116 + _12119) * _12114)) * 2.0)), dot(_11763 - float3(1.0), float3(-1.0) + (fract(float3((_12157 + _12159) * _12162, (_12157 + _12162) * _12159, (_12159 + _12162) * _12157)) * 2.0)), _11785), _11803), _11771.y);
                        _16636 = _16585 + fast::max(float3(0.0), ((_9874 + _16585) * _11689) * fast::clamp(powr(1.019999980926513671875 - abs(_11840), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12207 = (_1063._m7 & 112) != int(0u);
                    bool _12211 = (_1063._m7 & 8) != int(0u);
                    bool _12214 = _1063._m13 != 0;
                    float3 _16638;
                    float3 _16639;
                    _16639 = _16636;
                    _16638 = _16582;
                    float3 _17967;
                    float3 _17968;
                    float _18113;
                    float _16786;
                    for (int _16637 = 0; _16637 < _340._m27; _16786 = _18113, _16639 = _17968, _16638 = _17967, _16637++)
                    {
                        float3 _12234 = fast::normalize(_340._m2 * float4(_340._m29[_16637]._m0.xyz, 0.0)).xyz;
                        float _12238 = dot(_12234, _16569);
                        float _16754;
                        if ((_12207 || _12211) || _12214)
                        {
                            _16754 = abs(_12238);
                        }
                        else
                        {
                            _16754 = fast::max(0.0, _12238);
                        }
                        if (_16754 <= 0.0)
                        {
                            _18113 = _16786;
                            _17968 = _16639;
                            _17967 = _16638;
                            continue;
                        }
                        float _16802;
                        if (_340._m29[_16637]._m5 > 0.0)
                        {
                            float _12353 = mix(1.0, _1660.sample(_1660Smplr, (((_3582._m0.xy + (_340._m41.xy * (_340._m41.z - _3582._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_16637]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                            if (_12353 <= 0.0)
                            {
                                _18113 = _16786;
                                _17968 = _16639;
                                _17967 = _16638;
                                continue;
                            }
                            _16802 = _12353;
                        }
                        else
                        {
                            _16802 = 1.0;
                        }
                        float _16781;
                        do
                        {
                            if (_340._m29[_16637]._m3 == 0)
                            {
                                _16781 = 1.0;
                                break;
                            }
                            float2 _12405 = float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy);
                            bool _16773;
                            float _16782;
                            int _16757 = 0;
                            for (;;)
                            {
                                if (_16757 < _340._m29[_16637]._m3)
                                {
                                    int _12488 = _16757 / 4;
                                    int _12490 = spvSMod(_16757, 4);
                                    float4 _12506 = _340._m29[_16637]._m7[_16757] * float4(_3582._m0 + (_9819 * _340._m29[_16637]._m2[_12488][_12490]), 1.0);
                                    float _12509 = _12506.x * 0.5;
                                    float _12510 = _12509 + 0.5;
                                    float _12513 = _12506.y * 0.5;
                                    float _12514 = 0.5 - _12513;
                                    float _12516 = _12506.z;
                                    float3 _12517 = float3(_12510, _12514, _12516);
                                    float _12533 = _12405.x * 2.0;
                                    float _12534 = fast::min(fast::min(_12510, _12514), fast::min(0.5 - _12509, _12513 + 0.5)) - _12533;
                                    if ((isunordered(_12534, 0.0) || _12534 < 0.0))
                                    {
                                        _16757++;
                                        continue;
                                    }
                                    float _12582 = float(_340._m29[_16637]._m4 + _16757);
                                    int _16758;
                                    float _16759;
                                    _16759 = 0.0;
                                    _16758 = -1;
                                    float _16780;
                                    for (; _16758 <= 1; _16759 = _16780, _16758++)
                                    {
                                        _16780 = _16759;
                                        for (int _16778 = -1; _16778 <= 1; )
                                        {
                                            float4 _12609 = float4(_12517.xy + (float2(float(_16758), float(_16778)) * _12405), _12582, _12516);
                                            _16780 += _1775.sample_compare(_1775Smplr, _12609.xy, uint(rint(_12609.z)), _12516);
                                            _16778++;
                                            continue;
                                        }
                                    }
                                    float _12623 = _16759 * 0.111111111938953399658203125;
                                    int _12554 = _16757 + 1;
                                    bool _12560 = _340._m29[_16637]._m6 > 0.0;
                                    float _16760;
                                    if ((_12554 == _340._m29[_16637]._m3) && _12560)
                                    {
                                        _16760 = mix(1.0, _12623, fast::clamp(_12534 / _340._m29[_16637]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16760 = _12623;
                                    }
                                    float _12430 = _12534 * 10.0;
                                    bool _12432 = _12430 < 1.0;
                                    bool _12439;
                                    if (_12432)
                                    {
                                        _12439 = _12554 < _340._m29[_16637]._m3;
                                    }
                                    else
                                    {
                                        _12439 = _12432;
                                    }
                                    float _16770;
                                    if (_12439)
                                    {
                                        float4 _12648 = _340._m29[_16637]._m7[_12554] * float4(_3582._m0 + (_9819 * _340._m29[_16637]._m2[_12554 / 4][spvSMod(_12554, 4)]), 1.0);
                                        float _12651 = _12648.x * 0.5;
                                        float _12652 = _12651 + 0.5;
                                        float _12655 = _12648.y * 0.5;
                                        float _12656 = 0.5 - _12655;
                                        float _12658 = _12648.z;
                                        float3 _12659 = float3(_12652, _12656, _12658);
                                        float _12676 = fast::min(fast::min(_12652, _12656), fast::min(0.5 - _12651, _12655 + 0.5)) - _12533;
                                        float _16771;
                                        if (_12676 >= 0.0)
                                        {
                                            float _12724 = float(_340._m29[_16637]._m4 + _12554);
                                            int _16765;
                                            float _16766;
                                            _16766 = 0.0;
                                            _16765 = -1;
                                            float _16777;
                                            for (; _16765 <= 1; _16766 = _16777, _16765++)
                                            {
                                                _16777 = _16766;
                                                for (int _16775 = -1; _16775 <= 1; )
                                                {
                                                    float4 _12751 = float4(_12659.xy + (float2(float(_16765), float(_16775)) * _12405), _12724, _12658);
                                                    _16777 += _1775.sample_compare(_1775Smplr, _12751.xy, uint(rint(_12751.z)), _12658);
                                                    _16775++;
                                                    continue;
                                                }
                                            }
                                            float _12765 = _16766 * 0.111111111938953399658203125;
                                            float _16767;
                                            if (((_16757 + 2) == _340._m29[_16637]._m3) && _12560)
                                            {
                                                _16767 = mix(1.0, _12765, fast::clamp(_12676 / _340._m29[_16637]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16767 = _12765;
                                            }
                                            _16771 = mix(_16767, _16760, _12430);
                                        }
                                        else
                                        {
                                            float _16772;
                                            if (_12560)
                                            {
                                                _16772 = mix(1.0, _16760, _12430);
                                            }
                                            else
                                            {
                                                _16772 = _16760;
                                            }
                                            _16771 = _16772;
                                        }
                                        _16770 = _16771;
                                    }
                                    else
                                    {
                                        _16770 = _16760;
                                    }
                                    _16782 = _16770;
                                    _16773 = true;
                                    break;
                                }
                                else
                                {
                                    _16782 = _16786;
                                    _16773 = false;
                                    break;
                                }
                            }
                            if (_16773)
                            {
                                _16781 = _16782;
                                break;
                            }
                            _16781 = 1.0;
                            break;
                        } while(false);
                        float _12280 = _16802 * _16781;
                        if (_12280 <= 0.0)
                        {
                            _18113 = _16781;
                            _17968 = _16639;
                            _17967 = _16638;
                            continue;
                        }
                        float3 _12785 = (_340._m29[_16637]._m1.xyz * _340._m29[_16637]._m1.w) * _340._m13;
                        float3 _12798 = powr(fast::max(mix(float3(dot(_12785, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12785, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12817 = fast::max(0.0, _12238);
                        float3 _12822 = fast::normalize(_12234 + _3587);
                        float _12835 = fast::max(0.0, dot(_3587, _16569));
                        float _12837 = _16568.w + 2.0;
                        float _12838 = 2.0 / _12837;
                        float _12844 = 1.0 - _12838;
                        float _12897 = 1.0 - fast::clamp(fast::max(0.0, dot(_12822, _3587)), 0.0, 1.0);
                        float _12900 = _12897 * _12897;
                        _18113 = _16781;
                        _17968 = _16639 + ((_12798 * _16754) * _12280);
                        _17967 = _16638 + (((_12798 * _12280) * (_16154.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9493, fast::max(_9495, _9497)), 0.0, 1.0)) - _16154.xyz) * ((_12900 * _12900) * _12897)))) * ((((_12837 * 0.5) * powr(fast::max(0.0, dot(_12822, _16569)), _16568.w)) * (0.5 / fast::max((_12835 * sqrt(((_12817 * _12817) * _12844) + _12838)) + (_12817 * sqrt(((_12835 * _12835) * _12844) + _12838)), 9.9999997473787516355514526367188e-05))) * _12817));
                    }
                    _16646 = _16638;
                    _16641 = _16639;
                    _16640 = _9874;
                }
                else
                {
                    _16646 = float3(0.0);
                    _16641 = float3(0.0);
                    _16640 = float3(0.0);
                }
                float3 _16655;
                float3 _16656;
                float3 _16657;
                if (_9367 > 0.0)
                {
                    float3 _9405 = float3(_9367);
                    bool _12948;
                    if (_3602)
                    {
                        _12948 = (_1063._m7 & 120) == 0;
                    }
                    else
                    {
                        _12948 = _3602;
                    }
                    float3 _12951 = fast::normalize(_3582._m1);
                    float3 _16643;
                    _16643 = float3(0.0);
                    float3 _17969;
                    for (int _16642 = 0; _16642 < _340._m27; _16643 = _17969, _16642++)
                    {
                        float _12964 = dot(_340._m29[_16642]._m0.xyz, _12951);
                        float _16732;
                        if (_12948)
                        {
                            _16732 = fast::max(0.0, _12964);
                        }
                        else
                        {
                            _16732 = abs(_12964);
                        }
                        if (_16732 <= 0.0)
                        {
                            _17969 = _16643;
                            continue;
                        }
                        float _16734;
                        if (_340._m29[_16642]._m5 > 0.0)
                        {
                            _16734 = mix(1.0, _1660.sample(_1660Smplr, (((_3582._m0.xy + (_340._m41.xy * (_340._m41.z - _3582._m0.z))) - _340._m40.xy) * _340._m40.zw), level(0.0)).x, _340._m29[_16642]._m5 * fast::clamp(1.0 - ((_3582._m0.z - _340._m41.z) * _340._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16734 = 1.0;
                        }
                        float _16747;
                        if (_16734 > 0.0)
                        {
                            float _16737;
                            do
                            {
                                int _13080 = _340._m29[_16642]._m3 - 1;
                                if (_13080 < 0)
                                {
                                    _16737 = 1.0;
                                    break;
                                }
                                float4 _13161 = _340._m29[_16642]._m7[_13080] * float4(_3582._m0 + (_12951 * _340._m29[_16642]._m2[_13080 / 4][spvSMod(_13080, 4)]), 1.0);
                                float _13164 = _13161.x * 0.5;
                                float _13165 = _13164 + 0.5;
                                float _13168 = _13161.y * 0.5;
                                float _13169 = 0.5 - _13168;
                                float _13171 = _13161.z;
                                float _13189 = fast::min(fast::min(_13165, _13169), fast::min(0.5 - _13164, _13168 + 0.5)) - ((float2(1.0) / float2(int3(_1775.get_width(), _1775.get_height(), _1775.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13189, 0.0) || _13189 < 0.0))
                                {
                                    _16737 = 1.0;
                                    break;
                                }
                                float4 _13116 = float4(_13165, _13169, float(_340._m29[_16642]._m4 + _13080), _13171);
                                float _13118 = _1775.sample_compare(_1775Smplr, _13116.xy, uint(rint(_13116.z)), _13171);
                                float _16736;
                                if (_340._m29[_16642]._m6 > 0.0)
                                {
                                    _16736 = mix(1.0, _13118, fast::clamp(_13189 / _340._m29[_16642]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16736 = _13118;
                                }
                                _16737 = _16736;
                                break;
                            } while(false);
                            _16747 = _16734 * _16737;
                        }
                        else
                        {
                            _16747 = _16734;
                        }
                        float3 _13211 = (_340._m29[_16642]._m1.xyz * _340._m29[_16642]._m1.w) * _340._m13;
                        _17969 = _16643 + ((powr(fast::max(mix(float3(dot(_13211, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13211, float3(_340._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16732) * _16747);
                    }
                    _16657 = mix(_16640, _3582._m9, _9405);
                    _16656 = mix(_16641, _3582._m10 + _16643, _9405);
                    _16655 = _16646 * (1.0 - _9367);
                }
                else
                {
                    _16657 = _16640;
                    _16656 = _16641;
                    _16655 = _16646;
                }
                float4 _3898 = out.m_3576;
                float3 _13245 = powr(fast::max((powr(fast::max(_3898.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16657 * (1.0 - (in.m_3524 * _340._m16))) + _16656, float3(_1063._m18))) + (_16655 * _1063._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3576.x = _13245.x;
                out.m_3576.y = _13245.y;
                out.m_3576.z = _13245.z;
            }
            if ((_1063._m13 & 262144) == 262144)
            {
                float4 _3924 = out.m_3576;
                float3 _3926 = _3924.xyz + (_16448.xyz * _1063._m19);
                out.m_3576.x = _3926.x;
                out.m_3576.y = _3926.y;
                out.m_3576.z = _3926.z;
            }
            float4 _3934 = out.m_3576;
            float4 _16730;
            do
            {
                float _13378 = _340._m6.w * _340._m34;
                float3 _13452 = transpose(float3x3(_340._m2[0].xyz, _340._m2[1].xyz, _340._m2[2].xyz)) * _340._m2[3].xyz;
                float3 _13453 = -_13452;
                float _13405 = _13453.z;
                float _13409 = fast::min(_13405, _3582._m0.z);
                float _13413 = fast::max(_13405, _3582._m0.z);
                float _13416 = _13413 - _13409;
                float _16707;
                if (_13416 > 1.0)
                {
                    _16707 = ((fast::min(_13413, _340._m35) - fast::min(_13409, _340._m35)) + (_340._m37 * (exp((-fast::max(fast::max(_13409, _340._m35) - _340._m35, 0.0)) / _340._m37) - exp((-fast::max(fast::max(_13413, _340._m35) - _340._m35, 0.0)) / _340._m37)))) / _13416;
                }
                else
                {
                    _16707 = exp((-fast::max((0.5 * (_13409 + _13413)) - _340._m35, 0.0)) / _340._m37);
                }
                float _13392 = _13378 * smoothstep(_340._m7.x, fast::max(_340._m7.y, _340._m7.x + 1.0), _3592 * mix(_16707, 1.0, _340._m36));
                float _16712;
                do
                {
                    if (_340._m6.w <= 0.0)
                    {
                        _16712 = 0.0;
                        break;
                    }
                    float _16708;
                    do
                    {
                        if (_340._m28.y <= 0.0)
                        {
                            _16708 = 0.0;
                            break;
                        }
                        _16708 = smoothstep(_340._m28.x, fast::max(_340._m28.y, _340._m28.x + 1.0), distance(_13453, _3582._m0));
                        break;
                    } while(false);
                    float _16711;
                    do
                    {
                        if (_340._m7.w <= 0.0)
                        {
                            _16711 = 0.0;
                            break;
                        }
                        float _16710;
                        _16710 = 0.0;
                        for (int _16709 = 0; _16709 < 16; )
                        {
                            float2 _13620 = mix(_13453.xy, _3582._m0.xy, float2((float(_16709) + 0.5) * 0.0625));
                            float2 _13631 = fast::min(_13620 - _340._m8.xy, _340._m8.zw - _13620);
                            _16710 += (1.0 - smoothstep(0.0, _340._m7.w, fast::min(_13631.x, _13631.y)));
                            _16709++;
                            continue;
                        }
                        _16711 = 1.0 - exp(-(((_16710 * 0.375) * distance(_13453.xy, _3582._m0.xy)) / _340._m7.w));
                        break;
                    } while(false);
                    _16712 = _340._m6.w * fast::max(_16708, _16711);
                    break;
                } while(false);
                float _16719;
                if ((_1063._m13 & 16777216) == 16777216)
                {
                    _16719 = 1.0 - smoothstep(_1063._m23, _1063._m24, _3592);
                }
                else
                {
                    _16719 = 1.0;
                }
                if ((_1063._m13 & 67108864) == 67108864)
                {
                    float3 _13287 = mix(_3934.xyz, _340._m6.xyz, float3(_13392));
                    float4 _16399;
                    _16399.x = _13287.x;
                    _16399.y = _13287.y;
                    _16399.z = _13287.z;
                    float3 _13671 = fast::normalize(_3582._m0 + _13452);
                    float4 _13705 = _933.sample(_933Smplr, float3(-_13671.x, _13671.yz));
                    float _13728 = fast::max(dot(_13671, _340._m31.xyz), 0.0);
                    float _13732 = 1.0 - abs(_13671.z);
                    float _16725;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _16725 = 0.0;
                            break;
                        }
                        float3 _13787 = fast::normalize(_13671);
                        float _13789 = _13787.z;
                        float _16724;
                        if (_13789 > 0.0)
                        {
                            _16724 = fast::clamp((fast::max(_340._m35 - _13405, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_13405, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_13789 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16724 = 1.0;
                        }
                        _16725 = (_13378 * (1.0 - smoothstep(0.0, _340._m7.z, _13789))) * mix(_16724, 1.0, _340._m36);
                        break;
                    } while(false);
                    _16730 = float4(mix(_16399.xyz, mix((_13705.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_13728 * _13728) * _13728) * _13728) * _13732) * _13732) + (0.5 * powr(_13728, 64.0)))), _340._m6.xyz, float3(fast::max(_16725, _340._m6.w * _340._m30.w))), float3(_16712)), _3934.w * _16719);
                    break;
                }
                float4 _16731;
                if (_1063._m25 < 0.0)
                {
                    if (_16719 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13328 = mix(_3934.xyz, _340._m6.xyz, float3(_13392));
                    float4 _16421 = _3934;
                    _16421.x = _13328.x;
                    _16421.y = _13328.y;
                    _16421.z = _13328.z;
                    float3 _13872 = fast::normalize(_3582._m0 + _13452);
                    float4 _13906 = _933.sample(_933Smplr, float3(-_13872.x, _13872.yz));
                    float _13929 = fast::max(dot(_13872, _340._m31.xyz), 0.0);
                    float _13933 = 1.0 - abs(_13872.z);
                    float _16721;
                    do
                    {
                        if (_340._m7.z <= 0.0)
                        {
                            _16721 = 0.0;
                            break;
                        }
                        float3 _13988 = fast::normalize(_13872);
                        float _13990 = _13988.z;
                        float _16720;
                        if (_13990 > 0.0)
                        {
                            _16720 = fast::clamp((fast::max(_340._m35 - _13405, 0.0) + (_340._m37 * exp((-fast::max(fast::max(_13405, _340._m35) - _340._m35, 0.0)) / _340._m37))) / (_13990 * _340._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16720 = 1.0;
                        }
                        _16721 = (_13378 * (1.0 - smoothstep(0.0, _340._m7.z, _13990))) * mix(_16720, 1.0, _340._m36);
                        break;
                    } while(false);
                    float3 _13341 = mix(_16421.xyz, mix((_13906.xyz * _340._m30.xyz) + (_340._m33.xyz * ((((((_13929 * _13929) * _13929) * _13929) * _13933) * _13933) + (0.5 * powr(_13929, 64.0)))), _340._m6.xyz, float3(fast::max(_16721, _340._m6.w * _340._m30.w))), float3(_16712));
                    float4 _16434 = _16421;
                    _16434.x = _13341.x;
                    _16434.y = _13341.y;
                    _16434.z = _13341.z;
                    _16731 = _16434;
                }
                else
                {
                    _16731 = mix(float4(_1063._m25, _1063._m25, _1063._m25, _1063._m26), _3934, float4(((1.0 - _13392) * (1.0 - _16712)) * _16719));
                }
                _16730 = _16731;
                break;
            } while(false);
            out.m_3576 = _16730;
        }
        if (_340._m26 == 1)
        {
            float3 _17452;
            do
            {
                int3 _14117 = clamp(int3(floor(((_3582._m0 - _340._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_340._m5._m3.xyz) - int3(1));
                int _14144 = (((((_14117.z * int(_340._m5._m3.y)) + _14117.y) * int(_340._m5._m3.x)) + _14117.x) * 2) + 1;
                if (_1392._m0[_14144] < 3)
                {
                    _17452 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1392._m0[_14144] < 6)
                    {
                        _17452 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1392._m0[_14144] < 9)
                        {
                            _17452 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17452 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3576.x = _17452.x;
            out.m_3576.y = _17452.y;
            out.m_3576.z = _17452.z;
        }
        break;
    } while(false);
    return out;
}

