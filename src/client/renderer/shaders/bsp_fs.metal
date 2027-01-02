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

struct _277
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

struct _349
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _354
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

struct _356
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _349 _m5;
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
    _354 _m29[2];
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

struct _1077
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
};

struct _1401
{
    int _m0[1];
};

struct _1418
{
    int _m0[1];
};

struct _3148
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3150
{
    int _m0;
    _3148 _m1[1];
};

struct _3180
{
    int _m0;
    _3148 _m1[1];
};

struct _3187
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18753 = {};
constant float3 _18757 = {};
constant float4 _18767 = {};
constant float4 _21177 = {};

constant spvUnsafeArray<float2, 16> _2496 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3993 [[color(0)]];
    float m_3981 [[color(1)]];
};

struct main0_in
{
    float3 m_4059_m0 [[user(locn0)]];
    float3 m_4059_m1 [[user(locn1)]];
    float3 m_4059_m2 [[user(locn2)]];
    float3 m_4059_m3 [[user(locn3)]];
    float3 m_4059_m4 [[user(locn4)]];
    float3 m_4059_m5 [[user(locn5)]];
    float2 m_4059_m6 [[user(locn6)]];
    float3 m_4059_m7 [[user(locn7)]];
    float4 m_4059_m8 [[user(locn8)]];
    float3 m_4059_m9 [[user(locn9)]];
    float3 m_4059_m10 [[user(locn10)]];
    float m_4059_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _356& _358 [[buffer(0)]], constant _3187& _3189 [[buffer(1)]], constant _1077& _1079 [[buffer(2)]], const device _3150& _3152 [[buffer(3)]], const device _3180& _3182 [[buffer(4)]], const device _1401& _1403 [[buffer(5)]], const device _1418& _1420 [[buffer(6)]], texture2d_array<float> _1055 [[texture(0)]], depth2d<float> _2229 [[texture(1)]], depth2d<float> _2240 [[texture(2)]], depth2d<float> _2251 [[texture(3)]], depth2d<float> _2262 [[texture(4)]], depth2d<float> _2273 [[texture(5)]], depth2d<float> _2280 [[texture(6)]], texture3d<float> _1477 [[texture(7)]], texture3d<float> _1492 [[texture(8)]], texturecube<float> _950 [[texture(9)]], texture2d<float> _1213 [[texture(10)]], texture2d<float> _1217 [[texture(11)]], texture2d<float> _4345 [[texture(12)]], texture2d_array<float> _4040 [[texture(13)]], depth2d_array<float> _1787 [[texture(14)]], texture2d<float> _1671 [[texture(15)]], sampler _1055Smplr [[sampler(0)]], sampler _2229Smplr [[sampler(1)]], sampler _2240Smplr [[sampler(2)]], sampler _2251Smplr [[sampler(3)]], sampler _2262Smplr [[sampler(4)]], sampler _2273Smplr [[sampler(5)]], sampler _2280Smplr [[sampler(6)]], sampler _1477Smplr [[sampler(7)]], sampler _1492Smplr [[sampler(8)]], sampler _950Smplr [[sampler(9)]], sampler _1213Smplr [[sampler(10)]], sampler _1217Smplr [[sampler(11)]], sampler _4345Smplr [[sampler(12)]], sampler _4040Smplr [[sampler(13)]], sampler _1787Smplr [[sampler(14)]], sampler _1671Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _277 _4059 = {};
    _4059._m0 = in.m_4059_m0;
    _4059._m1 = in.m_4059_m1;
    _4059._m2 = in.m_4059_m2;
    _4059._m3 = in.m_4059_m3;
    _4059._m4 = in.m_4059_m4;
    _4059._m5 = in.m_4059_m5;
    _4059._m6 = in.m_4059_m6;
    _4059._m7 = in.m_4059_m7;
    _4059._m8 = in.m_4059_m8;
    _4059._m9 = in.m_4059_m9;
    _4059._m10 = in.m_4059_m10;
    _4059._m11 = in.m_4059_m11;
    do
    {
        out.m_3981 = gl_FragCoord.z;
        if (_358._m25 != 0)
        {
            out.m_3993 = float4(1.0);
            break;
        }
        bool _3998 = _1079._m13 == 0;
        bool _4006;
        if (_3998)
        {
            _4006 = (_1079._m7 & 24576) != 0;
        }
        else
        {
            _4006 = _3998;
        }
        bool _4013;
        if (_4006)
        {
            _4013 = (_1079._m7 & 112) == 0;
        }
        else
        {
            _4013 = _4006;
        }
        bool _4019;
        if (_4013)
        {
            _4019 = _3189._m2 >= 0;
        }
        else
        {
            _4019 = _4013;
        }
        if (_4019)
        {
            float2 _4030 = gl_FragCoord.xy / float2(_358._m0.zw);
            float2 _20705;
            if (_3189._m3 != 0)
            {
                float2 _18127 = _4030;
                _18127.x = 1.0 - _4030.x;
                _20705 = _18127;
            }
            else
            {
                _20705 = _4030;
            }
            float3 _4048 = float3(_20705, float(_3189._m2));
            out.m_3993 = float4(_4040.sample(_4040Smplr, _4048.xy, uint(rint(_4048.z))).xyz, 1.0);
            break;
        }
        float _4720;
        float3 _4064 = fast::normalize(-_4059._m2);
        float _4069 = length(_4059._m2);
        float2 _4076;
        _4076.x = _1055.calculate_clamped_lod(_1055Smplr, _4059._m6);
        _4076.y = _1055.calculate_unclamped_lod(_1055Smplr, _4059._m6);
        float2 _18805;
        do
        {
            _4720 = _1079._m11;
            if (_4720 == 0.0)
            {
                _18805 = _4059._m6;
                break;
            }
            float _4919 = 1.0 - fast::clamp((_4069 - _358._m17) * 0.001953125, 0.0, 1.0);
            if (_4919 <= 0.0)
            {
                _18805 = _4059._m6;
                break;
            }
            float3 _4752 = fast::normalize(_4064 * float3x3(_4059._m4, _4059._m5, _4059._m3));
            float2 _4765 = ((_4752.xy / float2(fast::max(_4752.z, 0.100000001490116119384765625))) * _4720) * _4720;
            float _4771 = length(_4765) / exp2(_4076.y);
            float _4775 = fast::clamp((_4771 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4919;
            if (_4775 <= 0.0)
            {
                _18805 = _4059._m6;
                break;
            }
            float _4795 = fast::clamp(ceil(((_4771 * _4775) * 2.0) * _358._m20), 1.0, 64.0 * _358._m20);
            float2 _4805 = (_4765 * _4775) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy));
            float2 _4808 = _4805 / float2(_4795);
            float _4810 = 1.0 / _4795;
            float2 _4820 = _4059._m6 + (_4805 * (1.0 - _1079._m12));
            float3 _4944 = float3(_4820, 1.0);
            float _4937 = 1.0 - _1055.sample(_1055Smplr, _4944.xy, uint(rint(_4944.z)), level(_4076.y)).w;
            float _18791;
            float _18792;
            float _18795;
            float _18797;
            float2 _18801;
            float2 _18803;
            float2 _18803_copy;
            _18803 = _4820;
            _18801 = _4820;
            _18797 = 0.0;
            _18795 = _4937;
            _18792 = _4937;
            _18791 = 0.0;
            for (int _18790 = 0; (_18790 < int(_4795)) && (_18791 < _18792); )
            {
                float2 _4844 = _18803 - _4808;
                float3 _4962 = float3(_4844, 1.0);
                _18803_copy = _18803;
                _18803 = _4844;
                _18801 = _18803_copy;
                _18797 = _18791;
                _18795 = _18792;
                _18792 = 1.0 - _1055.sample(_1055Smplr, _4962.xy, uint(rint(_4962.z)), level(_4076.y)).w;
                _18791 += _4810;
                _18790++;
                continue;
            }
            float _18794;
            float _18796;
            float _18798;
            float _18799;
            float2 _18800;
            float2 _18802;
            _18802 = _18803;
            _18800 = _18801;
            _18799 = _18791;
            _18798 = _18792;
            _18796 = _18797;
            _18794 = _18795;
            for (int _18793 = 0; _18793 < _358._m22; )
            {
                float2 _4865 = _18800 + _18802;
                float2 _4866 = _4865 * 0.5;
                float _4869 = _18796 + _18799;
                float _4870 = _4869 * 0.5;
                float3 _4980 = float3(_4866, 1.0);
                float _4973 = 1.0 - _1055.sample(_1055Smplr, _4980.xy, uint(rint(_4980.z)), level(_4076.y)).w;
                bool _4877 = _4870 < _4973;
                bool2 _21179 = bool2(_4877);
                _18802 = select(_4866, _18802, _21179);
                _18800 = select(_18800, _4866, _21179);
                _18799 = _4877 ? _18799 : _4870;
                _18798 = _4877 ? _18798 : _4973;
                _18796 = _4877 ? _4870 : _18796;
                _18794 = _4877 ? _4973 : _18794;
                _18793++;
                continue;
            }
            float _4893 = _18794 - _18796;
            _18805 = mix(_18800, _18802, float2(fast::clamp(_4893 / fast::max(_4893 - (_18798 - _18799), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3998)
        {
            float3 _4990 = float3(_18805, 0.0);
            float4 _4991 = _1055.sample(_1055Smplr, _4990.xy, uint(rint(_4990.z)));
            float4 _19907;
            if (_358._m26 == 2)
            {
                float3 _19905;
                do
                {
                    int3 _5051 = clamp(int3(floor(((_4059._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                    int _5078 = (((((_5051.z * int(_358._m5._m3.y)) + _5051.y) * int(_358._m5._m3.x)) + _5051.x) * 2) + 1;
                    if (_1403._m0[_5078] < 3)
                    {
                        _19905 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1403._m0[_5078] < 6)
                        {
                            _19905 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1403._m0[_5078] < 9)
                            {
                                _19905 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19905 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5000 = _19905 * (0.5 + dot(_4991.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18133 = _4991;
                _18133.x = _5000.x;
                _18133.y = _5000.y;
                _18133.z = _5000.z;
                _19907 = _18133;
            }
            else
            {
                _19907 = _4991;
            }
            out.m_3993 = _19907;
            out.m_3993 *= _4059._m8;
            float _5097 = _4069 - _358._m17;
            float _5099 = fast::clamp(_5097 * 0.0078125, 0.0, 1.0);
            float3 _20010;
            float3 _20011;
            float3 _20016;
            float4 _20031;
            float3 _20035;
            if (_5099 < 1.0)
            {
                float4 _19938;
                float3 _19939;
                if ((_1079._m13 & 131072) == 131072)
                {
                    float _5176 = powr(1.0 + _1079._m10, 4.0);
                    _19939 = fast::normalize(_4059._m3);
                    _19938 = float4(_19907.xyz * powr(8.0 / (_5176 + 2.0), 0.4545454680919647216796875), _5176);
                }
                else
                {
                    float3 _5238 = float3(_18805, 1.0);
                    float3 _5249 = float3(_1079._m9, _1079._m9, 1.0);
                    float3 _5276 = float3(_18805, 2.0);
                    float4 _5277 = _1055.sample(_1055Smplr, _5276.xy, uint(rint(_5276.z)));
                    float2 _5286;
                    _5286.x = _1055.calculate_clamped_lod(_1055Smplr, _18805);
                    _5286.y = _1055.calculate_unclamped_lod(_1055Smplr, _18805);
                    float3 _5297 = (_1055.sample(_1055Smplr, _5238.xy, uint(rint(_5238.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _5309 = (_1055.sample(_1055Smplr, _5238.xy, uint(rint(_5238.z)), level(fast::max(1.0, _5286.x))).xyz * 2.0) - float3(1.0);
                    float _5347 = length(_5297);
                    float _5353 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _5286.x, 0.0, 1.0);
                    float _5370 = length(_5309);
                    float _5326 = powr(1.0 + (_1079._m10 * _5277.w), 4.0);
                    _19939 = fast::normalize(float3x3(_4059._m4, _4059._m5, _4059._m3) * (((_1055.sample(_1055Smplr, _5238.xy, uint(rint(_5238.z))).xyz * 2.0) - float3(1.0)) * _5249));
                    _19938 = float4(_5277.xyz, _5326 * fast::min(1.0 / (1.0 + (_5326 * ((1.0 / fast::clamp(length((_5297 * (fast::min(_5347 + _5353, fast::max(_5347, 1.0)) / _5347)) * _5249), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5326 * ((1.0 / fast::clamp(length((_5309 * (fast::min(_5370 + _5353, fast::max(_5370, 1.0)) / _5370)) * _5249), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5428 = powr(fast::max(_19938.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5225 = _5428.x;
                float4 _18140 = _19938;
                _18140.x = _5225;
                float _5227 = _5428.y;
                _18140.y = _5227;
                float _5229 = _5428.z;
                _18140.z = _5229;
                float _5436 = fract(sin(dot(_4059._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5111 = sin(_5436);
                float _5113 = cos(_5436);
                float3 _5551 = fast::normalize(_4059._m1);
                float _5572 = 0.5 * _5551.z;
                float4 _5611 = _1492.sample(_1492Smplr, _4059._m7);
                float4 _5617 = _1492.sample(_1492Smplr, _4059._m7);
                float _5583 = fast::max(0.25, _5611.y) * (1.0 - (_5617.x * _358._m16));
                float3 _19941;
                _19941 = float3(0.0);
                for (int _19940 = 0; _19940 < _358._m27; )
                {
                    float3 _5670 = (_358._m29[_19940]._m1.xyz * _358._m29[_19940]._m1.w) * _358._m13;
                    _19941 += (powr(fast::max(mix(float3(dot(_5670, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5670, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_358._m29[_19940]._m0.z, 0.0));
                    _19940++;
                    continue;
                }
                float3 _5606 = (powr(fast::max((powr(float3(2.0) + _950.sample(_950Smplr, _5551, level(6.0)).xyz, float3(2.0)) * float3(_358._m12)) * _5583, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5572)) + (((_19941 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5583), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5572));
                float3 _19953;
                float3 _19956;
                if (_358._m23 == 0)
                {
                    int3 _5711 = clamp(int3(floor(((_4059._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                    int _5732 = ((((_5711.z * int(_358._m5._m3.y)) + _5711.y) * int(_358._m5._m3.x)) + _5711.x) * 2;
                    int _5738 = _5732 + 1;
                    float3 _19954;
                    float3 _19957;
                    _19957 = float3(0.0);
                    _19954 = float3(0.0);
                    float3 _20673;
                    float3 _20674;
                    for (int _19942 = 0; _19942 < _1403._m0[_5738]; _19957 = _20674, _19954 = _20673, _19942++)
                    {
                        int _5481 = _1403._m0[_5732] + _19942;
                        do
                        {
                            float3 _5778 = _3152._m1[_1420._m0[_5481]]._m0.xyz - _4059._m0;
                            float _5787 = fast::clamp(1.0 - (length(_5778) / _3152._m1[_1420._m0[_5481]]._m0.w), 0.0, 1.0);
                            if (_5787 <= 0.0)
                            {
                                _20674 = _19957;
                                _20673 = _19954;
                                break;
                            }
                            float3 _5801 = fast::normalize(_358._m2 * float4(_5778, 0.0)).xyz;
                            bool _5812 = _1079._m13 != 0;
                            float _5816 = dot(_5801, _19939);
                            float _20489;
                            if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _5812)
                            {
                                _20489 = abs(_5816);
                            }
                            else
                            {
                                _20489 = fast::max(0.0, _5816);
                            }
                            if ((_5787 * _20489) <= 0.0)
                            {
                                _20674 = _19957;
                                _20673 = _19954;
                                break;
                            }
                            float3 _5908 = (_3152._m1[_1420._m0[_5481]]._m1.xyz * _3152._m1[_1420._m0[_5481]]._m1.w) * _358._m13;
                            float3 _5921 = powr(fast::max(mix(float3(dot(_5908, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5908, float3(_358._m14)) * _5787, float3(0.0)), float3(2.2000000476837158203125));
                            float _20547;
                            do
                            {
                                if (_3152._m1[_1420._m0[_5481]]._m2.x < 0.0)
                                {
                                    _20547 = 1.0;
                                    break;
                                }
                                float2 _5984 = float2(int2(_2229.get_width(), _2229.get_height()));
                                float2 _5991 = _3152._m1[_1420._m0[_5481]]._m2 / _5984;
                                float3 _6001 = _4059._m0 - _3152._m1[_1420._m0[_5481]]._m0.xyz;
                                float _6013 = ((_3152._m1[_1420._m0[_5481]]._m0.w * 3.0) * (length(_6001) / _3152._m1[_1420._m0[_5481]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6035 = (_4059._m0 + ((_4059._m1 * _6013) * (1.0 - fast::max(dot(_4059._m1, fast::normalize(-_6001)), 0.0)))) - _3152._m1[_1420._m0[_5481]]._m0.xyz;
                                float _6041 = length(_6035) / _3152._m1[_1420._m0[_5481]]._m0.w;
                                float3 _6172 = abs(_6035);
                                float _6174 = _6172.x;
                                float _6176 = _6172.y;
                                bool _6177 = _6174 >= _6176;
                                bool _6185;
                                if (_6177)
                                {
                                    _6185 = _6174 >= _6172.z;
                                }
                                else
                                {
                                    _6185 = _6177;
                                }
                                int _20492;
                                if (_6185)
                                {
                                    _20492 = (_6035.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6211 = _6176 >= _6174;
                                    bool _6219;
                                    if (_6211)
                                    {
                                        _6219 = _6176 >= _6172.z;
                                    }
                                    else
                                    {
                                        _6219 = _6211;
                                    }
                                    int _20494;
                                    if (_6219)
                                    {
                                        _20494 = (_6035.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20494 = (_6035.z > 0.0) ? 4 : 5;
                                    }
                                    _20492 = _20494;
                                }
                                float3 _20497;
                                float3 _20502;
                                if (_20492 == 0)
                                {
                                    _20502 = float3(0.0, -1.0, 0.0);
                                    _20497 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20498;
                                    float3 _20503;
                                    if (_20492 == 1)
                                    {
                                        _20503 = float3(0.0, -1.0, 0.0);
                                        _20498 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20499;
                                        float3 _20504;
                                        if (_20492 == 2)
                                        {
                                            _20504 = float3(0.0, 0.0, 1.0);
                                            _20499 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6283 = _20492 == 3;
                                            float3 _20500;
                                            if (_6283)
                                            {
                                                _20500 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20500 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20492 == 4));
                                            }
                                            _20504 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6283));
                                            _20499 = _20500;
                                        }
                                        _20503 = _20504;
                                        _20498 = _20499;
                                    }
                                    _20502 = _20503;
                                    _20497 = _20498;
                                }
                                float2 _6053 = float2(0.5) / _5984;
                                float2 _6056 = _5991 + _6053;
                                float2 _6062 = (_5991 + float2(0.03125)) - _6053;
                                float _6069 = _5787 * fast::clamp(1.0 - (_4069 * 0.00048828125), 0.0, 1.0);
                                int _20507;
                                if (_6069 > 0.300000011920928955078125)
                                {
                                    _20507 = 1;
                                }
                                else
                                {
                                    _20507 = (_6069 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6082 = max(1, (_358._m18 / _20507));
                                float _20509;
                                _20509 = 0.0;
                                float _6156;
                                for (int _20508 = 0; _20508 < _6082; _20509 = _6156, _20508++)
                                {
                                    float3 _6128 = _6035 + (((_20497 * ((_5113 * _2496[_20508].x) - (_5111 * _2496[_20508].y))) - (_20502 * ((_5111 * _2496[_20508].x) + (_5113 * _2496[_20508].y)))) * _6013);
                                    float3 _6300 = abs(_6128);
                                    float _6302 = _6300.x;
                                    float _6304 = _6300.y;
                                    bool _6305 = _6302 >= _6304;
                                    bool _6313;
                                    if (_6305)
                                    {
                                        _6313 = _6302 >= _6300.z;
                                    }
                                    else
                                    {
                                        _6313 = _6305;
                                    }
                                    float _20510;
                                    float _20515;
                                    float _20520;
                                    int _20525;
                                    if (_6313)
                                    {
                                        bool _6319 = _6128.x > 0.0;
                                        float _20511;
                                        if (_6319)
                                        {
                                            _20511 = -_6128.z;
                                        }
                                        else
                                        {
                                            _20511 = _6128.z;
                                        }
                                        _20525 = _6319 ? 0 : 1;
                                        _20520 = _6302;
                                        _20515 = -_6128.y;
                                        _20510 = _20511;
                                    }
                                    else
                                    {
                                        bool _6339 = _6304 >= _6302;
                                        bool _6347;
                                        if (_6339)
                                        {
                                            _6347 = _6304 >= _6300.z;
                                        }
                                        else
                                        {
                                            _6347 = _6339;
                                        }
                                        float _20512;
                                        float _20517;
                                        float _20522;
                                        int _20527;
                                        if (_6347)
                                        {
                                            bool _6353 = _6128.y > 0.0;
                                            float _20518;
                                            if (_6353)
                                            {
                                                _20518 = _6128.z;
                                            }
                                            else
                                            {
                                                _20518 = -_6128.z;
                                            }
                                            _20527 = _6353 ? 2 : 3;
                                            _20522 = _6304;
                                            _20517 = _20518;
                                            _20512 = _6128.x;
                                        }
                                        else
                                        {
                                            bool _6371 = _6128.z > 0.0;
                                            float _20514;
                                            if (_6371)
                                            {
                                                _20514 = _6128.x;
                                            }
                                            else
                                            {
                                                _20514 = -_6128.x;
                                            }
                                            _20527 = _6371 ? 4 : 5;
                                            _20522 = _6300.z;
                                            _20517 = -_6128.y;
                                            _20512 = _20514;
                                        }
                                        _20525 = _20527;
                                        _20520 = _20522;
                                        _20515 = _20517;
                                        _20510 = _20512;
                                    }
                                    float2 _6396 = (float2(_20510, _20515) / float2(2.0 * _20520)) + float2(0.5);
                                    _6396.y = 1.0 - _6396.y;
                                    float3 _6152 = float3(fast::clamp(_5991 + (_6396 * float2(0.03125)), _6056, _6062), _6041);
                                    float _20530;
                                    do
                                    {
                                        if (_20525 == 0)
                                        {
                                            _20530 = _2229.sample_compare(_2229Smplr, _6152.xy, _6041);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20525 == 1)
                                            {
                                                _20530 = _2240.sample_compare(_2240Smplr, _6152.xy, _6041);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20525 == 2)
                                                {
                                                    _20530 = _2251.sample_compare(_2251Smplr, _6152.xy, _6041);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20525 == 3)
                                                    {
                                                        _20530 = _2262.sample_compare(_2262Smplr, _6152.xy, _6041);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20525 == 4)
                                                        {
                                                            _20530 = _2273.sample_compare(_2273Smplr, _6152.xy, _6041);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20530 = _2280.sample_compare(_2280Smplr, _6152.xy, _6041);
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
                                    _6156 = _20509 + _20530;
                                }
                                _20547 = _20509 / float(_6082);
                                break;
                            } while(false);
                            if (_20547 <= 0.0)
                            {
                                _20674 = _19957;
                                _20673 = _19954;
                                break;
                            }
                            bool _5849 = !_5812;
                            bool _5855;
                            if (_5849)
                            {
                                _5855 = _358._m19 != 0;
                            }
                            else
                            {
                                _5855 = _5849;
                            }
                            float _20660;
                            if (_5855)
                            {
                                float _20627;
                                do
                                {
                                    float3 _6490 = fast::normalize(float3(dot(_5801, _4059._m4), dot(_5801, _4059._m5), dot(_5801, _4059._m3)));
                                    float2 _6503 = ((_6490.xy / float2(fast::max(_6490.z, 0.100000001490116119384765625))) * _4720) * _4720;
                                    float _6509 = length(_6503) / exp2(_4076.y);
                                    float _6611 = fast::clamp((_6509 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6611 <= 0.0)
                                    {
                                        _20627 = 1.0;
                                        break;
                                    }
                                    float3 _6618 = float3(_18805, 1.0);
                                    float4 _6620 = _1055.sample(_1055Smplr, _6618.xy, uint(rint(_6618.z)), level(_4076.y));
                                    float _6621 = _6620.w;
                                    float _6522 = 1.0 - _6621;
                                    float _6525 = _6611 * _6522;
                                    float _6542 = fast::clamp(ceil(((_6509 * _6525) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                    float3 _6559 = float3((_6503 * _6525) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _6522) / float3(_6542);
                                    float _20622;
                                    float3 _20625;
                                    _20625 = float3(_18805, _6621);
                                    _20622 = 0.0;
                                    int _20621 = 0;
                                    for (;;)
                                    {
                                        bool _6571 = _20621 < int(_6542);
                                        bool _6577;
                                        if (_6571)
                                        {
                                            _6577 = (_20622 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6577 = _6571;
                                        }
                                        if (_6577)
                                        {
                                            float3 _6581 = _20625 + _6559;
                                            float3 _6628 = float3(_6581.xy, 1.0);
                                            _20625 = _6581;
                                            _20622 = fast::max(_20622, _1055.sample(_1055Smplr, _6628.xy, uint(rint(_6628.z)), level(_4076.y)).w - _6581.z);
                                            _20621++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20627 = fast::clamp(1.0 - (_20622 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5862 = _20547 * _20627;
                                if (_5862 <= 0.0)
                                {
                                    _20674 = _19957;
                                    _20673 = _19954;
                                    break;
                                }
                                _20660 = _5862;
                            }
                            else
                            {
                                _20660 = _20547;
                            }
                            float _6650 = fast::max(0.0, _5816);
                            float3 _6655 = fast::normalize(_5801 + _4064);
                            float _6668 = fast::max(0.0, dot(_4064, _19939));
                            float _6670 = _19938.w + 2.0;
                            float _6671 = 2.0 / _6670;
                            float _6677 = 1.0 - _6671;
                            float _6730 = 1.0 - fast::clamp(fast::max(0.0, dot(_6655, _4064)), 0.0, 1.0);
                            float _6733 = _6730 * _6730;
                            _20674 = _19957 + ((_5921 * _20489) * _20660);
                            _20673 = _19954 + (((_5921 * _20660) * (_18140.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5225, fast::max(_5227, _5229)), 0.0, 1.0)) - _18140.xyz) * ((_6733 * _6733) * _6730)))) * ((((_6670 * 0.5) * powr(fast::max(0.0, dot(_6655, _19939)), _19938.w)) * (0.5 / fast::max((_6668 * sqrt(((_6650 * _6650) * _6677) + _6671)) + (_6650 * sqrt(((_6668 * _6668) * _6677) + _6671)), 9.9999997473787516355514526367188e-05))) * _6650));
                            break;
                        } while(false);
                    }
                    _19956 = _19957;
                    _19953 = _19954;
                }
                else
                {
                    _19956 = float3(0.0);
                    _19953 = float3(0.0);
                }
                float3 _19952;
                float3 _19955;
                _19955 = _19956;
                _19952 = _19953;
                spvUnsafeArray<uint4, 4> _5449;
                float3 _20894;
                float3 _20895;
                for (int _19943 = 0; _19943 < _3182._m0; _19955 = _20895, _19952 = _20894, _19943++)
                {
                    _5449[0] = _3189._m1[0u];
                    _5449[1] = _3189._m1[1u];
                    _5449[2] = _3189._m1[2u];
                    _5449[3] = _3189._m1[3u];
                    if ((_5449[_19943 >> 7][(_19943 >> 5) & 3] & (1u << uint(_19943 & 31))) != 0u)
                    {
                        float3 _20456;
                        float3 _20457;
                        do
                        {
                            float3 _6802 = _3182._m1[_19943]._m0.xyz - _4059._m0;
                            float _6811 = fast::clamp(1.0 - (length(_6802) / _3182._m1[_19943]._m0.w), 0.0, 1.0);
                            if (_6811 <= 0.0)
                            {
                                _20457 = _19955;
                                _20456 = _19952;
                                break;
                            }
                            float3 _6825 = fast::normalize(_358._m2 * float4(_6802, 0.0)).xyz;
                            bool _6836 = _1079._m13 != 0;
                            float _6840 = dot(_6825, _19939);
                            float _20272;
                            if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _6836)
                            {
                                _20272 = abs(_6840);
                            }
                            else
                            {
                                _20272 = fast::max(0.0, _6840);
                            }
                            if ((_6811 * _20272) <= 0.0)
                            {
                                _20457 = _19955;
                                _20456 = _19952;
                                break;
                            }
                            float3 _6932 = (_3182._m1[_19943]._m1.xyz * _3182._m1[_19943]._m1.w) * _358._m13;
                            float3 _6945 = powr(fast::max(mix(float3(dot(_6932, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6932, float3(_358._m14)) * _6811, float3(0.0)), float3(2.2000000476837158203125));
                            float _20330;
                            do
                            {
                                if (_3182._m1[_19943]._m2.x < 0.0)
                                {
                                    _20330 = 1.0;
                                    break;
                                }
                                float2 _7008 = float2(int2(_2229.get_width(), _2229.get_height()));
                                float2 _7015 = _3182._m1[_19943]._m2 / _7008;
                                float3 _7025 = _4059._m0 - _3182._m1[_19943]._m0.xyz;
                                float _7037 = ((_3182._m1[_19943]._m0.w * 3.0) * (length(_7025) / _3182._m1[_19943]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7059 = (_4059._m0 + ((_4059._m1 * _7037) * (1.0 - fast::max(dot(_4059._m1, fast::normalize(-_7025)), 0.0)))) - _3182._m1[_19943]._m0.xyz;
                                float _7065 = length(_7059) / _3182._m1[_19943]._m0.w;
                                float3 _7196 = abs(_7059);
                                float _7198 = _7196.x;
                                float _7200 = _7196.y;
                                bool _7201 = _7198 >= _7200;
                                bool _7209;
                                if (_7201)
                                {
                                    _7209 = _7198 >= _7196.z;
                                }
                                else
                                {
                                    _7209 = _7201;
                                }
                                int _20275;
                                if (_7209)
                                {
                                    _20275 = (_7059.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7235 = _7200 >= _7198;
                                    bool _7243;
                                    if (_7235)
                                    {
                                        _7243 = _7200 >= _7196.z;
                                    }
                                    else
                                    {
                                        _7243 = _7235;
                                    }
                                    int _20277;
                                    if (_7243)
                                    {
                                        _20277 = (_7059.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20277 = (_7059.z > 0.0) ? 4 : 5;
                                    }
                                    _20275 = _20277;
                                }
                                float3 _20280;
                                float3 _20285;
                                if (_20275 == 0)
                                {
                                    _20285 = float3(0.0, -1.0, 0.0);
                                    _20280 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20281;
                                    float3 _20286;
                                    if (_20275 == 1)
                                    {
                                        _20286 = float3(0.0, -1.0, 0.0);
                                        _20281 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20282;
                                        float3 _20287;
                                        if (_20275 == 2)
                                        {
                                            _20287 = float3(0.0, 0.0, 1.0);
                                            _20282 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7307 = _20275 == 3;
                                            float3 _20283;
                                            if (_7307)
                                            {
                                                _20283 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20283 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20275 == 4));
                                            }
                                            _20287 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7307));
                                            _20282 = _20283;
                                        }
                                        _20286 = _20287;
                                        _20281 = _20282;
                                    }
                                    _20285 = _20286;
                                    _20280 = _20281;
                                }
                                float2 _7077 = float2(0.5) / _7008;
                                float2 _7080 = _7015 + _7077;
                                float2 _7086 = (_7015 + float2(0.03125)) - _7077;
                                float _7093 = _6811 * fast::clamp(1.0 - (_4069 * 0.00048828125), 0.0, 1.0);
                                int _20290;
                                if (_7093 > 0.300000011920928955078125)
                                {
                                    _20290 = 1;
                                }
                                else
                                {
                                    _20290 = (_7093 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7106 = max(1, (_358._m18 / _20290));
                                float _20292;
                                _20292 = 0.0;
                                float _7180;
                                for (int _20291 = 0; _20291 < _7106; _20292 = _7180, _20291++)
                                {
                                    float3 _7152 = _7059 + (((_20280 * ((_5113 * _2496[_20291].x) - (_5111 * _2496[_20291].y))) - (_20285 * ((_5111 * _2496[_20291].x) + (_5113 * _2496[_20291].y)))) * _7037);
                                    float3 _7324 = abs(_7152);
                                    float _7326 = _7324.x;
                                    float _7328 = _7324.y;
                                    bool _7329 = _7326 >= _7328;
                                    bool _7337;
                                    if (_7329)
                                    {
                                        _7337 = _7326 >= _7324.z;
                                    }
                                    else
                                    {
                                        _7337 = _7329;
                                    }
                                    float _20293;
                                    float _20298;
                                    float _20303;
                                    int _20308;
                                    if (_7337)
                                    {
                                        bool _7343 = _7152.x > 0.0;
                                        float _20294;
                                        if (_7343)
                                        {
                                            _20294 = -_7152.z;
                                        }
                                        else
                                        {
                                            _20294 = _7152.z;
                                        }
                                        _20308 = _7343 ? 0 : 1;
                                        _20303 = _7326;
                                        _20298 = -_7152.y;
                                        _20293 = _20294;
                                    }
                                    else
                                    {
                                        bool _7363 = _7328 >= _7326;
                                        bool _7371;
                                        if (_7363)
                                        {
                                            _7371 = _7328 >= _7324.z;
                                        }
                                        else
                                        {
                                            _7371 = _7363;
                                        }
                                        float _20295;
                                        float _20300;
                                        float _20305;
                                        int _20310;
                                        if (_7371)
                                        {
                                            bool _7377 = _7152.y > 0.0;
                                            float _20301;
                                            if (_7377)
                                            {
                                                _20301 = _7152.z;
                                            }
                                            else
                                            {
                                                _20301 = -_7152.z;
                                            }
                                            _20310 = _7377 ? 2 : 3;
                                            _20305 = _7328;
                                            _20300 = _20301;
                                            _20295 = _7152.x;
                                        }
                                        else
                                        {
                                            bool _7395 = _7152.z > 0.0;
                                            float _20297;
                                            if (_7395)
                                            {
                                                _20297 = _7152.x;
                                            }
                                            else
                                            {
                                                _20297 = -_7152.x;
                                            }
                                            _20310 = _7395 ? 4 : 5;
                                            _20305 = _7324.z;
                                            _20300 = -_7152.y;
                                            _20295 = _20297;
                                        }
                                        _20308 = _20310;
                                        _20303 = _20305;
                                        _20298 = _20300;
                                        _20293 = _20295;
                                    }
                                    float2 _7420 = (float2(_20293, _20298) / float2(2.0 * _20303)) + float2(0.5);
                                    _7420.y = 1.0 - _7420.y;
                                    float3 _7176 = float3(fast::clamp(_7015 + (_7420 * float2(0.03125)), _7080, _7086), _7065);
                                    float _20313;
                                    do
                                    {
                                        if (_20308 == 0)
                                        {
                                            _20313 = _2229.sample_compare(_2229Smplr, _7176.xy, _7065);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20308 == 1)
                                            {
                                                _20313 = _2240.sample_compare(_2240Smplr, _7176.xy, _7065);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20308 == 2)
                                                {
                                                    _20313 = _2251.sample_compare(_2251Smplr, _7176.xy, _7065);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20308 == 3)
                                                    {
                                                        _20313 = _2262.sample_compare(_2262Smplr, _7176.xy, _7065);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20308 == 4)
                                                        {
                                                            _20313 = _2273.sample_compare(_2273Smplr, _7176.xy, _7065);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20313 = _2280.sample_compare(_2280Smplr, _7176.xy, _7065);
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
                                    _7180 = _20292 + _20313;
                                }
                                _20330 = _20292 / float(_7106);
                                break;
                            } while(false);
                            if (_20330 <= 0.0)
                            {
                                _20457 = _19955;
                                _20456 = _19952;
                                break;
                            }
                            bool _6873 = !_6836;
                            bool _6879;
                            if (_6873)
                            {
                                _6879 = _358._m19 != 0;
                            }
                            else
                            {
                                _6879 = _6873;
                            }
                            float _20443;
                            if (_6879)
                            {
                                float _20410;
                                do
                                {
                                    float3 _7514 = fast::normalize(float3(dot(_6825, _4059._m4), dot(_6825, _4059._m5), dot(_6825, _4059._m3)));
                                    float2 _7527 = ((_7514.xy / float2(fast::max(_7514.z, 0.100000001490116119384765625))) * _4720) * _4720;
                                    float _7533 = length(_7527) / exp2(_4076.y);
                                    float _7635 = fast::clamp((_7533 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7635 <= 0.0)
                                    {
                                        _20410 = 1.0;
                                        break;
                                    }
                                    float3 _7642 = float3(_18805, 1.0);
                                    float4 _7644 = _1055.sample(_1055Smplr, _7642.xy, uint(rint(_7642.z)), level(_4076.y));
                                    float _7645 = _7644.w;
                                    float _7546 = 1.0 - _7645;
                                    float _7549 = _7635 * _7546;
                                    float _7566 = fast::clamp(ceil(((_7533 * _7549) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                    float3 _7583 = float3((_7527 * _7549) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _7546) / float3(_7566);
                                    float _20405;
                                    float3 _20408;
                                    _20408 = float3(_18805, _7645);
                                    _20405 = 0.0;
                                    int _20404 = 0;
                                    for (;;)
                                    {
                                        bool _7595 = _20404 < int(_7566);
                                        bool _7601;
                                        if (_7595)
                                        {
                                            _7601 = (_20405 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7601 = _7595;
                                        }
                                        if (_7601)
                                        {
                                            float3 _7605 = _20408 + _7583;
                                            float3 _7652 = float3(_7605.xy, 1.0);
                                            _20408 = _7605;
                                            _20405 = fast::max(_20405, _1055.sample(_1055Smplr, _7652.xy, uint(rint(_7652.z)), level(_4076.y)).w - _7605.z);
                                            _20404++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20410 = fast::clamp(1.0 - (_20405 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6886 = _20330 * _20410;
                                if (_6886 <= 0.0)
                                {
                                    _20457 = _19955;
                                    _20456 = _19952;
                                    break;
                                }
                                _20443 = _6886;
                            }
                            else
                            {
                                _20443 = _20330;
                            }
                            float _7674 = fast::max(0.0, _6840);
                            float3 _7679 = fast::normalize(_6825 + _4064);
                            float _7692 = fast::max(0.0, dot(_4064, _19939));
                            float _7694 = _19938.w + 2.0;
                            float _7695 = 2.0 / _7694;
                            float _7701 = 1.0 - _7695;
                            float _7754 = 1.0 - fast::clamp(fast::max(0.0, dot(_7679, _4064)), 0.0, 1.0);
                            float _7757 = _7754 * _7754;
                            _20457 = _19955 + ((_6945 * _20272) * _20443);
                            _20456 = _19952 + (((_6945 * _20443) * (_18140.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5225, fast::max(_5227, _5229)), 0.0, 1.0)) - _18140.xyz) * ((_7757 * _7757) * _7754)))) * ((((_7694 * 0.5) * powr(fast::max(0.0, dot(_7679, _19939)), _19938.w)) * (0.5 / fast::max((_7692 * sqrt(((_7674 * _7674) * _7701) + _7695)) + (_7674 * sqrt(((_7692 * _7692) * _7701) + _7695)), 9.9999997473787516355514526367188e-05))) * _7674));
                            break;
                        } while(false);
                        _20895 = _20457;
                        _20894 = _20456;
                    }
                    else
                    {
                        _20895 = _19955;
                        _20894 = _19952;
                    }
                }
                float3 _20006;
                do
                {
                    float4 _7873 = _1477.sample(_1477Smplr, _4059._m7);
                    float3 _7881 = ((_7873.xyz * 2.0) - float3(1.0)) * _358._m15;
                    float _7799 = length(_7881);
                    if (_7799 == 0.0)
                    {
                        _20006 = _19955;
                        break;
                    }
                    float _7825 = _7799 * ((dot(_4059._m3, fast::normalize(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz) * _7881)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7825 == 0.0)
                    {
                        _20006 = _19955;
                        break;
                    }
                    float3 _7841 = (_4059._m0 * 0.0500000007450580596923828125) + float3(float(_358._m11) * 0.0005000000237487256526947021484375);
                    float3 _7896 = floor(_7841);
                    float3 _7899 = _7841 - _7896;
                    float3 _7907 = (_7899 * _7899) * (float3(3.0) - (_7899 * 2.0));
                    float3 _7981 = fract(_7896 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7990 = _7981 + float3(dot(_7981, _7981.yxz + float3(19.1900005340576171875)));
                    float _7992 = _7990.x;
                    float _7994 = _7990.y;
                    float _7997 = _7990.z;
                    float3 _8024 = fract((_7896 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8033 = _8024 + float3(dot(_8024, _8024.yxz + float3(19.1900005340576171875)));
                    float _8035 = _8033.x;
                    float _8037 = _8033.y;
                    float _8040 = _8033.z;
                    float _7921 = _7907.x;
                    float3 _8067 = fract((_7896 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8076 = _8067 + float3(dot(_8067, _8067.yxz + float3(19.1900005340576171875)));
                    float _8078 = _8076.x;
                    float _8080 = _8076.y;
                    float _8083 = _8076.z;
                    float3 _8110 = fract((_7896 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8119 = _8110 + float3(dot(_8110, _8110.yxz + float3(19.1900005340576171875)));
                    float _8121 = _8119.x;
                    float _8123 = _8119.y;
                    float _8126 = _8119.z;
                    float _7939 = _7907.z;
                    float3 _8153 = fract((_7896 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8162 = _8153 + float3(dot(_8153, _8153.yxz + float3(19.1900005340576171875)));
                    float _8164 = _8162.x;
                    float _8166 = _8162.y;
                    float _8169 = _8162.z;
                    float3 _8196 = fract((_7896 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8205 = _8196 + float3(dot(_8196, _8196.yxz + float3(19.1900005340576171875)));
                    float _8207 = _8205.x;
                    float _8209 = _8205.y;
                    float _8212 = _8205.z;
                    float3 _8239 = fract((_7896 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8248 = _8239 + float3(dot(_8239, _8239.yxz + float3(19.1900005340576171875)));
                    float _8250 = _8248.x;
                    float _8252 = _8248.y;
                    float _8255 = _8248.z;
                    float3 _8282 = fract((_7896 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8291 = _8282 + float3(dot(_8282, _8282.yxz + float3(19.1900005340576171875)));
                    float _8293 = _8291.x;
                    float _8295 = _8291.y;
                    float _8298 = _8291.z;
                    float _7976 = mix(mix(mix(dot(_7899, float3(-1.0) + (fract(float3((_7992 + _7994) * _7997, (_7992 + _7997) * _7994, (_7994 + _7997) * _7992)) * 2.0)), dot(_7899 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8035 + _8037) * _8040, (_8035 + _8040) * _8037, (_8037 + _8040) * _8035)) * 2.0)), _7921), mix(dot(_7899 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8078 + _8080) * _8083, (_8078 + _8083) * _8080, (_8080 + _8083) * _8078)) * 2.0)), dot(_7899 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8121 + _8123) * _8126, (_8121 + _8126) * _8123, (_8123 + _8126) * _8121)) * 2.0)), _7921), _7939), mix(mix(dot(_7899 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8164 + _8166) * _8169, (_8164 + _8169) * _8166, (_8166 + _8169) * _8164)) * 2.0)), dot(_7899 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8207 + _8209) * _8212, (_8207 + _8212) * _8209, (_8209 + _8212) * _8207)) * 2.0)), _7921), mix(dot(_7899 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8250 + _8252) * _8255, (_8250 + _8255) * _8252, (_8252 + _8255) * _8250)) * 2.0)), dot(_7899 - float3(1.0), float3(-1.0) + (fract(float3((_8293 + _8295) * _8298, (_8293 + _8298) * _8295, (_8295 + _8298) * _8293)) * 2.0)), _7921), _7939), _7907.y);
                    _20006 = _19955 + fast::max(float3(0.0), ((_5606 + _19955) * _7825) * fast::clamp(powr(1.019999980926513671875 - abs(_7976), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8348 = (_1079._m7 & 112) != int(0u);
                bool _8352 = (_1079._m7 & 8) != int(0u);
                bool _8355 = _1079._m13 != 0;
                float _8493 = 1.0 - fast::clamp(_5097 * 0.001953125, 0.0, 1.0);
                float3 _20008;
                float3 _20009;
                _20009 = _20006;
                _20008 = _19952;
                float3 _20908;
                float3 _20909;
                float _21064;
                float _20147;
                for (int _20007 = 0; _20007 < _358._m27; _20147 = _21064, _20009 = _20909, _20008 = _20908, _20007++)
                {
                    float3 _8377 = fast::normalize(_358._m2 * float4(_358._m29[_20007]._m0.xyz, 0.0)).xyz;
                    float _8381 = dot(_8377, _19939);
                    float _20115;
                    if ((_8348 || _8352) || _8355)
                    {
                        _20115 = abs(_8381);
                    }
                    else
                    {
                        _20115 = fast::max(0.0, _8381);
                    }
                    if (_20115 <= 0.0)
                    {
                        _21064 = _20147;
                        _20909 = _20009;
                        _20908 = _20008;
                        continue;
                    }
                    float _20164;
                    if (_358._m29[_20007]._m5 > 0.0)
                    {
                        float _8537 = mix(1.0, _1671.sample(_1671Smplr, (((_4059._m0.xy + (_358._m41.xy * (_358._m41.z - _4059._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_20007]._m5 * fast::clamp(1.0 - ((_4059._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                        if (_8537 <= 0.0)
                        {
                            _21064 = _20147;
                            _20909 = _20009;
                            _20908 = _20008;
                            continue;
                        }
                        _20164 = _8537;
                    }
                    else
                    {
                        _20164 = 1.0;
                    }
                    float _20142;
                    do
                    {
                        if (_358._m29[_20007]._m3 == 0)
                        {
                            _20142 = 1.0;
                            break;
                        }
                        float2 _8589 = float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy);
                        bool _20134;
                        float _20143;
                        int _20118 = 0;
                        for (;;)
                        {
                            if (_20118 < _358._m29[_20007]._m3)
                            {
                                int _8672 = _20118 / 4;
                                int _8674 = spvSMod(_20118, 4);
                                float4 _8690 = _358._m29[_20007]._m7[_20118] * float4(_4059._m0 + (_5551 * _358._m29[_20007]._m2[_8672][_8674]), 1.0);
                                float _8693 = _8690.x * 0.5;
                                float _8694 = _8693 + 0.5;
                                float _8697 = _8690.y * 0.5;
                                float _8698 = 0.5 - _8697;
                                float _8700 = _8690.z;
                                float3 _8701 = float3(_8694, _8698, _8700);
                                float _8717 = _8589.x * 2.0;
                                float _8718 = fast::min(fast::min(_8694, _8698), fast::min(0.5 - _8693, _8697 + 0.5)) - _8717;
                                if ((isunordered(_8718, 0.0) || _8718 < 0.0))
                                {
                                    _20118++;
                                    continue;
                                }
                                float _8766 = float(_358._m29[_20007]._m4 + _20118);
                                int _20119;
                                float _20120;
                                _20120 = 0.0;
                                _20119 = -1;
                                float _20141;
                                for (; _20119 <= 1; _20120 = _20141, _20119++)
                                {
                                    _20141 = _20120;
                                    for (int _20139 = -1; _20139 <= 1; )
                                    {
                                        float4 _8793 = float4(_8701.xy + (float2(float(_20119), float(_20139)) * _8589), _8766, _8700);
                                        _20141 += _1787.sample_compare(_1787Smplr, _8793.xy, uint(rint(_8793.z)), _8700);
                                        _20139++;
                                        continue;
                                    }
                                }
                                float _8807 = _20120 * 0.111111111938953399658203125;
                                int _8738 = _20118 + 1;
                                bool _8744 = _358._m29[_20007]._m6 > 0.0;
                                float _20121;
                                if ((_8738 == _358._m29[_20007]._m3) && _8744)
                                {
                                    _20121 = mix(1.0, _8807, fast::clamp(_8718 / _358._m29[_20007]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _20121 = _8807;
                                }
                                float _8614 = _8718 * 10.0;
                                bool _8616 = _8614 < 1.0;
                                bool _8623;
                                if (_8616)
                                {
                                    _8623 = _8738 < _358._m29[_20007]._m3;
                                }
                                else
                                {
                                    _8623 = _8616;
                                }
                                float _20131;
                                if (_8623)
                                {
                                    float4 _8832 = _358._m29[_20007]._m7[_8738] * float4(_4059._m0 + (_5551 * _358._m29[_20007]._m2[_8738 / 4][spvSMod(_8738, 4)]), 1.0);
                                    float _8835 = _8832.x * 0.5;
                                    float _8836 = _8835 + 0.5;
                                    float _8839 = _8832.y * 0.5;
                                    float _8840 = 0.5 - _8839;
                                    float _8842 = _8832.z;
                                    float3 _8843 = float3(_8836, _8840, _8842);
                                    float _8860 = fast::min(fast::min(_8836, _8840), fast::min(0.5 - _8835, _8839 + 0.5)) - _8717;
                                    float _20132;
                                    if (_8860 >= 0.0)
                                    {
                                        float _8908 = float(_358._m29[_20007]._m4 + _8738);
                                        int _20126;
                                        float _20127;
                                        _20127 = 0.0;
                                        _20126 = -1;
                                        float _20138;
                                        for (; _20126 <= 1; _20127 = _20138, _20126++)
                                        {
                                            _20138 = _20127;
                                            for (int _20136 = -1; _20136 <= 1; )
                                            {
                                                float4 _8935 = float4(_8843.xy + (float2(float(_20126), float(_20136)) * _8589), _8908, _8842);
                                                _20138 += _1787.sample_compare(_1787Smplr, _8935.xy, uint(rint(_8935.z)), _8842);
                                                _20136++;
                                                continue;
                                            }
                                        }
                                        float _8949 = _20127 * 0.111111111938953399658203125;
                                        float _20128;
                                        if (((_20118 + 2) == _358._m29[_20007]._m3) && _8744)
                                        {
                                            _20128 = mix(1.0, _8949, fast::clamp(_8860 / _358._m29[_20007]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _20128 = _8949;
                                        }
                                        _20132 = mix(_20128, _20121, _8614);
                                    }
                                    else
                                    {
                                        float _20133;
                                        if (_8744)
                                        {
                                            _20133 = mix(1.0, _20121, _8614);
                                        }
                                        else
                                        {
                                            _20133 = _20121;
                                        }
                                        _20132 = _20133;
                                    }
                                    _20131 = _20132;
                                }
                                else
                                {
                                    _20131 = _20121;
                                }
                                _20143 = _20131;
                                _20134 = true;
                                break;
                            }
                            else
                            {
                                _20143 = _20147;
                                _20134 = false;
                                break;
                            }
                        }
                        if (_20134)
                        {
                            _20142 = _20143;
                            break;
                        }
                        _20142 = 1.0;
                        break;
                    } while(false);
                    float _8423 = _20164 * _20142;
                    if (_8423 <= 0.0)
                    {
                        _21064 = _20142;
                        _20909 = _20009;
                        _20908 = _20008;
                        continue;
                    }
                    bool _8429 = !_8355;
                    bool _8435;
                    if (_8429)
                    {
                        _8435 = _358._m19 != 0;
                    }
                    else
                    {
                        _8435 = _8429;
                    }
                    bool _8441;
                    if (_8435)
                    {
                        _8441 = _4720 != 0.0;
                    }
                    else
                    {
                        _8441 = _8435;
                    }
                    float _20262;
                    if (_8441 && (_8493 > 0.0))
                    {
                        float _20217;
                        do
                        {
                            float3 _8987 = fast::normalize(float3(dot(_8377, _4059._m4), dot(_8377, _4059._m5), dot(_8377, _4059._m3)));
                            float2 _9000 = ((_8987.xy / float2(fast::max(_8987.z, 0.100000001490116119384765625))) * _4720) * _4720;
                            float _9006 = length(_9000) / exp2(_4076.y);
                            float _9108 = fast::clamp((_9006 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9108 <= 0.0)
                            {
                                _20217 = 1.0;
                                break;
                            }
                            float3 _9115 = float3(_18805, 1.0);
                            float4 _9117 = _1055.sample(_1055Smplr, _9115.xy, uint(rint(_9115.z)), level(_4076.y));
                            float _9118 = _9117.w;
                            float _9019 = 1.0 - _9118;
                            float _9022 = _9108 * _9019;
                            float _9039 = fast::clamp(ceil(((_9006 * _9022) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                            float3 _9056 = float3((_9000 * _9022) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _9019) / float3(_9039);
                            float _20212;
                            float3 _20215;
                            _20215 = float3(_18805, _9118);
                            _20212 = 0.0;
                            int _20211 = 0;
                            for (;;)
                            {
                                bool _9068 = _20211 < int(_9039);
                                bool _9074;
                                if (_9068)
                                {
                                    _9074 = (_20212 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9074 = _9068;
                                }
                                if (_9074)
                                {
                                    float3 _9078 = _20215 + _9056;
                                    float3 _9125 = float3(_9078.xy, 1.0);
                                    _20215 = _9078;
                                    _20212 = fast::max(_20212, _1055.sample(_1055Smplr, _9125.xy, uint(rint(_9125.z)), level(_4076.y)).w - _9078.z);
                                    _20211++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _20217 = fast::clamp(1.0 - (_20212 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8453 = _8423 * mix(1.0, _20217, _8493);
                        if (_8453 <= 0.0)
                        {
                            _21064 = _20142;
                            _20909 = _20009;
                            _20908 = _20008;
                            continue;
                        }
                        _20262 = _8453;
                    }
                    else
                    {
                        _20262 = _8423;
                    }
                    float3 _9148 = (_358._m29[_20007]._m1.xyz * _358._m29[_20007]._m1.w) * _358._m13;
                    float3 _9161 = powr(fast::max(mix(float3(dot(_9148, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9148, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _9180 = fast::max(0.0, _8381);
                    float3 _9185 = fast::normalize(_8377 + _4064);
                    float _9198 = fast::max(0.0, dot(_4064, _19939));
                    float _9200 = _19938.w + 2.0;
                    float _9201 = 2.0 / _9200;
                    float _9207 = 1.0 - _9201;
                    float _9260 = 1.0 - fast::clamp(fast::max(0.0, dot(_9185, _4064)), 0.0, 1.0);
                    float _9263 = _9260 * _9260;
                    _21064 = _20142;
                    _20909 = _20009 + ((_9161 * _20115) * _20262);
                    _20908 = _20008 + (((_9161 * _20262) * (_18140.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5225, fast::max(_5227, _5229)), 0.0, 1.0)) - _18140.xyz) * ((_9263 * _9263) * _9260)))) * ((((_9200 * 0.5) * powr(fast::max(0.0, dot(_9185, _19939)), _19938.w)) * (0.5 / fast::max((_9198 * sqrt(((_9180 * _9180) * _9207) + _9201)) + (_9180 * sqrt(((_9198 * _9198) * _9207) + _9201)), 9.9999997473787516355514526367188e-05))) * _9180));
                }
                _20035 = _19939;
                _20031 = _18140;
                _20016 = _20008;
                _20011 = _20009;
                _20010 = _5606;
            }
            else
            {
                _20035 = _18757;
                _20031 = _18767;
                _20016 = float3(0.0);
                _20011 = float3(0.0);
                _20010 = float3(0.0);
            }
            float3 _20025;
            float3 _20026;
            float3 _20027;
            if (_5099 > 0.0)
            {
                float3 _5137 = float3(_5099);
                bool _9311;
                if (_3998)
                {
                    _9311 = (_1079._m7 & 120) == 0;
                }
                else
                {
                    _9311 = _3998;
                }
                float3 _9314 = fast::normalize(_4059._m1);
                float3 _20013;
                _20013 = float3(0.0);
                float3 _20910;
                for (int _20012 = 0; _20012 < _358._m27; _20013 = _20910, _20012++)
                {
                    float _9327 = dot(_358._m29[_20012]._m0.xyz, _9314);
                    float _20093;
                    if (_9311)
                    {
                        _20093 = fast::max(0.0, _9327);
                    }
                    else
                    {
                        _20093 = abs(_9327);
                    }
                    if (_20093 <= 0.0)
                    {
                        _20910 = _20013;
                        continue;
                    }
                    float _20095;
                    if (_358._m29[_20012]._m5 > 0.0)
                    {
                        _20095 = mix(1.0, _1671.sample(_1671Smplr, (((_4059._m0.xy + (_358._m41.xy * (_358._m41.z - _4059._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_20012]._m5 * fast::clamp(1.0 - ((_4059._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _20095 = 1.0;
                    }
                    float _20108;
                    if (_20095 > 0.0)
                    {
                        float _20098;
                        do
                        {
                            int _9443 = _358._m29[_20012]._m3 - 1;
                            if (_9443 < 0)
                            {
                                _20098 = 1.0;
                                break;
                            }
                            float4 _9524 = _358._m29[_20012]._m7[_9443] * float4(_4059._m0 + (_9314 * _358._m29[_20012]._m2[_9443 / 4][spvSMod(_9443, 4)]), 1.0);
                            float _9527 = _9524.x * 0.5;
                            float _9528 = _9527 + 0.5;
                            float _9531 = _9524.y * 0.5;
                            float _9532 = 0.5 - _9531;
                            float _9534 = _9524.z;
                            float _9552 = fast::min(fast::min(_9528, _9532), fast::min(0.5 - _9527, _9531 + 0.5)) - ((float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9552, 0.0) || _9552 < 0.0))
                            {
                                _20098 = 1.0;
                                break;
                            }
                            float4 _9479 = float4(_9528, _9532, float(_358._m29[_20012]._m4 + _9443), _9534);
                            float _9481 = _1787.sample_compare(_1787Smplr, _9479.xy, uint(rint(_9479.z)), _9534);
                            float _20097;
                            if (_358._m29[_20012]._m6 > 0.0)
                            {
                                _20097 = mix(1.0, _9481, fast::clamp(_9552 / _358._m29[_20012]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _20097 = _9481;
                            }
                            _20098 = _20097;
                            break;
                        } while(false);
                        _20108 = _20095 * _20098;
                    }
                    else
                    {
                        _20108 = _20095;
                    }
                    float3 _9574 = (_358._m29[_20012]._m1.xyz * _358._m29[_20012]._m1.w) * _358._m13;
                    _20910 = _20013 + ((powr(fast::max(mix(float3(dot(_9574, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9574, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _20093) * _20108);
                }
                _20027 = mix(_20010, _4059._m9, _5137);
                _20026 = mix(_20011, _4059._m10 + _20013, _5137);
                _20025 = _20016 * (1.0 - _5099);
            }
            else
            {
                _20027 = _20010;
                _20026 = _20011;
                _20025 = _20016;
            }
            float4 _4134 = out.m_3993;
            float3 _9608 = powr(fast::max((powr(fast::max(_4134.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_20027 + _20026)) + _20025, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3993.x = _9608.x;
            out.m_3993.y = _9608.y;
            out.m_3993.z = _9608.z;
            if ((_1079._m7 & 65536) != int(0u))
            {
                float4 _9613 = _1492.sample(_1492Smplr, _4059._m7);
                float4 _9619 = _1492.sample(_1492Smplr, _4059._m7);
                float3 _20078;
                do
                {
                    float _9648 = 1.0 - _5099;
                    if (_9648 <= 0.0)
                    {
                        _20078 = out.m_3993.xyz;
                        break;
                    }
                    float3 _9659 = float3(_18805, 2.0);
                    float4 _9660 = _1055.sample(_1055Smplr, _9659.xy, uint(rint(_9659.z)));
                    float3x3 _9672 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz));
                    float3 _9679 = _9672 * reflect(-_4064, _20035);
                    float _9747 = _9679.z;
                    float _9773 = fast::max(dot(_9679, _358._m31.xyz), 0.0);
                    float _9777 = 1.0 - abs(_9747);
                    float _20075;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _20075 = 0.0;
                            break;
                        }
                        float3 _9832 = fast::normalize(_9679);
                        float _9834 = _9832.z;
                        float _20074;
                        if (_9834 > 0.0)
                        {
                            float3 _9898 = -(_9672 * _358._m2[3].xyz);
                            float _9838 = _9898.z;
                            _20074 = fast::clamp((fast::max(_358._m35 - _9838, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_9838, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_9834 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _20074 = 1.0;
                        }
                        _20075 = ((_358._m6.w * _358._m34) * (1.0 - smoothstep(0.0, _358._m7.z, _9834))) * mix(_20074, 1.0, _358._m36);
                        break;
                    } while(false);
                    float3 _20077;
                    _20077 = float3(0.0);
                    for (int _20076 = 0; _20076 < _358._m27; )
                    {
                        float3 _9962 = (_358._m29[_20076]._m1.xyz * _358._m29[_20076]._m1.w) * _358._m13;
                        _20077 += (powr(fast::max(mix(float3(dot(_9962, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9962, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_358._m29[_20076]._m0.z, 0.0));
                        _20076++;
                        continue;
                    }
                    float3 _9696 = mix(_20077 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_950.sample(_950Smplr, float3(-_9679.x, _9679.y, _9747), level(fast::clamp(7.0 - log2(_20031.w + 1.0), 0.0, 6.0))).xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_9773 * _9773) * _9773) * _9773) * _9777) * _9777) + (0.5 * powr(_9773, 64.0)))), _358._m6.xyz, float3(fast::max(_20075, _358._m6.w * _358._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9747)));
                    float _9983 = 1.0 - fast::clamp(dot(_20035, _4064), 0.0, 1.0);
                    float _9986 = _9983 * _9983;
                    _20078 = powr(fast::max(powr(fast::max(out.m_3993.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((((_20031.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_20031.x, fast::max(_20031.y, _20031.z)), 0.0, 1.0)) - _20031.xyz) * ((_9986 * _9986) * _9983))) * mix(float3(dot(_9696, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9696, float3(0.1500000059604644775390625))) * powr(_9660.w, 4.0)) * _9619.y) * (1.0 - (_9613.x * _358._m16))) * _9648), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3993.x = _20078.x;
                out.m_3993.y = _20078.y;
                out.m_3993.z = _20078.z;
            }
            float _10027 = _358._m6.w * _358._m34;
            float3 _10101 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz)) * _358._m2[3].xyz;
            float3 _10102 = -_10101;
            float _10054 = _10102.z;
            float _10058 = fast::min(_10054, _4059._m0.z);
            float _10062 = fast::max(_10054, _4059._m0.z);
            float _10065 = _10062 - _10058;
            float _20084;
            if (_10065 > 1.0)
            {
                _20084 = ((fast::min(_10062, _358._m35) - fast::min(_10058, _358._m35)) + (_358._m37 * (exp((-fast::max(fast::max(_10058, _358._m35) - _358._m35, 0.0)) / _358._m37) - exp((-fast::max(fast::max(_10062, _358._m35) - _358._m35, 0.0)) / _358._m37)))) / _10065;
            }
            else
            {
                _20084 = exp((-fast::max((0.5 * (_10058 + _10062)) - _358._m35, 0.0)) / _358._m37);
            }
            float4 _4184 = out.m_3993;
            float3 _4191 = mix(_4184.xyz, _358._m6.xyz, float3(_10027 * smoothstep(_358._m7.x, fast::max(_358._m7.y, _358._m7.x + 1.0), _4069 * mix(_20084, 1.0, _358._m36))));
            out.m_3993.x = _4191.x;
            out.m_3993.y = _4191.y;
            out.m_3993.z = _4191.z;
            float _20089;
            do
            {
                if (_358._m6.w <= 0.0)
                {
                    _20089 = 0.0;
                    break;
                }
                float _20085;
                do
                {
                    if (_358._m28.y <= 0.0)
                    {
                        _20085 = 0.0;
                        break;
                    }
                    _20085 = smoothstep(_358._m28.x, fast::max(_358._m28.y, _358._m28.x + 1.0), distance(_10102, _4059._m0));
                    break;
                } while(false);
                float _20088;
                do
                {
                    if (_358._m7.w <= 0.0)
                    {
                        _20088 = 0.0;
                        break;
                    }
                    float _20087;
                    _20087 = 0.0;
                    for (int _20086 = 0; _20086 < 16; )
                    {
                        float2 _10269 = mix(_10102.xy, _4059._m0.xy, float2((float(_20086) + 0.5) * 0.0625));
                        float2 _10280 = fast::min(_10269 - _358._m8.xy, _358._m8.zw - _10269);
                        _20087 += (1.0 - smoothstep(0.0, _358._m7.w, fast::min(_10280.x, _10280.y)));
                        _20086++;
                        continue;
                    }
                    _20088 = 1.0 - exp(-(((_20087 * 0.375) * distance(_10102.xy, _4059._m0.xy)) / _358._m7.w));
                    break;
                } while(false);
                _20089 = _358._m6.w * fast::max(_20085, _20088);
                break;
            } while(false);
            if (_20089 > 0.0)
            {
                float4 _4207 = out.m_3993;
                float3 _10320 = fast::normalize(_4059._m0 + _10101);
                float4 _10354 = _950.sample(_950Smplr, float3(-_10320.x, _10320.yz));
                float _10377 = fast::max(dot(_10320, _358._m31.xyz), 0.0);
                float _10381 = 1.0 - abs(_10320.z);
                float _20091;
                do
                {
                    if (_358._m7.z <= 0.0)
                    {
                        _20091 = 0.0;
                        break;
                    }
                    float3 _10436 = fast::normalize(_10320);
                    float _10438 = _10436.z;
                    float _20090;
                    if (_10438 > 0.0)
                    {
                        _20090 = fast::clamp((fast::max(_358._m35 - _10054, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_10054, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_10438 * _358._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _20090 = 1.0;
                    }
                    _20091 = (_10027 * (1.0 - smoothstep(0.0, _358._m7.z, _10438))) * mix(_20090, 1.0, _358._m36);
                    break;
                } while(false);
                float3 _4215 = mix(_4207.xyz, mix((_10354.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_10377 * _10377) * _10377) * _10377) * _10381) * _10381) + (0.5 * powr(_10377, 64.0)))), _358._m6.xyz, float3(fast::max(_20091, _358._m6.w * _358._m30.w))), float3(_20089));
                out.m_3993.x = _4215.x;
                out.m_3993.y = _4215.y;
                out.m_3993.z = _4215.z;
            }
        }
        else
        {
            bool _4228 = (_1079._m13 & 6291456) != 0;
            bool _4234;
            if (_4228)
            {
                _4234 = _3189._m2 >= 0;
            }
            else
            {
                _4234 = _4228;
            }
            bool _4242;
            if (_4234)
            {
                _4242 = _3189._m3 != 0;
            }
            else
            {
                _4242 = _4234;
            }
            float2 _18808;
            if (_4234)
            {
                _18808 = gl_FragCoord.xy / float2(_358._m0.zw);
            }
            else
            {
                _18808 = _18805;
            }
            float2 _18815;
            if (_4242)
            {
                float2 _18412 = _18808;
                _18412.x = 1.0 - _18808.x;
                _18815 = _18412;
            }
            else
            {
                _18815 = _18808;
            }
            bool _4274;
            if (_4234)
            {
                _4274 = (_1079._m13 & 16384) == 16384;
            }
            else
            {
                _4274 = _4234;
            }
            float2 _18816;
            if (_4274)
            {
                float3 _4280 = fast::normalize(_4059._m3);
                float3 _10523 = float3(_18805, 1.0);
                float4 _10524 = _1055.sample(_1055Smplr, _10523.xy, uint(rint(_10523.z)));
                float2 _4312 = (fast::normalize(float3x3(_4059._m4, _4059._m5, _4280) * (((_10524.xyz * 2.0) - float3(1.0)) * float3(_1079._m9, _1079._m9, 1.0))) - _4280).xy * _1079._m22;
                float _4315 = -_4312.y;
                float2 _18415 = _4312;
                _18415.y = _4315;
                float2 _18812;
                if (_4242)
                {
                    _18812 = float2(-_4312.x, _4315);
                }
                else
                {
                    _18812 = _18415;
                }
                _18816 = _18815 + _18812;
            }
            else
            {
                _18816 = _18815;
            }
            float2 _18821;
            if ((_1079._m13 & 32768) == 32768)
            {
                float4 _4358 = _4345.sample(_4345Smplr, (select(_18816, _4059._m6, bool2(_4234)) + float2((float(_358._m11) * _1079._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4364 = (_4358.xy - float2(0.5)) * _1079._m6.y;
                float2 _18822;
                if (_4234)
                {
                    float2 _4371 = dfdx(_4059._m6);
                    float2 _4375 = dfdy(_4059._m6);
                    float _4378 = _4371.x;
                    float _4380 = _4375.y;
                    float _4383 = _4375.x;
                    float _4385 = _4371.y;
                    float _4387 = (_4378 * _4380) - (_4383 * _4385);
                    float2 _18823;
                    if (abs(_4387) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4398 = _4364.x;
                        float _4403 = _4364.y;
                        float2 _4420 = float2((_4380 * _4398) - (_4383 * _4403), (_4378 * _4403) - (_4385 * _4398)) / float2(_4387);
                        float2 _18819;
                        if (_4242)
                        {
                            float2 _18433 = _4420;
                            _18433.x = -_4420.x;
                            _18819 = _18433;
                        }
                        else
                        {
                            _18819 = _4420;
                        }
                        _18823 = _18816 + (_18819 / float2(_358._m0.zw));
                    }
                    else
                    {
                        _18823 = _18816;
                    }
                    _18822 = _18823;
                }
                else
                {
                    _18822 = _18816 + _4364;
                }
                _18821 = _18822;
            }
            else
            {
                _18821 = _18816;
            }
            float4 _18827;
            if (_4234)
            {
                float3 _4450 = float3(_18821, float(_3189._m2));
                _18827 = float4(_4040.sample(_4040Smplr, _4450.xy, uint(rint(_4450.z))).xyz, 1.0);
            }
            else
            {
                float4 _18828;
                if ((_1079._m13 & 33554432) == 33554432)
                {
                    float3 _10594 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz)) * _358._m2[3].xyz;
                    float3 _10595 = -_10594;
                    float3 _10550 = fast::normalize(_4059._m0 + _10594);
                    float3 _10555 = faceforward(fast::normalize(_4059._m1), _10550, _4059._m1);
                    float _10560 = fast::clamp(1.0 + dot(_10555, _10550), 0.0, 1.0);
                    float3 _10563 = reflect(_10550, _10555);
                    float4 _10611 = _950.sample(_950Smplr, float3(-_10563.x, _10563.yz));
                    float _10634 = fast::max(dot(_10563, _358._m31.xyz), 0.0);
                    float _10638 = 1.0 - abs(_10563.z);
                    float _18826;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _18826 = 0.0;
                            break;
                        }
                        float3 _10693 = fast::normalize(_10563);
                        float _10695 = _10693.z;
                        float _18825;
                        if (_10695 > 0.0)
                        {
                            float _10699 = _10595.z;
                            _18825 = fast::clamp((fast::max(_358._m35 - _10699, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_10699, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_10695 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18825 = 1.0;
                        }
                        _18826 = ((_358._m6.w * _358._m34) * (1.0 - smoothstep(0.0, _358._m7.z, _10695))) * mix(_18825, 1.0, _358._m36);
                        break;
                    } while(false);
                    float3 _10622 = mix((_10611.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_10634 * _10634) * _10634) * _10634) * _10638) * _10638) + (0.5 * powr(_10634, 64.0)))), _358._m6.xyz, float3(fast::max(_18826, _358._m6.w * _358._m30.w)));
                    _18828 = float4(_10622, mix(0.07999999821186065673828125, 1.0, (((_10560 * _10560) * _10560) * _10560) * _10560));
                }
                else
                {
                    float4 _18824;
                    do
                    {
                        if ((_1079._m13 & 2048) == 2048)
                        {
                            _18824 = mix(_1213.sample(_1213Smplr, _18821), _1217.sample(_1217Smplr, _18821), float4(_1079._m20));
                            break;
                        }
                        _18824 = _1213.sample(_1213Smplr, _18821);
                        break;
                    } while(false);
                    _18828 = _18824;
                }
                _18827 = _18828;
            }
            float4 _4483 = _18827 * _4059._m8;
            float4 _18831;
            if (_358._m26 == 2)
            {
                float3 _18829;
                do
                {
                    int3 _10857 = clamp(int3(floor(((_4059._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                    int _10884 = (((((_10857.z * int(_358._m5._m3.y)) + _10857.y) * int(_358._m5._m3.x)) + _10857.x) * 2) + 1;
                    if (_1403._m0[_10884] < 3)
                    {
                        _18829 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1403._m0[_10884] < 6)
                        {
                            _18829 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1403._m0[_10884] < 9)
                            {
                                _18829 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18829 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10806 = _18829 * (0.5 + dot(_4483.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18445 = _4483;
                _18445.x = _10806.x;
                _18445.y = _10806.y;
                _18445.z = _10806.z;
                _18831 = _18445;
            }
            else
            {
                _18831 = _4483;
            }
            out.m_3993 = _18831;
            if ((_1079._m13 & 65536) == 65536)
            {
                float _10903 = _4069 - _358._m17;
                float _10905 = fast::clamp(_10903 * 0.0078125, 0.0, 1.0);
                float3 _19184;
                float3 _19185;
                float3 _19190;
                if (_10905 < 1.0)
                {
                    float4 _19112;
                    float3 _19113;
                    if ((_1079._m13 & 131072) == 131072)
                    {
                        float _10982 = powr(1.0 + _1079._m10, 4.0);
                        _19113 = fast::normalize(_4059._m3);
                        _19112 = float4(_18831.xyz * powr(8.0 / (_10982 + 2.0), 0.4545454680919647216796875), _10982);
                    }
                    else
                    {
                        float3 _11044 = float3(_18805, 1.0);
                        float3 _11055 = float3(_1079._m9, _1079._m9, 1.0);
                        float3 _11082 = float3(_18805, 2.0);
                        float4 _11083 = _1055.sample(_1055Smplr, _11082.xy, uint(rint(_11082.z)));
                        float2 _11092;
                        _11092.x = _1055.calculate_clamped_lod(_1055Smplr, _18805);
                        _11092.y = _1055.calculate_unclamped_lod(_1055Smplr, _18805);
                        float3 _11103 = (_1055.sample(_1055Smplr, _11044.xy, uint(rint(_11044.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _11115 = (_1055.sample(_1055Smplr, _11044.xy, uint(rint(_11044.z)), level(fast::max(1.0, _11092.x))).xyz * 2.0) - float3(1.0);
                        float _11153 = length(_11103);
                        float _11159 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _11092.x, 0.0, 1.0);
                        float _11176 = length(_11115);
                        float _11132 = powr(1.0 + (_1079._m10 * _11083.w), 4.0);
                        _19113 = fast::normalize(float3x3(_4059._m4, _4059._m5, _4059._m3) * (((_1055.sample(_1055Smplr, _11044.xy, uint(rint(_11044.z))).xyz * 2.0) - float3(1.0)) * _11055));
                        _19112 = float4(_11083.xyz, _11132 * fast::min(1.0 / (1.0 + (_11132 * ((1.0 / fast::clamp(length((_11103 * (fast::min(_11153 + _11159, fast::max(_11153, 1.0)) / _11153)) * _11055), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_11132 * ((1.0 / fast::clamp(length((_11115 * (fast::min(_11176 + _11159, fast::max(_11176, 1.0)) / _11176)) * _11055), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _11234 = powr(fast::max(_19112.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _11031 = _11234.x;
                    float4 _18452;
                    _18452.x = _11031;
                    float _11033 = _11234.y;
                    _18452.y = _11033;
                    float _11035 = _11234.z;
                    _18452.z = _11035;
                    float _11242 = fract(sin(dot(_4059._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10917 = sin(_11242);
                    float _10919 = cos(_11242);
                    float3 _11357 = fast::normalize(_4059._m1);
                    float _11378 = 0.5 * _11357.z;
                    float4 _11417 = _1492.sample(_1492Smplr, _4059._m7);
                    float4 _11423 = _1492.sample(_1492Smplr, _4059._m7);
                    float _11389 = fast::max(0.25, _11417.y) * (1.0 - (_11423.x * _358._m16));
                    float3 _19115;
                    _19115 = float3(0.0);
                    for (int _19114 = 0; _19114 < _358._m27; )
                    {
                        float3 _11476 = (_358._m29[_19114]._m1.xyz * _358._m29[_19114]._m1.w) * _358._m13;
                        _19115 += (powr(fast::max(mix(float3(dot(_11476, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11476, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_358._m29[_19114]._m0.z, 0.0));
                        _19114++;
                        continue;
                    }
                    float3 _11412 = (powr(fast::max((powr(float3(2.0) + _950.sample(_950Smplr, _11357, level(6.0)).xyz, float3(2.0)) * float3(_358._m12)) * _11389, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11378)) + (((_19115 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11389), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11378));
                    float3 _19127;
                    float3 _19130;
                    if (_358._m23 == 0)
                    {
                        int3 _11517 = clamp(int3(floor(((_4059._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                        int _11538 = ((((_11517.z * int(_358._m5._m3.y)) + _11517.y) * int(_358._m5._m3.x)) + _11517.x) * 2;
                        int _11544 = _11538 + 1;
                        float3 _19128;
                        float3 _19131;
                        _19131 = float3(0.0);
                        _19128 = float3(0.0);
                        float3 _19873;
                        float3 _19874;
                        for (int _19116 = 0; _19116 < _1403._m0[_11544]; _19131 = _19874, _19128 = _19873, _19116++)
                        {
                            int _11287 = _1403._m0[_11538] + _19116;
                            do
                            {
                                float3 _11584 = _3152._m1[_1420._m0[_11287]]._m0.xyz - _4059._m0;
                                float _11593 = fast::clamp(1.0 - (length(_11584) / _3152._m1[_1420._m0[_11287]]._m0.w), 0.0, 1.0);
                                if (_11593 <= 0.0)
                                {
                                    _19874 = _19131;
                                    _19873 = _19128;
                                    break;
                                }
                                float3 _11607 = fast::normalize(_358._m2 * float4(_11584, 0.0)).xyz;
                                bool _11618 = _1079._m13 != 0;
                                float _11622 = dot(_11607, _19113);
                                float _19689;
                                if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _11618)
                                {
                                    _19689 = abs(_11622);
                                }
                                else
                                {
                                    _19689 = fast::max(0.0, _11622);
                                }
                                if ((_11593 * _19689) <= 0.0)
                                {
                                    _19874 = _19131;
                                    _19873 = _19128;
                                    break;
                                }
                                float3 _11714 = (_3152._m1[_1420._m0[_11287]]._m1.xyz * _3152._m1[_1420._m0[_11287]]._m1.w) * _358._m13;
                                float3 _11727 = powr(fast::max(mix(float3(dot(_11714, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11714, float3(_358._m14)) * _11593, float3(0.0)), float3(2.2000000476837158203125));
                                float _19747;
                                do
                                {
                                    if (_3152._m1[_1420._m0[_11287]]._m2.x < 0.0)
                                    {
                                        _19747 = 1.0;
                                        break;
                                    }
                                    float2 _11790 = float2(int2(_2229.get_width(), _2229.get_height()));
                                    float2 _11797 = _3152._m1[_1420._m0[_11287]]._m2 / _11790;
                                    float3 _11807 = _4059._m0 - _3152._m1[_1420._m0[_11287]]._m0.xyz;
                                    float _11819 = ((_3152._m1[_1420._m0[_11287]]._m0.w * 3.0) * (length(_11807) / _3152._m1[_1420._m0[_11287]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11841 = (_4059._m0 + ((_4059._m1 * _11819) * (1.0 - fast::max(dot(_4059._m1, fast::normalize(-_11807)), 0.0)))) - _3152._m1[_1420._m0[_11287]]._m0.xyz;
                                    float _11847 = length(_11841) / _3152._m1[_1420._m0[_11287]]._m0.w;
                                    float3 _11978 = abs(_11841);
                                    float _11980 = _11978.x;
                                    float _11982 = _11978.y;
                                    bool _11983 = _11980 >= _11982;
                                    bool _11991;
                                    if (_11983)
                                    {
                                        _11991 = _11980 >= _11978.z;
                                    }
                                    else
                                    {
                                        _11991 = _11983;
                                    }
                                    int _19692;
                                    if (_11991)
                                    {
                                        _19692 = (_11841.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12017 = _11982 >= _11980;
                                        bool _12025;
                                        if (_12017)
                                        {
                                            _12025 = _11982 >= _11978.z;
                                        }
                                        else
                                        {
                                            _12025 = _12017;
                                        }
                                        int _19694;
                                        if (_12025)
                                        {
                                            _19694 = (_11841.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19694 = (_11841.z > 0.0) ? 4 : 5;
                                        }
                                        _19692 = _19694;
                                    }
                                    float3 _19697;
                                    float3 _19702;
                                    if (_19692 == 0)
                                    {
                                        _19702 = float3(0.0, -1.0, 0.0);
                                        _19697 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19698;
                                        float3 _19703;
                                        if (_19692 == 1)
                                        {
                                            _19703 = float3(0.0, -1.0, 0.0);
                                            _19698 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19699;
                                            float3 _19704;
                                            if (_19692 == 2)
                                            {
                                                _19704 = float3(0.0, 0.0, 1.0);
                                                _19699 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12089 = _19692 == 3;
                                                float3 _19700;
                                                if (_12089)
                                                {
                                                    _19700 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19700 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19692 == 4));
                                                }
                                                _19704 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12089));
                                                _19699 = _19700;
                                            }
                                            _19703 = _19704;
                                            _19698 = _19699;
                                        }
                                        _19702 = _19703;
                                        _19697 = _19698;
                                    }
                                    float2 _11859 = float2(0.5) / _11790;
                                    float2 _11862 = _11797 + _11859;
                                    float2 _11868 = (_11797 + float2(0.03125)) - _11859;
                                    float _11875 = _11593 * fast::clamp(1.0 - (_4069 * 0.00048828125), 0.0, 1.0);
                                    int _19707;
                                    if (_11875 > 0.300000011920928955078125)
                                    {
                                        _19707 = 1;
                                    }
                                    else
                                    {
                                        _19707 = (_11875 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11888 = max(1, (_358._m18 / _19707));
                                    float _19709;
                                    _19709 = 0.0;
                                    float _11962;
                                    for (int _19708 = 0; _19708 < _11888; _19709 = _11962, _19708++)
                                    {
                                        float3 _11934 = _11841 + (((_19697 * ((_10919 * _2496[_19708].x) - (_10917 * _2496[_19708].y))) - (_19702 * ((_10917 * _2496[_19708].x) + (_10919 * _2496[_19708].y)))) * _11819);
                                        float3 _12106 = abs(_11934);
                                        float _12108 = _12106.x;
                                        float _12110 = _12106.y;
                                        bool _12111 = _12108 >= _12110;
                                        bool _12119;
                                        if (_12111)
                                        {
                                            _12119 = _12108 >= _12106.z;
                                        }
                                        else
                                        {
                                            _12119 = _12111;
                                        }
                                        float _19710;
                                        float _19715;
                                        float _19720;
                                        int _19725;
                                        if (_12119)
                                        {
                                            bool _12125 = _11934.x > 0.0;
                                            float _19711;
                                            if (_12125)
                                            {
                                                _19711 = -_11934.z;
                                            }
                                            else
                                            {
                                                _19711 = _11934.z;
                                            }
                                            _19725 = _12125 ? 0 : 1;
                                            _19720 = _12108;
                                            _19715 = -_11934.y;
                                            _19710 = _19711;
                                        }
                                        else
                                        {
                                            bool _12145 = _12110 >= _12108;
                                            bool _12153;
                                            if (_12145)
                                            {
                                                _12153 = _12110 >= _12106.z;
                                            }
                                            else
                                            {
                                                _12153 = _12145;
                                            }
                                            float _19712;
                                            float _19717;
                                            float _19722;
                                            int _19727;
                                            if (_12153)
                                            {
                                                bool _12159 = _11934.y > 0.0;
                                                float _19718;
                                                if (_12159)
                                                {
                                                    _19718 = _11934.z;
                                                }
                                                else
                                                {
                                                    _19718 = -_11934.z;
                                                }
                                                _19727 = _12159 ? 2 : 3;
                                                _19722 = _12110;
                                                _19717 = _19718;
                                                _19712 = _11934.x;
                                            }
                                            else
                                            {
                                                bool _12177 = _11934.z > 0.0;
                                                float _19714;
                                                if (_12177)
                                                {
                                                    _19714 = _11934.x;
                                                }
                                                else
                                                {
                                                    _19714 = -_11934.x;
                                                }
                                                _19727 = _12177 ? 4 : 5;
                                                _19722 = _12106.z;
                                                _19717 = -_11934.y;
                                                _19712 = _19714;
                                            }
                                            _19725 = _19727;
                                            _19720 = _19722;
                                            _19715 = _19717;
                                            _19710 = _19712;
                                        }
                                        float2 _12202 = (float2(_19710, _19715) / float2(2.0 * _19720)) + float2(0.5);
                                        _12202.y = 1.0 - _12202.y;
                                        float3 _11958 = float3(fast::clamp(_11797 + (_12202 * float2(0.03125)), _11862, _11868), _11847);
                                        float _19730;
                                        do
                                        {
                                            if (_19725 == 0)
                                            {
                                                _19730 = _2229.sample_compare(_2229Smplr, _11958.xy, _11847);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19725 == 1)
                                                {
                                                    _19730 = _2240.sample_compare(_2240Smplr, _11958.xy, _11847);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19725 == 2)
                                                    {
                                                        _19730 = _2251.sample_compare(_2251Smplr, _11958.xy, _11847);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19725 == 3)
                                                        {
                                                            _19730 = _2262.sample_compare(_2262Smplr, _11958.xy, _11847);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19725 == 4)
                                                            {
                                                                _19730 = _2273.sample_compare(_2273Smplr, _11958.xy, _11847);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19730 = _2280.sample_compare(_2280Smplr, _11958.xy, _11847);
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
                                        _11962 = _19709 + _19730;
                                    }
                                    _19747 = _19709 / float(_11888);
                                    break;
                                } while(false);
                                if (_19747 <= 0.0)
                                {
                                    _19874 = _19131;
                                    _19873 = _19128;
                                    break;
                                }
                                bool _11655 = !_11618;
                                bool _11661;
                                if (_11655)
                                {
                                    _11661 = _358._m19 != 0;
                                }
                                else
                                {
                                    _11661 = _11655;
                                }
                                float _19860;
                                if (_11661)
                                {
                                    float _19827;
                                    do
                                    {
                                        float3 _12296 = fast::normalize(float3(dot(_11607, _4059._m4), dot(_11607, _4059._m5), dot(_11607, _4059._m3)));
                                        float2 _12309 = ((_12296.xy / float2(fast::max(_12296.z, 0.100000001490116119384765625))) * _4720) * _4720;
                                        float _12315 = length(_12309) / exp2(_4076.y);
                                        float _12417 = fast::clamp((_12315 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12417 <= 0.0)
                                        {
                                            _19827 = 1.0;
                                            break;
                                        }
                                        float3 _12424 = float3(_18805, 1.0);
                                        float4 _12426 = _1055.sample(_1055Smplr, _12424.xy, uint(rint(_12424.z)), level(_4076.y));
                                        float _12427 = _12426.w;
                                        float _12328 = 1.0 - _12427;
                                        float _12331 = _12417 * _12328;
                                        float _12348 = fast::clamp(ceil(((_12315 * _12331) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                        float3 _12365 = float3((_12309 * _12331) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _12328) / float3(_12348);
                                        float _19822;
                                        float3 _19825;
                                        _19825 = float3(_18805, _12427);
                                        _19822 = 0.0;
                                        int _19821 = 0;
                                        for (;;)
                                        {
                                            bool _12377 = _19821 < int(_12348);
                                            bool _12383;
                                            if (_12377)
                                            {
                                                _12383 = (_19822 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12383 = _12377;
                                            }
                                            if (_12383)
                                            {
                                                float3 _12387 = _19825 + _12365;
                                                float3 _12434 = float3(_12387.xy, 1.0);
                                                _19825 = _12387;
                                                _19822 = fast::max(_19822, _1055.sample(_1055Smplr, _12434.xy, uint(rint(_12434.z)), level(_4076.y)).w - _12387.z);
                                                _19821++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19827 = fast::clamp(1.0 - (_19822 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11668 = _19747 * _19827;
                                    if (_11668 <= 0.0)
                                    {
                                        _19874 = _19131;
                                        _19873 = _19128;
                                        break;
                                    }
                                    _19860 = _11668;
                                }
                                else
                                {
                                    _19860 = _19747;
                                }
                                float _12456 = fast::max(0.0, _11622);
                                float3 _12461 = fast::normalize(_11607 + _4064);
                                float _12474 = fast::max(0.0, dot(_4064, _19113));
                                float _12476 = _19112.w + 2.0;
                                float _12477 = 2.0 / _12476;
                                float _12483 = 1.0 - _12477;
                                float _12536 = 1.0 - fast::clamp(fast::max(0.0, dot(_12461, _4064)), 0.0, 1.0);
                                float _12539 = _12536 * _12536;
                                _19874 = _19131 + ((_11727 * _19689) * _19860);
                                _19873 = _19128 + (((_11727 * _19860) * (_18452.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11031, fast::max(_11033, _11035)), 0.0, 1.0)) - _18452.xyz) * ((_12539 * _12539) * _12536)))) * ((((_12476 * 0.5) * powr(fast::max(0.0, dot(_12461, _19113)), _19112.w)) * (0.5 / fast::max((_12474 * sqrt(((_12456 * _12456) * _12483) + _12477)) + (_12456 * sqrt(((_12474 * _12474) * _12483) + _12477)), 9.9999997473787516355514526367188e-05))) * _12456));
                                break;
                            } while(false);
                        }
                        _19130 = _19131;
                        _19127 = _19128;
                    }
                    else
                    {
                        _19130 = float3(0.0);
                        _19127 = float3(0.0);
                    }
                    float3 _19126;
                    float3 _19129;
                    _19129 = _19130;
                    _19126 = _19127;
                    spvUnsafeArray<uint4, 4> _11255;
                    float3 _20714;
                    float3 _20715;
                    for (int _19117 = 0; _19117 < _3182._m0; _19129 = _20715, _19126 = _20714, _19117++)
                    {
                        _11255[0] = _3189._m1[0u];
                        _11255[1] = _3189._m1[1u];
                        _11255[2] = _3189._m1[2u];
                        _11255[3] = _3189._m1[3u];
                        if ((_11255[_19117 >> 7][(_19117 >> 5) & 3] & (1u << uint(_19117 & 31))) != 0u)
                        {
                            float3 _19656;
                            float3 _19657;
                            do
                            {
                                float3 _12608 = _3182._m1[_19117]._m0.xyz - _4059._m0;
                                float _12617 = fast::clamp(1.0 - (length(_12608) / _3182._m1[_19117]._m0.w), 0.0, 1.0);
                                if (_12617 <= 0.0)
                                {
                                    _19657 = _19129;
                                    _19656 = _19126;
                                    break;
                                }
                                float3 _12631 = fast::normalize(_358._m2 * float4(_12608, 0.0)).xyz;
                                bool _12642 = _1079._m13 != 0;
                                float _12646 = dot(_12631, _19113);
                                float _19472;
                                if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _12642)
                                {
                                    _19472 = abs(_12646);
                                }
                                else
                                {
                                    _19472 = fast::max(0.0, _12646);
                                }
                                if ((_12617 * _19472) <= 0.0)
                                {
                                    _19657 = _19129;
                                    _19656 = _19126;
                                    break;
                                }
                                float3 _12738 = (_3182._m1[_19117]._m1.xyz * _3182._m1[_19117]._m1.w) * _358._m13;
                                float3 _12751 = powr(fast::max(mix(float3(dot(_12738, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12738, float3(_358._m14)) * _12617, float3(0.0)), float3(2.2000000476837158203125));
                                float _19530;
                                do
                                {
                                    if (_3182._m1[_19117]._m2.x < 0.0)
                                    {
                                        _19530 = 1.0;
                                        break;
                                    }
                                    float2 _12814 = float2(int2(_2229.get_width(), _2229.get_height()));
                                    float2 _12821 = _3182._m1[_19117]._m2 / _12814;
                                    float3 _12831 = _4059._m0 - _3182._m1[_19117]._m0.xyz;
                                    float _12843 = ((_3182._m1[_19117]._m0.w * 3.0) * (length(_12831) / _3182._m1[_19117]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12865 = (_4059._m0 + ((_4059._m1 * _12843) * (1.0 - fast::max(dot(_4059._m1, fast::normalize(-_12831)), 0.0)))) - _3182._m1[_19117]._m0.xyz;
                                    float _12871 = length(_12865) / _3182._m1[_19117]._m0.w;
                                    float3 _13002 = abs(_12865);
                                    float _13004 = _13002.x;
                                    float _13006 = _13002.y;
                                    bool _13007 = _13004 >= _13006;
                                    bool _13015;
                                    if (_13007)
                                    {
                                        _13015 = _13004 >= _13002.z;
                                    }
                                    else
                                    {
                                        _13015 = _13007;
                                    }
                                    int _19475;
                                    if (_13015)
                                    {
                                        _19475 = (_12865.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _13041 = _13006 >= _13004;
                                        bool _13049;
                                        if (_13041)
                                        {
                                            _13049 = _13006 >= _13002.z;
                                        }
                                        else
                                        {
                                            _13049 = _13041;
                                        }
                                        int _19477;
                                        if (_13049)
                                        {
                                            _19477 = (_12865.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19477 = (_12865.z > 0.0) ? 4 : 5;
                                        }
                                        _19475 = _19477;
                                    }
                                    float3 _19480;
                                    float3 _19485;
                                    if (_19475 == 0)
                                    {
                                        _19485 = float3(0.0, -1.0, 0.0);
                                        _19480 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19481;
                                        float3 _19486;
                                        if (_19475 == 1)
                                        {
                                            _19486 = float3(0.0, -1.0, 0.0);
                                            _19481 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19482;
                                            float3 _19487;
                                            if (_19475 == 2)
                                            {
                                                _19487 = float3(0.0, 0.0, 1.0);
                                                _19482 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _13113 = _19475 == 3;
                                                float3 _19483;
                                                if (_13113)
                                                {
                                                    _19483 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19483 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19475 == 4));
                                                }
                                                _19487 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_13113));
                                                _19482 = _19483;
                                            }
                                            _19486 = _19487;
                                            _19481 = _19482;
                                        }
                                        _19485 = _19486;
                                        _19480 = _19481;
                                    }
                                    float2 _12883 = float2(0.5) / _12814;
                                    float2 _12886 = _12821 + _12883;
                                    float2 _12892 = (_12821 + float2(0.03125)) - _12883;
                                    float _12899 = _12617 * fast::clamp(1.0 - (_4069 * 0.00048828125), 0.0, 1.0);
                                    int _19490;
                                    if (_12899 > 0.300000011920928955078125)
                                    {
                                        _19490 = 1;
                                    }
                                    else
                                    {
                                        _19490 = (_12899 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12912 = max(1, (_358._m18 / _19490));
                                    float _19492;
                                    _19492 = 0.0;
                                    float _12986;
                                    for (int _19491 = 0; _19491 < _12912; _19492 = _12986, _19491++)
                                    {
                                        float3 _12958 = _12865 + (((_19480 * ((_10919 * _2496[_19491].x) - (_10917 * _2496[_19491].y))) - (_19485 * ((_10917 * _2496[_19491].x) + (_10919 * _2496[_19491].y)))) * _12843);
                                        float3 _13130 = abs(_12958);
                                        float _13132 = _13130.x;
                                        float _13134 = _13130.y;
                                        bool _13135 = _13132 >= _13134;
                                        bool _13143;
                                        if (_13135)
                                        {
                                            _13143 = _13132 >= _13130.z;
                                        }
                                        else
                                        {
                                            _13143 = _13135;
                                        }
                                        float _19493;
                                        float _19498;
                                        float _19503;
                                        int _19508;
                                        if (_13143)
                                        {
                                            bool _13149 = _12958.x > 0.0;
                                            float _19494;
                                            if (_13149)
                                            {
                                                _19494 = -_12958.z;
                                            }
                                            else
                                            {
                                                _19494 = _12958.z;
                                            }
                                            _19508 = _13149 ? 0 : 1;
                                            _19503 = _13132;
                                            _19498 = -_12958.y;
                                            _19493 = _19494;
                                        }
                                        else
                                        {
                                            bool _13169 = _13134 >= _13132;
                                            bool _13177;
                                            if (_13169)
                                            {
                                                _13177 = _13134 >= _13130.z;
                                            }
                                            else
                                            {
                                                _13177 = _13169;
                                            }
                                            float _19495;
                                            float _19500;
                                            float _19505;
                                            int _19510;
                                            if (_13177)
                                            {
                                                bool _13183 = _12958.y > 0.0;
                                                float _19501;
                                                if (_13183)
                                                {
                                                    _19501 = _12958.z;
                                                }
                                                else
                                                {
                                                    _19501 = -_12958.z;
                                                }
                                                _19510 = _13183 ? 2 : 3;
                                                _19505 = _13134;
                                                _19500 = _19501;
                                                _19495 = _12958.x;
                                            }
                                            else
                                            {
                                                bool _13201 = _12958.z > 0.0;
                                                float _19497;
                                                if (_13201)
                                                {
                                                    _19497 = _12958.x;
                                                }
                                                else
                                                {
                                                    _19497 = -_12958.x;
                                                }
                                                _19510 = _13201 ? 4 : 5;
                                                _19505 = _13130.z;
                                                _19500 = -_12958.y;
                                                _19495 = _19497;
                                            }
                                            _19508 = _19510;
                                            _19503 = _19505;
                                            _19498 = _19500;
                                            _19493 = _19495;
                                        }
                                        float2 _13226 = (float2(_19493, _19498) / float2(2.0 * _19503)) + float2(0.5);
                                        _13226.y = 1.0 - _13226.y;
                                        float3 _12982 = float3(fast::clamp(_12821 + (_13226 * float2(0.03125)), _12886, _12892), _12871);
                                        float _19513;
                                        do
                                        {
                                            if (_19508 == 0)
                                            {
                                                _19513 = _2229.sample_compare(_2229Smplr, _12982.xy, _12871);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19508 == 1)
                                                {
                                                    _19513 = _2240.sample_compare(_2240Smplr, _12982.xy, _12871);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19508 == 2)
                                                    {
                                                        _19513 = _2251.sample_compare(_2251Smplr, _12982.xy, _12871);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19508 == 3)
                                                        {
                                                            _19513 = _2262.sample_compare(_2262Smplr, _12982.xy, _12871);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19508 == 4)
                                                            {
                                                                _19513 = _2273.sample_compare(_2273Smplr, _12982.xy, _12871);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19513 = _2280.sample_compare(_2280Smplr, _12982.xy, _12871);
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
                                        _12986 = _19492 + _19513;
                                    }
                                    _19530 = _19492 / float(_12912);
                                    break;
                                } while(false);
                                if (_19530 <= 0.0)
                                {
                                    _19657 = _19129;
                                    _19656 = _19126;
                                    break;
                                }
                                bool _12679 = !_12642;
                                bool _12685;
                                if (_12679)
                                {
                                    _12685 = _358._m19 != 0;
                                }
                                else
                                {
                                    _12685 = _12679;
                                }
                                float _19643;
                                if (_12685)
                                {
                                    float _19610;
                                    do
                                    {
                                        float3 _13320 = fast::normalize(float3(dot(_12631, _4059._m4), dot(_12631, _4059._m5), dot(_12631, _4059._m3)));
                                        float2 _13333 = ((_13320.xy / float2(fast::max(_13320.z, 0.100000001490116119384765625))) * _4720) * _4720;
                                        float _13339 = length(_13333) / exp2(_4076.y);
                                        float _13441 = fast::clamp((_13339 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13441 <= 0.0)
                                        {
                                            _19610 = 1.0;
                                            break;
                                        }
                                        float3 _13448 = float3(_18805, 1.0);
                                        float4 _13450 = _1055.sample(_1055Smplr, _13448.xy, uint(rint(_13448.z)), level(_4076.y));
                                        float _13451 = _13450.w;
                                        float _13352 = 1.0 - _13451;
                                        float _13355 = _13441 * _13352;
                                        float _13372 = fast::clamp(ceil(((_13339 * _13355) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                        float3 _13389 = float3((_13333 * _13355) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _13352) / float3(_13372);
                                        float _19605;
                                        float3 _19608;
                                        _19608 = float3(_18805, _13451);
                                        _19605 = 0.0;
                                        int _19604 = 0;
                                        for (;;)
                                        {
                                            bool _13401 = _19604 < int(_13372);
                                            bool _13407;
                                            if (_13401)
                                            {
                                                _13407 = (_19605 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13407 = _13401;
                                            }
                                            if (_13407)
                                            {
                                                float3 _13411 = _19608 + _13389;
                                                float3 _13458 = float3(_13411.xy, 1.0);
                                                _19608 = _13411;
                                                _19605 = fast::max(_19605, _1055.sample(_1055Smplr, _13458.xy, uint(rint(_13458.z)), level(_4076.y)).w - _13411.z);
                                                _19604++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19610 = fast::clamp(1.0 - (_19605 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12692 = _19530 * _19610;
                                    if (_12692 <= 0.0)
                                    {
                                        _19657 = _19129;
                                        _19656 = _19126;
                                        break;
                                    }
                                    _19643 = _12692;
                                }
                                else
                                {
                                    _19643 = _19530;
                                }
                                float _13480 = fast::max(0.0, _12646);
                                float3 _13485 = fast::normalize(_12631 + _4064);
                                float _13498 = fast::max(0.0, dot(_4064, _19113));
                                float _13500 = _19112.w + 2.0;
                                float _13501 = 2.0 / _13500;
                                float _13507 = 1.0 - _13501;
                                float _13560 = 1.0 - fast::clamp(fast::max(0.0, dot(_13485, _4064)), 0.0, 1.0);
                                float _13563 = _13560 * _13560;
                                _19657 = _19129 + ((_12751 * _19472) * _19643);
                                _19656 = _19126 + (((_12751 * _19643) * (_18452.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11031, fast::max(_11033, _11035)), 0.0, 1.0)) - _18452.xyz) * ((_13563 * _13563) * _13560)))) * ((((_13500 * 0.5) * powr(fast::max(0.0, dot(_13485, _19113)), _19112.w)) * (0.5 / fast::max((_13498 * sqrt(((_13480 * _13480) * _13507) + _13501)) + (_13480 * sqrt(((_13498 * _13498) * _13507) + _13501)), 9.9999997473787516355514526367188e-05))) * _13480));
                                break;
                            } while(false);
                            _20715 = _19657;
                            _20714 = _19656;
                        }
                        else
                        {
                            _20715 = _19129;
                            _20714 = _19126;
                        }
                    }
                    float3 _19180;
                    do
                    {
                        float4 _13679 = _1477.sample(_1477Smplr, _4059._m7);
                        float3 _13687 = ((_13679.xyz * 2.0) - float3(1.0)) * _358._m15;
                        float _13605 = length(_13687);
                        if (_13605 == 0.0)
                        {
                            _19180 = _19129;
                            break;
                        }
                        float _13631 = _13605 * ((dot(_4059._m3, fast::normalize(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz) * _13687)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13631 == 0.0)
                        {
                            _19180 = _19129;
                            break;
                        }
                        float3 _13647 = (_4059._m0 * 0.0500000007450580596923828125) + float3(float(_358._m11) * 0.0005000000237487256526947021484375);
                        float3 _13702 = floor(_13647);
                        float3 _13705 = _13647 - _13702;
                        float3 _13713 = (_13705 * _13705) * (float3(3.0) - (_13705 * 2.0));
                        float3 _13787 = fract(_13702 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13796 = _13787 + float3(dot(_13787, _13787.yxz + float3(19.1900005340576171875)));
                        float _13798 = _13796.x;
                        float _13800 = _13796.y;
                        float _13803 = _13796.z;
                        float3 _13830 = fract((_13702 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13839 = _13830 + float3(dot(_13830, _13830.yxz + float3(19.1900005340576171875)));
                        float _13841 = _13839.x;
                        float _13843 = _13839.y;
                        float _13846 = _13839.z;
                        float _13727 = _13713.x;
                        float3 _13873 = fract((_13702 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13882 = _13873 + float3(dot(_13873, _13873.yxz + float3(19.1900005340576171875)));
                        float _13884 = _13882.x;
                        float _13886 = _13882.y;
                        float _13889 = _13882.z;
                        float3 _13916 = fract((_13702 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13925 = _13916 + float3(dot(_13916, _13916.yxz + float3(19.1900005340576171875)));
                        float _13927 = _13925.x;
                        float _13929 = _13925.y;
                        float _13932 = _13925.z;
                        float _13745 = _13713.z;
                        float3 _13959 = fract((_13702 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13968 = _13959 + float3(dot(_13959, _13959.yxz + float3(19.1900005340576171875)));
                        float _13970 = _13968.x;
                        float _13972 = _13968.y;
                        float _13975 = _13968.z;
                        float3 _14002 = fract((_13702 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14011 = _14002 + float3(dot(_14002, _14002.yxz + float3(19.1900005340576171875)));
                        float _14013 = _14011.x;
                        float _14015 = _14011.y;
                        float _14018 = _14011.z;
                        float3 _14045 = fract((_13702 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14054 = _14045 + float3(dot(_14045, _14045.yxz + float3(19.1900005340576171875)));
                        float _14056 = _14054.x;
                        float _14058 = _14054.y;
                        float _14061 = _14054.z;
                        float3 _14088 = fract((_13702 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14097 = _14088 + float3(dot(_14088, _14088.yxz + float3(19.1900005340576171875)));
                        float _14099 = _14097.x;
                        float _14101 = _14097.y;
                        float _14104 = _14097.z;
                        float _13782 = mix(mix(mix(dot(_13705, float3(-1.0) + (fract(float3((_13798 + _13800) * _13803, (_13798 + _13803) * _13800, (_13800 + _13803) * _13798)) * 2.0)), dot(_13705 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13841 + _13843) * _13846, (_13841 + _13846) * _13843, (_13843 + _13846) * _13841)) * 2.0)), _13727), mix(dot(_13705 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13884 + _13886) * _13889, (_13884 + _13889) * _13886, (_13886 + _13889) * _13884)) * 2.0)), dot(_13705 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13927 + _13929) * _13932, (_13927 + _13932) * _13929, (_13929 + _13932) * _13927)) * 2.0)), _13727), _13745), mix(mix(dot(_13705 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13970 + _13972) * _13975, (_13970 + _13975) * _13972, (_13972 + _13975) * _13970)) * 2.0)), dot(_13705 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_14013 + _14015) * _14018, (_14013 + _14018) * _14015, (_14015 + _14018) * _14013)) * 2.0)), _13727), mix(dot(_13705 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_14056 + _14058) * _14061, (_14056 + _14061) * _14058, (_14058 + _14061) * _14056)) * 2.0)), dot(_13705 - float3(1.0), float3(-1.0) + (fract(float3((_14099 + _14101) * _14104, (_14099 + _14104) * _14101, (_14101 + _14104) * _14099)) * 2.0)), _13727), _13745), _13713.y);
                        _19180 = _19129 + fast::max(float3(0.0), ((_11412 + _19129) * _13631) * fast::clamp(powr(1.019999980926513671875 - abs(_13782), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _14154 = (_1079._m7 & 112) != int(0u);
                    bool _14158 = (_1079._m7 & 8) != int(0u);
                    bool _14161 = _1079._m13 != 0;
                    float _14299 = 1.0 - fast::clamp(_10903 * 0.001953125, 0.0, 1.0);
                    float3 _19182;
                    float3 _19183;
                    _19183 = _19180;
                    _19182 = _19126;
                    float3 _20728;
                    float3 _20729;
                    float _20884;
                    float _19330;
                    for (int _19181 = 0; _19181 < _358._m27; _19330 = _20884, _19183 = _20729, _19182 = _20728, _19181++)
                    {
                        float3 _14183 = fast::normalize(_358._m2 * float4(_358._m29[_19181]._m0.xyz, 0.0)).xyz;
                        float _14187 = dot(_14183, _19113);
                        float _19298;
                        if ((_14154 || _14158) || _14161)
                        {
                            _19298 = abs(_14187);
                        }
                        else
                        {
                            _19298 = fast::max(0.0, _14187);
                        }
                        if (_19298 <= 0.0)
                        {
                            _20884 = _19330;
                            _20729 = _19183;
                            _20728 = _19182;
                            continue;
                        }
                        float _19364;
                        if (_358._m29[_19181]._m5 > 0.0)
                        {
                            float _14343 = mix(1.0, _1671.sample(_1671Smplr, (((_4059._m0.xy + (_358._m41.xy * (_358._m41.z - _4059._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_19181]._m5 * fast::clamp(1.0 - ((_4059._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                            if (_14343 <= 0.0)
                            {
                                _20884 = _19330;
                                _20729 = _19183;
                                _20728 = _19182;
                                continue;
                            }
                            _19364 = _14343;
                        }
                        else
                        {
                            _19364 = 1.0;
                        }
                        float _19325;
                        do
                        {
                            if (_358._m29[_19181]._m3 == 0)
                            {
                                _19325 = 1.0;
                                break;
                            }
                            float2 _14395 = float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy);
                            bool _19317;
                            float _19326;
                            int _19301 = 0;
                            for (;;)
                            {
                                if (_19301 < _358._m29[_19181]._m3)
                                {
                                    int _14478 = _19301 / 4;
                                    int _14480 = spvSMod(_19301, 4);
                                    float4 _14496 = _358._m29[_19181]._m7[_19301] * float4(_4059._m0 + (_11357 * _358._m29[_19181]._m2[_14478][_14480]), 1.0);
                                    float _14499 = _14496.x * 0.5;
                                    float _14500 = _14499 + 0.5;
                                    float _14503 = _14496.y * 0.5;
                                    float _14504 = 0.5 - _14503;
                                    float _14506 = _14496.z;
                                    float3 _14507 = float3(_14500, _14504, _14506);
                                    float _14523 = _14395.x * 2.0;
                                    float _14524 = fast::min(fast::min(_14500, _14504), fast::min(0.5 - _14499, _14503 + 0.5)) - _14523;
                                    if ((isunordered(_14524, 0.0) || _14524 < 0.0))
                                    {
                                        _19301++;
                                        continue;
                                    }
                                    float _14572 = float(_358._m29[_19181]._m4 + _19301);
                                    int _19302;
                                    float _19303;
                                    _19303 = 0.0;
                                    _19302 = -1;
                                    float _19324;
                                    for (; _19302 <= 1; _19303 = _19324, _19302++)
                                    {
                                        _19324 = _19303;
                                        for (int _19322 = -1; _19322 <= 1; )
                                        {
                                            float4 _14599 = float4(_14507.xy + (float2(float(_19302), float(_19322)) * _14395), _14572, _14506);
                                            _19324 += _1787.sample_compare(_1787Smplr, _14599.xy, uint(rint(_14599.z)), _14506);
                                            _19322++;
                                            continue;
                                        }
                                    }
                                    float _14613 = _19303 * 0.111111111938953399658203125;
                                    int _14544 = _19301 + 1;
                                    bool _14550 = _358._m29[_19181]._m6 > 0.0;
                                    float _19304;
                                    if ((_14544 == _358._m29[_19181]._m3) && _14550)
                                    {
                                        _19304 = mix(1.0, _14613, fast::clamp(_14524 / _358._m29[_19181]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _19304 = _14613;
                                    }
                                    float _14420 = _14524 * 10.0;
                                    bool _14422 = _14420 < 1.0;
                                    bool _14429;
                                    if (_14422)
                                    {
                                        _14429 = _14544 < _358._m29[_19181]._m3;
                                    }
                                    else
                                    {
                                        _14429 = _14422;
                                    }
                                    float _19314;
                                    if (_14429)
                                    {
                                        float4 _14638 = _358._m29[_19181]._m7[_14544] * float4(_4059._m0 + (_11357 * _358._m29[_19181]._m2[_14544 / 4][spvSMod(_14544, 4)]), 1.0);
                                        float _14641 = _14638.x * 0.5;
                                        float _14642 = _14641 + 0.5;
                                        float _14645 = _14638.y * 0.5;
                                        float _14646 = 0.5 - _14645;
                                        float _14648 = _14638.z;
                                        float3 _14649 = float3(_14642, _14646, _14648);
                                        float _14666 = fast::min(fast::min(_14642, _14646), fast::min(0.5 - _14641, _14645 + 0.5)) - _14523;
                                        float _19315;
                                        if (_14666 >= 0.0)
                                        {
                                            float _14714 = float(_358._m29[_19181]._m4 + _14544);
                                            int _19309;
                                            float _19310;
                                            _19310 = 0.0;
                                            _19309 = -1;
                                            float _19321;
                                            for (; _19309 <= 1; _19310 = _19321, _19309++)
                                            {
                                                _19321 = _19310;
                                                for (int _19319 = -1; _19319 <= 1; )
                                                {
                                                    float4 _14741 = float4(_14649.xy + (float2(float(_19309), float(_19319)) * _14395), _14714, _14648);
                                                    _19321 += _1787.sample_compare(_1787Smplr, _14741.xy, uint(rint(_14741.z)), _14648);
                                                    _19319++;
                                                    continue;
                                                }
                                            }
                                            float _14755 = _19310 * 0.111111111938953399658203125;
                                            float _19311;
                                            if (((_19301 + 2) == _358._m29[_19181]._m3) && _14550)
                                            {
                                                _19311 = mix(1.0, _14755, fast::clamp(_14666 / _358._m29[_19181]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _19311 = _14755;
                                            }
                                            _19315 = mix(_19311, _19304, _14420);
                                        }
                                        else
                                        {
                                            float _19316;
                                            if (_14550)
                                            {
                                                _19316 = mix(1.0, _19304, _14420);
                                            }
                                            else
                                            {
                                                _19316 = _19304;
                                            }
                                            _19315 = _19316;
                                        }
                                        _19314 = _19315;
                                    }
                                    else
                                    {
                                        _19314 = _19304;
                                    }
                                    _19326 = _19314;
                                    _19317 = true;
                                    break;
                                }
                                else
                                {
                                    _19326 = _19330;
                                    _19317 = false;
                                    break;
                                }
                            }
                            if (_19317)
                            {
                                _19325 = _19326;
                                break;
                            }
                            _19325 = 1.0;
                            break;
                        } while(false);
                        float _14229 = _19364 * _19325;
                        if (_14229 <= 0.0)
                        {
                            _20884 = _19325;
                            _20729 = _19183;
                            _20728 = _19182;
                            continue;
                        }
                        bool _14235 = !_14161;
                        bool _14241;
                        if (_14235)
                        {
                            _14241 = _358._m19 != 0;
                        }
                        else
                        {
                            _14241 = _14235;
                        }
                        bool _14247;
                        if (_14241)
                        {
                            _14247 = _4720 != 0.0;
                        }
                        else
                        {
                            _14247 = _14241;
                        }
                        float _19462;
                        if (_14247 && (_14299 > 0.0))
                        {
                            float _19417;
                            do
                            {
                                float3 _14793 = fast::normalize(float3(dot(_14183, _4059._m4), dot(_14183, _4059._m5), dot(_14183, _4059._m3)));
                                float2 _14806 = ((_14793.xy / float2(fast::max(_14793.z, 0.100000001490116119384765625))) * _4720) * _4720;
                                float _14812 = length(_14806) / exp2(_4076.y);
                                float _14914 = fast::clamp((_14812 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14914 <= 0.0)
                                {
                                    _19417 = 1.0;
                                    break;
                                }
                                float3 _14921 = float3(_18805, 1.0);
                                float4 _14923 = _1055.sample(_1055Smplr, _14921.xy, uint(rint(_14921.z)), level(_4076.y));
                                float _14924 = _14923.w;
                                float _14825 = 1.0 - _14924;
                                float _14828 = _14914 * _14825;
                                float _14845 = fast::clamp(ceil(((_14812 * _14828) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                float3 _14862 = float3((_14806 * _14828) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _14825) / float3(_14845);
                                float _19412;
                                float3 _19415;
                                _19415 = float3(_18805, _14924);
                                _19412 = 0.0;
                                int _19411 = 0;
                                for (;;)
                                {
                                    bool _14874 = _19411 < int(_14845);
                                    bool _14880;
                                    if (_14874)
                                    {
                                        _14880 = (_19412 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14880 = _14874;
                                    }
                                    if (_14880)
                                    {
                                        float3 _14884 = _19415 + _14862;
                                        float3 _14931 = float3(_14884.xy, 1.0);
                                        _19415 = _14884;
                                        _19412 = fast::max(_19412, _1055.sample(_1055Smplr, _14931.xy, uint(rint(_14931.z)), level(_4076.y)).w - _14884.z);
                                        _19411++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _19417 = fast::clamp(1.0 - (_19412 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _14259 = _14229 * mix(1.0, _19417, _14299);
                            if (_14259 <= 0.0)
                            {
                                _20884 = _19325;
                                _20729 = _19183;
                                _20728 = _19182;
                                continue;
                            }
                            _19462 = _14259;
                        }
                        else
                        {
                            _19462 = _14229;
                        }
                        float3 _14954 = (_358._m29[_19181]._m1.xyz * _358._m29[_19181]._m1.w) * _358._m13;
                        float3 _14967 = powr(fast::max(mix(float3(dot(_14954, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14954, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _14986 = fast::max(0.0, _14187);
                        float3 _14991 = fast::normalize(_14183 + _4064);
                        float _15004 = fast::max(0.0, dot(_4064, _19113));
                        float _15006 = _19112.w + 2.0;
                        float _15007 = 2.0 / _15006;
                        float _15013 = 1.0 - _15007;
                        float _15066 = 1.0 - fast::clamp(fast::max(0.0, dot(_14991, _4064)), 0.0, 1.0);
                        float _15069 = _15066 * _15066;
                        _20884 = _19325;
                        _20729 = _19183 + ((_14967 * _19298) * _19462);
                        _20728 = _19182 + (((_14967 * _19462) * (_18452.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11031, fast::max(_11033, _11035)), 0.0, 1.0)) - _18452.xyz) * ((_15069 * _15069) * _15066)))) * ((((_15006 * 0.5) * powr(fast::max(0.0, dot(_14991, _19113)), _19112.w)) * (0.5 / fast::max((_15004 * sqrt(((_14986 * _14986) * _15013) + _15007)) + (_14986 * sqrt(((_15004 * _15004) * _15013) + _15007)), 9.9999997473787516355514526367188e-05))) * _14986));
                    }
                    _19190 = _19182;
                    _19185 = _19183;
                    _19184 = _11412;
                }
                else
                {
                    _19190 = float3(0.0);
                    _19185 = float3(0.0);
                    _19184 = float3(0.0);
                }
                float3 _19199;
                float3 _19200;
                float3 _19201;
                if (_10905 > 0.0)
                {
                    float3 _10943 = float3(_10905);
                    bool _15117;
                    if (_3998)
                    {
                        _15117 = (_1079._m7 & 120) == 0;
                    }
                    else
                    {
                        _15117 = _3998;
                    }
                    float3 _15120 = fast::normalize(_4059._m1);
                    float3 _19187;
                    _19187 = float3(0.0);
                    float3 _20730;
                    for (int _19186 = 0; _19186 < _358._m27; _19187 = _20730, _19186++)
                    {
                        float _15133 = dot(_358._m29[_19186]._m0.xyz, _15120);
                        float _19276;
                        if (_15117)
                        {
                            _19276 = fast::max(0.0, _15133);
                        }
                        else
                        {
                            _19276 = abs(_15133);
                        }
                        if (_19276 <= 0.0)
                        {
                            _20730 = _19187;
                            continue;
                        }
                        float _19278;
                        if (_358._m29[_19186]._m5 > 0.0)
                        {
                            _19278 = mix(1.0, _1671.sample(_1671Smplr, (((_4059._m0.xy + (_358._m41.xy * (_358._m41.z - _4059._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_19186]._m5 * fast::clamp(1.0 - ((_4059._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _19278 = 1.0;
                        }
                        float _19291;
                        if (_19278 > 0.0)
                        {
                            float _19281;
                            do
                            {
                                int _15249 = _358._m29[_19186]._m3 - 1;
                                if (_15249 < 0)
                                {
                                    _19281 = 1.0;
                                    break;
                                }
                                float4 _15330 = _358._m29[_19186]._m7[_15249] * float4(_4059._m0 + (_15120 * _358._m29[_19186]._m2[_15249 / 4][spvSMod(_15249, 4)]), 1.0);
                                float _15333 = _15330.x * 0.5;
                                float _15334 = _15333 + 0.5;
                                float _15337 = _15330.y * 0.5;
                                float _15338 = 0.5 - _15337;
                                float _15340 = _15330.z;
                                float _15358 = fast::min(fast::min(_15334, _15338), fast::min(0.5 - _15333, _15337 + 0.5)) - ((float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_15358, 0.0) || _15358 < 0.0))
                                {
                                    _19281 = 1.0;
                                    break;
                                }
                                float4 _15285 = float4(_15334, _15338, float(_358._m29[_19186]._m4 + _15249), _15340);
                                float _15287 = _1787.sample_compare(_1787Smplr, _15285.xy, uint(rint(_15285.z)), _15340);
                                float _19280;
                                if (_358._m29[_19186]._m6 > 0.0)
                                {
                                    _19280 = mix(1.0, _15287, fast::clamp(_15358 / _358._m29[_19186]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19280 = _15287;
                                }
                                _19281 = _19280;
                                break;
                            } while(false);
                            _19291 = _19278 * _19281;
                        }
                        else
                        {
                            _19291 = _19278;
                        }
                        float3 _15380 = (_358._m29[_19186]._m1.xyz * _358._m29[_19186]._m1.w) * _358._m13;
                        _20730 = _19187 + ((powr(fast::max(mix(float3(dot(_15380, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _15380, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19276) * _19291);
                    }
                    _19201 = mix(_19184, _4059._m9, _10943);
                    _19200 = mix(_19185, _4059._m10 + _19187, _10943);
                    _19199 = _19190 * (1.0 - _10905);
                }
                else
                {
                    _19201 = _19184;
                    _19200 = _19185;
                    _19199 = _19190;
                }
                float4 _4534 = out.m_3993;
                float3 _15414 = powr(fast::max((powr(fast::max(_4534.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _19201 + _19200, float3(_1079._m18))) + (_19199 * _1079._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3993.x = _15414.x;
                out.m_3993.y = _15414.y;
                out.m_3993.z = _15414.z;
            }
            if ((_1079._m13 & 262144) == 262144)
            {
                float4 _4559 = out.m_3993;
                float3 _4561 = _4559.xyz + (_18831.xyz * _1079._m19);
                out.m_3993.x = _4561.x;
                out.m_3993.y = _4561.y;
                out.m_3993.z = _4561.z;
            }
            float4 _4569 = out.m_3993;
            float4 _19274;
            do
            {
                float _15542 = _358._m6.w * _358._m34;
                float3 _15616 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz)) * _358._m2[3].xyz;
                float3 _15617 = -_15616;
                float _15569 = _15617.z;
                float _15573 = fast::min(_15569, _4059._m0.z);
                float _15577 = fast::max(_15569, _4059._m0.z);
                float _15580 = _15577 - _15573;
                float _19251;
                if (_15580 > 1.0)
                {
                    _19251 = ((fast::min(_15577, _358._m35) - fast::min(_15573, _358._m35)) + (_358._m37 * (exp((-fast::max(fast::max(_15573, _358._m35) - _358._m35, 0.0)) / _358._m37) - exp((-fast::max(fast::max(_15577, _358._m35) - _358._m35, 0.0)) / _358._m37)))) / _15580;
                }
                else
                {
                    _19251 = exp((-fast::max((0.5 * (_15573 + _15577)) - _358._m35, 0.0)) / _358._m37);
                }
                float _15556 = _15542 * smoothstep(_358._m7.x, fast::max(_358._m7.y, _358._m7.x + 1.0), _4069 * mix(_19251, 1.0, _358._m36));
                float _19256;
                do
                {
                    if (_358._m6.w <= 0.0)
                    {
                        _19256 = 0.0;
                        break;
                    }
                    float _19252;
                    do
                    {
                        if (_358._m28.y <= 0.0)
                        {
                            _19252 = 0.0;
                            break;
                        }
                        _19252 = smoothstep(_358._m28.x, fast::max(_358._m28.y, _358._m28.x + 1.0), distance(_15617, _4059._m0));
                        break;
                    } while(false);
                    float _19255;
                    do
                    {
                        if (_358._m7.w <= 0.0)
                        {
                            _19255 = 0.0;
                            break;
                        }
                        float _19254;
                        _19254 = 0.0;
                        for (int _19253 = 0; _19253 < 16; )
                        {
                            float2 _15784 = mix(_15617.xy, _4059._m0.xy, float2((float(_19253) + 0.5) * 0.0625));
                            float2 _15795 = fast::min(_15784 - _358._m8.xy, _358._m8.zw - _15784);
                            _19254 += (1.0 - smoothstep(0.0, _358._m7.w, fast::min(_15795.x, _15795.y)));
                            _19253++;
                            continue;
                        }
                        _19255 = 1.0 - exp(-(((_19254 * 0.375) * distance(_15617.xy, _4059._m0.xy)) / _358._m7.w));
                        break;
                    } while(false);
                    _19256 = _358._m6.w * fast::max(_19252, _19255);
                    break;
                } while(false);
                float _19263;
                if ((_1079._m13 & 16777216) == 16777216)
                {
                    _19263 = 1.0 - smoothstep(_1079._m23, _1079._m24, _4069);
                }
                else
                {
                    _19263 = 1.0;
                }
                if ((_1079._m13 & 67108864) == 67108864)
                {
                    float3 _15456 = mix(_4569.xyz, _358._m6.xyz, float3(_15556));
                    float4 _18703;
                    _18703.x = _15456.x;
                    _18703.y = _15456.y;
                    _18703.z = _15456.z;
                    float3 _15835 = fast::normalize(_4059._m0 + _15616);
                    float4 _15869 = _950.sample(_950Smplr, float3(-_15835.x, _15835.yz));
                    float _15892 = fast::max(dot(_15835, _358._m31.xyz), 0.0);
                    float _15896 = 1.0 - abs(_15835.z);
                    float _19269;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _19269 = 0.0;
                            break;
                        }
                        float3 _15951 = fast::normalize(_15835);
                        float _15953 = _15951.z;
                        float _19268;
                        if (_15953 > 0.0)
                        {
                            _19268 = fast::clamp((fast::max(_358._m35 - _15569, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_15569, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_15953 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19268 = 1.0;
                        }
                        _19269 = (_15542 * (1.0 - smoothstep(0.0, _358._m7.z, _15953))) * mix(_19268, 1.0, _358._m36);
                        break;
                    } while(false);
                    _19274 = float4(mix(_18703.xyz, mix((_15869.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_15892 * _15892) * _15892) * _15892) * _15896) * _15896) + (0.5 * powr(_15892, 64.0)))), _358._m6.xyz, float3(fast::max(_19269, _358._m6.w * _358._m30.w))), float3(_19256)), _4569.w * _19263);
                    break;
                }
                float4 _19275;
                if (_1079._m25 < 0.0)
                {
                    float3 _15493 = mix(_4569.xyz, _358._m6.xyz, float3(_15556));
                    float4 _18725 = _4569;
                    _18725.x = _15493.x;
                    _18725.y = _15493.y;
                    _18725.z = _15493.z;
                    float3 _16036 = fast::normalize(_4059._m0 + _15616);
                    float4 _16070 = _950.sample(_950Smplr, float3(-_16036.x, _16036.yz));
                    float _16093 = fast::max(dot(_16036, _358._m31.xyz), 0.0);
                    float _16097 = 1.0 - abs(_16036.z);
                    float _19265;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _19265 = 0.0;
                            break;
                        }
                        float3 _16152 = fast::normalize(_16036);
                        float _16154 = _16152.z;
                        float _19264;
                        if (_16154 > 0.0)
                        {
                            _19264 = fast::clamp((fast::max(_358._m35 - _15569, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_15569, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_16154 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19264 = 1.0;
                        }
                        _19265 = (_15542 * (1.0 - smoothstep(0.0, _358._m7.z, _16154))) * mix(_19264, 1.0, _358._m36);
                        break;
                    } while(false);
                    float3 _15506 = mix(_18725.xyz, mix((_16070.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_16093 * _16093) * _16093) * _16093) * _16097) * _16097) + (0.5 * powr(_16093, 64.0)))), _358._m6.xyz, float3(fast::max(_19265, _358._m6.w * _358._m30.w))), float3(_19256));
                    float4 _18738 = _18725;
                    _18738.x = _15506.x;
                    _18738.y = _15506.y;
                    _18738.z = _15506.z;
                    _19275 = _18738;
                }
                else
                {
                    _19275 = mix(float4(_1079._m25, _1079._m25, _1079._m25, _1079._m26), _4569, float4(((1.0 - _15556) * (1.0 - _19256)) * _19263));
                }
                _19274 = _19275;
                break;
            } while(false);
            out.m_3993 = _19274;
        }
        if (_358._m26 == 1)
        {
            float3 _20092;
            do
            {
                int3 _16281 = clamp(int3(floor(((_4059._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                int _16308 = (((((_16281.z * int(_358._m5._m3.y)) + _16281.y) * int(_358._m5._m3.x)) + _16281.x) * 2) + 1;
                if (_1403._m0[_16308] < 3)
                {
                    _20092 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1403._m0[_16308] < 6)
                    {
                        _20092 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1403._m0[_16308] < 9)
                        {
                            _20092 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _20092 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3993.x = _20092.x;
            out.m_3993.y = _20092.y;
            out.m_3993.z = _20092.z;
        }
        break;
    } while(false);
    return out;
}

