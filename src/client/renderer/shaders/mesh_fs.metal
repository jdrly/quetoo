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

struct _259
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

struct _327
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _332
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

struct _334
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _327 _m5;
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
    _332 _m29[2];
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

struct _1046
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

struct _1370
{
    int _m0[1];
};

struct _1387
{
    int _m0[1];
};

struct _2933
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2935
{
    int _m0;
    _2933 _m1[1];
};

struct _2965
{
    int _m0;
    _2933 _m1[1];
};

struct _2972
{
    uint4 _m0[4];
    float _m1;
};

constant float _16373 = {};
constant float3 _16380 = {};
constant float4 _16399 = {};
constant float4 _18252 = {};

constant spvUnsafeArray<float2, 16> _2452 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3526 [[color(0)]];
    float m_3515 [[color(1)]];
};

struct main0_in
{
    float3 m_3532_m0 [[user(locn0)]];
    float3 m_3532_m1 [[user(locn1)]];
    float3 m_3532_m2 [[user(locn2)]];
    float3 m_3532_m3 [[user(locn3)]];
    float3 m_3532_m4 [[user(locn4)]];
    float3 m_3532_m5 [[user(locn5)]];
    float2 m_3532_m6 [[user(locn6)]];
    float3 m_3532_m7 [[user(locn7)]];
    float4 m_3532_m8 [[user(locn8)]];
    float3 m_3532_m9 [[user(locn9)]];
    float3 m_3532_m10 [[user(locn10)]];
    float m_3532_m11 [[user(locn11)]];
    float m_3504 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2972& _2974 [[buffer(1)]], constant _1046& _1048 [[buffer(2)]], const device _2935& _2937 [[buffer(3)]], const device _2965& _2967 [[buffer(4)]], const device _1370& _1372 [[buffer(5)]], const device _1387& _1389 [[buffer(6)]], texture2d_array<float> _1023 [[texture(0)]], depth2d<float> _2185 [[texture(1)]], depth2d<float> _2196 [[texture(2)]], depth2d<float> _2207 [[texture(3)]], depth2d<float> _2218 [[texture(4)]], depth2d<float> _2229 [[texture(5)]], depth2d<float> _2236 [[texture(6)]], texture3d<float> _1446 [[texture(7)]], texture3d<float> _1461 [[texture(8)]], texturecube<float> _918 [[texture(9)]], texture2d<float> _1164 [[texture(10)]], texture2d<float> _1168 [[texture(11)]], depth2d_array<float> _1755 [[texture(12)]], texture2d<float> _1640 [[texture(13)]], sampler _1023Smplr [[sampler(0)]], sampler _2185Smplr [[sampler(1)]], sampler _2196Smplr [[sampler(2)]], sampler _2207Smplr [[sampler(3)]], sampler _2218Smplr [[sampler(4)]], sampler _2229Smplr [[sampler(5)]], sampler _2236Smplr [[sampler(6)]], sampler _1446Smplr [[sampler(7)]], sampler _1461Smplr [[sampler(8)]], sampler _918Smplr [[sampler(9)]], sampler _1164Smplr [[sampler(10)]], sampler _1168Smplr [[sampler(11)]], sampler _1755Smplr [[sampler(12)]], sampler _1640Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3532 = {};
    _3532._m0 = in.m_3532_m0;
    _3532._m1 = in.m_3532_m1;
    _3532._m2 = in.m_3532_m2;
    _3532._m3 = in.m_3532_m3;
    _3532._m4 = in.m_3532_m4;
    _3532._m5 = in.m_3532_m5;
    _3532._m6 = in.m_3532_m6;
    _3532._m7 = in.m_3532_m7;
    _3532._m8 = in.m_3532_m8;
    _3532._m9 = in.m_3532_m9;
    _3532._m10 = in.m_3532_m10;
    _3532._m11 = in.m_3532_m11;
    do
    {
        out.m_3515 = gl_FragCoord.z;
        if (_336._m25 != 0)
        {
            out.m_3526 = float4(1.0);
            break;
        }
        float3 _3537 = fast::normalize(-_3532._m2);
        float _3542 = length(_3532._m2);
        bool _3552 = _1048._m13 == 0;
        if (_3552)
        {
            float3 _3984 = float3(_3532._m6, 0.0);
            float4 _3985 = _1023.sample(_1023Smplr, _3984.xy, uint(rint(_3984.z)));
            float4 _17120;
            do
            {
                if (int3(_1023.get_width(), _1023.get_height(), _1023.get_array_size()).z < 4)
                {
                    _17120 = float4(0.0);
                    break;
                }
                float3 _4002 = float3(_3532._m6, 3.0);
                _17120 = _1023.sample(_1023Smplr, _4002.xy, uint(rint(_4002.z)));
                break;
            } while(false);
            float3 _3572 = _3985.xyz * (1.0 - _17120.w);
            _3985.x = _3572.x;
            _3985.y = _3572.y;
            _3985.z = _3572.z;
            float3 _3592 = _3985.xyz + ((_1048._m32[0] * _17120.x).xyz * _17120.w);
            float4 _15754 = _3985;
            _15754.x = _3592.x;
            _15754.y = _3592.y;
            _15754.z = _3592.z;
            float3 _3611 = _15754.xyz + ((_1048._m32[1] * _17120.y).xyz * _17120.w);
            float4 _15762 = _15754;
            _15762.x = _3611.x;
            _15762.y = _3611.y;
            _15762.z = _3611.z;
            float3 _3630 = _15762.xyz + ((_1048._m32[2] * _17120.z).xyz * _17120.w);
            float4 _15770 = _15762;
            _15770.x = _3630.x;
            _15770.y = _3630.y;
            _15770.z = _3630.z;
            float4 _17124;
            if (_336._m26 == 2)
            {
                float3 _17122;
                do
                {
                    int3 _4065 = clamp(int3(floor(((_3532._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4092 = (((((_4065.z * int(_336._m5._m3.y)) + _4065.y) * int(_336._m5._m3.x)) + _4065.x) * 2) + 1;
                    if (_1372._m0[_4092] < 3)
                    {
                        _17122 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1372._m0[_4092] < 6)
                        {
                            _17122 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1372._m0[_4092] < 9)
                            {
                                _17122 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17122 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4014 = _17122 * (0.5 + dot(_15770.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15779 = _15770;
                _15779.x = _4014.x;
                _15779.y = _4014.y;
                _15779.z = _4014.z;
                _17124 = _15779;
            }
            else
            {
                _17124 = _15770;
            }
            out.m_3526 = _17124 * _3532._m8;
            float _4129 = fast::clamp((_3542 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _17242;
            float3 _17243;
            float3 _17248;
            float4 _17263;
            float3 _17267;
            if (_4129 < 1.0)
            {
                float4 _17170;
                float3 _17171;
                if ((_1048._m13 & 131072) == 131072)
                {
                    float _4206 = powr(1.0 + _1048._m10, 4.0);
                    _17171 = fast::normalize(_3532._m3);
                    _17170 = float4(_17124.xyz * powr(8.0 / (_4206 + 2.0), 0.4545454680919647216796875), _4206);
                }
                else
                {
                    float3 _4268 = float3(_3532._m6, 1.0);
                    float3 _4279 = float3(_1048._m9, _1048._m9, 1.0);
                    float3 _4306 = float3(_3532._m6, 2.0);
                    float4 _4307 = _1023.sample(_1023Smplr, _4306.xy, uint(rint(_4306.z)));
                    float2 _4316;
                    _4316.x = _1023.calculate_clamped_lod(_1023Smplr, _3532._m6);
                    _4316.y = _1023.calculate_unclamped_lod(_1023Smplr, _3532._m6);
                    float3 _4327 = (_1023.sample(_1023Smplr, _4268.xy, uint(rint(_4268.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _4339 = (_1023.sample(_1023Smplr, _4268.xy, uint(rint(_4268.z)), level(fast::max(1.0, _4316.x))).xyz * 2.0) - float3(1.0);
                    float _4377 = length(_4327);
                    float _4383 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _4316.x, 0.0, 1.0);
                    float _4400 = length(_4339);
                    float _4356 = powr(1.0 + (_1048._m10 * _4307.w), 4.0);
                    _17171 = fast::normalize(float3x3(_3532._m4, _3532._m5, _3532._m3) * (((_1023.sample(_1023Smplr, _4268.xy, uint(rint(_4268.z))).xyz * 2.0) - float3(1.0)) * _4279));
                    _17170 = float4(_4307.xyz, _4356 * fast::min(1.0 / (1.0 + (_4356 * ((1.0 / fast::clamp(length((_4327 * (fast::min(_4377 + _4383, fast::max(_4377, 1.0)) / _4377)) * _4279), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4356 * ((1.0 / fast::clamp(length((_4339 * (fast::min(_4400 + _4383, fast::max(_4400, 1.0)) / _4400)) * _4279), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4458 = powr(fast::max(_17170.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4255 = _4458.x;
                float4 _15786 = _17170;
                _15786.x = _4255;
                float _4257 = _4458.y;
                _15786.y = _4257;
                float _4259 = _4458.z;
                _15786.z = _4259;
                float _4466 = fract(sin(dot(_3532._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4141 = sin(_4466);
                float _4143 = cos(_4466);
                float3 _4581 = fast::normalize(_3532._m1);
                float _4602 = 0.5 * _4581.z;
                float4 _4641 = _1461.sample(_1461Smplr, _3532._m7);
                float4 _4647 = _1461.sample(_1461Smplr, _3532._m7);
                float _4613 = fast::max(0.25, _4641.y) * (1.0 - (_4647.x * _336._m16));
                float3 _17173;
                _17173 = float3(0.0);
                for (int _17172 = 0; _17172 < _336._m27; )
                {
                    float3 _4700 = (_336._m29[_17172]._m1.xyz * _336._m29[_17172]._m1.w) * _336._m13;
                    _17173 += (powr(fast::max(mix(float3(dot(_4700, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4700, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_17172]._m0.z, 0.0));
                    _17172++;
                    continue;
                }
                float3 _4636 = (powr(fast::max((powr(float3(2.0) + _918.sample(_918Smplr, _4581, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4613, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4602)) + (((_17173 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4613), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4602));
                float3 _17185;
                float3 _17188;
                if (_336._m23 == 0)
                {
                    int3 _4741 = clamp(int3(floor(((_3532._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4762 = ((((_4741.z * int(_336._m5._m3.y)) + _4741.y) * int(_336._m5._m3.x)) + _4741.x) * 2;
                    int _4768 = _4762 + 1;
                    float3 _17186;
                    float3 _17189;
                    _17189 = float3(0.0);
                    _17186 = float3(0.0);
                    float3 _17793;
                    float3 _17794;
                    for (int _17174 = 0; _17174 < _1372._m0[_4768]; _17189 = _17794, _17186 = _17793, _17174++)
                    {
                        int _4511 = _1372._m0[_4762] + _17174;
                        do
                        {
                            float3 _4805 = _2937._m1[_1389._m0[_4511]]._m0.xyz - _3532._m0;
                            float _4814 = fast::clamp(1.0 - (length(_4805) / _2937._m1[_1389._m0[_4511]]._m0.w), 0.0, 1.0);
                            if (_4814 <= 0.0)
                            {
                                _17794 = _17189;
                                _17793 = _17186;
                                break;
                            }
                            float3 _4828 = fast::normalize(_336._m2 * float4(_4805, 0.0)).xyz;
                            float _4843 = dot(_4828, _17171);
                            float _17641;
                            if ((((_1048._m7 & 112) != int(0u)) || ((_1048._m7 & 8) != int(0u))) || (_1048._m13 != 0))
                            {
                                _17641 = abs(_4843);
                            }
                            else
                            {
                                _17641 = fast::max(0.0, _4843);
                            }
                            if ((_4814 * _17641) <= 0.0)
                            {
                                _17794 = _17189;
                                _17793 = _17186;
                                break;
                            }
                            float3 _4915 = (_2937._m1[_1389._m0[_4511]]._m1.xyz * _2937._m1[_1389._m0[_4511]]._m1.w) * _336._m13;
                            float3 _4928 = powr(fast::max(mix(float3(dot(_4915, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4915, float3(_336._m14)) * _4814, float3(0.0)), float3(2.2000000476837158203125));
                            float _17699;
                            do
                            {
                                if (_2937._m1[_1389._m0[_4511]]._m2.x < 0.0)
                                {
                                    _17699 = 1.0;
                                    break;
                                }
                                float2 _4991 = float2(int2(_2185.get_width(), _2185.get_height()));
                                float2 _4998 = _2937._m1[_1389._m0[_4511]]._m2 / _4991;
                                float3 _5008 = _3532._m0 - _2937._m1[_1389._m0[_4511]]._m0.xyz;
                                float _5020 = ((_2937._m1[_1389._m0[_4511]]._m0.w * 3.0) * (length(_5008) / _2937._m1[_1389._m0[_4511]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5042 = (_3532._m0 + ((_3532._m1 * _5020) * (1.0 - fast::max(dot(_3532._m1, fast::normalize(-_5008)), 0.0)))) - _2937._m1[_1389._m0[_4511]]._m0.xyz;
                                float _5048 = length(_5042) / _2937._m1[_1389._m0[_4511]]._m0.w;
                                float3 _5179 = abs(_5042);
                                float _5181 = _5179.x;
                                float _5183 = _5179.y;
                                bool _5184 = _5181 >= _5183;
                                bool _5192;
                                if (_5184)
                                {
                                    _5192 = _5181 >= _5179.z;
                                }
                                else
                                {
                                    _5192 = _5184;
                                }
                                int _17644;
                                if (_5192)
                                {
                                    _17644 = (_5042.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5218 = _5183 >= _5181;
                                    bool _5226;
                                    if (_5218)
                                    {
                                        _5226 = _5183 >= _5179.z;
                                    }
                                    else
                                    {
                                        _5226 = _5218;
                                    }
                                    int _17646;
                                    if (_5226)
                                    {
                                        _17646 = (_5042.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17646 = (_5042.z > 0.0) ? 4 : 5;
                                    }
                                    _17644 = _17646;
                                }
                                float3 _17649;
                                float3 _17654;
                                if (_17644 == 0)
                                {
                                    _17654 = float3(0.0, -1.0, 0.0);
                                    _17649 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17650;
                                    float3 _17655;
                                    if (_17644 == 1)
                                    {
                                        _17655 = float3(0.0, -1.0, 0.0);
                                        _17650 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17651;
                                        float3 _17656;
                                        if (_17644 == 2)
                                        {
                                            _17656 = float3(0.0, 0.0, 1.0);
                                            _17651 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5290 = _17644 == 3;
                                            float3 _17652;
                                            if (_5290)
                                            {
                                                _17652 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17652 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17644 == 4));
                                            }
                                            _17656 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5290));
                                            _17651 = _17652;
                                        }
                                        _17655 = _17656;
                                        _17650 = _17651;
                                    }
                                    _17654 = _17655;
                                    _17649 = _17650;
                                }
                                float2 _5060 = float2(0.5) / _4991;
                                float2 _5063 = _4998 + _5060;
                                float2 _5069 = (_4998 + float2(0.03125)) - _5060;
                                float _5076 = _4814 * fast::clamp(1.0 - (_3542 * 0.00048828125), 0.0, 1.0);
                                int _17659;
                                if (_5076 > 0.300000011920928955078125)
                                {
                                    _17659 = 1;
                                }
                                else
                                {
                                    _17659 = (_5076 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5089 = max(1, (_336._m18 / _17659));
                                float _17661;
                                _17661 = 0.0;
                                float _5163;
                                for (int _17660 = 0; _17660 < _5089; _17661 = _5163, _17660++)
                                {
                                    float3 _5135 = _5042 + (((_17649 * ((_4143 * _2452[_17660].x) - (_4141 * _2452[_17660].y))) - (_17654 * ((_4141 * _2452[_17660].x) + (_4143 * _2452[_17660].y)))) * _5020);
                                    float3 _5307 = abs(_5135);
                                    float _5309 = _5307.x;
                                    float _5311 = _5307.y;
                                    bool _5312 = _5309 >= _5311;
                                    bool _5320;
                                    if (_5312)
                                    {
                                        _5320 = _5309 >= _5307.z;
                                    }
                                    else
                                    {
                                        _5320 = _5312;
                                    }
                                    float _17662;
                                    float _17667;
                                    float _17672;
                                    int _17677;
                                    if (_5320)
                                    {
                                        bool _5326 = _5135.x > 0.0;
                                        float _17663;
                                        if (_5326)
                                        {
                                            _17663 = -_5135.z;
                                        }
                                        else
                                        {
                                            _17663 = _5135.z;
                                        }
                                        _17677 = _5326 ? 0 : 1;
                                        _17672 = _5309;
                                        _17667 = -_5135.y;
                                        _17662 = _17663;
                                    }
                                    else
                                    {
                                        bool _5346 = _5311 >= _5309;
                                        bool _5354;
                                        if (_5346)
                                        {
                                            _5354 = _5311 >= _5307.z;
                                        }
                                        else
                                        {
                                            _5354 = _5346;
                                        }
                                        float _17664;
                                        float _17669;
                                        float _17674;
                                        int _17679;
                                        if (_5354)
                                        {
                                            bool _5360 = _5135.y > 0.0;
                                            float _17670;
                                            if (_5360)
                                            {
                                                _17670 = _5135.z;
                                            }
                                            else
                                            {
                                                _17670 = -_5135.z;
                                            }
                                            _17679 = _5360 ? 2 : 3;
                                            _17674 = _5311;
                                            _17669 = _17670;
                                            _17664 = _5135.x;
                                        }
                                        else
                                        {
                                            bool _5378 = _5135.z > 0.0;
                                            float _17666;
                                            if (_5378)
                                            {
                                                _17666 = _5135.x;
                                            }
                                            else
                                            {
                                                _17666 = -_5135.x;
                                            }
                                            _17679 = _5378 ? 4 : 5;
                                            _17674 = _5307.z;
                                            _17669 = -_5135.y;
                                            _17664 = _17666;
                                        }
                                        _17677 = _17679;
                                        _17672 = _17674;
                                        _17667 = _17669;
                                        _17662 = _17664;
                                    }
                                    float2 _5403 = (float2(_17662, _17667) / float2(2.0 * _17672)) + float2(0.5);
                                    _5403.y = 1.0 - _5403.y;
                                    float3 _5159 = float3(fast::clamp(_4998 + (_5403 * float2(0.03125)), _5063, _5069), _5048);
                                    float _17682;
                                    do
                                    {
                                        if (_17677 == 0)
                                        {
                                            _17682 = _2185.sample_compare(_2185Smplr, _5159.xy, _5048);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17677 == 1)
                                            {
                                                _17682 = _2196.sample_compare(_2196Smplr, _5159.xy, _5048);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17677 == 2)
                                                {
                                                    _17682 = _2207.sample_compare(_2207Smplr, _5159.xy, _5048);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17677 == 3)
                                                    {
                                                        _17682 = _2218.sample_compare(_2218Smplr, _5159.xy, _5048);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17677 == 4)
                                                        {
                                                            _17682 = _2229.sample_compare(_2229Smplr, _5159.xy, _5048);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17682 = _2236.sample_compare(_2236Smplr, _5159.xy, _5048);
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
                                    _5163 = _17661 + _17682;
                                }
                                _17699 = _17661 / float(_5089);
                                break;
                            } while(false);
                            if (_17699 <= 0.0)
                            {
                                _17794 = _17189;
                                _17793 = _17186;
                                break;
                            }
                            float _5478 = fast::max(0.0, _4843);
                            float3 _5483 = fast::normalize(_4828 + _3537);
                            float _5496 = fast::max(0.0, dot(_3537, _17171));
                            float _5498 = _17170.w + 2.0;
                            float _5499 = 2.0 / _5498;
                            float _5505 = 1.0 - _5499;
                            float _5558 = 1.0 - fast::clamp(fast::max(0.0, dot(_5483, _3537)), 0.0, 1.0);
                            float _5561 = _5558 * _5558;
                            _17794 = _17189 + ((_4928 * _17641) * _17699);
                            _17793 = _17186 + (((_4928 * _17699) * (_15786.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4255, fast::max(_4257, _4259)), 0.0, 1.0)) - _15786.xyz) * ((_5561 * _5561) * _5558)))) * ((((_5498 * 0.5) * powr(fast::max(0.0, dot(_5483, _17171)), _17170.w)) * (0.5 / fast::max((_5496 * sqrt(((_5478 * _5478) * _5505) + _5499)) + (_5478 * sqrt(((_5496 * _5496) * _5505) + _5499)), 9.9999997473787516355514526367188e-05))) * _5478));
                            break;
                        } while(false);
                    }
                    _17188 = _17189;
                    _17185 = _17186;
                }
                else
                {
                    _17188 = float3(0.0);
                    _17185 = float3(0.0);
                }
                float3 _17184;
                float3 _17187;
                _17187 = _17188;
                _17184 = _17185;
                spvUnsafeArray<uint4, 4> _4479;
                float3 _17986;
                float3 _17987;
                for (int _17175 = 0; _17175 < _2967._m0; _17187 = _17987, _17184 = _17986, _17175++)
                {
                    _4479[0] = _2974._m0[0u];
                    _4479[1] = _2974._m0[1u];
                    _4479[2] = _2974._m0[2u];
                    _4479[3] = _2974._m0[3u];
                    if ((_4479[_17175 >> 7][(_17175 >> 5) & 3] & (1u << uint(_17175 & 31))) != 0u)
                    {
                        float3 _17613;
                        float3 _17614;
                        do
                        {
                            float3 _5627 = _2967._m1[_17175]._m0.xyz - _3532._m0;
                            float _5636 = fast::clamp(1.0 - (length(_5627) / _2967._m1[_17175]._m0.w), 0.0, 1.0);
                            if (_5636 <= 0.0)
                            {
                                _17614 = _17187;
                                _17613 = _17184;
                                break;
                            }
                            float3 _5650 = fast::normalize(_336._m2 * float4(_5627, 0.0)).xyz;
                            float _5665 = dot(_5650, _17171);
                            float _17461;
                            if ((((_1048._m7 & 112) != int(0u)) || ((_1048._m7 & 8) != int(0u))) || (_1048._m13 != 0))
                            {
                                _17461 = abs(_5665);
                            }
                            else
                            {
                                _17461 = fast::max(0.0, _5665);
                            }
                            if ((_5636 * _17461) <= 0.0)
                            {
                                _17614 = _17187;
                                _17613 = _17184;
                                break;
                            }
                            float3 _5737 = (_2967._m1[_17175]._m1.xyz * _2967._m1[_17175]._m1.w) * _336._m13;
                            float3 _5750 = powr(fast::max(mix(float3(dot(_5737, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5737, float3(_336._m14)) * _5636, float3(0.0)), float3(2.2000000476837158203125));
                            float _17519;
                            do
                            {
                                if (_2967._m1[_17175]._m2.x < 0.0)
                                {
                                    _17519 = 1.0;
                                    break;
                                }
                                float2 _5813 = float2(int2(_2185.get_width(), _2185.get_height()));
                                float2 _5820 = _2967._m1[_17175]._m2 / _5813;
                                float3 _5830 = _3532._m0 - _2967._m1[_17175]._m0.xyz;
                                float _5842 = ((_2967._m1[_17175]._m0.w * 3.0) * (length(_5830) / _2967._m1[_17175]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5864 = (_3532._m0 + ((_3532._m1 * _5842) * (1.0 - fast::max(dot(_3532._m1, fast::normalize(-_5830)), 0.0)))) - _2967._m1[_17175]._m0.xyz;
                                float _5870 = length(_5864) / _2967._m1[_17175]._m0.w;
                                float3 _6001 = abs(_5864);
                                float _6003 = _6001.x;
                                float _6005 = _6001.y;
                                bool _6006 = _6003 >= _6005;
                                bool _6014;
                                if (_6006)
                                {
                                    _6014 = _6003 >= _6001.z;
                                }
                                else
                                {
                                    _6014 = _6006;
                                }
                                int _17464;
                                if (_6014)
                                {
                                    _17464 = (_5864.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6040 = _6005 >= _6003;
                                    bool _6048;
                                    if (_6040)
                                    {
                                        _6048 = _6005 >= _6001.z;
                                    }
                                    else
                                    {
                                        _6048 = _6040;
                                    }
                                    int _17466;
                                    if (_6048)
                                    {
                                        _17466 = (_5864.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17466 = (_5864.z > 0.0) ? 4 : 5;
                                    }
                                    _17464 = _17466;
                                }
                                float3 _17469;
                                float3 _17474;
                                if (_17464 == 0)
                                {
                                    _17474 = float3(0.0, -1.0, 0.0);
                                    _17469 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17470;
                                    float3 _17475;
                                    if (_17464 == 1)
                                    {
                                        _17475 = float3(0.0, -1.0, 0.0);
                                        _17470 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17471;
                                        float3 _17476;
                                        if (_17464 == 2)
                                        {
                                            _17476 = float3(0.0, 0.0, 1.0);
                                            _17471 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6112 = _17464 == 3;
                                            float3 _17472;
                                            if (_6112)
                                            {
                                                _17472 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17472 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17464 == 4));
                                            }
                                            _17476 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6112));
                                            _17471 = _17472;
                                        }
                                        _17475 = _17476;
                                        _17470 = _17471;
                                    }
                                    _17474 = _17475;
                                    _17469 = _17470;
                                }
                                float2 _5882 = float2(0.5) / _5813;
                                float2 _5885 = _5820 + _5882;
                                float2 _5891 = (_5820 + float2(0.03125)) - _5882;
                                float _5898 = _5636 * fast::clamp(1.0 - (_3542 * 0.00048828125), 0.0, 1.0);
                                int _17479;
                                if (_5898 > 0.300000011920928955078125)
                                {
                                    _17479 = 1;
                                }
                                else
                                {
                                    _17479 = (_5898 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5911 = max(1, (_336._m18 / _17479));
                                float _17481;
                                _17481 = 0.0;
                                float _5985;
                                for (int _17480 = 0; _17480 < _5911; _17481 = _5985, _17480++)
                                {
                                    float3 _5957 = _5864 + (((_17469 * ((_4143 * _2452[_17480].x) - (_4141 * _2452[_17480].y))) - (_17474 * ((_4141 * _2452[_17480].x) + (_4143 * _2452[_17480].y)))) * _5842);
                                    float3 _6129 = abs(_5957);
                                    float _6131 = _6129.x;
                                    float _6133 = _6129.y;
                                    bool _6134 = _6131 >= _6133;
                                    bool _6142;
                                    if (_6134)
                                    {
                                        _6142 = _6131 >= _6129.z;
                                    }
                                    else
                                    {
                                        _6142 = _6134;
                                    }
                                    float _17482;
                                    float _17487;
                                    float _17492;
                                    int _17497;
                                    if (_6142)
                                    {
                                        bool _6148 = _5957.x > 0.0;
                                        float _17483;
                                        if (_6148)
                                        {
                                            _17483 = -_5957.z;
                                        }
                                        else
                                        {
                                            _17483 = _5957.z;
                                        }
                                        _17497 = _6148 ? 0 : 1;
                                        _17492 = _6131;
                                        _17487 = -_5957.y;
                                        _17482 = _17483;
                                    }
                                    else
                                    {
                                        bool _6168 = _6133 >= _6131;
                                        bool _6176;
                                        if (_6168)
                                        {
                                            _6176 = _6133 >= _6129.z;
                                        }
                                        else
                                        {
                                            _6176 = _6168;
                                        }
                                        float _17484;
                                        float _17489;
                                        float _17494;
                                        int _17499;
                                        if (_6176)
                                        {
                                            bool _6182 = _5957.y > 0.0;
                                            float _17490;
                                            if (_6182)
                                            {
                                                _17490 = _5957.z;
                                            }
                                            else
                                            {
                                                _17490 = -_5957.z;
                                            }
                                            _17499 = _6182 ? 2 : 3;
                                            _17494 = _6133;
                                            _17489 = _17490;
                                            _17484 = _5957.x;
                                        }
                                        else
                                        {
                                            bool _6200 = _5957.z > 0.0;
                                            float _17486;
                                            if (_6200)
                                            {
                                                _17486 = _5957.x;
                                            }
                                            else
                                            {
                                                _17486 = -_5957.x;
                                            }
                                            _17499 = _6200 ? 4 : 5;
                                            _17494 = _6129.z;
                                            _17489 = -_5957.y;
                                            _17484 = _17486;
                                        }
                                        _17497 = _17499;
                                        _17492 = _17494;
                                        _17487 = _17489;
                                        _17482 = _17484;
                                    }
                                    float2 _6225 = (float2(_17482, _17487) / float2(2.0 * _17492)) + float2(0.5);
                                    _6225.y = 1.0 - _6225.y;
                                    float3 _5981 = float3(fast::clamp(_5820 + (_6225 * float2(0.03125)), _5885, _5891), _5870);
                                    float _17502;
                                    do
                                    {
                                        if (_17497 == 0)
                                        {
                                            _17502 = _2185.sample_compare(_2185Smplr, _5981.xy, _5870);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17497 == 1)
                                            {
                                                _17502 = _2196.sample_compare(_2196Smplr, _5981.xy, _5870);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17497 == 2)
                                                {
                                                    _17502 = _2207.sample_compare(_2207Smplr, _5981.xy, _5870);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17497 == 3)
                                                    {
                                                        _17502 = _2218.sample_compare(_2218Smplr, _5981.xy, _5870);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17497 == 4)
                                                        {
                                                            _17502 = _2229.sample_compare(_2229Smplr, _5981.xy, _5870);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17502 = _2236.sample_compare(_2236Smplr, _5981.xy, _5870);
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
                                    _5985 = _17481 + _17502;
                                }
                                _17519 = _17481 / float(_5911);
                                break;
                            } while(false);
                            if (_17519 <= 0.0)
                            {
                                _17614 = _17187;
                                _17613 = _17184;
                                break;
                            }
                            float _6300 = fast::max(0.0, _5665);
                            float3 _6305 = fast::normalize(_5650 + _3537);
                            float _6318 = fast::max(0.0, dot(_3537, _17171));
                            float _6320 = _17170.w + 2.0;
                            float _6321 = 2.0 / _6320;
                            float _6327 = 1.0 - _6321;
                            float _6380 = 1.0 - fast::clamp(fast::max(0.0, dot(_6305, _3537)), 0.0, 1.0);
                            float _6383 = _6380 * _6380;
                            _17614 = _17187 + ((_5750 * _17461) * _17519);
                            _17613 = _17184 + (((_5750 * _17519) * (_15786.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4255, fast::max(_4257, _4259)), 0.0, 1.0)) - _15786.xyz) * ((_6383 * _6383) * _6380)))) * ((((_6320 * 0.5) * powr(fast::max(0.0, dot(_6305, _17171)), _17170.w)) * (0.5 / fast::max((_6318 * sqrt(((_6300 * _6300) * _6327) + _6321)) + (_6300 * sqrt(((_6318 * _6318) * _6327) + _6321)), 9.9999997473787516355514526367188e-05))) * _6300));
                            break;
                        } while(false);
                        _17987 = _17614;
                        _17986 = _17613;
                    }
                    else
                    {
                        _17987 = _17187;
                        _17986 = _17184;
                    }
                }
                float3 _17238;
                do
                {
                    float4 _6499 = _1446.sample(_1446Smplr, _3532._m7);
                    float3 _6507 = ((_6499.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6425 = length(_6507);
                    if (_6425 == 0.0)
                    {
                        _17238 = _17187;
                        break;
                    }
                    float _6451 = _6425 * ((dot(_3532._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6507)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6451 == 0.0)
                    {
                        _17238 = _17187;
                        break;
                    }
                    float3 _6467 = (_3532._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6522 = floor(_6467);
                    float3 _6525 = _6467 - _6522;
                    float3 _6533 = (_6525 * _6525) * (float3(3.0) - (_6525 * 2.0));
                    float3 _6607 = fract(_6522 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6616 = _6607 + float3(dot(_6607, _6607.yxz + float3(19.1900005340576171875)));
                    float _6618 = _6616.x;
                    float _6620 = _6616.y;
                    float _6623 = _6616.z;
                    float3 _6650 = fract((_6522 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6659 = _6650 + float3(dot(_6650, _6650.yxz + float3(19.1900005340576171875)));
                    float _6661 = _6659.x;
                    float _6663 = _6659.y;
                    float _6666 = _6659.z;
                    float _6547 = _6533.x;
                    float3 _6693 = fract((_6522 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6702 = _6693 + float3(dot(_6693, _6693.yxz + float3(19.1900005340576171875)));
                    float _6704 = _6702.x;
                    float _6706 = _6702.y;
                    float _6709 = _6702.z;
                    float3 _6736 = fract((_6522 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6745 = _6736 + float3(dot(_6736, _6736.yxz + float3(19.1900005340576171875)));
                    float _6747 = _6745.x;
                    float _6749 = _6745.y;
                    float _6752 = _6745.z;
                    float _6565 = _6533.z;
                    float3 _6779 = fract((_6522 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6788 = _6779 + float3(dot(_6779, _6779.yxz + float3(19.1900005340576171875)));
                    float _6790 = _6788.x;
                    float _6792 = _6788.y;
                    float _6795 = _6788.z;
                    float3 _6822 = fract((_6522 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6831 = _6822 + float3(dot(_6822, _6822.yxz + float3(19.1900005340576171875)));
                    float _6833 = _6831.x;
                    float _6835 = _6831.y;
                    float _6838 = _6831.z;
                    float3 _6865 = fract((_6522 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6874 = _6865 + float3(dot(_6865, _6865.yxz + float3(19.1900005340576171875)));
                    float _6876 = _6874.x;
                    float _6878 = _6874.y;
                    float _6881 = _6874.z;
                    float3 _6908 = fract((_6522 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6917 = _6908 + float3(dot(_6908, _6908.yxz + float3(19.1900005340576171875)));
                    float _6919 = _6917.x;
                    float _6921 = _6917.y;
                    float _6924 = _6917.z;
                    float _6602 = mix(mix(mix(dot(_6525, float3(-1.0) + (fract(float3((_6618 + _6620) * _6623, (_6618 + _6623) * _6620, (_6620 + _6623) * _6618)) * 2.0)), dot(_6525 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6661 + _6663) * _6666, (_6661 + _6666) * _6663, (_6663 + _6666) * _6661)) * 2.0)), _6547), mix(dot(_6525 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6704 + _6706) * _6709, (_6704 + _6709) * _6706, (_6706 + _6709) * _6704)) * 2.0)), dot(_6525 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6747 + _6749) * _6752, (_6747 + _6752) * _6749, (_6749 + _6752) * _6747)) * 2.0)), _6547), _6565), mix(mix(dot(_6525 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6790 + _6792) * _6795, (_6790 + _6795) * _6792, (_6792 + _6795) * _6790)) * 2.0)), dot(_6525 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6833 + _6835) * _6838, (_6833 + _6838) * _6835, (_6835 + _6838) * _6833)) * 2.0)), _6547), mix(dot(_6525 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6876 + _6878) * _6881, (_6876 + _6881) * _6878, (_6878 + _6881) * _6876)) * 2.0)), dot(_6525 - float3(1.0), float3(-1.0) + (fract(float3((_6919 + _6921) * _6924, (_6919 + _6924) * _6921, (_6921 + _6924) * _6919)) * 2.0)), _6547), _6565), _6533.y);
                    _17238 = _17187 + fast::max(float3(0.0), ((_4636 + _17187) * _6451) * fast::clamp(powr(1.019999980926513671875 - abs(_6602), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6969 = (_1048._m7 & 112) != int(0u);
                bool _6973 = (_1048._m7 & 8) != int(0u);
                bool _6976 = _1048._m13 != 0;
                float3 _17240;
                float3 _17241;
                _17241 = _17238;
                _17240 = _17184;
                float3 _18000;
                float3 _18001;
                float _18146;
                float _17379;
                for (int _17239 = 0; _17239 < _336._m27; _17379 = _18146, _17241 = _18001, _17240 = _18000, _17239++)
                {
                    float3 _6996 = fast::normalize(_336._m2 * float4(_336._m29[_17239]._m0.xyz, 0.0)).xyz;
                    float _7000 = dot(_6996, _17171);
                    float _17347;
                    if ((_6969 || _6973) || _6976)
                    {
                        _17347 = abs(_7000);
                    }
                    else
                    {
                        _17347 = fast::max(0.0, _7000);
                    }
                    if (_17347 <= 0.0)
                    {
                        _18146 = _17379;
                        _18001 = _17241;
                        _18000 = _17240;
                        continue;
                    }
                    float _17390;
                    if (_336._m29[_17239]._m5 > 0.0)
                    {
                        float _7115 = mix(1.0, _1640.sample(_1640Smplr, (((_3532._m0.xy + (_336._m41.xy * (_336._m41.z - _3532._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_17239]._m5 * fast::clamp(1.0 - ((_3532._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_7115 <= 0.0)
                        {
                            _18146 = _17379;
                            _18001 = _17241;
                            _18000 = _17240;
                            continue;
                        }
                        _17390 = _7115;
                    }
                    else
                    {
                        _17390 = 1.0;
                    }
                    float _17374;
                    do
                    {
                        if (_336._m29[_17239]._m3 == 0)
                        {
                            _17374 = 1.0;
                            break;
                        }
                        float2 _7167 = float2(1.0) / float2(int3(_1755.get_width(), _1755.get_height(), _1755.get_array_size()).xy);
                        bool _17366;
                        float _17375;
                        int _17350 = 0;
                        for (;;)
                        {
                            if (_17350 < _336._m29[_17239]._m3)
                            {
                                int _7250 = _17350 / 4;
                                int _7252 = spvSMod(_17350, 4);
                                float4 _7268 = _336._m29[_17239]._m7[_17350] * float4(_3532._m0 + (_4581 * _336._m29[_17239]._m2[_7250][_7252]), 1.0);
                                float _7271 = _7268.x * 0.5;
                                float _7272 = _7271 + 0.5;
                                float _7275 = _7268.y * 0.5;
                                float _7276 = 0.5 - _7275;
                                float _7278 = _7268.z;
                                float3 _7279 = float3(_7272, _7276, _7278);
                                float _7295 = _7167.x * 2.0;
                                float _7296 = fast::min(fast::min(_7272, _7276), fast::min(0.5 - _7271, _7275 + 0.5)) - _7295;
                                if ((isunordered(_7296, 0.0) || _7296 < 0.0))
                                {
                                    _17350++;
                                    continue;
                                }
                                float _7344 = float(_336._m29[_17239]._m4 + _17350);
                                int _17351;
                                float _17352;
                                _17352 = 0.0;
                                _17351 = -1;
                                float _17373;
                                for (; _17351 <= 1; _17352 = _17373, _17351++)
                                {
                                    _17373 = _17352;
                                    for (int _17371 = -1; _17371 <= 1; )
                                    {
                                        float4 _7371 = float4(_7279.xy + (float2(float(_17351), float(_17371)) * _7167), _7344, _7278);
                                        _17373 += _1755.sample_compare(_1755Smplr, _7371.xy, uint(rint(_7371.z)), _7278);
                                        _17371++;
                                        continue;
                                    }
                                }
                                float _7385 = _17352 * 0.111111111938953399658203125;
                                int _7316 = _17350 + 1;
                                bool _7322 = _336._m29[_17239]._m6 > 0.0;
                                float _17353;
                                if ((_7316 == _336._m29[_17239]._m3) && _7322)
                                {
                                    _17353 = mix(1.0, _7385, fast::clamp(_7296 / _336._m29[_17239]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17353 = _7385;
                                }
                                float _7192 = _7296 * 10.0;
                                bool _7194 = _7192 < 1.0;
                                bool _7201;
                                if (_7194)
                                {
                                    _7201 = _7316 < _336._m29[_17239]._m3;
                                }
                                else
                                {
                                    _7201 = _7194;
                                }
                                float _17363;
                                if (_7201)
                                {
                                    float4 _7410 = _336._m29[_17239]._m7[_7316] * float4(_3532._m0 + (_4581 * _336._m29[_17239]._m2[_7316 / 4][spvSMod(_7316, 4)]), 1.0);
                                    float _7413 = _7410.x * 0.5;
                                    float _7414 = _7413 + 0.5;
                                    float _7417 = _7410.y * 0.5;
                                    float _7418 = 0.5 - _7417;
                                    float _7420 = _7410.z;
                                    float3 _7421 = float3(_7414, _7418, _7420);
                                    float _7438 = fast::min(fast::min(_7414, _7418), fast::min(0.5 - _7413, _7417 + 0.5)) - _7295;
                                    float _17364;
                                    if (_7438 >= 0.0)
                                    {
                                        float _7486 = float(_336._m29[_17239]._m4 + _7316);
                                        int _17358;
                                        float _17359;
                                        _17359 = 0.0;
                                        _17358 = -1;
                                        float _17370;
                                        for (; _17358 <= 1; _17359 = _17370, _17358++)
                                        {
                                            _17370 = _17359;
                                            for (int _17368 = -1; _17368 <= 1; )
                                            {
                                                float4 _7513 = float4(_7421.xy + (float2(float(_17358), float(_17368)) * _7167), _7486, _7420);
                                                _17370 += _1755.sample_compare(_1755Smplr, _7513.xy, uint(rint(_7513.z)), _7420);
                                                _17368++;
                                                continue;
                                            }
                                        }
                                        float _7527 = _17359 * 0.111111111938953399658203125;
                                        float _17360;
                                        if (((_17350 + 2) == _336._m29[_17239]._m3) && _7322)
                                        {
                                            _17360 = mix(1.0, _7527, fast::clamp(_7438 / _336._m29[_17239]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17360 = _7527;
                                        }
                                        _17364 = mix(_17360, _17353, _7192);
                                    }
                                    else
                                    {
                                        float _17365;
                                        if (_7322)
                                        {
                                            _17365 = mix(1.0, _17353, _7192);
                                        }
                                        else
                                        {
                                            _17365 = _17353;
                                        }
                                        _17364 = _17365;
                                    }
                                    _17363 = _17364;
                                }
                                else
                                {
                                    _17363 = _17353;
                                }
                                _17375 = _17363;
                                _17366 = true;
                                break;
                            }
                            else
                            {
                                _17375 = _17379;
                                _17366 = false;
                                break;
                            }
                        }
                        if (_17366)
                        {
                            _17374 = _17375;
                            break;
                        }
                        _17374 = 1.0;
                        break;
                    } while(false);
                    float _7042 = _17390 * _17374;
                    if (_7042 <= 0.0)
                    {
                        _18146 = _17374;
                        _18001 = _17241;
                        _18000 = _17240;
                        continue;
                    }
                    float3 _7547 = (_336._m29[_17239]._m1.xyz * _336._m29[_17239]._m1.w) * _336._m13;
                    float3 _7560 = powr(fast::max(mix(float3(dot(_7547, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7547, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7579 = fast::max(0.0, _7000);
                    float3 _7584 = fast::normalize(_6996 + _3537);
                    float _7597 = fast::max(0.0, dot(_3537, _17171));
                    float _7599 = _17170.w + 2.0;
                    float _7600 = 2.0 / _7599;
                    float _7606 = 1.0 - _7600;
                    float _7659 = 1.0 - fast::clamp(fast::max(0.0, dot(_7584, _3537)), 0.0, 1.0);
                    float _7662 = _7659 * _7659;
                    _18146 = _17374;
                    _18001 = _17241 + ((_7560 * _17347) * _7042);
                    _18000 = _17240 + (((_7560 * _7042) * (_15786.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4255, fast::max(_4257, _4259)), 0.0, 1.0)) - _15786.xyz) * ((_7662 * _7662) * _7659)))) * ((((_7599 * 0.5) * powr(fast::max(0.0, dot(_7584, _17171)), _17170.w)) * (0.5 / fast::max((_7597 * sqrt(((_7579 * _7579) * _7606) + _7600)) + (_7579 * sqrt(((_7597 * _7597) * _7606) + _7600)), 9.9999997473787516355514526367188e-05))) * _7579));
                }
                _17267 = _17171;
                _17263 = _15786;
                _17248 = _17240;
                _17243 = _17241;
                _17242 = _4636;
            }
            else
            {
                _17267 = _16380;
                _17263 = _16399;
                _17248 = float3(0.0);
                _17243 = float3(0.0);
                _17242 = float3(0.0);
            }
            float3 _17257;
            float3 _17258;
            float3 _17259;
            if (_4129 > 0.0)
            {
                float3 _4167 = float3(_4129);
                bool _7710;
                if (_3552)
                {
                    _7710 = (_1048._m7 & 120) == 0;
                }
                else
                {
                    _7710 = _3552;
                }
                float3 _7713 = fast::normalize(_3532._m1);
                float3 _17245;
                _17245 = float3(0.0);
                float3 _18002;
                for (int _17244 = 0; _17244 < _336._m27; _17245 = _18002, _17244++)
                {
                    float _7726 = dot(_336._m29[_17244]._m0.xyz, _7713);
                    float _17325;
                    if (_7710)
                    {
                        _17325 = fast::max(0.0, _7726);
                    }
                    else
                    {
                        _17325 = abs(_7726);
                    }
                    if (_17325 <= 0.0)
                    {
                        _18002 = _17245;
                        continue;
                    }
                    float _17327;
                    if (_336._m29[_17244]._m5 > 0.0)
                    {
                        _17327 = mix(1.0, _1640.sample(_1640Smplr, (((_3532._m0.xy + (_336._m41.xy * (_336._m41.z - _3532._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_17244]._m5 * fast::clamp(1.0 - ((_3532._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17327 = 1.0;
                    }
                    float _17340;
                    if (_17327 > 0.0)
                    {
                        float _17330;
                        do
                        {
                            int _7842 = _336._m29[_17244]._m3 - 1;
                            if (_7842 < 0)
                            {
                                _17330 = 1.0;
                                break;
                            }
                            float4 _7923 = _336._m29[_17244]._m7[_7842] * float4(_3532._m0 + (_7713 * _336._m29[_17244]._m2[_7842 / 4][spvSMod(_7842, 4)]), 1.0);
                            float _7926 = _7923.x * 0.5;
                            float _7927 = _7926 + 0.5;
                            float _7930 = _7923.y * 0.5;
                            float _7931 = 0.5 - _7930;
                            float _7933 = _7923.z;
                            float _7951 = fast::min(fast::min(_7927, _7931), fast::min(0.5 - _7926, _7930 + 0.5)) - ((float2(1.0) / float2(int3(_1755.get_width(), _1755.get_height(), _1755.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7951, 0.0) || _7951 < 0.0))
                            {
                                _17330 = 1.0;
                                break;
                            }
                            float4 _7878 = float4(_7927, _7931, float(_336._m29[_17244]._m4 + _7842), _7933);
                            float _7880 = _1755.sample_compare(_1755Smplr, _7878.xy, uint(rint(_7878.z)), _7933);
                            float _17329;
                            if (_336._m29[_17244]._m6 > 0.0)
                            {
                                _17329 = mix(1.0, _7880, fast::clamp(_7951 / _336._m29[_17244]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17329 = _7880;
                            }
                            _17330 = _17329;
                            break;
                        } while(false);
                        _17340 = _17327 * _17330;
                    }
                    else
                    {
                        _17340 = _17327;
                    }
                    float3 _7973 = (_336._m29[_17244]._m1.xyz * _336._m29[_17244]._m1.w) * _336._m13;
                    _18002 = _17245 + ((powr(fast::max(mix(float3(dot(_7973, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7973, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17325) * _17340);
                }
                _17259 = mix(_17242, _3532._m9, _4167);
                _17258 = mix(_17243, _3532._m10 + _17245, _4167);
                _17257 = _17248 * (1.0 - _4129);
            }
            else
            {
                _17259 = _17242;
                _17258 = _17243;
                _17257 = _17248;
            }
            float _4107 = 1.0 - (in.m_3504 * _336._m16);
            float4 _3673 = out.m_3526;
            float3 _8007 = powr(fast::max((powr(fast::max(_3673.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17259 * _4107) + _17258)) + _17257, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3526.x = _8007.x;
            out.m_3526.y = _8007.y;
            out.m_3526.z = _8007.z;
            if ((_1048._m7 & 65536) != int(0u))
            {
                float4 _8012 = _1461.sample(_1461Smplr, _3532._m7);
                float3 _17310;
                do
                {
                    float _8041 = 1.0 - _4129;
                    if (_8041 <= 0.0)
                    {
                        _17310 = out.m_3526.xyz;
                        break;
                    }
                    float3 _8052 = float3(_3532._m6, 2.0);
                    float4 _8053 = _1023.sample(_1023Smplr, _8052.xy, uint(rint(_8052.z)));
                    float3x3 _8065 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _8072 = _8065 * reflect(-_3537, _17267);
                    float _8140 = _8072.z;
                    float _8166 = fast::max(dot(_8072, _336._m31.xyz), 0.0);
                    float _8170 = 1.0 - abs(_8140);
                    float _17307;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _17307 = 0.0;
                            break;
                        }
                        float3 _8225 = fast::normalize(_8072);
                        float _8227 = _8225.z;
                        float _17306;
                        if (_8227 > 0.0)
                        {
                            float3 _8291 = -(_8065 * _336._m2[3].xyz);
                            float _8231 = _8291.z;
                            _17306 = fast::clamp((fast::max(_336._m35 - _8231, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8231, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8227 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17306 = 1.0;
                        }
                        _17307 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8227))) * mix(_17306, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _17309;
                    _17309 = float3(0.0);
                    for (int _17308 = 0; _17308 < _336._m27; )
                    {
                        float3 _8355 = (_336._m29[_17308]._m1.xyz * _336._m29[_17308]._m1.w) * _336._m13;
                        _17309 += (powr(fast::max(mix(float3(dot(_8355, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8355, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_17308]._m0.z, 0.0));
                        _17308++;
                        continue;
                    }
                    float3 _8089 = mix(_17309 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_918.sample(_918Smplr, float3(-_8072.x, _8072.y, _8140), level(fast::clamp(7.0 - log2(_17263.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8166 * _8166) * _8166) * _8166) * _8170) * _8170) + (0.5 * powr(_8166, 64.0)))), _336._m6.xyz, float3(fast::max(_17307, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8140)));
                    float _8376 = 1.0 - fast::clamp(dot(_17267, _3537), 0.0, 1.0);
                    float _8379 = _8376 * _8376;
                    _17310 = powr(fast::max(powr(fast::max(out.m_3526.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((((_17263.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17263.x, fast::max(_17263.y, _17263.z)), 0.0, 1.0)) - _17263.xyz) * ((_8379 * _8379) * _8376))) * mix(float3(dot(_8089, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8089, float3(0.1500000059604644775390625))) * powr(_8053.w, 4.0)) * _8012.y) * _4107) * _8041), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3526.x = _17310.x;
                out.m_3526.y = _17310.y;
                out.m_3526.z = _17310.z;
            }
            float4 _3712 = out.m_3526;
            float _8420 = _336._m6.w * _336._m34;
            float3 _8494 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8495 = -_8494;
            float _8447 = _8495.z;
            float _8451 = fast::min(_8447, _3532._m0.z);
            float _8455 = fast::max(_8447, _3532._m0.z);
            float _8458 = _8455 - _8451;
            float _17316;
            if (_8458 > 1.0)
            {
                _17316 = ((fast::min(_8455, _336._m35) - fast::min(_8451, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8451, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8455, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8458;
            }
            else
            {
                _17316 = exp((-fast::max((0.5 * (_8451 + _8455)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3725 = mix(_3712.xyz, _336._m6.xyz, float3(_8420 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3542 * mix(_17316, 1.0, _336._m36))));
            out.m_3526.x = _3725.x;
            out.m_3526.y = _3725.y;
            out.m_3526.z = _3725.z;
            float _17321;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _17321 = 0.0;
                    break;
                }
                float _17317;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _17317 = 0.0;
                        break;
                    }
                    _17317 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8495, _3532._m0));
                    break;
                } while(false);
                float _17320;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _17320 = 0.0;
                        break;
                    }
                    float _17319;
                    _17319 = 0.0;
                    for (int _17318 = 0; _17318 < 16; )
                    {
                        float2 _8662 = mix(_8495.xy, _3532._m0.xy, float2((float(_17318) + 0.5) * 0.0625));
                        float2 _8673 = fast::min(_8662 - _336._m8.xy, _336._m8.zw - _8662);
                        _17319 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8673.x, _8673.y)));
                        _17318++;
                        continue;
                    }
                    _17320 = 1.0 - exp(-(((_17319 * 0.375) * distance(_8495.xy, _3532._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _17321 = _336._m6.w * fast::max(_17317, _17320);
                break;
            } while(false);
            if (_17321 > 0.0)
            {
                float4 _3741 = out.m_3526;
                float3 _8713 = fast::normalize(_3532._m0 + _8494);
                float4 _8747 = _918.sample(_918Smplr, float3(-_8713.x, _8713.yz));
                float _8770 = fast::max(dot(_8713, _336._m31.xyz), 0.0);
                float _8774 = 1.0 - abs(_8713.z);
                float _17323;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _17323 = 0.0;
                        break;
                    }
                    float3 _8829 = fast::normalize(_8713);
                    float _8831 = _8829.z;
                    float _17322;
                    if (_8831 > 0.0)
                    {
                        _17322 = fast::clamp((fast::max(_336._m35 - _8447, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8447, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8831 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17322 = 1.0;
                    }
                    _17323 = (_8420 * (1.0 - smoothstep(0.0, _336._m7.z, _8831))) * mix(_17322, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3749 = mix(_3741.xyz, mix((_8747.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8770 * _8770) * _8770) * _8770) * _8774) * _8774) + (0.5 * powr(_8770, 64.0)))), _336._m6.xyz, float3(fast::max(_17323, _336._m6.w * _336._m30.w))), float3(_17321));
                out.m_3526.x = _3749.x;
                out.m_3526.y = _3749.y;
                out.m_3526.z = _3749.z;
            }
        }
        else
        {
            float4 _16359;
            if ((_1048._m13 & 33554432) == 33554432)
            {
                float3 _8961 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8962 = -_8961;
                float3 _8917 = fast::normalize(_3532._m0 + _8961);
                float3 _8922 = faceforward(fast::normalize(_3532._m1), _8917, _3532._m1);
                float _8927 = fast::clamp(1.0 + dot(_8922, _8917), 0.0, 1.0);
                float3 _8930 = reflect(_8917, _8922);
                float4 _8978 = _918.sample(_918Smplr, float3(-_8930.x, _8930.yz));
                float _9001 = fast::max(dot(_8930, _336._m31.xyz), 0.0);
                float _9005 = 1.0 - abs(_8930.z);
                float _16358;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16358 = 0.0;
                        break;
                    }
                    float3 _9060 = fast::normalize(_8930);
                    float _9062 = _9060.z;
                    float _16357;
                    if (_9062 > 0.0)
                    {
                        float _9066 = _8962.z;
                        _16357 = fast::clamp((fast::max(_336._m35 - _9066, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_9066, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_9062 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16357 = 1.0;
                    }
                    _16358 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _9062))) * mix(_16357, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8989 = mix((_8978.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_9001 * _9001) * _9001) * _9001) * _9005) * _9005) + (0.5 * powr(_9001, 64.0)))), _336._m6.xyz, float3(fast::max(_16358, _336._m6.w * _336._m30.w)));
                _16359 = float4(_8989, mix(0.07999999821186065673828125, 1.0, (((_8927 * _8927) * _8927) * _8927) * _8927)) * _3532._m8;
            }
            else
            {
                float4 _16356;
                do
                {
                    if ((_1048._m13 & 2048) == 2048)
                    {
                        _16356 = mix(_1164.sample(_1164Smplr, _3532._m6), _1168.sample(_1168Smplr, _3532._m6), float4(_1048._m20));
                        break;
                    }
                    _16356 = _1164.sample(_1164Smplr, _3532._m6);
                    break;
                } while(false);
                _16359 = _16356 * _3532._m8;
            }
            float4 _16362;
            if (_336._m26 == 2)
            {
                float3 _16360;
                do
                {
                    int3 _9224 = clamp(int3(floor(((_3532._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _9251 = (((((_9224.z * int(_336._m5._m3.y)) + _9224.y) * int(_336._m5._m3.x)) + _9224.x) * 2) + 1;
                    if (_1372._m0[_9251] < 3)
                    {
                        _16360 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1372._m0[_9251] < 6)
                        {
                            _16360 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1372._m0[_9251] < 9)
                            {
                                _16360 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16360 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9173 = _16360 * (0.5 + dot(_16359.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16061 = _16359;
                _16061.x = _9173.x;
                _16061.y = _9173.y;
                _16061.z = _9173.z;
                _16362 = _16061;
            }
            else
            {
                _16362 = _16359;
            }
            out.m_3526 = _16362;
            if ((_1048._m13 & 65536) == 65536)
            {
                float _9288 = fast::clamp((_3542 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _16530;
                float3 _16531;
                float3 _16536;
                if (_9288 < 1.0)
                {
                    float4 _16458;
                    float3 _16459;
                    if ((_1048._m13 & 131072) == 131072)
                    {
                        float _9365 = powr(1.0 + _1048._m10, 4.0);
                        _16459 = fast::normalize(_3532._m3);
                        _16458 = float4(_16362.xyz * powr(8.0 / (_9365 + 2.0), 0.4545454680919647216796875), _9365);
                    }
                    else
                    {
                        float3 _9427 = float3(_3532._m6, 1.0);
                        float3 _9438 = float3(_1048._m9, _1048._m9, 1.0);
                        float3 _9465 = float3(_3532._m6, 2.0);
                        float4 _9466 = _1023.sample(_1023Smplr, _9465.xy, uint(rint(_9465.z)));
                        float2 _9475;
                        _9475.x = _1023.calculate_clamped_lod(_1023Smplr, _3532._m6);
                        _9475.y = _1023.calculate_unclamped_lod(_1023Smplr, _3532._m6);
                        float3 _9486 = (_1023.sample(_1023Smplr, _9427.xy, uint(rint(_9427.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _9498 = (_1023.sample(_1023Smplr, _9427.xy, uint(rint(_9427.z)), level(fast::max(1.0, _9475.x))).xyz * 2.0) - float3(1.0);
                        float _9536 = length(_9486);
                        float _9542 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _9475.x, 0.0, 1.0);
                        float _9559 = length(_9498);
                        float _9515 = powr(1.0 + (_1048._m10 * _9466.w), 4.0);
                        _16459 = fast::normalize(float3x3(_3532._m4, _3532._m5, _3532._m3) * (((_1023.sample(_1023Smplr, _9427.xy, uint(rint(_9427.z))).xyz * 2.0) - float3(1.0)) * _9438));
                        _16458 = float4(_9466.xyz, _9515 * fast::min(1.0 / (1.0 + (_9515 * ((1.0 / fast::clamp(length((_9486 * (fast::min(_9536 + _9542, fast::max(_9536, 1.0)) / _9536)) * _9438), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9515 * ((1.0 / fast::clamp(length((_9498 * (fast::min(_9559 + _9542, fast::max(_9559, 1.0)) / _9559)) * _9438), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9617 = powr(fast::max(_16458.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9414 = _9617.x;
                    float4 _16068;
                    _16068.x = _9414;
                    float _9416 = _9617.y;
                    _16068.y = _9416;
                    float _9418 = _9617.z;
                    _16068.z = _9418;
                    float _9625 = fract(sin(dot(_3532._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9300 = sin(_9625);
                    float _9302 = cos(_9625);
                    float3 _9740 = fast::normalize(_3532._m1);
                    float _9761 = 0.5 * _9740.z;
                    float4 _9800 = _1461.sample(_1461Smplr, _3532._m7);
                    float4 _9806 = _1461.sample(_1461Smplr, _3532._m7);
                    float _9772 = fast::max(0.25, _9800.y) * (1.0 - (_9806.x * _336._m16));
                    float3 _16461;
                    _16461 = float3(0.0);
                    for (int _16460 = 0; _16460 < _336._m27; )
                    {
                        float3 _9859 = (_336._m29[_16460]._m1.xyz * _336._m29[_16460]._m1.w) * _336._m13;
                        _16461 += (powr(fast::max(mix(float3(dot(_9859, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9859, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16460]._m0.z, 0.0));
                        _16460++;
                        continue;
                    }
                    float3 _9795 = (powr(fast::max((powr(float3(2.0) + _918.sample(_918Smplr, _9740, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9772, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9761)) + (((_16461 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9772), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9761));
                    float3 _16473;
                    float3 _16476;
                    if (_336._m23 == 0)
                    {
                        int3 _9900 = clamp(int3(floor(((_3532._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9921 = ((((_9900.z * int(_336._m5._m3.y)) + _9900.y) * int(_336._m5._m3.x)) + _9900.x) * 2;
                        int _9927 = _9921 + 1;
                        float3 _16474;
                        float3 _16477;
                        _16477 = float3(0.0);
                        _16474 = float3(0.0);
                        float3 _17093;
                        float3 _17094;
                        for (int _16462 = 0; _16462 < _1372._m0[_9927]; _16477 = _17094, _16474 = _17093, _16462++)
                        {
                            int _9670 = _1372._m0[_9921] + _16462;
                            do
                            {
                                float3 _9964 = _2937._m1[_1389._m0[_9670]]._m0.xyz - _3532._m0;
                                float _9973 = fast::clamp(1.0 - (length(_9964) / _2937._m1[_1389._m0[_9670]]._m0.w), 0.0, 1.0);
                                if (_9973 <= 0.0)
                                {
                                    _17094 = _16477;
                                    _17093 = _16474;
                                    break;
                                }
                                float3 _9987 = fast::normalize(_336._m2 * float4(_9964, 0.0)).xyz;
                                float _10002 = dot(_9987, _16459);
                                float _16941;
                                if ((((_1048._m7 & 112) != int(0u)) || ((_1048._m7 & 8) != int(0u))) || (_1048._m13 != 0))
                                {
                                    _16941 = abs(_10002);
                                }
                                else
                                {
                                    _16941 = fast::max(0.0, _10002);
                                }
                                if ((_9973 * _16941) <= 0.0)
                                {
                                    _17094 = _16477;
                                    _17093 = _16474;
                                    break;
                                }
                                float3 _10074 = (_2937._m1[_1389._m0[_9670]]._m1.xyz * _2937._m1[_1389._m0[_9670]]._m1.w) * _336._m13;
                                float3 _10087 = powr(fast::max(mix(float3(dot(_10074, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10074, float3(_336._m14)) * _9973, float3(0.0)), float3(2.2000000476837158203125));
                                float _16999;
                                do
                                {
                                    if (_2937._m1[_1389._m0[_9670]]._m2.x < 0.0)
                                    {
                                        _16999 = 1.0;
                                        break;
                                    }
                                    float2 _10150 = float2(int2(_2185.get_width(), _2185.get_height()));
                                    float2 _10157 = _2937._m1[_1389._m0[_9670]]._m2 / _10150;
                                    float3 _10167 = _3532._m0 - _2937._m1[_1389._m0[_9670]]._m0.xyz;
                                    float _10179 = ((_2937._m1[_1389._m0[_9670]]._m0.w * 3.0) * (length(_10167) / _2937._m1[_1389._m0[_9670]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10201 = (_3532._m0 + ((_3532._m1 * _10179) * (1.0 - fast::max(dot(_3532._m1, fast::normalize(-_10167)), 0.0)))) - _2937._m1[_1389._m0[_9670]]._m0.xyz;
                                    float _10207 = length(_10201) / _2937._m1[_1389._m0[_9670]]._m0.w;
                                    float3 _10338 = abs(_10201);
                                    float _10340 = _10338.x;
                                    float _10342 = _10338.y;
                                    bool _10343 = _10340 >= _10342;
                                    bool _10351;
                                    if (_10343)
                                    {
                                        _10351 = _10340 >= _10338.z;
                                    }
                                    else
                                    {
                                        _10351 = _10343;
                                    }
                                    int _16944;
                                    if (_10351)
                                    {
                                        _16944 = (_10201.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10377 = _10342 >= _10340;
                                        bool _10385;
                                        if (_10377)
                                        {
                                            _10385 = _10342 >= _10338.z;
                                        }
                                        else
                                        {
                                            _10385 = _10377;
                                        }
                                        int _16946;
                                        if (_10385)
                                        {
                                            _16946 = (_10201.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16946 = (_10201.z > 0.0) ? 4 : 5;
                                        }
                                        _16944 = _16946;
                                    }
                                    float3 _16949;
                                    float3 _16954;
                                    if (_16944 == 0)
                                    {
                                        _16954 = float3(0.0, -1.0, 0.0);
                                        _16949 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16950;
                                        float3 _16955;
                                        if (_16944 == 1)
                                        {
                                            _16955 = float3(0.0, -1.0, 0.0);
                                            _16950 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16951;
                                            float3 _16956;
                                            if (_16944 == 2)
                                            {
                                                _16956 = float3(0.0, 0.0, 1.0);
                                                _16951 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10449 = _16944 == 3;
                                                float3 _16952;
                                                if (_10449)
                                                {
                                                    _16952 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16952 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16944 == 4));
                                                }
                                                _16956 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10449));
                                                _16951 = _16952;
                                            }
                                            _16955 = _16956;
                                            _16950 = _16951;
                                        }
                                        _16954 = _16955;
                                        _16949 = _16950;
                                    }
                                    float2 _10219 = float2(0.5) / _10150;
                                    float2 _10222 = _10157 + _10219;
                                    float2 _10228 = (_10157 + float2(0.03125)) - _10219;
                                    float _10235 = _9973 * fast::clamp(1.0 - (_3542 * 0.00048828125), 0.0, 1.0);
                                    int _16959;
                                    if (_10235 > 0.300000011920928955078125)
                                    {
                                        _16959 = 1;
                                    }
                                    else
                                    {
                                        _16959 = (_10235 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10248 = max(1, (_336._m18 / _16959));
                                    float _16961;
                                    _16961 = 0.0;
                                    float _10322;
                                    for (int _16960 = 0; _16960 < _10248; _16961 = _10322, _16960++)
                                    {
                                        float3 _10294 = _10201 + (((_16949 * ((_9302 * _2452[_16960].x) - (_9300 * _2452[_16960].y))) - (_16954 * ((_9300 * _2452[_16960].x) + (_9302 * _2452[_16960].y)))) * _10179);
                                        float3 _10466 = abs(_10294);
                                        float _10468 = _10466.x;
                                        float _10470 = _10466.y;
                                        bool _10471 = _10468 >= _10470;
                                        bool _10479;
                                        if (_10471)
                                        {
                                            _10479 = _10468 >= _10466.z;
                                        }
                                        else
                                        {
                                            _10479 = _10471;
                                        }
                                        float _16962;
                                        float _16967;
                                        float _16972;
                                        int _16977;
                                        if (_10479)
                                        {
                                            bool _10485 = _10294.x > 0.0;
                                            float _16963;
                                            if (_10485)
                                            {
                                                _16963 = -_10294.z;
                                            }
                                            else
                                            {
                                                _16963 = _10294.z;
                                            }
                                            _16977 = _10485 ? 0 : 1;
                                            _16972 = _10468;
                                            _16967 = -_10294.y;
                                            _16962 = _16963;
                                        }
                                        else
                                        {
                                            bool _10505 = _10470 >= _10468;
                                            bool _10513;
                                            if (_10505)
                                            {
                                                _10513 = _10470 >= _10466.z;
                                            }
                                            else
                                            {
                                                _10513 = _10505;
                                            }
                                            float _16964;
                                            float _16969;
                                            float _16974;
                                            int _16979;
                                            if (_10513)
                                            {
                                                bool _10519 = _10294.y > 0.0;
                                                float _16970;
                                                if (_10519)
                                                {
                                                    _16970 = _10294.z;
                                                }
                                                else
                                                {
                                                    _16970 = -_10294.z;
                                                }
                                                _16979 = _10519 ? 2 : 3;
                                                _16974 = _10470;
                                                _16969 = _16970;
                                                _16964 = _10294.x;
                                            }
                                            else
                                            {
                                                bool _10537 = _10294.z > 0.0;
                                                float _16966;
                                                if (_10537)
                                                {
                                                    _16966 = _10294.x;
                                                }
                                                else
                                                {
                                                    _16966 = -_10294.x;
                                                }
                                                _16979 = _10537 ? 4 : 5;
                                                _16974 = _10466.z;
                                                _16969 = -_10294.y;
                                                _16964 = _16966;
                                            }
                                            _16977 = _16979;
                                            _16972 = _16974;
                                            _16967 = _16969;
                                            _16962 = _16964;
                                        }
                                        float2 _10562 = (float2(_16962, _16967) / float2(2.0 * _16972)) + float2(0.5);
                                        _10562.y = 1.0 - _10562.y;
                                        float3 _10318 = float3(fast::clamp(_10157 + (_10562 * float2(0.03125)), _10222, _10228), _10207);
                                        float _16982;
                                        do
                                        {
                                            if (_16977 == 0)
                                            {
                                                _16982 = _2185.sample_compare(_2185Smplr, _10318.xy, _10207);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16977 == 1)
                                                {
                                                    _16982 = _2196.sample_compare(_2196Smplr, _10318.xy, _10207);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16977 == 2)
                                                    {
                                                        _16982 = _2207.sample_compare(_2207Smplr, _10318.xy, _10207);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16977 == 3)
                                                        {
                                                            _16982 = _2218.sample_compare(_2218Smplr, _10318.xy, _10207);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16977 == 4)
                                                            {
                                                                _16982 = _2229.sample_compare(_2229Smplr, _10318.xy, _10207);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16982 = _2236.sample_compare(_2236Smplr, _10318.xy, _10207);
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
                                        _10322 = _16961 + _16982;
                                    }
                                    _16999 = _16961 / float(_10248);
                                    break;
                                } while(false);
                                if (_16999 <= 0.0)
                                {
                                    _17094 = _16477;
                                    _17093 = _16474;
                                    break;
                                }
                                float _10637 = fast::max(0.0, _10002);
                                float3 _10642 = fast::normalize(_9987 + _3537);
                                float _10655 = fast::max(0.0, dot(_3537, _16459));
                                float _10657 = _16458.w + 2.0;
                                float _10658 = 2.0 / _10657;
                                float _10664 = 1.0 - _10658;
                                float _10717 = 1.0 - fast::clamp(fast::max(0.0, dot(_10642, _3537)), 0.0, 1.0);
                                float _10720 = _10717 * _10717;
                                _17094 = _16477 + ((_10087 * _16941) * _16999);
                                _17093 = _16474 + (((_10087 * _16999) * (_16068.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9414, fast::max(_9416, _9418)), 0.0, 1.0)) - _16068.xyz) * ((_10720 * _10720) * _10717)))) * ((((_10657 * 0.5) * powr(fast::max(0.0, dot(_10642, _16459)), _16458.w)) * (0.5 / fast::max((_10655 * sqrt(((_10637 * _10637) * _10664) + _10658)) + (_10637 * sqrt(((_10655 * _10655) * _10664) + _10658)), 9.9999997473787516355514526367188e-05))) * _10637));
                                break;
                            } while(false);
                        }
                        _16476 = _16477;
                        _16473 = _16474;
                    }
                    else
                    {
                        _16476 = float3(0.0);
                        _16473 = float3(0.0);
                    }
                    float3 _16472;
                    float3 _16475;
                    _16475 = _16476;
                    _16472 = _16473;
                    spvUnsafeArray<uint4, 4> _9638;
                    float3 _17822;
                    float3 _17823;
                    for (int _16463 = 0; _16463 < _2967._m0; _16475 = _17823, _16472 = _17822, _16463++)
                    {
                        _9638[0] = _2974._m0[0u];
                        _9638[1] = _2974._m0[1u];
                        _9638[2] = _2974._m0[2u];
                        _9638[3] = _2974._m0[3u];
                        if ((_9638[_16463 >> 7][(_16463 >> 5) & 3] & (1u << uint(_16463 & 31))) != 0u)
                        {
                            float3 _16913;
                            float3 _16914;
                            do
                            {
                                float3 _10786 = _2967._m1[_16463]._m0.xyz - _3532._m0;
                                float _10795 = fast::clamp(1.0 - (length(_10786) / _2967._m1[_16463]._m0.w), 0.0, 1.0);
                                if (_10795 <= 0.0)
                                {
                                    _16914 = _16475;
                                    _16913 = _16472;
                                    break;
                                }
                                float3 _10809 = fast::normalize(_336._m2 * float4(_10786, 0.0)).xyz;
                                float _10824 = dot(_10809, _16459);
                                float _16761;
                                if ((((_1048._m7 & 112) != int(0u)) || ((_1048._m7 & 8) != int(0u))) || (_1048._m13 != 0))
                                {
                                    _16761 = abs(_10824);
                                }
                                else
                                {
                                    _16761 = fast::max(0.0, _10824);
                                }
                                if ((_10795 * _16761) <= 0.0)
                                {
                                    _16914 = _16475;
                                    _16913 = _16472;
                                    break;
                                }
                                float3 _10896 = (_2967._m1[_16463]._m1.xyz * _2967._m1[_16463]._m1.w) * _336._m13;
                                float3 _10909 = powr(fast::max(mix(float3(dot(_10896, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10896, float3(_336._m14)) * _10795, float3(0.0)), float3(2.2000000476837158203125));
                                float _16819;
                                do
                                {
                                    if (_2967._m1[_16463]._m2.x < 0.0)
                                    {
                                        _16819 = 1.0;
                                        break;
                                    }
                                    float2 _10972 = float2(int2(_2185.get_width(), _2185.get_height()));
                                    float2 _10979 = _2967._m1[_16463]._m2 / _10972;
                                    float3 _10989 = _3532._m0 - _2967._m1[_16463]._m0.xyz;
                                    float _11001 = ((_2967._m1[_16463]._m0.w * 3.0) * (length(_10989) / _2967._m1[_16463]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11023 = (_3532._m0 + ((_3532._m1 * _11001) * (1.0 - fast::max(dot(_3532._m1, fast::normalize(-_10989)), 0.0)))) - _2967._m1[_16463]._m0.xyz;
                                    float _11029 = length(_11023) / _2967._m1[_16463]._m0.w;
                                    float3 _11160 = abs(_11023);
                                    float _11162 = _11160.x;
                                    float _11164 = _11160.y;
                                    bool _11165 = _11162 >= _11164;
                                    bool _11173;
                                    if (_11165)
                                    {
                                        _11173 = _11162 >= _11160.z;
                                    }
                                    else
                                    {
                                        _11173 = _11165;
                                    }
                                    int _16764;
                                    if (_11173)
                                    {
                                        _16764 = (_11023.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11199 = _11164 >= _11162;
                                        bool _11207;
                                        if (_11199)
                                        {
                                            _11207 = _11164 >= _11160.z;
                                        }
                                        else
                                        {
                                            _11207 = _11199;
                                        }
                                        int _16766;
                                        if (_11207)
                                        {
                                            _16766 = (_11023.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16766 = (_11023.z > 0.0) ? 4 : 5;
                                        }
                                        _16764 = _16766;
                                    }
                                    float3 _16769;
                                    float3 _16774;
                                    if (_16764 == 0)
                                    {
                                        _16774 = float3(0.0, -1.0, 0.0);
                                        _16769 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16770;
                                        float3 _16775;
                                        if (_16764 == 1)
                                        {
                                            _16775 = float3(0.0, -1.0, 0.0);
                                            _16770 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16771;
                                            float3 _16776;
                                            if (_16764 == 2)
                                            {
                                                _16776 = float3(0.0, 0.0, 1.0);
                                                _16771 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11271 = _16764 == 3;
                                                float3 _16772;
                                                if (_11271)
                                                {
                                                    _16772 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16772 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16764 == 4));
                                                }
                                                _16776 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11271));
                                                _16771 = _16772;
                                            }
                                            _16775 = _16776;
                                            _16770 = _16771;
                                        }
                                        _16774 = _16775;
                                        _16769 = _16770;
                                    }
                                    float2 _11041 = float2(0.5) / _10972;
                                    float2 _11044 = _10979 + _11041;
                                    float2 _11050 = (_10979 + float2(0.03125)) - _11041;
                                    float _11057 = _10795 * fast::clamp(1.0 - (_3542 * 0.00048828125), 0.0, 1.0);
                                    int _16779;
                                    if (_11057 > 0.300000011920928955078125)
                                    {
                                        _16779 = 1;
                                    }
                                    else
                                    {
                                        _16779 = (_11057 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11070 = max(1, (_336._m18 / _16779));
                                    float _16781;
                                    _16781 = 0.0;
                                    float _11144;
                                    for (int _16780 = 0; _16780 < _11070; _16781 = _11144, _16780++)
                                    {
                                        float3 _11116 = _11023 + (((_16769 * ((_9302 * _2452[_16780].x) - (_9300 * _2452[_16780].y))) - (_16774 * ((_9300 * _2452[_16780].x) + (_9302 * _2452[_16780].y)))) * _11001);
                                        float3 _11288 = abs(_11116);
                                        float _11290 = _11288.x;
                                        float _11292 = _11288.y;
                                        bool _11293 = _11290 >= _11292;
                                        bool _11301;
                                        if (_11293)
                                        {
                                            _11301 = _11290 >= _11288.z;
                                        }
                                        else
                                        {
                                            _11301 = _11293;
                                        }
                                        float _16782;
                                        float _16787;
                                        float _16792;
                                        int _16797;
                                        if (_11301)
                                        {
                                            bool _11307 = _11116.x > 0.0;
                                            float _16783;
                                            if (_11307)
                                            {
                                                _16783 = -_11116.z;
                                            }
                                            else
                                            {
                                                _16783 = _11116.z;
                                            }
                                            _16797 = _11307 ? 0 : 1;
                                            _16792 = _11290;
                                            _16787 = -_11116.y;
                                            _16782 = _16783;
                                        }
                                        else
                                        {
                                            bool _11327 = _11292 >= _11290;
                                            bool _11335;
                                            if (_11327)
                                            {
                                                _11335 = _11292 >= _11288.z;
                                            }
                                            else
                                            {
                                                _11335 = _11327;
                                            }
                                            float _16784;
                                            float _16789;
                                            float _16794;
                                            int _16799;
                                            if (_11335)
                                            {
                                                bool _11341 = _11116.y > 0.0;
                                                float _16790;
                                                if (_11341)
                                                {
                                                    _16790 = _11116.z;
                                                }
                                                else
                                                {
                                                    _16790 = -_11116.z;
                                                }
                                                _16799 = _11341 ? 2 : 3;
                                                _16794 = _11292;
                                                _16789 = _16790;
                                                _16784 = _11116.x;
                                            }
                                            else
                                            {
                                                bool _11359 = _11116.z > 0.0;
                                                float _16786;
                                                if (_11359)
                                                {
                                                    _16786 = _11116.x;
                                                }
                                                else
                                                {
                                                    _16786 = -_11116.x;
                                                }
                                                _16799 = _11359 ? 4 : 5;
                                                _16794 = _11288.z;
                                                _16789 = -_11116.y;
                                                _16784 = _16786;
                                            }
                                            _16797 = _16799;
                                            _16792 = _16794;
                                            _16787 = _16789;
                                            _16782 = _16784;
                                        }
                                        float2 _11384 = (float2(_16782, _16787) / float2(2.0 * _16792)) + float2(0.5);
                                        _11384.y = 1.0 - _11384.y;
                                        float3 _11140 = float3(fast::clamp(_10979 + (_11384 * float2(0.03125)), _11044, _11050), _11029);
                                        float _16802;
                                        do
                                        {
                                            if (_16797 == 0)
                                            {
                                                _16802 = _2185.sample_compare(_2185Smplr, _11140.xy, _11029);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16797 == 1)
                                                {
                                                    _16802 = _2196.sample_compare(_2196Smplr, _11140.xy, _11029);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16797 == 2)
                                                    {
                                                        _16802 = _2207.sample_compare(_2207Smplr, _11140.xy, _11029);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16797 == 3)
                                                        {
                                                            _16802 = _2218.sample_compare(_2218Smplr, _11140.xy, _11029);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16797 == 4)
                                                            {
                                                                _16802 = _2229.sample_compare(_2229Smplr, _11140.xy, _11029);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16802 = _2236.sample_compare(_2236Smplr, _11140.xy, _11029);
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
                                        _11144 = _16781 + _16802;
                                    }
                                    _16819 = _16781 / float(_11070);
                                    break;
                                } while(false);
                                if (_16819 <= 0.0)
                                {
                                    _16914 = _16475;
                                    _16913 = _16472;
                                    break;
                                }
                                float _11459 = fast::max(0.0, _10824);
                                float3 _11464 = fast::normalize(_10809 + _3537);
                                float _11477 = fast::max(0.0, dot(_3537, _16459));
                                float _11479 = _16458.w + 2.0;
                                float _11480 = 2.0 / _11479;
                                float _11486 = 1.0 - _11480;
                                float _11539 = 1.0 - fast::clamp(fast::max(0.0, dot(_11464, _3537)), 0.0, 1.0);
                                float _11542 = _11539 * _11539;
                                _16914 = _16475 + ((_10909 * _16761) * _16819);
                                _16913 = _16472 + (((_10909 * _16819) * (_16068.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9414, fast::max(_9416, _9418)), 0.0, 1.0)) - _16068.xyz) * ((_11542 * _11542) * _11539)))) * ((((_11479 * 0.5) * powr(fast::max(0.0, dot(_11464, _16459)), _16458.w)) * (0.5 / fast::max((_11477 * sqrt(((_11459 * _11459) * _11486) + _11480)) + (_11459 * sqrt(((_11477 * _11477) * _11486) + _11480)), 9.9999997473787516355514526367188e-05))) * _11459));
                                break;
                            } while(false);
                            _17823 = _16914;
                            _17822 = _16913;
                        }
                        else
                        {
                            _17823 = _16475;
                            _17822 = _16472;
                        }
                    }
                    float3 _16526;
                    do
                    {
                        float4 _11658 = _1446.sample(_1446Smplr, _3532._m7);
                        float3 _11666 = ((_11658.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _11584 = length(_11666);
                        if (_11584 == 0.0)
                        {
                            _16526 = _16475;
                            break;
                        }
                        float _11610 = _11584 * ((dot(_3532._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11666)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11610 == 0.0)
                        {
                            _16526 = _16475;
                            break;
                        }
                        float3 _11626 = (_3532._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11681 = floor(_11626);
                        float3 _11684 = _11626 - _11681;
                        float3 _11692 = (_11684 * _11684) * (float3(3.0) - (_11684 * 2.0));
                        float3 _11766 = fract(_11681 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11775 = _11766 + float3(dot(_11766, _11766.yxz + float3(19.1900005340576171875)));
                        float _11777 = _11775.x;
                        float _11779 = _11775.y;
                        float _11782 = _11775.z;
                        float3 _11809 = fract((_11681 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11818 = _11809 + float3(dot(_11809, _11809.yxz + float3(19.1900005340576171875)));
                        float _11820 = _11818.x;
                        float _11822 = _11818.y;
                        float _11825 = _11818.z;
                        float _11706 = _11692.x;
                        float3 _11852 = fract((_11681 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11861 = _11852 + float3(dot(_11852, _11852.yxz + float3(19.1900005340576171875)));
                        float _11863 = _11861.x;
                        float _11865 = _11861.y;
                        float _11868 = _11861.z;
                        float3 _11895 = fract((_11681 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11904 = _11895 + float3(dot(_11895, _11895.yxz + float3(19.1900005340576171875)));
                        float _11906 = _11904.x;
                        float _11908 = _11904.y;
                        float _11911 = _11904.z;
                        float _11724 = _11692.z;
                        float3 _11938 = fract((_11681 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11947 = _11938 + float3(dot(_11938, _11938.yxz + float3(19.1900005340576171875)));
                        float _11949 = _11947.x;
                        float _11951 = _11947.y;
                        float _11954 = _11947.z;
                        float3 _11981 = fract((_11681 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11990 = _11981 + float3(dot(_11981, _11981.yxz + float3(19.1900005340576171875)));
                        float _11992 = _11990.x;
                        float _11994 = _11990.y;
                        float _11997 = _11990.z;
                        float3 _12024 = fract((_11681 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12033 = _12024 + float3(dot(_12024, _12024.yxz + float3(19.1900005340576171875)));
                        float _12035 = _12033.x;
                        float _12037 = _12033.y;
                        float _12040 = _12033.z;
                        float3 _12067 = fract((_11681 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12076 = _12067 + float3(dot(_12067, _12067.yxz + float3(19.1900005340576171875)));
                        float _12078 = _12076.x;
                        float _12080 = _12076.y;
                        float _12083 = _12076.z;
                        float _11761 = mix(mix(mix(dot(_11684, float3(-1.0) + (fract(float3((_11777 + _11779) * _11782, (_11777 + _11782) * _11779, (_11779 + _11782) * _11777)) * 2.0)), dot(_11684 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11820 + _11822) * _11825, (_11820 + _11825) * _11822, (_11822 + _11825) * _11820)) * 2.0)), _11706), mix(dot(_11684 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11863 + _11865) * _11868, (_11863 + _11868) * _11865, (_11865 + _11868) * _11863)) * 2.0)), dot(_11684 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11906 + _11908) * _11911, (_11906 + _11911) * _11908, (_11908 + _11911) * _11906)) * 2.0)), _11706), _11724), mix(mix(dot(_11684 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11949 + _11951) * _11954, (_11949 + _11954) * _11951, (_11951 + _11954) * _11949)) * 2.0)), dot(_11684 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11992 + _11994) * _11997, (_11992 + _11997) * _11994, (_11994 + _11997) * _11992)) * 2.0)), _11706), mix(dot(_11684 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12035 + _12037) * _12040, (_12035 + _12040) * _12037, (_12037 + _12040) * _12035)) * 2.0)), dot(_11684 - float3(1.0), float3(-1.0) + (fract(float3((_12078 + _12080) * _12083, (_12078 + _12083) * _12080, (_12080 + _12083) * _12078)) * 2.0)), _11706), _11724), _11692.y);
                        _16526 = _16475 + fast::max(float3(0.0), ((_9795 + _16475) * _11610) * fast::clamp(powr(1.019999980926513671875 - abs(_11761), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12128 = (_1048._m7 & 112) != int(0u);
                    bool _12132 = (_1048._m7 & 8) != int(0u);
                    bool _12135 = _1048._m13 != 0;
                    float3 _16528;
                    float3 _16529;
                    _16529 = _16526;
                    _16528 = _16472;
                    float3 _17836;
                    float3 _17837;
                    float _17982;
                    float _16676;
                    for (int _16527 = 0; _16527 < _336._m27; _16676 = _17982, _16529 = _17837, _16528 = _17836, _16527++)
                    {
                        float3 _12155 = fast::normalize(_336._m2 * float4(_336._m29[_16527]._m0.xyz, 0.0)).xyz;
                        float _12159 = dot(_12155, _16459);
                        float _16644;
                        if ((_12128 || _12132) || _12135)
                        {
                            _16644 = abs(_12159);
                        }
                        else
                        {
                            _16644 = fast::max(0.0, _12159);
                        }
                        if (_16644 <= 0.0)
                        {
                            _17982 = _16676;
                            _17837 = _16529;
                            _17836 = _16528;
                            continue;
                        }
                        float _16690;
                        if (_336._m29[_16527]._m5 > 0.0)
                        {
                            float _12274 = mix(1.0, _1640.sample(_1640Smplr, (((_3532._m0.xy + (_336._m41.xy * (_336._m41.z - _3532._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16527]._m5 * fast::clamp(1.0 - ((_3532._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_12274 <= 0.0)
                            {
                                _17982 = _16676;
                                _17837 = _16529;
                                _17836 = _16528;
                                continue;
                            }
                            _16690 = _12274;
                        }
                        else
                        {
                            _16690 = 1.0;
                        }
                        float _16671;
                        do
                        {
                            if (_336._m29[_16527]._m3 == 0)
                            {
                                _16671 = 1.0;
                                break;
                            }
                            float2 _12326 = float2(1.0) / float2(int3(_1755.get_width(), _1755.get_height(), _1755.get_array_size()).xy);
                            bool _16663;
                            float _16672;
                            int _16647 = 0;
                            for (;;)
                            {
                                if (_16647 < _336._m29[_16527]._m3)
                                {
                                    int _12409 = _16647 / 4;
                                    int _12411 = spvSMod(_16647, 4);
                                    float4 _12427 = _336._m29[_16527]._m7[_16647] * float4(_3532._m0 + (_9740 * _336._m29[_16527]._m2[_12409][_12411]), 1.0);
                                    float _12430 = _12427.x * 0.5;
                                    float _12431 = _12430 + 0.5;
                                    float _12434 = _12427.y * 0.5;
                                    float _12435 = 0.5 - _12434;
                                    float _12437 = _12427.z;
                                    float3 _12438 = float3(_12431, _12435, _12437);
                                    float _12454 = _12326.x * 2.0;
                                    float _12455 = fast::min(fast::min(_12431, _12435), fast::min(0.5 - _12430, _12434 + 0.5)) - _12454;
                                    if ((isunordered(_12455, 0.0) || _12455 < 0.0))
                                    {
                                        _16647++;
                                        continue;
                                    }
                                    float _12503 = float(_336._m29[_16527]._m4 + _16647);
                                    int _16648;
                                    float _16649;
                                    _16649 = 0.0;
                                    _16648 = -1;
                                    float _16670;
                                    for (; _16648 <= 1; _16649 = _16670, _16648++)
                                    {
                                        _16670 = _16649;
                                        for (int _16668 = -1; _16668 <= 1; )
                                        {
                                            float4 _12530 = float4(_12438.xy + (float2(float(_16648), float(_16668)) * _12326), _12503, _12437);
                                            _16670 += _1755.sample_compare(_1755Smplr, _12530.xy, uint(rint(_12530.z)), _12437);
                                            _16668++;
                                            continue;
                                        }
                                    }
                                    float _12544 = _16649 * 0.111111111938953399658203125;
                                    int _12475 = _16647 + 1;
                                    bool _12481 = _336._m29[_16527]._m6 > 0.0;
                                    float _16650;
                                    if ((_12475 == _336._m29[_16527]._m3) && _12481)
                                    {
                                        _16650 = mix(1.0, _12544, fast::clamp(_12455 / _336._m29[_16527]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16650 = _12544;
                                    }
                                    float _12351 = _12455 * 10.0;
                                    bool _12353 = _12351 < 1.0;
                                    bool _12360;
                                    if (_12353)
                                    {
                                        _12360 = _12475 < _336._m29[_16527]._m3;
                                    }
                                    else
                                    {
                                        _12360 = _12353;
                                    }
                                    float _16660;
                                    if (_12360)
                                    {
                                        float4 _12569 = _336._m29[_16527]._m7[_12475] * float4(_3532._m0 + (_9740 * _336._m29[_16527]._m2[_12475 / 4][spvSMod(_12475, 4)]), 1.0);
                                        float _12572 = _12569.x * 0.5;
                                        float _12573 = _12572 + 0.5;
                                        float _12576 = _12569.y * 0.5;
                                        float _12577 = 0.5 - _12576;
                                        float _12579 = _12569.z;
                                        float3 _12580 = float3(_12573, _12577, _12579);
                                        float _12597 = fast::min(fast::min(_12573, _12577), fast::min(0.5 - _12572, _12576 + 0.5)) - _12454;
                                        float _16661;
                                        if (_12597 >= 0.0)
                                        {
                                            float _12645 = float(_336._m29[_16527]._m4 + _12475);
                                            int _16655;
                                            float _16656;
                                            _16656 = 0.0;
                                            _16655 = -1;
                                            float _16667;
                                            for (; _16655 <= 1; _16656 = _16667, _16655++)
                                            {
                                                _16667 = _16656;
                                                for (int _16665 = -1; _16665 <= 1; )
                                                {
                                                    float4 _12672 = float4(_12580.xy + (float2(float(_16655), float(_16665)) * _12326), _12645, _12579);
                                                    _16667 += _1755.sample_compare(_1755Smplr, _12672.xy, uint(rint(_12672.z)), _12579);
                                                    _16665++;
                                                    continue;
                                                }
                                            }
                                            float _12686 = _16656 * 0.111111111938953399658203125;
                                            float _16657;
                                            if (((_16647 + 2) == _336._m29[_16527]._m3) && _12481)
                                            {
                                                _16657 = mix(1.0, _12686, fast::clamp(_12597 / _336._m29[_16527]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16657 = _12686;
                                            }
                                            _16661 = mix(_16657, _16650, _12351);
                                        }
                                        else
                                        {
                                            float _16662;
                                            if (_12481)
                                            {
                                                _16662 = mix(1.0, _16650, _12351);
                                            }
                                            else
                                            {
                                                _16662 = _16650;
                                            }
                                            _16661 = _16662;
                                        }
                                        _16660 = _16661;
                                    }
                                    else
                                    {
                                        _16660 = _16650;
                                    }
                                    _16672 = _16660;
                                    _16663 = true;
                                    break;
                                }
                                else
                                {
                                    _16672 = _16676;
                                    _16663 = false;
                                    break;
                                }
                            }
                            if (_16663)
                            {
                                _16671 = _16672;
                                break;
                            }
                            _16671 = 1.0;
                            break;
                        } while(false);
                        float _12201 = _16690 * _16671;
                        if (_12201 <= 0.0)
                        {
                            _17982 = _16671;
                            _17837 = _16529;
                            _17836 = _16528;
                            continue;
                        }
                        float3 _12706 = (_336._m29[_16527]._m1.xyz * _336._m29[_16527]._m1.w) * _336._m13;
                        float3 _12719 = powr(fast::max(mix(float3(dot(_12706, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12706, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12738 = fast::max(0.0, _12159);
                        float3 _12743 = fast::normalize(_12155 + _3537);
                        float _12756 = fast::max(0.0, dot(_3537, _16459));
                        float _12758 = _16458.w + 2.0;
                        float _12759 = 2.0 / _12758;
                        float _12765 = 1.0 - _12759;
                        float _12818 = 1.0 - fast::clamp(fast::max(0.0, dot(_12743, _3537)), 0.0, 1.0);
                        float _12821 = _12818 * _12818;
                        _17982 = _16671;
                        _17837 = _16529 + ((_12719 * _16644) * _12201);
                        _17836 = _16528 + (((_12719 * _12201) * (_16068.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9414, fast::max(_9416, _9418)), 0.0, 1.0)) - _16068.xyz) * ((_12821 * _12821) * _12818)))) * ((((_12758 * 0.5) * powr(fast::max(0.0, dot(_12743, _16459)), _16458.w)) * (0.5 / fast::max((_12756 * sqrt(((_12738 * _12738) * _12765) + _12759)) + (_12738 * sqrt(((_12756 * _12756) * _12765) + _12759)), 9.9999997473787516355514526367188e-05))) * _12738));
                    }
                    _16536 = _16528;
                    _16531 = _16529;
                    _16530 = _9795;
                }
                else
                {
                    _16536 = float3(0.0);
                    _16531 = float3(0.0);
                    _16530 = float3(0.0);
                }
                float3 _16545;
                float3 _16546;
                float3 _16547;
                if (_9288 > 0.0)
                {
                    float3 _9326 = float3(_9288);
                    bool _12869;
                    if (_3552)
                    {
                        _12869 = (_1048._m7 & 120) == 0;
                    }
                    else
                    {
                        _12869 = _3552;
                    }
                    float3 _12872 = fast::normalize(_3532._m1);
                    float3 _16533;
                    _16533 = float3(0.0);
                    float3 _17838;
                    for (int _16532 = 0; _16532 < _336._m27; _16533 = _17838, _16532++)
                    {
                        float _12885 = dot(_336._m29[_16532]._m0.xyz, _12872);
                        float _16622;
                        if (_12869)
                        {
                            _16622 = fast::max(0.0, _12885);
                        }
                        else
                        {
                            _16622 = abs(_12885);
                        }
                        if (_16622 <= 0.0)
                        {
                            _17838 = _16533;
                            continue;
                        }
                        float _16624;
                        if (_336._m29[_16532]._m5 > 0.0)
                        {
                            _16624 = mix(1.0, _1640.sample(_1640Smplr, (((_3532._m0.xy + (_336._m41.xy * (_336._m41.z - _3532._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16532]._m5 * fast::clamp(1.0 - ((_3532._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16624 = 1.0;
                        }
                        float _16637;
                        if (_16624 > 0.0)
                        {
                            float _16627;
                            do
                            {
                                int _13001 = _336._m29[_16532]._m3 - 1;
                                if (_13001 < 0)
                                {
                                    _16627 = 1.0;
                                    break;
                                }
                                float4 _13082 = _336._m29[_16532]._m7[_13001] * float4(_3532._m0 + (_12872 * _336._m29[_16532]._m2[_13001 / 4][spvSMod(_13001, 4)]), 1.0);
                                float _13085 = _13082.x * 0.5;
                                float _13086 = _13085 + 0.5;
                                float _13089 = _13082.y * 0.5;
                                float _13090 = 0.5 - _13089;
                                float _13092 = _13082.z;
                                float _13110 = fast::min(fast::min(_13086, _13090), fast::min(0.5 - _13085, _13089 + 0.5)) - ((float2(1.0) / float2(int3(_1755.get_width(), _1755.get_height(), _1755.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13110, 0.0) || _13110 < 0.0))
                                {
                                    _16627 = 1.0;
                                    break;
                                }
                                float4 _13037 = float4(_13086, _13090, float(_336._m29[_16532]._m4 + _13001), _13092);
                                float _13039 = _1755.sample_compare(_1755Smplr, _13037.xy, uint(rint(_13037.z)), _13092);
                                float _16626;
                                if (_336._m29[_16532]._m6 > 0.0)
                                {
                                    _16626 = mix(1.0, _13039, fast::clamp(_13110 / _336._m29[_16532]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16626 = _13039;
                                }
                                _16627 = _16626;
                                break;
                            } while(false);
                            _16637 = _16624 * _16627;
                        }
                        else
                        {
                            _16637 = _16624;
                        }
                        float3 _13132 = (_336._m29[_16532]._m1.xyz * _336._m29[_16532]._m1.w) * _336._m13;
                        _17838 = _16533 + ((powr(fast::max(mix(float3(dot(_13132, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13132, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16622) * _16637);
                    }
                    _16547 = mix(_16530, _3532._m9, _9326);
                    _16546 = mix(_16531, _3532._m10 + _16533, _9326);
                    _16545 = _16536 * (1.0 - _9288);
                }
                else
                {
                    _16547 = _16530;
                    _16546 = _16531;
                    _16545 = _16536;
                }
                float4 _3833 = out.m_3526;
                float3 _13166 = powr(fast::max((powr(fast::max(_3833.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16547 * (1.0 - (in.m_3504 * _336._m16))) + _16546, float3(_1048._m18))) + (_16545 * _1048._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3526.x = _13166.x;
                out.m_3526.y = _13166.y;
                out.m_3526.z = _13166.z;
            }
            if ((_1048._m13 & 262144) == 262144)
            {
                float4 _3859 = out.m_3526;
                float3 _3861 = _3859.xyz + (_16362.xyz * _1048._m19);
                out.m_3526.x = _3861.x;
                out.m_3526.y = _3861.y;
                out.m_3526.z = _3861.z;
            }
            float4 _3869 = out.m_3526;
            float4 _16620;
            do
            {
                float _13294 = _336._m6.w * _336._m34;
                float3 _13368 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _13369 = -_13368;
                float _13321 = _13369.z;
                float _13325 = fast::min(_13321, _3532._m0.z);
                float _13329 = fast::max(_13321, _3532._m0.z);
                float _13332 = _13329 - _13325;
                float _16597;
                if (_13332 > 1.0)
                {
                    _16597 = ((fast::min(_13329, _336._m35) - fast::min(_13325, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_13325, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_13329, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _13332;
                }
                else
                {
                    _16597 = exp((-fast::max((0.5 * (_13325 + _13329)) - _336._m35, 0.0)) / _336._m37);
                }
                float _13308 = _13294 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3542 * mix(_16597, 1.0, _336._m36));
                float _16602;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _16602 = 0.0;
                        break;
                    }
                    float _16598;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _16598 = 0.0;
                            break;
                        }
                        _16598 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_13369, _3532._m0));
                        break;
                    } while(false);
                    float _16601;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _16601 = 0.0;
                            break;
                        }
                        float _16600;
                        _16600 = 0.0;
                        for (int _16599 = 0; _16599 < 16; )
                        {
                            float2 _13536 = mix(_13369.xy, _3532._m0.xy, float2((float(_16599) + 0.5) * 0.0625));
                            float2 _13547 = fast::min(_13536 - _336._m8.xy, _336._m8.zw - _13536);
                            _16600 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_13547.x, _13547.y)));
                            _16599++;
                            continue;
                        }
                        _16601 = 1.0 - exp(-(((_16600 * 0.375) * distance(_13369.xy, _3532._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _16602 = _336._m6.w * fast::max(_16598, _16601);
                    break;
                } while(false);
                float _16609;
                if ((_1048._m13 & 16777216) == 16777216)
                {
                    _16609 = 1.0 - smoothstep(_1048._m23, _1048._m24, _3542);
                }
                else
                {
                    _16609 = 1.0;
                }
                if ((_1048._m13 & 67108864) == 67108864)
                {
                    float3 _13208 = mix(_3869.xyz, _336._m6.xyz, float3(_13308));
                    float4 _16313;
                    _16313.x = _13208.x;
                    _16313.y = _13208.y;
                    _16313.z = _13208.z;
                    float3 _13587 = fast::normalize(_3532._m0 + _13368);
                    float4 _13621 = _918.sample(_918Smplr, float3(-_13587.x, _13587.yz));
                    float _13644 = fast::max(dot(_13587, _336._m31.xyz), 0.0);
                    float _13648 = 1.0 - abs(_13587.z);
                    float _16615;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16615 = 0.0;
                            break;
                        }
                        float3 _13703 = fast::normalize(_13587);
                        float _13705 = _13703.z;
                        float _16614;
                        if (_13705 > 0.0)
                        {
                            _16614 = fast::clamp((fast::max(_336._m35 - _13321, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_13321, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13705 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16614 = 1.0;
                        }
                        _16615 = (_13294 * (1.0 - smoothstep(0.0, _336._m7.z, _13705))) * mix(_16614, 1.0, _336._m36);
                        break;
                    } while(false);
                    _16620 = float4(mix(_16313.xyz, mix((_13621.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13644 * _13644) * _13644) * _13644) * _13648) * _13648) + (0.5 * powr(_13644, 64.0)))), _336._m6.xyz, float3(fast::max(_16615, _336._m6.w * _336._m30.w))), float3(_16602)), _3869.w * _16609);
                    break;
                }
                float4 _16621;
                if (_1048._m25 < 0.0)
                {
                    float3 _13245 = mix(_3869.xyz, _336._m6.xyz, float3(_13308));
                    float4 _16335 = _3869;
                    _16335.x = _13245.x;
                    _16335.y = _13245.y;
                    _16335.z = _13245.z;
                    float3 _13788 = fast::normalize(_3532._m0 + _13368);
                    float4 _13822 = _918.sample(_918Smplr, float3(-_13788.x, _13788.yz));
                    float _13845 = fast::max(dot(_13788, _336._m31.xyz), 0.0);
                    float _13849 = 1.0 - abs(_13788.z);
                    float _16611;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16611 = 0.0;
                            break;
                        }
                        float3 _13904 = fast::normalize(_13788);
                        float _13906 = _13904.z;
                        float _16610;
                        if (_13906 > 0.0)
                        {
                            _16610 = fast::clamp((fast::max(_336._m35 - _13321, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_13321, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13906 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16610 = 1.0;
                        }
                        _16611 = (_13294 * (1.0 - smoothstep(0.0, _336._m7.z, _13906))) * mix(_16610, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _13258 = mix(_16335.xyz, mix((_13822.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13845 * _13845) * _13845) * _13845) * _13849) * _13849) + (0.5 * powr(_13845, 64.0)))), _336._m6.xyz, float3(fast::max(_16611, _336._m6.w * _336._m30.w))), float3(_16602));
                    float4 _16348 = _16335;
                    _16348.x = _13258.x;
                    _16348.y = _13258.y;
                    _16348.z = _13258.z;
                    _16621 = _16348;
                }
                else
                {
                    _16621 = mix(float4(_1048._m25, _1048._m25, _1048._m25, _1048._m26), _3869, float4(((1.0 - _13308) * (1.0 - _16602)) * _16609));
                }
                _16620 = _16621;
                break;
            } while(false);
            out.m_3526 = _16620;
        }
        if (_336._m26 == 1)
        {
            float3 _17324;
            do
            {
                int3 _14033 = clamp(int3(floor(((_3532._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _14060 = (((((_14033.z * int(_336._m5._m3.y)) + _14033.y) * int(_336._m5._m3.x)) + _14033.x) * 2) + 1;
                if (_1372._m0[_14060] < 3)
                {
                    _17324 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1372._m0[_14060] < 6)
                    {
                        _17324 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1372._m0[_14060] < 9)
                        {
                            _17324 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17324 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3526.x = _17324.x;
            out.m_3526.y = _17324.y;
            out.m_3526.z = _17324.z;
        }
        break;
    } while(false);
    return out;
}

