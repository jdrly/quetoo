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

struct _1406
{
    int _m0[1];
};

struct _1423
{
    int _m0[1];
};

struct _3153
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3155
{
    int _m0;
    _3153 _m1[1];
};

struct _3185
{
    int _m0;
    _3153 _m1[1];
};

struct _3192
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18780 = {};
constant float3 _18784 = {};
constant float4 _18794 = {};
constant float4 _21221 = {};

constant spvUnsafeArray<float2, 16> _2501 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3998 [[color(0)]];
    float m_3986 [[color(1)]];
};

struct main0_in
{
    float3 m_4064_m0 [[user(locn0)]];
    float3 m_4064_m1 [[user(locn1)]];
    float3 m_4064_m2 [[user(locn2)]];
    float3 m_4064_m3 [[user(locn3)]];
    float3 m_4064_m4 [[user(locn4)]];
    float3 m_4064_m5 [[user(locn5)]];
    float2 m_4064_m6 [[user(locn6)]];
    float3 m_4064_m7 [[user(locn7)]];
    float4 m_4064_m8 [[user(locn8)]];
    float3 m_4064_m9 [[user(locn9)]];
    float3 m_4064_m10 [[user(locn10)]];
    float m_4064_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _356& _358 [[buffer(0)]], constant _3192& _3194 [[buffer(1)]], constant _1077& _1079 [[buffer(2)]], const device _3155& _3157 [[buffer(3)]], const device _3185& _3187 [[buffer(4)]], const device _1406& _1408 [[buffer(5)]], const device _1423& _1425 [[buffer(6)]], texture2d_array<float> _1055 [[texture(0)]], depth2d<float> _2234 [[texture(1)]], depth2d<float> _2245 [[texture(2)]], depth2d<float> _2256 [[texture(3)]], depth2d<float> _2267 [[texture(4)]], depth2d<float> _2278 [[texture(5)]], depth2d<float> _2285 [[texture(6)]], texture3d<float> _1482 [[texture(7)]], texture3d<float> _1497 [[texture(8)]], texturecube<float> _950 [[texture(9)]], texture2d<float> _1213 [[texture(10)]], texture2d<float> _1217 [[texture(11)]], texture2d<float> _4365 [[texture(12)]], texture2d_array<float> _4045 [[texture(13)]], depth2d_array<float> _1792 [[texture(14)]], texture2d<float> _1676 [[texture(15)]], sampler _1055Smplr [[sampler(0)]], sampler _2234Smplr [[sampler(1)]], sampler _2245Smplr [[sampler(2)]], sampler _2256Smplr [[sampler(3)]], sampler _2267Smplr [[sampler(4)]], sampler _2278Smplr [[sampler(5)]], sampler _2285Smplr [[sampler(6)]], sampler _1482Smplr [[sampler(7)]], sampler _1497Smplr [[sampler(8)]], sampler _950Smplr [[sampler(9)]], sampler _1213Smplr [[sampler(10)]], sampler _1217Smplr [[sampler(11)]], sampler _4365Smplr [[sampler(12)]], sampler _4045Smplr [[sampler(13)]], sampler _1792Smplr [[sampler(14)]], sampler _1676Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _277 _4064 = {};
    _4064._m0 = in.m_4064_m0;
    _4064._m1 = in.m_4064_m1;
    _4064._m2 = in.m_4064_m2;
    _4064._m3 = in.m_4064_m3;
    _4064._m4 = in.m_4064_m4;
    _4064._m5 = in.m_4064_m5;
    _4064._m6 = in.m_4064_m6;
    _4064._m7 = in.m_4064_m7;
    _4064._m8 = in.m_4064_m8;
    _4064._m9 = in.m_4064_m9;
    _4064._m10 = in.m_4064_m10;
    _4064._m11 = in.m_4064_m11;
    do
    {
        out.m_3986 = gl_FragCoord.z;
        if (_358._m25 != 0)
        {
            out.m_3998 = float4(1.0);
            break;
        }
        bool _4003 = _1079._m13 == 0;
        bool _4011;
        if (_4003)
        {
            _4011 = (_1079._m7 & 24576) != 0;
        }
        else
        {
            _4011 = _4003;
        }
        bool _4018;
        if (_4011)
        {
            _4018 = (_1079._m7 & 112) == 0;
        }
        else
        {
            _4018 = _4011;
        }
        bool _4024;
        if (_4018)
        {
            _4024 = _3194._m2 >= 0;
        }
        else
        {
            _4024 = _4018;
        }
        if (_4024)
        {
            float2 _4035 = gl_FragCoord.xy / float2(_358._m0.zw);
            float2 _20749;
            if (_3194._m3 != 0)
            {
                float2 _18153 = _4035;
                _18153.x = 1.0 - _4035.x;
                _20749 = _18153;
            }
            else
            {
                _20749 = _4035;
            }
            float3 _4053 = float3(_20749, float(_3194._m2));
            out.m_3998 = float4(_4045.sample(_4045Smplr, _4053.xy, uint(rint(_4053.z))).xyz, 1.0);
            break;
        }
        float _4740;
        float3 _4069 = fast::normalize(-_4064._m2);
        float _4074 = length(_4064._m2);
        float2 _4081;
        _4081.x = _1055.calculate_clamped_lod(_1055Smplr, _4064._m6);
        _4081.y = _1055.calculate_unclamped_lod(_1055Smplr, _4064._m6);
        float2 _18832;
        do
        {
            _4740 = _1079._m11;
            if (_4740 == 0.0)
            {
                _18832 = _4064._m6;
                break;
            }
            float _4939 = 1.0 - fast::clamp((_4074 - _358._m17) * 0.001953125, 0.0, 1.0);
            if (_4939 <= 0.0)
            {
                _18832 = _4064._m6;
                break;
            }
            float3 _4772 = fast::normalize(_4069 * float3x3(_4064._m4, _4064._m5, _4064._m3));
            float2 _4785 = ((_4772.xy / float2(fast::max(_4772.z, 0.100000001490116119384765625))) * _4740) * _4740;
            float _4791 = length(_4785) / exp2(_4081.y);
            float _4795 = fast::clamp((_4791 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4939;
            if (_4795 <= 0.0)
            {
                _18832 = _4064._m6;
                break;
            }
            float _4815 = fast::clamp(ceil(((_4791 * _4795) * 2.0) * _358._m20), 1.0, 64.0 * _358._m20);
            float2 _4825 = (_4785 * _4795) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy));
            float2 _4828 = _4825 / float2(_4815);
            float _4830 = 1.0 / _4815;
            float2 _4840 = _4064._m6 + (_4825 * (1.0 - _1079._m12));
            float3 _4964 = float3(_4840, 1.0);
            float _4957 = 1.0 - _1055.sample(_1055Smplr, _4964.xy, uint(rint(_4964.z)), level(_4081.y)).w;
            float _18818;
            float _18819;
            float _18822;
            float _18824;
            float2 _18828;
            float2 _18830;
            float2 _18830_copy;
            _18830 = _4840;
            _18828 = _4840;
            _18824 = 0.0;
            _18822 = _4957;
            _18819 = _4957;
            _18818 = 0.0;
            for (int _18817 = 0; (_18817 < int(_4815)) && (_18818 < _18819); )
            {
                float2 _4864 = _18830 - _4828;
                float3 _4982 = float3(_4864, 1.0);
                _18830_copy = _18830;
                _18830 = _4864;
                _18828 = _18830_copy;
                _18824 = _18818;
                _18822 = _18819;
                _18819 = 1.0 - _1055.sample(_1055Smplr, _4982.xy, uint(rint(_4982.z)), level(_4081.y)).w;
                _18818 += _4830;
                _18817++;
                continue;
            }
            float _18821;
            float _18823;
            float _18825;
            float _18826;
            float2 _18827;
            float2 _18829;
            _18829 = _18830;
            _18827 = _18828;
            _18826 = _18818;
            _18825 = _18819;
            _18823 = _18824;
            _18821 = _18822;
            for (int _18820 = 0; _18820 < _358._m22; )
            {
                float2 _4885 = _18827 + _18829;
                float2 _4886 = _4885 * 0.5;
                float _4889 = _18823 + _18826;
                float _4890 = _4889 * 0.5;
                float3 _5000 = float3(_4886, 1.0);
                float _4993 = 1.0 - _1055.sample(_1055Smplr, _5000.xy, uint(rint(_5000.z)), level(_4081.y)).w;
                bool _4897 = _4890 < _4993;
                bool2 _21223 = bool2(_4897);
                _18829 = select(_4886, _18829, _21223);
                _18827 = select(_18827, _4886, _21223);
                _18826 = _4897 ? _18826 : _4890;
                _18825 = _4897 ? _18825 : _4993;
                _18823 = _4897 ? _4890 : _18823;
                _18821 = _4897 ? _4993 : _18821;
                _18820++;
                continue;
            }
            float _4913 = _18821 - _18823;
            _18832 = mix(_18827, _18829, float2(fast::clamp(_4913 / fast::max(_4913 - (_18825 - _18826), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_4003)
        {
            float3 _5010 = float3(_18832, 0.0);
            float4 _5011 = _1055.sample(_1055Smplr, _5010.xy, uint(rint(_5010.z)));
            if ((_1079._m7 & 1024) == 1024)
            {
                if (_5011.w < _1079._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19935;
            if (_358._m26 == 2)
            {
                float3 _19933;
                do
                {
                    int3 _5071 = clamp(int3(floor(((_4064._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                    int _5098 = (((((_5071.z * int(_358._m5._m3.y)) + _5071.y) * int(_358._m5._m3.x)) + _5071.x) * 2) + 1;
                    if (_1408._m0[_5098] < 3)
                    {
                        _19933 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1408._m0[_5098] < 6)
                        {
                            _19933 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1408._m0[_5098] < 9)
                            {
                                _19933 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19933 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _5020 = _19933 * (0.5 + dot(_5011.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18160 = _5011;
                _18160.x = _5020.x;
                _18160.y = _5020.y;
                _18160.z = _5020.z;
                _19935 = _18160;
            }
            else
            {
                _19935 = _5011;
            }
            out.m_3998 = _19935;
            out.m_3998 *= _4064._m8;
            float _5117 = _4074 - _358._m17;
            float _5119 = fast::clamp(_5117 * 0.0078125, 0.0, 1.0);
            float3 _20053;
            float3 _20054;
            float3 _20059;
            float4 _20074;
            float3 _20078;
            if (_5119 < 1.0)
            {
                float4 _19981;
                float3 _19982;
                if ((_1079._m13 & 131072) == 131072)
                {
                    float _5196 = powr(1.0 + _1079._m10, 4.0);
                    _19982 = fast::normalize(_4064._m3);
                    _19981 = float4(_19935.xyz * powr(8.0 / (_5196 + 2.0), 0.4545454680919647216796875), _5196);
                }
                else
                {
                    float3 _5258 = float3(_18832, 1.0);
                    float3 _5269 = float3(_1079._m9, _1079._m9, 1.0);
                    float3 _5296 = float3(_18832, 2.0);
                    float4 _5297 = _1055.sample(_1055Smplr, _5296.xy, uint(rint(_5296.z)));
                    float2 _5306;
                    _5306.x = _1055.calculate_clamped_lod(_1055Smplr, _18832);
                    _5306.y = _1055.calculate_unclamped_lod(_1055Smplr, _18832);
                    float3 _5317 = (_1055.sample(_1055Smplr, _5258.xy, uint(rint(_5258.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _5329 = (_1055.sample(_1055Smplr, _5258.xy, uint(rint(_5258.z)), level(fast::max(1.0, _5306.x))).xyz * 2.0) - float3(1.0);
                    float _5367 = length(_5317);
                    float _5373 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _5306.x, 0.0, 1.0);
                    float _5390 = length(_5329);
                    float _5346 = powr(1.0 + (_1079._m10 * _5297.w), 4.0);
                    _19982 = fast::normalize(float3x3(_4064._m4, _4064._m5, _4064._m3) * (((_1055.sample(_1055Smplr, _5258.xy, uint(rint(_5258.z))).xyz * 2.0) - float3(1.0)) * _5269));
                    _19981 = float4(_5297.xyz, _5346 * fast::min(1.0 / (1.0 + (_5346 * ((1.0 / fast::clamp(length((_5317 * (fast::min(_5367 + _5373, fast::max(_5367, 1.0)) / _5367)) * _5269), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5346 * ((1.0 / fast::clamp(length((_5329 * (fast::min(_5390 + _5373, fast::max(_5390, 1.0)) / _5390)) * _5269), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5448 = powr(fast::max(_19981.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _5245 = _5448.x;
                float4 _18167 = _19981;
                _18167.x = _5245;
                float _5247 = _5448.y;
                _18167.y = _5247;
                float _5249 = _5448.z;
                _18167.z = _5249;
                float _5456 = fract(sin(dot(_4064._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5131 = sin(_5456);
                float _5133 = cos(_5456);
                float3 _5571 = fast::normalize(_4064._m1);
                float _5592 = 0.5 * _5571.z;
                float4 _5631 = _1497.sample(_1497Smplr, _4064._m7);
                float4 _5637 = _1497.sample(_1497Smplr, _4064._m7);
                float _5603 = fast::max(0.25, _5631.y) * (1.0 - (_5637.x * _358._m16));
                float3 _19984;
                _19984 = float3(0.0);
                for (int _19983 = 0; _19983 < _358._m27; )
                {
                    float3 _5690 = (_358._m29[_19983]._m1.xyz * _358._m29[_19983]._m1.w) * _358._m13;
                    _19984 += (powr(fast::max(mix(float3(dot(_5690, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5690, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_358._m29[_19983]._m0.z, 0.0));
                    _19983++;
                    continue;
                }
                float3 _5626 = (powr(fast::max((powr(float3(2.0) + _950.sample(_950Smplr, _5571, level(6.0)).xyz, float3(2.0)) * float3(_358._m12)) * _5603, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5592)) + (((_19984 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5603), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5592));
                float3 _19996;
                float3 _19999;
                if (_358._m23 == 0)
                {
                    int3 _5731 = clamp(int3(floor(((_4064._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                    int _5752 = ((((_5731.z * int(_358._m5._m3.y)) + _5731.y) * int(_358._m5._m3.x)) + _5731.x) * 2;
                    int _5758 = _5752 + 1;
                    float3 _19997;
                    float3 _20000;
                    _20000 = float3(0.0);
                    _19997 = float3(0.0);
                    float3 _20717;
                    float3 _20718;
                    for (int _19985 = 0; _19985 < _1408._m0[_5758]; _20000 = _20718, _19997 = _20717, _19985++)
                    {
                        int _5501 = _1408._m0[_5752] + _19985;
                        do
                        {
                            float3 _5798 = _3157._m1[_1425._m0[_5501]]._m0.xyz - _4064._m0;
                            float _5807 = fast::clamp(1.0 - (length(_5798) / _3157._m1[_1425._m0[_5501]]._m0.w), 0.0, 1.0);
                            if (_5807 <= 0.0)
                            {
                                _20718 = _20000;
                                _20717 = _19997;
                                break;
                            }
                            float3 _5821 = fast::normalize(_358._m2 * float4(_5798, 0.0)).xyz;
                            bool _5832 = _1079._m13 != 0;
                            float _5836 = dot(_5821, _19982);
                            float _20533;
                            if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _5832)
                            {
                                _20533 = abs(_5836);
                            }
                            else
                            {
                                _20533 = fast::max(0.0, _5836);
                            }
                            if ((_5807 * _20533) <= 0.0)
                            {
                                _20718 = _20000;
                                _20717 = _19997;
                                break;
                            }
                            float3 _5928 = (_3157._m1[_1425._m0[_5501]]._m1.xyz * _3157._m1[_1425._m0[_5501]]._m1.w) * _358._m13;
                            float3 _5941 = powr(fast::max(mix(float3(dot(_5928, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5928, float3(_358._m14)) * _5807, float3(0.0)), float3(2.2000000476837158203125));
                            float _20591;
                            do
                            {
                                if (_3157._m1[_1425._m0[_5501]]._m2.x < 0.0)
                                {
                                    _20591 = 1.0;
                                    break;
                                }
                                float2 _6004 = float2(int2(_2234.get_width(), _2234.get_height()));
                                float2 _6011 = _3157._m1[_1425._m0[_5501]]._m2 / _6004;
                                float3 _6021 = _4064._m0 - _3157._m1[_1425._m0[_5501]]._m0.xyz;
                                float _6033 = ((_3157._m1[_1425._m0[_5501]]._m0.w * 3.0) * (length(_6021) / _3157._m1[_1425._m0[_5501]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6055 = (_4064._m0 + ((_4064._m1 * _6033) * (1.0 - fast::max(dot(_4064._m1, fast::normalize(-_6021)), 0.0)))) - _3157._m1[_1425._m0[_5501]]._m0.xyz;
                                float _6061 = length(_6055) / _3157._m1[_1425._m0[_5501]]._m0.w;
                                float3 _6192 = abs(_6055);
                                float _6194 = _6192.x;
                                float _6196 = _6192.y;
                                bool _6197 = _6194 >= _6196;
                                bool _6205;
                                if (_6197)
                                {
                                    _6205 = _6194 >= _6192.z;
                                }
                                else
                                {
                                    _6205 = _6197;
                                }
                                int _20536;
                                if (_6205)
                                {
                                    _20536 = (_6055.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6231 = _6196 >= _6194;
                                    bool _6239;
                                    if (_6231)
                                    {
                                        _6239 = _6196 >= _6192.z;
                                    }
                                    else
                                    {
                                        _6239 = _6231;
                                    }
                                    int _20538;
                                    if (_6239)
                                    {
                                        _20538 = (_6055.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20538 = (_6055.z > 0.0) ? 4 : 5;
                                    }
                                    _20536 = _20538;
                                }
                                float3 _20541;
                                float3 _20546;
                                if (_20536 == 0)
                                {
                                    _20546 = float3(0.0, -1.0, 0.0);
                                    _20541 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20542;
                                    float3 _20547;
                                    if (_20536 == 1)
                                    {
                                        _20547 = float3(0.0, -1.0, 0.0);
                                        _20542 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20543;
                                        float3 _20548;
                                        if (_20536 == 2)
                                        {
                                            _20548 = float3(0.0, 0.0, 1.0);
                                            _20543 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6303 = _20536 == 3;
                                            float3 _20544;
                                            if (_6303)
                                            {
                                                _20544 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20544 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20536 == 4));
                                            }
                                            _20548 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6303));
                                            _20543 = _20544;
                                        }
                                        _20547 = _20548;
                                        _20542 = _20543;
                                    }
                                    _20546 = _20547;
                                    _20541 = _20542;
                                }
                                float2 _6073 = float2(0.5) / _6004;
                                float2 _6076 = _6011 + _6073;
                                float2 _6082 = (_6011 + float2(0.03125)) - _6073;
                                float _6089 = _5807 * fast::clamp(1.0 - (_4074 * 0.00048828125), 0.0, 1.0);
                                int _20551;
                                if (_6089 > 0.300000011920928955078125)
                                {
                                    _20551 = 1;
                                }
                                else
                                {
                                    _20551 = (_6089 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6102 = max(1, (_358._m18 / _20551));
                                float _20553;
                                _20553 = 0.0;
                                float _6176;
                                for (int _20552 = 0; _20552 < _6102; _20553 = _6176, _20552++)
                                {
                                    float3 _6148 = _6055 + (((_20541 * ((_5133 * _2501[_20552].x) - (_5131 * _2501[_20552].y))) - (_20546 * ((_5131 * _2501[_20552].x) + (_5133 * _2501[_20552].y)))) * _6033);
                                    float3 _6320 = abs(_6148);
                                    float _6322 = _6320.x;
                                    float _6324 = _6320.y;
                                    bool _6325 = _6322 >= _6324;
                                    bool _6333;
                                    if (_6325)
                                    {
                                        _6333 = _6322 >= _6320.z;
                                    }
                                    else
                                    {
                                        _6333 = _6325;
                                    }
                                    float _20554;
                                    float _20559;
                                    float _20564;
                                    int _20569;
                                    if (_6333)
                                    {
                                        bool _6339 = _6148.x > 0.0;
                                        float _20555;
                                        if (_6339)
                                        {
                                            _20555 = -_6148.z;
                                        }
                                        else
                                        {
                                            _20555 = _6148.z;
                                        }
                                        _20569 = _6339 ? 0 : 1;
                                        _20564 = _6322;
                                        _20559 = -_6148.y;
                                        _20554 = _20555;
                                    }
                                    else
                                    {
                                        bool _6359 = _6324 >= _6322;
                                        bool _6367;
                                        if (_6359)
                                        {
                                            _6367 = _6324 >= _6320.z;
                                        }
                                        else
                                        {
                                            _6367 = _6359;
                                        }
                                        float _20556;
                                        float _20561;
                                        float _20566;
                                        int _20571;
                                        if (_6367)
                                        {
                                            bool _6373 = _6148.y > 0.0;
                                            float _20562;
                                            if (_6373)
                                            {
                                                _20562 = _6148.z;
                                            }
                                            else
                                            {
                                                _20562 = -_6148.z;
                                            }
                                            _20571 = _6373 ? 2 : 3;
                                            _20566 = _6324;
                                            _20561 = _20562;
                                            _20556 = _6148.x;
                                        }
                                        else
                                        {
                                            bool _6391 = _6148.z > 0.0;
                                            float _20558;
                                            if (_6391)
                                            {
                                                _20558 = _6148.x;
                                            }
                                            else
                                            {
                                                _20558 = -_6148.x;
                                            }
                                            _20571 = _6391 ? 4 : 5;
                                            _20566 = _6320.z;
                                            _20561 = -_6148.y;
                                            _20556 = _20558;
                                        }
                                        _20569 = _20571;
                                        _20564 = _20566;
                                        _20559 = _20561;
                                        _20554 = _20556;
                                    }
                                    float2 _6416 = (float2(_20554, _20559) / float2(2.0 * _20564)) + float2(0.5);
                                    _6416.y = 1.0 - _6416.y;
                                    float3 _6172 = float3(fast::clamp(_6011 + (_6416 * float2(0.03125)), _6076, _6082), _6061);
                                    float _20574;
                                    do
                                    {
                                        if (_20569 == 0)
                                        {
                                            _20574 = _2234.sample_compare(_2234Smplr, _6172.xy, _6061);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20569 == 1)
                                            {
                                                _20574 = _2245.sample_compare(_2245Smplr, _6172.xy, _6061);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20569 == 2)
                                                {
                                                    _20574 = _2256.sample_compare(_2256Smplr, _6172.xy, _6061);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20569 == 3)
                                                    {
                                                        _20574 = _2267.sample_compare(_2267Smplr, _6172.xy, _6061);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20569 == 4)
                                                        {
                                                            _20574 = _2278.sample_compare(_2278Smplr, _6172.xy, _6061);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20574 = _2285.sample_compare(_2285Smplr, _6172.xy, _6061);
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
                                    _6176 = _20553 + _20574;
                                }
                                _20591 = _20553 / float(_6102);
                                break;
                            } while(false);
                            if (_20591 <= 0.0)
                            {
                                _20718 = _20000;
                                _20717 = _19997;
                                break;
                            }
                            bool _5869 = !_5832;
                            bool _5875;
                            if (_5869)
                            {
                                _5875 = _358._m19 != 0;
                            }
                            else
                            {
                                _5875 = _5869;
                            }
                            float _20704;
                            if (_5875)
                            {
                                float _20671;
                                do
                                {
                                    float3 _6510 = fast::normalize(float3(dot(_5821, _4064._m4), dot(_5821, _4064._m5), dot(_5821, _4064._m3)));
                                    float2 _6523 = ((_6510.xy / float2(fast::max(_6510.z, 0.100000001490116119384765625))) * _4740) * _4740;
                                    float _6529 = length(_6523) / exp2(_4081.y);
                                    float _6631 = fast::clamp((_6529 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6631 <= 0.0)
                                    {
                                        _20671 = 1.0;
                                        break;
                                    }
                                    float3 _6638 = float3(_18832, 1.0);
                                    float4 _6640 = _1055.sample(_1055Smplr, _6638.xy, uint(rint(_6638.z)), level(_4081.y));
                                    float _6641 = _6640.w;
                                    float _6542 = 1.0 - _6641;
                                    float _6545 = _6631 * _6542;
                                    float _6562 = fast::clamp(ceil(((_6529 * _6545) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                    float3 _6579 = float3((_6523 * _6545) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _6542) / float3(_6562);
                                    float _20666;
                                    float3 _20669;
                                    _20669 = float3(_18832, _6641);
                                    _20666 = 0.0;
                                    int _20665 = 0;
                                    for (;;)
                                    {
                                        bool _6591 = _20665 < int(_6562);
                                        bool _6597;
                                        if (_6591)
                                        {
                                            _6597 = (_20666 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6597 = _6591;
                                        }
                                        if (_6597)
                                        {
                                            float3 _6601 = _20669 + _6579;
                                            float3 _6648 = float3(_6601.xy, 1.0);
                                            _20669 = _6601;
                                            _20666 = fast::max(_20666, _1055.sample(_1055Smplr, _6648.xy, uint(rint(_6648.z)), level(_4081.y)).w - _6601.z);
                                            _20665++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20671 = fast::clamp(1.0 - (_20666 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5882 = _20591 * _20671;
                                if (_5882 <= 0.0)
                                {
                                    _20718 = _20000;
                                    _20717 = _19997;
                                    break;
                                }
                                _20704 = _5882;
                            }
                            else
                            {
                                _20704 = _20591;
                            }
                            float _6670 = fast::max(0.0, _5836);
                            float3 _6675 = fast::normalize(_5821 + _4069);
                            float _6688 = fast::max(0.0, dot(_4069, _19982));
                            float _6690 = _19981.w + 2.0;
                            float _6691 = 2.0 / _6690;
                            float _6697 = 1.0 - _6691;
                            float _6750 = 1.0 - fast::clamp(fast::max(0.0, dot(_6675, _4069)), 0.0, 1.0);
                            float _6753 = _6750 * _6750;
                            _20718 = _20000 + ((_5941 * _20533) * _20704);
                            _20717 = _19997 + (((_5941 * _20704) * (_18167.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5245, fast::max(_5247, _5249)), 0.0, 1.0)) - _18167.xyz) * ((_6753 * _6753) * _6750)))) * ((((_6690 * 0.5) * powr(fast::max(0.0, dot(_6675, _19982)), _19981.w)) * (0.5 / fast::max((_6688 * sqrt(((_6670 * _6670) * _6697) + _6691)) + (_6670 * sqrt(((_6688 * _6688) * _6697) + _6691)), 9.9999997473787516355514526367188e-05))) * _6670));
                            break;
                        } while(false);
                    }
                    _19999 = _20000;
                    _19996 = _19997;
                }
                else
                {
                    _19999 = float3(0.0);
                    _19996 = float3(0.0);
                }
                float3 _19995;
                float3 _19998;
                _19998 = _19999;
                _19995 = _19996;
                spvUnsafeArray<uint4, 4> _5469;
                float3 _20938;
                float3 _20939;
                for (int _19986 = 0; _19986 < _3187._m0; _19998 = _20939, _19995 = _20938, _19986++)
                {
                    _5469[0] = _3194._m1[0u];
                    _5469[1] = _3194._m1[1u];
                    _5469[2] = _3194._m1[2u];
                    _5469[3] = _3194._m1[3u];
                    if ((_5469[_19986 >> 7][(_19986 >> 5) & 3] & (1u << uint(_19986 & 31))) != 0u)
                    {
                        float3 _20500;
                        float3 _20501;
                        do
                        {
                            float3 _6822 = _3187._m1[_19986]._m0.xyz - _4064._m0;
                            float _6831 = fast::clamp(1.0 - (length(_6822) / _3187._m1[_19986]._m0.w), 0.0, 1.0);
                            if (_6831 <= 0.0)
                            {
                                _20501 = _19998;
                                _20500 = _19995;
                                break;
                            }
                            float3 _6845 = fast::normalize(_358._m2 * float4(_6822, 0.0)).xyz;
                            bool _6856 = _1079._m13 != 0;
                            float _6860 = dot(_6845, _19982);
                            float _20316;
                            if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _6856)
                            {
                                _20316 = abs(_6860);
                            }
                            else
                            {
                                _20316 = fast::max(0.0, _6860);
                            }
                            if ((_6831 * _20316) <= 0.0)
                            {
                                _20501 = _19998;
                                _20500 = _19995;
                                break;
                            }
                            float3 _6952 = (_3187._m1[_19986]._m1.xyz * _3187._m1[_19986]._m1.w) * _358._m13;
                            float3 _6965 = powr(fast::max(mix(float3(dot(_6952, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6952, float3(_358._m14)) * _6831, float3(0.0)), float3(2.2000000476837158203125));
                            float _20374;
                            do
                            {
                                if (_3187._m1[_19986]._m2.x < 0.0)
                                {
                                    _20374 = 1.0;
                                    break;
                                }
                                float2 _7028 = float2(int2(_2234.get_width(), _2234.get_height()));
                                float2 _7035 = _3187._m1[_19986]._m2 / _7028;
                                float3 _7045 = _4064._m0 - _3187._m1[_19986]._m0.xyz;
                                float _7057 = ((_3187._m1[_19986]._m0.w * 3.0) * (length(_7045) / _3187._m1[_19986]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7079 = (_4064._m0 + ((_4064._m1 * _7057) * (1.0 - fast::max(dot(_4064._m1, fast::normalize(-_7045)), 0.0)))) - _3187._m1[_19986]._m0.xyz;
                                float _7085 = length(_7079) / _3187._m1[_19986]._m0.w;
                                float3 _7216 = abs(_7079);
                                float _7218 = _7216.x;
                                float _7220 = _7216.y;
                                bool _7221 = _7218 >= _7220;
                                bool _7229;
                                if (_7221)
                                {
                                    _7229 = _7218 >= _7216.z;
                                }
                                else
                                {
                                    _7229 = _7221;
                                }
                                int _20319;
                                if (_7229)
                                {
                                    _20319 = (_7079.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7255 = _7220 >= _7218;
                                    bool _7263;
                                    if (_7255)
                                    {
                                        _7263 = _7220 >= _7216.z;
                                    }
                                    else
                                    {
                                        _7263 = _7255;
                                    }
                                    int _20321;
                                    if (_7263)
                                    {
                                        _20321 = (_7079.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _20321 = (_7079.z > 0.0) ? 4 : 5;
                                    }
                                    _20319 = _20321;
                                }
                                float3 _20324;
                                float3 _20329;
                                if (_20319 == 0)
                                {
                                    _20329 = float3(0.0, -1.0, 0.0);
                                    _20324 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _20325;
                                    float3 _20330;
                                    if (_20319 == 1)
                                    {
                                        _20330 = float3(0.0, -1.0, 0.0);
                                        _20325 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _20326;
                                        float3 _20331;
                                        if (_20319 == 2)
                                        {
                                            _20331 = float3(0.0, 0.0, 1.0);
                                            _20326 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7327 = _20319 == 3;
                                            float3 _20327;
                                            if (_7327)
                                            {
                                                _20327 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _20327 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_20319 == 4));
                                            }
                                            _20331 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7327));
                                            _20326 = _20327;
                                        }
                                        _20330 = _20331;
                                        _20325 = _20326;
                                    }
                                    _20329 = _20330;
                                    _20324 = _20325;
                                }
                                float2 _7097 = float2(0.5) / _7028;
                                float2 _7100 = _7035 + _7097;
                                float2 _7106 = (_7035 + float2(0.03125)) - _7097;
                                float _7113 = _6831 * fast::clamp(1.0 - (_4074 * 0.00048828125), 0.0, 1.0);
                                int _20334;
                                if (_7113 > 0.300000011920928955078125)
                                {
                                    _20334 = 1;
                                }
                                else
                                {
                                    _20334 = (_7113 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7126 = max(1, (_358._m18 / _20334));
                                float _20336;
                                _20336 = 0.0;
                                float _7200;
                                for (int _20335 = 0; _20335 < _7126; _20336 = _7200, _20335++)
                                {
                                    float3 _7172 = _7079 + (((_20324 * ((_5133 * _2501[_20335].x) - (_5131 * _2501[_20335].y))) - (_20329 * ((_5131 * _2501[_20335].x) + (_5133 * _2501[_20335].y)))) * _7057);
                                    float3 _7344 = abs(_7172);
                                    float _7346 = _7344.x;
                                    float _7348 = _7344.y;
                                    bool _7349 = _7346 >= _7348;
                                    bool _7357;
                                    if (_7349)
                                    {
                                        _7357 = _7346 >= _7344.z;
                                    }
                                    else
                                    {
                                        _7357 = _7349;
                                    }
                                    float _20337;
                                    float _20342;
                                    float _20347;
                                    int _20352;
                                    if (_7357)
                                    {
                                        bool _7363 = _7172.x > 0.0;
                                        float _20338;
                                        if (_7363)
                                        {
                                            _20338 = -_7172.z;
                                        }
                                        else
                                        {
                                            _20338 = _7172.z;
                                        }
                                        _20352 = _7363 ? 0 : 1;
                                        _20347 = _7346;
                                        _20342 = -_7172.y;
                                        _20337 = _20338;
                                    }
                                    else
                                    {
                                        bool _7383 = _7348 >= _7346;
                                        bool _7391;
                                        if (_7383)
                                        {
                                            _7391 = _7348 >= _7344.z;
                                        }
                                        else
                                        {
                                            _7391 = _7383;
                                        }
                                        float _20339;
                                        float _20344;
                                        float _20349;
                                        int _20354;
                                        if (_7391)
                                        {
                                            bool _7397 = _7172.y > 0.0;
                                            float _20345;
                                            if (_7397)
                                            {
                                                _20345 = _7172.z;
                                            }
                                            else
                                            {
                                                _20345 = -_7172.z;
                                            }
                                            _20354 = _7397 ? 2 : 3;
                                            _20349 = _7348;
                                            _20344 = _20345;
                                            _20339 = _7172.x;
                                        }
                                        else
                                        {
                                            bool _7415 = _7172.z > 0.0;
                                            float _20341;
                                            if (_7415)
                                            {
                                                _20341 = _7172.x;
                                            }
                                            else
                                            {
                                                _20341 = -_7172.x;
                                            }
                                            _20354 = _7415 ? 4 : 5;
                                            _20349 = _7344.z;
                                            _20344 = -_7172.y;
                                            _20339 = _20341;
                                        }
                                        _20352 = _20354;
                                        _20347 = _20349;
                                        _20342 = _20344;
                                        _20337 = _20339;
                                    }
                                    float2 _7440 = (float2(_20337, _20342) / float2(2.0 * _20347)) + float2(0.5);
                                    _7440.y = 1.0 - _7440.y;
                                    float3 _7196 = float3(fast::clamp(_7035 + (_7440 * float2(0.03125)), _7100, _7106), _7085);
                                    float _20357;
                                    do
                                    {
                                        if (_20352 == 0)
                                        {
                                            _20357 = _2234.sample_compare(_2234Smplr, _7196.xy, _7085);
                                            break;
                                        }
                                        else
                                        {
                                            if (_20352 == 1)
                                            {
                                                _20357 = _2245.sample_compare(_2245Smplr, _7196.xy, _7085);
                                                break;
                                            }
                                            else
                                            {
                                                if (_20352 == 2)
                                                {
                                                    _20357 = _2256.sample_compare(_2256Smplr, _7196.xy, _7085);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_20352 == 3)
                                                    {
                                                        _20357 = _2267.sample_compare(_2267Smplr, _7196.xy, _7085);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_20352 == 4)
                                                        {
                                                            _20357 = _2278.sample_compare(_2278Smplr, _7196.xy, _7085);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _20357 = _2285.sample_compare(_2285Smplr, _7196.xy, _7085);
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
                                    _7200 = _20336 + _20357;
                                }
                                _20374 = _20336 / float(_7126);
                                break;
                            } while(false);
                            if (_20374 <= 0.0)
                            {
                                _20501 = _19998;
                                _20500 = _19995;
                                break;
                            }
                            bool _6893 = !_6856;
                            bool _6899;
                            if (_6893)
                            {
                                _6899 = _358._m19 != 0;
                            }
                            else
                            {
                                _6899 = _6893;
                            }
                            float _20487;
                            if (_6899)
                            {
                                float _20454;
                                do
                                {
                                    float3 _7534 = fast::normalize(float3(dot(_6845, _4064._m4), dot(_6845, _4064._m5), dot(_6845, _4064._m3)));
                                    float2 _7547 = ((_7534.xy / float2(fast::max(_7534.z, 0.100000001490116119384765625))) * _4740) * _4740;
                                    float _7553 = length(_7547) / exp2(_4081.y);
                                    float _7655 = fast::clamp((_7553 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7655 <= 0.0)
                                    {
                                        _20454 = 1.0;
                                        break;
                                    }
                                    float3 _7662 = float3(_18832, 1.0);
                                    float4 _7664 = _1055.sample(_1055Smplr, _7662.xy, uint(rint(_7662.z)), level(_4081.y));
                                    float _7665 = _7664.w;
                                    float _7566 = 1.0 - _7665;
                                    float _7569 = _7655 * _7566;
                                    float _7586 = fast::clamp(ceil(((_7553 * _7569) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                    float3 _7603 = float3((_7547 * _7569) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _7566) / float3(_7586);
                                    float _20449;
                                    float3 _20452;
                                    _20452 = float3(_18832, _7665);
                                    _20449 = 0.0;
                                    int _20448 = 0;
                                    for (;;)
                                    {
                                        bool _7615 = _20448 < int(_7586);
                                        bool _7621;
                                        if (_7615)
                                        {
                                            _7621 = (_20449 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7621 = _7615;
                                        }
                                        if (_7621)
                                        {
                                            float3 _7625 = _20452 + _7603;
                                            float3 _7672 = float3(_7625.xy, 1.0);
                                            _20452 = _7625;
                                            _20449 = fast::max(_20449, _1055.sample(_1055Smplr, _7672.xy, uint(rint(_7672.z)), level(_4081.y)).w - _7625.z);
                                            _20448++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _20454 = fast::clamp(1.0 - (_20449 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6906 = _20374 * _20454;
                                if (_6906 <= 0.0)
                                {
                                    _20501 = _19998;
                                    _20500 = _19995;
                                    break;
                                }
                                _20487 = _6906;
                            }
                            else
                            {
                                _20487 = _20374;
                            }
                            float _7694 = fast::max(0.0, _6860);
                            float3 _7699 = fast::normalize(_6845 + _4069);
                            float _7712 = fast::max(0.0, dot(_4069, _19982));
                            float _7714 = _19981.w + 2.0;
                            float _7715 = 2.0 / _7714;
                            float _7721 = 1.0 - _7715;
                            float _7774 = 1.0 - fast::clamp(fast::max(0.0, dot(_7699, _4069)), 0.0, 1.0);
                            float _7777 = _7774 * _7774;
                            _20501 = _19998 + ((_6965 * _20316) * _20487);
                            _20500 = _19995 + (((_6965 * _20487) * (_18167.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5245, fast::max(_5247, _5249)), 0.0, 1.0)) - _18167.xyz) * ((_7777 * _7777) * _7774)))) * ((((_7714 * 0.5) * powr(fast::max(0.0, dot(_7699, _19982)), _19981.w)) * (0.5 / fast::max((_7712 * sqrt(((_7694 * _7694) * _7721) + _7715)) + (_7694 * sqrt(((_7712 * _7712) * _7721) + _7715)), 9.9999997473787516355514526367188e-05))) * _7694));
                            break;
                        } while(false);
                        _20939 = _20501;
                        _20938 = _20500;
                    }
                    else
                    {
                        _20939 = _19998;
                        _20938 = _19995;
                    }
                }
                float3 _20049;
                do
                {
                    float4 _7893 = _1482.sample(_1482Smplr, _4064._m7);
                    float3 _7901 = ((_7893.xyz * 2.0) - float3(1.0)) * _358._m15;
                    float _7819 = length(_7901);
                    if (_7819 == 0.0)
                    {
                        _20049 = _19998;
                        break;
                    }
                    float _7845 = _7819 * ((dot(_4064._m3, fast::normalize(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz) * _7901)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7845 == 0.0)
                    {
                        _20049 = _19998;
                        break;
                    }
                    float3 _7861 = (_4064._m0 * 0.0500000007450580596923828125) + float3(float(_358._m11) * 0.0005000000237487256526947021484375);
                    float3 _7916 = floor(_7861);
                    float3 _7919 = _7861 - _7916;
                    float3 _7927 = (_7919 * _7919) * (float3(3.0) - (_7919 * 2.0));
                    float3 _8001 = fract(_7916 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8010 = _8001 + float3(dot(_8001, _8001.yxz + float3(19.1900005340576171875)));
                    float _8012 = _8010.x;
                    float _8014 = _8010.y;
                    float _8017 = _8010.z;
                    float3 _8044 = fract((_7916 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8053 = _8044 + float3(dot(_8044, _8044.yxz + float3(19.1900005340576171875)));
                    float _8055 = _8053.x;
                    float _8057 = _8053.y;
                    float _8060 = _8053.z;
                    float _7941 = _7927.x;
                    float3 _8087 = fract((_7916 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8096 = _8087 + float3(dot(_8087, _8087.yxz + float3(19.1900005340576171875)));
                    float _8098 = _8096.x;
                    float _8100 = _8096.y;
                    float _8103 = _8096.z;
                    float3 _8130 = fract((_7916 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8139 = _8130 + float3(dot(_8130, _8130.yxz + float3(19.1900005340576171875)));
                    float _8141 = _8139.x;
                    float _8143 = _8139.y;
                    float _8146 = _8139.z;
                    float _7959 = _7927.z;
                    float3 _8173 = fract((_7916 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8182 = _8173 + float3(dot(_8173, _8173.yxz + float3(19.1900005340576171875)));
                    float _8184 = _8182.x;
                    float _8186 = _8182.y;
                    float _8189 = _8182.z;
                    float3 _8216 = fract((_7916 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8225 = _8216 + float3(dot(_8216, _8216.yxz + float3(19.1900005340576171875)));
                    float _8227 = _8225.x;
                    float _8229 = _8225.y;
                    float _8232 = _8225.z;
                    float3 _8259 = fract((_7916 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8268 = _8259 + float3(dot(_8259, _8259.yxz + float3(19.1900005340576171875)));
                    float _8270 = _8268.x;
                    float _8272 = _8268.y;
                    float _8275 = _8268.z;
                    float3 _8302 = fract((_7916 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8311 = _8302 + float3(dot(_8302, _8302.yxz + float3(19.1900005340576171875)));
                    float _8313 = _8311.x;
                    float _8315 = _8311.y;
                    float _8318 = _8311.z;
                    float _7996 = mix(mix(mix(dot(_7919, float3(-1.0) + (fract(float3((_8012 + _8014) * _8017, (_8012 + _8017) * _8014, (_8014 + _8017) * _8012)) * 2.0)), dot(_7919 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_8055 + _8057) * _8060, (_8055 + _8060) * _8057, (_8057 + _8060) * _8055)) * 2.0)), _7941), mix(dot(_7919 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8098 + _8100) * _8103, (_8098 + _8103) * _8100, (_8100 + _8103) * _8098)) * 2.0)), dot(_7919 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_8141 + _8143) * _8146, (_8141 + _8146) * _8143, (_8143 + _8146) * _8141)) * 2.0)), _7941), _7959), mix(mix(dot(_7919 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8184 + _8186) * _8189, (_8184 + _8189) * _8186, (_8186 + _8189) * _8184)) * 2.0)), dot(_7919 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_8227 + _8229) * _8232, (_8227 + _8232) * _8229, (_8229 + _8232) * _8227)) * 2.0)), _7941), mix(dot(_7919 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_8270 + _8272) * _8275, (_8270 + _8275) * _8272, (_8272 + _8275) * _8270)) * 2.0)), dot(_7919 - float3(1.0), float3(-1.0) + (fract(float3((_8313 + _8315) * _8318, (_8313 + _8318) * _8315, (_8315 + _8318) * _8313)) * 2.0)), _7941), _7959), _7927.y);
                    _20049 = _19998 + fast::max(float3(0.0), ((_5626 + _19998) * _7845) * fast::clamp(powr(1.019999980926513671875 - abs(_7996), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8368 = (_1079._m7 & 112) != int(0u);
                bool _8372 = (_1079._m7 & 8) != int(0u);
                bool _8375 = _1079._m13 != 0;
                float _8513 = 1.0 - fast::clamp(_5117 * 0.001953125, 0.0, 1.0);
                float3 _20051;
                float3 _20052;
                _20052 = _20049;
                _20051 = _19995;
                float3 _20952;
                float3 _20953;
                float _21108;
                float _20190;
                for (int _20050 = 0; _20050 < _358._m27; _20190 = _21108, _20052 = _20953, _20051 = _20952, _20050++)
                {
                    float3 _8397 = fast::normalize(_358._m2 * float4(_358._m29[_20050]._m0.xyz, 0.0)).xyz;
                    float _8401 = dot(_8397, _19982);
                    float _20158;
                    if ((_8368 || _8372) || _8375)
                    {
                        _20158 = abs(_8401);
                    }
                    else
                    {
                        _20158 = fast::max(0.0, _8401);
                    }
                    if (_20158 <= 0.0)
                    {
                        _21108 = _20190;
                        _20953 = _20052;
                        _20952 = _20051;
                        continue;
                    }
                    float _20208;
                    if (_358._m29[_20050]._m5 > 0.0)
                    {
                        float _8557 = mix(1.0, _1676.sample(_1676Smplr, (((_4064._m0.xy + (_358._m41.xy * (_358._m41.z - _4064._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_20050]._m5 * fast::clamp(1.0 - ((_4064._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                        if (_8557 <= 0.0)
                        {
                            _21108 = _20190;
                            _20953 = _20052;
                            _20952 = _20051;
                            continue;
                        }
                        _20208 = _8557;
                    }
                    else
                    {
                        _20208 = 1.0;
                    }
                    float _20185;
                    do
                    {
                        if (_358._m29[_20050]._m3 == 0)
                        {
                            _20185 = 1.0;
                            break;
                        }
                        float2 _8609 = float2(1.0) / float2(int3(_1792.get_width(), _1792.get_height(), _1792.get_array_size()).xy);
                        bool _20177;
                        float _20186;
                        int _20161 = 0;
                        for (;;)
                        {
                            if (_20161 < _358._m29[_20050]._m3)
                            {
                                int _8692 = _20161 / 4;
                                int _8694 = spvSMod(_20161, 4);
                                float4 _8710 = _358._m29[_20050]._m7[_20161] * float4(_4064._m0 + (_5571 * _358._m29[_20050]._m2[_8692][_8694]), 1.0);
                                float _8713 = _8710.x * 0.5;
                                float _8714 = _8713 + 0.5;
                                float _8717 = _8710.y * 0.5;
                                float _8718 = 0.5 - _8717;
                                float _8720 = _8710.z;
                                float3 _8721 = float3(_8714, _8718, _8720);
                                float _8737 = _8609.x * 2.0;
                                float _8738 = fast::min(fast::min(_8714, _8718), fast::min(0.5 - _8713, _8717 + 0.5)) - _8737;
                                if ((isunordered(_8738, 0.0) || _8738 < 0.0))
                                {
                                    _20161++;
                                    continue;
                                }
                                float _8786 = float(_358._m29[_20050]._m4 + _20161);
                                int _20162;
                                float _20163;
                                _20163 = 0.0;
                                _20162 = -1;
                                float _20184;
                                for (; _20162 <= 1; _20163 = _20184, _20162++)
                                {
                                    _20184 = _20163;
                                    for (int _20182 = -1; _20182 <= 1; )
                                    {
                                        float4 _8813 = float4(_8721.xy + (float2(float(_20162), float(_20182)) * _8609), _8786, _8720);
                                        _20184 += _1792.sample_compare(_1792Smplr, _8813.xy, uint(rint(_8813.z)), _8720);
                                        _20182++;
                                        continue;
                                    }
                                }
                                float _8827 = _20163 * 0.111111111938953399658203125;
                                int _8758 = _20161 + 1;
                                bool _8764 = _358._m29[_20050]._m6 > 0.0;
                                float _20164;
                                if ((_8758 == _358._m29[_20050]._m3) && _8764)
                                {
                                    _20164 = mix(1.0, _8827, fast::clamp(_8738 / _358._m29[_20050]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _20164 = _8827;
                                }
                                float _8634 = _8738 * 10.0;
                                bool _8636 = _8634 < 1.0;
                                bool _8643;
                                if (_8636)
                                {
                                    _8643 = _8758 < _358._m29[_20050]._m3;
                                }
                                else
                                {
                                    _8643 = _8636;
                                }
                                float _20174;
                                if (_8643)
                                {
                                    float4 _8852 = _358._m29[_20050]._m7[_8758] * float4(_4064._m0 + (_5571 * _358._m29[_20050]._m2[_8758 / 4][spvSMod(_8758, 4)]), 1.0);
                                    float _8855 = _8852.x * 0.5;
                                    float _8856 = _8855 + 0.5;
                                    float _8859 = _8852.y * 0.5;
                                    float _8860 = 0.5 - _8859;
                                    float _8862 = _8852.z;
                                    float3 _8863 = float3(_8856, _8860, _8862);
                                    float _8880 = fast::min(fast::min(_8856, _8860), fast::min(0.5 - _8855, _8859 + 0.5)) - _8737;
                                    float _20175;
                                    if (_8880 >= 0.0)
                                    {
                                        float _8928 = float(_358._m29[_20050]._m4 + _8758);
                                        int _20169;
                                        float _20170;
                                        _20170 = 0.0;
                                        _20169 = -1;
                                        float _20181;
                                        for (; _20169 <= 1; _20170 = _20181, _20169++)
                                        {
                                            _20181 = _20170;
                                            for (int _20179 = -1; _20179 <= 1; )
                                            {
                                                float4 _8955 = float4(_8863.xy + (float2(float(_20169), float(_20179)) * _8609), _8928, _8862);
                                                _20181 += _1792.sample_compare(_1792Smplr, _8955.xy, uint(rint(_8955.z)), _8862);
                                                _20179++;
                                                continue;
                                            }
                                        }
                                        float _8969 = _20170 * 0.111111111938953399658203125;
                                        float _20171;
                                        if (((_20161 + 2) == _358._m29[_20050]._m3) && _8764)
                                        {
                                            _20171 = mix(1.0, _8969, fast::clamp(_8880 / _358._m29[_20050]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _20171 = _8969;
                                        }
                                        _20175 = mix(_20171, _20164, _8634);
                                    }
                                    else
                                    {
                                        float _20176;
                                        if (_8764)
                                        {
                                            _20176 = mix(1.0, _20164, _8634);
                                        }
                                        else
                                        {
                                            _20176 = _20164;
                                        }
                                        _20175 = _20176;
                                    }
                                    _20174 = _20175;
                                }
                                else
                                {
                                    _20174 = _20164;
                                }
                                _20186 = _20174;
                                _20177 = true;
                                break;
                            }
                            else
                            {
                                _20186 = _20190;
                                _20177 = false;
                                break;
                            }
                        }
                        if (_20177)
                        {
                            _20185 = _20186;
                            break;
                        }
                        _20185 = 1.0;
                        break;
                    } while(false);
                    float _8443 = _20208 * _20185;
                    if (_8443 <= 0.0)
                    {
                        _21108 = _20185;
                        _20953 = _20052;
                        _20952 = _20051;
                        continue;
                    }
                    bool _8449 = !_8375;
                    bool _8455;
                    if (_8449)
                    {
                        _8455 = _358._m19 != 0;
                    }
                    else
                    {
                        _8455 = _8449;
                    }
                    bool _8461;
                    if (_8455)
                    {
                        _8461 = _4740 != 0.0;
                    }
                    else
                    {
                        _8461 = _8455;
                    }
                    float _20306;
                    if (_8461 && (_8513 > 0.0))
                    {
                        float _20261;
                        do
                        {
                            float3 _9007 = fast::normalize(float3(dot(_8397, _4064._m4), dot(_8397, _4064._m5), dot(_8397, _4064._m3)));
                            float2 _9020 = ((_9007.xy / float2(fast::max(_9007.z, 0.100000001490116119384765625))) * _4740) * _4740;
                            float _9026 = length(_9020) / exp2(_4081.y);
                            float _9128 = fast::clamp((_9026 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_9128 <= 0.0)
                            {
                                _20261 = 1.0;
                                break;
                            }
                            float3 _9135 = float3(_18832, 1.0);
                            float4 _9137 = _1055.sample(_1055Smplr, _9135.xy, uint(rint(_9135.z)), level(_4081.y));
                            float _9138 = _9137.w;
                            float _9039 = 1.0 - _9138;
                            float _9042 = _9128 * _9039;
                            float _9059 = fast::clamp(ceil(((_9026 * _9042) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                            float3 _9076 = float3((_9020 * _9042) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _9039) / float3(_9059);
                            float _20256;
                            float3 _20259;
                            _20259 = float3(_18832, _9138);
                            _20256 = 0.0;
                            int _20255 = 0;
                            for (;;)
                            {
                                bool _9088 = _20255 < int(_9059);
                                bool _9094;
                                if (_9088)
                                {
                                    _9094 = (_20256 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _9094 = _9088;
                                }
                                if (_9094)
                                {
                                    float3 _9098 = _20259 + _9076;
                                    float3 _9145 = float3(_9098.xy, 1.0);
                                    _20259 = _9098;
                                    _20256 = fast::max(_20256, _1055.sample(_1055Smplr, _9145.xy, uint(rint(_9145.z)), level(_4081.y)).w - _9098.z);
                                    _20255++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _20261 = fast::clamp(1.0 - (_20256 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8473 = _8443 * mix(1.0, _20261, _8513);
                        if (_8473 <= 0.0)
                        {
                            _21108 = _20185;
                            _20953 = _20052;
                            _20952 = _20051;
                            continue;
                        }
                        _20306 = _8473;
                    }
                    else
                    {
                        _20306 = _8443;
                    }
                    float3 _9168 = (_358._m29[_20050]._m1.xyz * _358._m29[_20050]._m1.w) * _358._m13;
                    float3 _9181 = powr(fast::max(mix(float3(dot(_9168, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9168, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _9200 = fast::max(0.0, _8401);
                    float3 _9205 = fast::normalize(_8397 + _4069);
                    float _9218 = fast::max(0.0, dot(_4069, _19982));
                    float _9220 = _19981.w + 2.0;
                    float _9221 = 2.0 / _9220;
                    float _9227 = 1.0 - _9221;
                    float _9280 = 1.0 - fast::clamp(fast::max(0.0, dot(_9205, _4069)), 0.0, 1.0);
                    float _9283 = _9280 * _9280;
                    _21108 = _20185;
                    _20953 = _20052 + ((_9181 * _20158) * _20306);
                    _20952 = _20051 + (((_9181 * _20306) * (_18167.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_5245, fast::max(_5247, _5249)), 0.0, 1.0)) - _18167.xyz) * ((_9283 * _9283) * _9280)))) * ((((_9220 * 0.5) * powr(fast::max(0.0, dot(_9205, _19982)), _19981.w)) * (0.5 / fast::max((_9218 * sqrt(((_9200 * _9200) * _9227) + _9221)) + (_9200 * sqrt(((_9218 * _9218) * _9227) + _9221)), 9.9999997473787516355514526367188e-05))) * _9200));
                }
                _20078 = _19982;
                _20074 = _18167;
                _20059 = _20051;
                _20054 = _20052;
                _20053 = _5626;
            }
            else
            {
                _20078 = _18784;
                _20074 = _18794;
                _20059 = float3(0.0);
                _20054 = float3(0.0);
                _20053 = float3(0.0);
            }
            float3 _20068;
            float3 _20069;
            float3 _20070;
            if (_5119 > 0.0)
            {
                float3 _5157 = float3(_5119);
                bool _9331;
                if (_4003)
                {
                    _9331 = (_1079._m7 & 120) == 0;
                }
                else
                {
                    _9331 = _4003;
                }
                float3 _9334 = fast::normalize(_4064._m1);
                float3 _20056;
                _20056 = float3(0.0);
                float3 _20954;
                for (int _20055 = 0; _20055 < _358._m27; _20056 = _20954, _20055++)
                {
                    float _9347 = dot(_358._m29[_20055]._m0.xyz, _9334);
                    float _20136;
                    if (_9331)
                    {
                        _20136 = fast::max(0.0, _9347);
                    }
                    else
                    {
                        _20136 = abs(_9347);
                    }
                    if (_20136 <= 0.0)
                    {
                        _20954 = _20056;
                        continue;
                    }
                    float _20138;
                    if (_358._m29[_20055]._m5 > 0.0)
                    {
                        _20138 = mix(1.0, _1676.sample(_1676Smplr, (((_4064._m0.xy + (_358._m41.xy * (_358._m41.z - _4064._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_20055]._m5 * fast::clamp(1.0 - ((_4064._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _20138 = 1.0;
                    }
                    float _20151;
                    if (_20138 > 0.0)
                    {
                        float _20141;
                        do
                        {
                            int _9463 = _358._m29[_20055]._m3 - 1;
                            if (_9463 < 0)
                            {
                                _20141 = 1.0;
                                break;
                            }
                            float4 _9544 = _358._m29[_20055]._m7[_9463] * float4(_4064._m0 + (_9334 * _358._m29[_20055]._m2[_9463 / 4][spvSMod(_9463, 4)]), 1.0);
                            float _9547 = _9544.x * 0.5;
                            float _9548 = _9547 + 0.5;
                            float _9551 = _9544.y * 0.5;
                            float _9552 = 0.5 - _9551;
                            float _9554 = _9544.z;
                            float _9572 = fast::min(fast::min(_9548, _9552), fast::min(0.5 - _9547, _9551 + 0.5)) - ((float2(1.0) / float2(int3(_1792.get_width(), _1792.get_height(), _1792.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9572, 0.0) || _9572 < 0.0))
                            {
                                _20141 = 1.0;
                                break;
                            }
                            float4 _9499 = float4(_9548, _9552, float(_358._m29[_20055]._m4 + _9463), _9554);
                            float _9501 = _1792.sample_compare(_1792Smplr, _9499.xy, uint(rint(_9499.z)), _9554);
                            float _20140;
                            if (_358._m29[_20055]._m6 > 0.0)
                            {
                                _20140 = mix(1.0, _9501, fast::clamp(_9572 / _358._m29[_20055]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _20140 = _9501;
                            }
                            _20141 = _20140;
                            break;
                        } while(false);
                        _20151 = _20138 * _20141;
                    }
                    else
                    {
                        _20151 = _20138;
                    }
                    float3 _9594 = (_358._m29[_20055]._m1.xyz * _358._m29[_20055]._m1.w) * _358._m13;
                    _20954 = _20056 + ((powr(fast::max(mix(float3(dot(_9594, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9594, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _20136) * _20151);
                }
                _20070 = mix(_20053, _4064._m9, _5157);
                _20069 = mix(_20054, _4064._m10 + _20056, _5157);
                _20068 = _20059 * (1.0 - _5119);
            }
            else
            {
                _20070 = _20053;
                _20069 = _20054;
                _20068 = _20059;
            }
            float4 _4154 = out.m_3998;
            float3 _9628 = powr(fast::max((powr(fast::max(_4154.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_20070 + _20069)) + _20068, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3998.x = _9628.x;
            out.m_3998.y = _9628.y;
            out.m_3998.z = _9628.z;
            if ((_1079._m7 & 65536) != int(0u))
            {
                float4 _9633 = _1497.sample(_1497Smplr, _4064._m7);
                float4 _9639 = _1497.sample(_1497Smplr, _4064._m7);
                float3 _20121;
                do
                {
                    float _9668 = 1.0 - _5119;
                    if (_9668 <= 0.0)
                    {
                        _20121 = out.m_3998.xyz;
                        break;
                    }
                    float3 _9679 = float3(_18832, 2.0);
                    float4 _9680 = _1055.sample(_1055Smplr, _9679.xy, uint(rint(_9679.z)));
                    float3x3 _9692 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz));
                    float3 _9699 = _9692 * reflect(-_4069, _20078);
                    float _9767 = _9699.z;
                    float _9793 = fast::max(dot(_9699, _358._m31.xyz), 0.0);
                    float _9797 = 1.0 - abs(_9767);
                    float _20118;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _20118 = 0.0;
                            break;
                        }
                        float3 _9852 = fast::normalize(_9699);
                        float _9854 = _9852.z;
                        float _20117;
                        if (_9854 > 0.0)
                        {
                            float3 _9918 = -(_9692 * _358._m2[3].xyz);
                            float _9858 = _9918.z;
                            _20117 = fast::clamp((fast::max(_358._m35 - _9858, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_9858, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_9854 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _20117 = 1.0;
                        }
                        _20118 = ((_358._m6.w * _358._m34) * (1.0 - smoothstep(0.0, _358._m7.z, _9854))) * mix(_20117, 1.0, _358._m36);
                        break;
                    } while(false);
                    float3 _20120;
                    _20120 = float3(0.0);
                    for (int _20119 = 0; _20119 < _358._m27; )
                    {
                        float3 _9982 = (_358._m29[_20119]._m1.xyz * _358._m29[_20119]._m1.w) * _358._m13;
                        _20120 += (powr(fast::max(mix(float3(dot(_9982, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9982, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_358._m29[_20119]._m0.z, 0.0));
                        _20119++;
                        continue;
                    }
                    float3 _9716 = mix(_20120 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_950.sample(_950Smplr, float3(-_9699.x, _9699.y, _9767), level(fast::clamp(7.0 - log2(_20074.w + 1.0), 0.0, 6.0))).xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_9793 * _9793) * _9793) * _9793) * _9797) * _9797) + (0.5 * powr(_9793, 64.0)))), _358._m6.xyz, float3(fast::max(_20118, _358._m6.w * _358._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9767)));
                    float _10003 = 1.0 - fast::clamp(dot(_20078, _4069), 0.0, 1.0);
                    float _10006 = _10003 * _10003;
                    _20121 = powr(fast::max(powr(fast::max(out.m_3998.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((((_20074.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_20074.x, fast::max(_20074.y, _20074.z)), 0.0, 1.0)) - _20074.xyz) * ((_10006 * _10006) * _10003))) * mix(float3(dot(_9716, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9716, float3(0.1500000059604644775390625))) * powr(_9680.w, 4.0)) * _9639.y) * (1.0 - (_9633.x * _358._m16))) * _9668), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3998.x = _20121.x;
                out.m_3998.y = _20121.y;
                out.m_3998.z = _20121.z;
            }
            float _10047 = _358._m6.w * _358._m34;
            float3 _10121 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz)) * _358._m2[3].xyz;
            float3 _10122 = -_10121;
            float _10074 = _10122.z;
            float _10078 = fast::min(_10074, _4064._m0.z);
            float _10082 = fast::max(_10074, _4064._m0.z);
            float _10085 = _10082 - _10078;
            float _20127;
            if (_10085 > 1.0)
            {
                _20127 = ((fast::min(_10082, _358._m35) - fast::min(_10078, _358._m35)) + (_358._m37 * (exp((-fast::max(fast::max(_10078, _358._m35) - _358._m35, 0.0)) / _358._m37) - exp((-fast::max(fast::max(_10082, _358._m35) - _358._m35, 0.0)) / _358._m37)))) / _10085;
            }
            else
            {
                _20127 = exp((-fast::max((0.5 * (_10078 + _10082)) - _358._m35, 0.0)) / _358._m37);
            }
            float4 _4204 = out.m_3998;
            float3 _4211 = mix(_4204.xyz, _358._m6.xyz, float3(_10047 * smoothstep(_358._m7.x, fast::max(_358._m7.y, _358._m7.x + 1.0), _4074 * mix(_20127, 1.0, _358._m36))));
            out.m_3998.x = _4211.x;
            out.m_3998.y = _4211.y;
            out.m_3998.z = _4211.z;
            float _20132;
            do
            {
                if (_358._m6.w <= 0.0)
                {
                    _20132 = 0.0;
                    break;
                }
                float _20128;
                do
                {
                    if (_358._m28.y <= 0.0)
                    {
                        _20128 = 0.0;
                        break;
                    }
                    _20128 = smoothstep(_358._m28.x, fast::max(_358._m28.y, _358._m28.x + 1.0), distance(_10122, _4064._m0));
                    break;
                } while(false);
                float _20131;
                do
                {
                    if (_358._m7.w <= 0.0)
                    {
                        _20131 = 0.0;
                        break;
                    }
                    float _20130;
                    _20130 = 0.0;
                    for (int _20129 = 0; _20129 < 16; )
                    {
                        float2 _10289 = mix(_10122.xy, _4064._m0.xy, float2((float(_20129) + 0.5) * 0.0625));
                        float2 _10300 = fast::min(_10289 - _358._m8.xy, _358._m8.zw - _10289);
                        _20130 += (1.0 - smoothstep(0.0, _358._m7.w, fast::min(_10300.x, _10300.y)));
                        _20129++;
                        continue;
                    }
                    _20131 = 1.0 - exp(-(((_20130 * 0.375) * distance(_10122.xy, _4064._m0.xy)) / _358._m7.w));
                    break;
                } while(false);
                _20132 = _358._m6.w * fast::max(_20128, _20131);
                break;
            } while(false);
            if (_20132 > 0.0)
            {
                float4 _4227 = out.m_3998;
                float3 _10340 = fast::normalize(_4064._m0 + _10121);
                float4 _10374 = _950.sample(_950Smplr, float3(-_10340.x, _10340.yz));
                float _10397 = fast::max(dot(_10340, _358._m31.xyz), 0.0);
                float _10401 = 1.0 - abs(_10340.z);
                float _20134;
                do
                {
                    if (_358._m7.z <= 0.0)
                    {
                        _20134 = 0.0;
                        break;
                    }
                    float3 _10456 = fast::normalize(_10340);
                    float _10458 = _10456.z;
                    float _20133;
                    if (_10458 > 0.0)
                    {
                        _20133 = fast::clamp((fast::max(_358._m35 - _10074, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_10074, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_10458 * _358._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _20133 = 1.0;
                    }
                    _20134 = (_10047 * (1.0 - smoothstep(0.0, _358._m7.z, _10458))) * mix(_20133, 1.0, _358._m36);
                    break;
                } while(false);
                float3 _4235 = mix(_4227.xyz, mix((_10374.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_10397 * _10397) * _10397) * _10397) * _10401) * _10401) + (0.5 * powr(_10397, 64.0)))), _358._m6.xyz, float3(fast::max(_20134, _358._m6.w * _358._m30.w))), float3(_20132));
                out.m_3998.x = _4235.x;
                out.m_3998.y = _4235.y;
                out.m_3998.z = _4235.z;
            }
        }
        else
        {
            bool _4248 = (_1079._m13 & 6291456) != 0;
            bool _4254;
            if (_4248)
            {
                _4254 = _3194._m2 >= 0;
            }
            else
            {
                _4254 = _4248;
            }
            bool _4262;
            if (_4254)
            {
                _4262 = _3194._m3 != 0;
            }
            else
            {
                _4262 = _4254;
            }
            float2 _18835;
            if (_4254)
            {
                _18835 = gl_FragCoord.xy / float2(_358._m0.zw);
            }
            else
            {
                _18835 = _18832;
            }
            float2 _18842;
            if (_4262)
            {
                float2 _18439 = _18835;
                _18439.x = 1.0 - _18835.x;
                _18842 = _18439;
            }
            else
            {
                _18842 = _18835;
            }
            bool _4294;
            if (_4254)
            {
                _4294 = (_1079._m13 & 16384) == 16384;
            }
            else
            {
                _4294 = _4254;
            }
            float2 _18843;
            if (_4294)
            {
                float3 _4300 = fast::normalize(_4064._m3);
                float3 _10543 = float3(_18832, 1.0);
                float4 _10544 = _1055.sample(_1055Smplr, _10543.xy, uint(rint(_10543.z)));
                float2 _4332 = (fast::normalize(float3x3(_4064._m4, _4064._m5, _4300) * (((_10544.xyz * 2.0) - float3(1.0)) * float3(_1079._m9, _1079._m9, 1.0))) - _4300).xy * _1079._m22;
                float _4335 = -_4332.y;
                float2 _18442 = _4332;
                _18442.y = _4335;
                float2 _18839;
                if (_4262)
                {
                    _18839 = float2(-_4332.x, _4335);
                }
                else
                {
                    _18839 = _18442;
                }
                _18843 = _18842 + _18839;
            }
            else
            {
                _18843 = _18842;
            }
            float2 _18848;
            if ((_1079._m13 & 32768) == 32768)
            {
                float4 _4378 = _4365.sample(_4365Smplr, (select(_18843, _4064._m6, bool2(_4254)) + float2((float(_358._m11) * _1079._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4384 = (_4378.xy - float2(0.5)) * _1079._m6.y;
                float2 _18849;
                if (_4254)
                {
                    float2 _4391 = dfdx(_4064._m6);
                    float2 _4395 = dfdy(_4064._m6);
                    float _4398 = _4391.x;
                    float _4400 = _4395.y;
                    float _4403 = _4395.x;
                    float _4405 = _4391.y;
                    float _4407 = (_4398 * _4400) - (_4403 * _4405);
                    float2 _18850;
                    if (abs(_4407) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4418 = _4384.x;
                        float _4423 = _4384.y;
                        float2 _4440 = float2((_4400 * _4418) - (_4403 * _4423), (_4398 * _4423) - (_4405 * _4418)) / float2(_4407);
                        float2 _18846;
                        if (_4262)
                        {
                            float2 _18460 = _4440;
                            _18460.x = -_4440.x;
                            _18846 = _18460;
                        }
                        else
                        {
                            _18846 = _4440;
                        }
                        _18850 = _18843 + (_18846 / float2(_358._m0.zw));
                    }
                    else
                    {
                        _18850 = _18843;
                    }
                    _18849 = _18850;
                }
                else
                {
                    _18849 = _18843 + _4384;
                }
                _18848 = _18849;
            }
            else
            {
                _18848 = _18843;
            }
            float4 _18854;
            if (_4254)
            {
                float3 _4470 = float3(_18848, float(_3194._m2));
                _18854 = float4(_4045.sample(_4045Smplr, _4470.xy, uint(rint(_4470.z))).xyz, 1.0);
            }
            else
            {
                float4 _18855;
                if ((_1079._m13 & 33554432) == 33554432)
                {
                    float3 _10614 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz)) * _358._m2[3].xyz;
                    float3 _10615 = -_10614;
                    float3 _10570 = fast::normalize(_4064._m0 + _10614);
                    float3 _10575 = faceforward(fast::normalize(_4064._m1), _10570, _4064._m1);
                    float _10580 = fast::clamp(1.0 + dot(_10575, _10570), 0.0, 1.0);
                    float3 _10583 = reflect(_10570, _10575);
                    float4 _10631 = _950.sample(_950Smplr, float3(-_10583.x, _10583.yz));
                    float _10654 = fast::max(dot(_10583, _358._m31.xyz), 0.0);
                    float _10658 = 1.0 - abs(_10583.z);
                    float _18853;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _18853 = 0.0;
                            break;
                        }
                        float3 _10713 = fast::normalize(_10583);
                        float _10715 = _10713.z;
                        float _18852;
                        if (_10715 > 0.0)
                        {
                            float _10719 = _10615.z;
                            _18852 = fast::clamp((fast::max(_358._m35 - _10719, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_10719, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_10715 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18852 = 1.0;
                        }
                        _18853 = ((_358._m6.w * _358._m34) * (1.0 - smoothstep(0.0, _358._m7.z, _10715))) * mix(_18852, 1.0, _358._m36);
                        break;
                    } while(false);
                    float3 _10642 = mix((_10631.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_10654 * _10654) * _10654) * _10654) * _10658) * _10658) + (0.5 * powr(_10654, 64.0)))), _358._m6.xyz, float3(fast::max(_18853, _358._m6.w * _358._m30.w)));
                    _18855 = float4(_10642, mix(0.07999999821186065673828125, 1.0, (((_10580 * _10580) * _10580) * _10580) * _10580));
                }
                else
                {
                    float4 _18851;
                    do
                    {
                        if ((_1079._m13 & 2048) == 2048)
                        {
                            _18851 = mix(_1213.sample(_1213Smplr, _18848), _1217.sample(_1217Smplr, _18848), float4(_1079._m20));
                            break;
                        }
                        _18851 = _1213.sample(_1213Smplr, _18848);
                        break;
                    } while(false);
                    _18855 = _18851;
                }
                _18854 = _18855;
            }
            float4 _4503 = _18854 * _4064._m8;
            float4 _18858;
            if (_358._m26 == 2)
            {
                float3 _18856;
                do
                {
                    int3 _10877 = clamp(int3(floor(((_4064._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                    int _10904 = (((((_10877.z * int(_358._m5._m3.y)) + _10877.y) * int(_358._m5._m3.x)) + _10877.x) * 2) + 1;
                    if (_1408._m0[_10904] < 3)
                    {
                        _18856 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1408._m0[_10904] < 6)
                        {
                            _18856 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1408._m0[_10904] < 9)
                            {
                                _18856 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18856 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10826 = _18856 * (0.5 + dot(_4503.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _18472 = _4503;
                _18472.x = _10826.x;
                _18472.y = _10826.y;
                _18472.z = _10826.z;
                _18858 = _18472;
            }
            else
            {
                _18858 = _4503;
            }
            out.m_3998 = _18858;
            if ((_1079._m13 & 65536) == 65536)
            {
                float _10923 = _4074 - _358._m17;
                float _10925 = fast::clamp(_10923 * 0.0078125, 0.0, 1.0);
                float3 _19211;
                float3 _19212;
                float3 _19217;
                if (_10925 < 1.0)
                {
                    float4 _19139;
                    float3 _19140;
                    if ((_1079._m13 & 131072) == 131072)
                    {
                        float _11002 = powr(1.0 + _1079._m10, 4.0);
                        _19140 = fast::normalize(_4064._m3);
                        _19139 = float4(_18858.xyz * powr(8.0 / (_11002 + 2.0), 0.4545454680919647216796875), _11002);
                    }
                    else
                    {
                        float3 _11064 = float3(_18832, 1.0);
                        float3 _11075 = float3(_1079._m9, _1079._m9, 1.0);
                        float3 _11102 = float3(_18832, 2.0);
                        float4 _11103 = _1055.sample(_1055Smplr, _11102.xy, uint(rint(_11102.z)));
                        float2 _11112;
                        _11112.x = _1055.calculate_clamped_lod(_1055Smplr, _18832);
                        _11112.y = _1055.calculate_unclamped_lod(_1055Smplr, _18832);
                        float3 _11123 = (_1055.sample(_1055Smplr, _11064.xy, uint(rint(_11064.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _11135 = (_1055.sample(_1055Smplr, _11064.xy, uint(rint(_11064.z)), level(fast::max(1.0, _11112.x))).xyz * 2.0) - float3(1.0);
                        float _11173 = length(_11123);
                        float _11179 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _11112.x, 0.0, 1.0);
                        float _11196 = length(_11135);
                        float _11152 = powr(1.0 + (_1079._m10 * _11103.w), 4.0);
                        _19140 = fast::normalize(float3x3(_4064._m4, _4064._m5, _4064._m3) * (((_1055.sample(_1055Smplr, _11064.xy, uint(rint(_11064.z))).xyz * 2.0) - float3(1.0)) * _11075));
                        _19139 = float4(_11103.xyz, _11152 * fast::min(1.0 / (1.0 + (_11152 * ((1.0 / fast::clamp(length((_11123 * (fast::min(_11173 + _11179, fast::max(_11173, 1.0)) / _11173)) * _11075), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_11152 * ((1.0 / fast::clamp(length((_11135 * (fast::min(_11196 + _11179, fast::max(_11196, 1.0)) / _11196)) * _11075), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _11254 = powr(fast::max(_19139.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _11051 = _11254.x;
                    float4 _18479;
                    _18479.x = _11051;
                    float _11053 = _11254.y;
                    _18479.y = _11053;
                    float _11055 = _11254.z;
                    _18479.z = _11055;
                    float _11262 = fract(sin(dot(_4064._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10937 = sin(_11262);
                    float _10939 = cos(_11262);
                    float3 _11377 = fast::normalize(_4064._m1);
                    float _11398 = 0.5 * _11377.z;
                    float4 _11437 = _1497.sample(_1497Smplr, _4064._m7);
                    float4 _11443 = _1497.sample(_1497Smplr, _4064._m7);
                    float _11409 = fast::max(0.25, _11437.y) * (1.0 - (_11443.x * _358._m16));
                    float3 _19142;
                    _19142 = float3(0.0);
                    for (int _19141 = 0; _19141 < _358._m27; )
                    {
                        float3 _11496 = (_358._m29[_19141]._m1.xyz * _358._m29[_19141]._m1.w) * _358._m13;
                        _19142 += (powr(fast::max(mix(float3(dot(_11496, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11496, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_358._m29[_19141]._m0.z, 0.0));
                        _19141++;
                        continue;
                    }
                    float3 _11432 = (powr(fast::max((powr(float3(2.0) + _950.sample(_950Smplr, _11377, level(6.0)).xyz, float3(2.0)) * float3(_358._m12)) * _11409, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _11398)) + (((_19142 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_11409), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _11398));
                    float3 _19154;
                    float3 _19157;
                    if (_358._m23 == 0)
                    {
                        int3 _11537 = clamp(int3(floor(((_4064._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                        int _11558 = ((((_11537.z * int(_358._m5._m3.y)) + _11537.y) * int(_358._m5._m3.x)) + _11537.x) * 2;
                        int _11564 = _11558 + 1;
                        float3 _19155;
                        float3 _19158;
                        _19158 = float3(0.0);
                        _19155 = float3(0.0);
                        float3 _19900;
                        float3 _19901;
                        for (int _19143 = 0; _19143 < _1408._m0[_11564]; _19158 = _19901, _19155 = _19900, _19143++)
                        {
                            int _11307 = _1408._m0[_11558] + _19143;
                            do
                            {
                                float3 _11604 = _3157._m1[_1425._m0[_11307]]._m0.xyz - _4064._m0;
                                float _11613 = fast::clamp(1.0 - (length(_11604) / _3157._m1[_1425._m0[_11307]]._m0.w), 0.0, 1.0);
                                if (_11613 <= 0.0)
                                {
                                    _19901 = _19158;
                                    _19900 = _19155;
                                    break;
                                }
                                float3 _11627 = fast::normalize(_358._m2 * float4(_11604, 0.0)).xyz;
                                bool _11638 = _1079._m13 != 0;
                                float _11642 = dot(_11627, _19140);
                                float _19716;
                                if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _11638)
                                {
                                    _19716 = abs(_11642);
                                }
                                else
                                {
                                    _19716 = fast::max(0.0, _11642);
                                }
                                if ((_11613 * _19716) <= 0.0)
                                {
                                    _19901 = _19158;
                                    _19900 = _19155;
                                    break;
                                }
                                float3 _11734 = (_3157._m1[_1425._m0[_11307]]._m1.xyz * _3157._m1[_1425._m0[_11307]]._m1.w) * _358._m13;
                                float3 _11747 = powr(fast::max(mix(float3(dot(_11734, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11734, float3(_358._m14)) * _11613, float3(0.0)), float3(2.2000000476837158203125));
                                float _19774;
                                do
                                {
                                    if (_3157._m1[_1425._m0[_11307]]._m2.x < 0.0)
                                    {
                                        _19774 = 1.0;
                                        break;
                                    }
                                    float2 _11810 = float2(int2(_2234.get_width(), _2234.get_height()));
                                    float2 _11817 = _3157._m1[_1425._m0[_11307]]._m2 / _11810;
                                    float3 _11827 = _4064._m0 - _3157._m1[_1425._m0[_11307]]._m0.xyz;
                                    float _11839 = ((_3157._m1[_1425._m0[_11307]]._m0.w * 3.0) * (length(_11827) / _3157._m1[_1425._m0[_11307]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11861 = (_4064._m0 + ((_4064._m1 * _11839) * (1.0 - fast::max(dot(_4064._m1, fast::normalize(-_11827)), 0.0)))) - _3157._m1[_1425._m0[_11307]]._m0.xyz;
                                    float _11867 = length(_11861) / _3157._m1[_1425._m0[_11307]]._m0.w;
                                    float3 _11998 = abs(_11861);
                                    float _12000 = _11998.x;
                                    float _12002 = _11998.y;
                                    bool _12003 = _12000 >= _12002;
                                    bool _12011;
                                    if (_12003)
                                    {
                                        _12011 = _12000 >= _11998.z;
                                    }
                                    else
                                    {
                                        _12011 = _12003;
                                    }
                                    int _19719;
                                    if (_12011)
                                    {
                                        _19719 = (_11861.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12037 = _12002 >= _12000;
                                        bool _12045;
                                        if (_12037)
                                        {
                                            _12045 = _12002 >= _11998.z;
                                        }
                                        else
                                        {
                                            _12045 = _12037;
                                        }
                                        int _19721;
                                        if (_12045)
                                        {
                                            _19721 = (_11861.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19721 = (_11861.z > 0.0) ? 4 : 5;
                                        }
                                        _19719 = _19721;
                                    }
                                    float3 _19724;
                                    float3 _19729;
                                    if (_19719 == 0)
                                    {
                                        _19729 = float3(0.0, -1.0, 0.0);
                                        _19724 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19725;
                                        float3 _19730;
                                        if (_19719 == 1)
                                        {
                                            _19730 = float3(0.0, -1.0, 0.0);
                                            _19725 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19726;
                                            float3 _19731;
                                            if (_19719 == 2)
                                            {
                                                _19731 = float3(0.0, 0.0, 1.0);
                                                _19726 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12109 = _19719 == 3;
                                                float3 _19727;
                                                if (_12109)
                                                {
                                                    _19727 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19727 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19719 == 4));
                                                }
                                                _19731 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12109));
                                                _19726 = _19727;
                                            }
                                            _19730 = _19731;
                                            _19725 = _19726;
                                        }
                                        _19729 = _19730;
                                        _19724 = _19725;
                                    }
                                    float2 _11879 = float2(0.5) / _11810;
                                    float2 _11882 = _11817 + _11879;
                                    float2 _11888 = (_11817 + float2(0.03125)) - _11879;
                                    float _11895 = _11613 * fast::clamp(1.0 - (_4074 * 0.00048828125), 0.0, 1.0);
                                    int _19734;
                                    if (_11895 > 0.300000011920928955078125)
                                    {
                                        _19734 = 1;
                                    }
                                    else
                                    {
                                        _19734 = (_11895 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11908 = max(1, (_358._m18 / _19734));
                                    float _19736;
                                    _19736 = 0.0;
                                    float _11982;
                                    for (int _19735 = 0; _19735 < _11908; _19736 = _11982, _19735++)
                                    {
                                        float3 _11954 = _11861 + (((_19724 * ((_10939 * _2501[_19735].x) - (_10937 * _2501[_19735].y))) - (_19729 * ((_10937 * _2501[_19735].x) + (_10939 * _2501[_19735].y)))) * _11839);
                                        float3 _12126 = abs(_11954);
                                        float _12128 = _12126.x;
                                        float _12130 = _12126.y;
                                        bool _12131 = _12128 >= _12130;
                                        bool _12139;
                                        if (_12131)
                                        {
                                            _12139 = _12128 >= _12126.z;
                                        }
                                        else
                                        {
                                            _12139 = _12131;
                                        }
                                        float _19737;
                                        float _19742;
                                        float _19747;
                                        int _19752;
                                        if (_12139)
                                        {
                                            bool _12145 = _11954.x > 0.0;
                                            float _19738;
                                            if (_12145)
                                            {
                                                _19738 = -_11954.z;
                                            }
                                            else
                                            {
                                                _19738 = _11954.z;
                                            }
                                            _19752 = _12145 ? 0 : 1;
                                            _19747 = _12128;
                                            _19742 = -_11954.y;
                                            _19737 = _19738;
                                        }
                                        else
                                        {
                                            bool _12165 = _12130 >= _12128;
                                            bool _12173;
                                            if (_12165)
                                            {
                                                _12173 = _12130 >= _12126.z;
                                            }
                                            else
                                            {
                                                _12173 = _12165;
                                            }
                                            float _19739;
                                            float _19744;
                                            float _19749;
                                            int _19754;
                                            if (_12173)
                                            {
                                                bool _12179 = _11954.y > 0.0;
                                                float _19745;
                                                if (_12179)
                                                {
                                                    _19745 = _11954.z;
                                                }
                                                else
                                                {
                                                    _19745 = -_11954.z;
                                                }
                                                _19754 = _12179 ? 2 : 3;
                                                _19749 = _12130;
                                                _19744 = _19745;
                                                _19739 = _11954.x;
                                            }
                                            else
                                            {
                                                bool _12197 = _11954.z > 0.0;
                                                float _19741;
                                                if (_12197)
                                                {
                                                    _19741 = _11954.x;
                                                }
                                                else
                                                {
                                                    _19741 = -_11954.x;
                                                }
                                                _19754 = _12197 ? 4 : 5;
                                                _19749 = _12126.z;
                                                _19744 = -_11954.y;
                                                _19739 = _19741;
                                            }
                                            _19752 = _19754;
                                            _19747 = _19749;
                                            _19742 = _19744;
                                            _19737 = _19739;
                                        }
                                        float2 _12222 = (float2(_19737, _19742) / float2(2.0 * _19747)) + float2(0.5);
                                        _12222.y = 1.0 - _12222.y;
                                        float3 _11978 = float3(fast::clamp(_11817 + (_12222 * float2(0.03125)), _11882, _11888), _11867);
                                        float _19757;
                                        do
                                        {
                                            if (_19752 == 0)
                                            {
                                                _19757 = _2234.sample_compare(_2234Smplr, _11978.xy, _11867);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19752 == 1)
                                                {
                                                    _19757 = _2245.sample_compare(_2245Smplr, _11978.xy, _11867);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19752 == 2)
                                                    {
                                                        _19757 = _2256.sample_compare(_2256Smplr, _11978.xy, _11867);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19752 == 3)
                                                        {
                                                            _19757 = _2267.sample_compare(_2267Smplr, _11978.xy, _11867);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19752 == 4)
                                                            {
                                                                _19757 = _2278.sample_compare(_2278Smplr, _11978.xy, _11867);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19757 = _2285.sample_compare(_2285Smplr, _11978.xy, _11867);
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
                                        _11982 = _19736 + _19757;
                                    }
                                    _19774 = _19736 / float(_11908);
                                    break;
                                } while(false);
                                if (_19774 <= 0.0)
                                {
                                    _19901 = _19158;
                                    _19900 = _19155;
                                    break;
                                }
                                bool _11675 = !_11638;
                                bool _11681;
                                if (_11675)
                                {
                                    _11681 = _358._m19 != 0;
                                }
                                else
                                {
                                    _11681 = _11675;
                                }
                                float _19887;
                                if (_11681)
                                {
                                    float _19854;
                                    do
                                    {
                                        float3 _12316 = fast::normalize(float3(dot(_11627, _4064._m4), dot(_11627, _4064._m5), dot(_11627, _4064._m3)));
                                        float2 _12329 = ((_12316.xy / float2(fast::max(_12316.z, 0.100000001490116119384765625))) * _4740) * _4740;
                                        float _12335 = length(_12329) / exp2(_4081.y);
                                        float _12437 = fast::clamp((_12335 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12437 <= 0.0)
                                        {
                                            _19854 = 1.0;
                                            break;
                                        }
                                        float3 _12444 = float3(_18832, 1.0);
                                        float4 _12446 = _1055.sample(_1055Smplr, _12444.xy, uint(rint(_12444.z)), level(_4081.y));
                                        float _12447 = _12446.w;
                                        float _12348 = 1.0 - _12447;
                                        float _12351 = _12437 * _12348;
                                        float _12368 = fast::clamp(ceil(((_12335 * _12351) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                        float3 _12385 = float3((_12329 * _12351) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _12348) / float3(_12368);
                                        float _19849;
                                        float3 _19852;
                                        _19852 = float3(_18832, _12447);
                                        _19849 = 0.0;
                                        int _19848 = 0;
                                        for (;;)
                                        {
                                            bool _12397 = _19848 < int(_12368);
                                            bool _12403;
                                            if (_12397)
                                            {
                                                _12403 = (_19849 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12403 = _12397;
                                            }
                                            if (_12403)
                                            {
                                                float3 _12407 = _19852 + _12385;
                                                float3 _12454 = float3(_12407.xy, 1.0);
                                                _19852 = _12407;
                                                _19849 = fast::max(_19849, _1055.sample(_1055Smplr, _12454.xy, uint(rint(_12454.z)), level(_4081.y)).w - _12407.z);
                                                _19848++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19854 = fast::clamp(1.0 - (_19849 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11688 = _19774 * _19854;
                                    if (_11688 <= 0.0)
                                    {
                                        _19901 = _19158;
                                        _19900 = _19155;
                                        break;
                                    }
                                    _19887 = _11688;
                                }
                                else
                                {
                                    _19887 = _19774;
                                }
                                float _12476 = fast::max(0.0, _11642);
                                float3 _12481 = fast::normalize(_11627 + _4069);
                                float _12494 = fast::max(0.0, dot(_4069, _19140));
                                float _12496 = _19139.w + 2.0;
                                float _12497 = 2.0 / _12496;
                                float _12503 = 1.0 - _12497;
                                float _12556 = 1.0 - fast::clamp(fast::max(0.0, dot(_12481, _4069)), 0.0, 1.0);
                                float _12559 = _12556 * _12556;
                                _19901 = _19158 + ((_11747 * _19716) * _19887);
                                _19900 = _19155 + (((_11747 * _19887) * (_18479.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11051, fast::max(_11053, _11055)), 0.0, 1.0)) - _18479.xyz) * ((_12559 * _12559) * _12556)))) * ((((_12496 * 0.5) * powr(fast::max(0.0, dot(_12481, _19140)), _19139.w)) * (0.5 / fast::max((_12494 * sqrt(((_12476 * _12476) * _12503) + _12497)) + (_12476 * sqrt(((_12494 * _12494) * _12503) + _12497)), 9.9999997473787516355514526367188e-05))) * _12476));
                                break;
                            } while(false);
                        }
                        _19157 = _19158;
                        _19154 = _19155;
                    }
                    else
                    {
                        _19157 = float3(0.0);
                        _19154 = float3(0.0);
                    }
                    float3 _19153;
                    float3 _19156;
                    _19156 = _19157;
                    _19153 = _19154;
                    spvUnsafeArray<uint4, 4> _11275;
                    float3 _20758;
                    float3 _20759;
                    for (int _19144 = 0; _19144 < _3187._m0; _19156 = _20759, _19153 = _20758, _19144++)
                    {
                        _11275[0] = _3194._m1[0u];
                        _11275[1] = _3194._m1[1u];
                        _11275[2] = _3194._m1[2u];
                        _11275[3] = _3194._m1[3u];
                        if ((_11275[_19144 >> 7][(_19144 >> 5) & 3] & (1u << uint(_19144 & 31))) != 0u)
                        {
                            float3 _19683;
                            float3 _19684;
                            do
                            {
                                float3 _12628 = _3187._m1[_19144]._m0.xyz - _4064._m0;
                                float _12637 = fast::clamp(1.0 - (length(_12628) / _3187._m1[_19144]._m0.w), 0.0, 1.0);
                                if (_12637 <= 0.0)
                                {
                                    _19684 = _19156;
                                    _19683 = _19153;
                                    break;
                                }
                                float3 _12651 = fast::normalize(_358._m2 * float4(_12628, 0.0)).xyz;
                                bool _12662 = _1079._m13 != 0;
                                float _12666 = dot(_12651, _19140);
                                float _19499;
                                if ((((_1079._m7 & 112) != int(0u)) || ((_1079._m7 & 8) != int(0u))) || _12662)
                                {
                                    _19499 = abs(_12666);
                                }
                                else
                                {
                                    _19499 = fast::max(0.0, _12666);
                                }
                                if ((_12637 * _19499) <= 0.0)
                                {
                                    _19684 = _19156;
                                    _19683 = _19153;
                                    break;
                                }
                                float3 _12758 = (_3187._m1[_19144]._m1.xyz * _3187._m1[_19144]._m1.w) * _358._m13;
                                float3 _12771 = powr(fast::max(mix(float3(dot(_12758, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12758, float3(_358._m14)) * _12637, float3(0.0)), float3(2.2000000476837158203125));
                                float _19557;
                                do
                                {
                                    if (_3187._m1[_19144]._m2.x < 0.0)
                                    {
                                        _19557 = 1.0;
                                        break;
                                    }
                                    float2 _12834 = float2(int2(_2234.get_width(), _2234.get_height()));
                                    float2 _12841 = _3187._m1[_19144]._m2 / _12834;
                                    float3 _12851 = _4064._m0 - _3187._m1[_19144]._m0.xyz;
                                    float _12863 = ((_3187._m1[_19144]._m0.w * 3.0) * (length(_12851) / _3187._m1[_19144]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12885 = (_4064._m0 + ((_4064._m1 * _12863) * (1.0 - fast::max(dot(_4064._m1, fast::normalize(-_12851)), 0.0)))) - _3187._m1[_19144]._m0.xyz;
                                    float _12891 = length(_12885) / _3187._m1[_19144]._m0.w;
                                    float3 _13022 = abs(_12885);
                                    float _13024 = _13022.x;
                                    float _13026 = _13022.y;
                                    bool _13027 = _13024 >= _13026;
                                    bool _13035;
                                    if (_13027)
                                    {
                                        _13035 = _13024 >= _13022.z;
                                    }
                                    else
                                    {
                                        _13035 = _13027;
                                    }
                                    int _19502;
                                    if (_13035)
                                    {
                                        _19502 = (_12885.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _13061 = _13026 >= _13024;
                                        bool _13069;
                                        if (_13061)
                                        {
                                            _13069 = _13026 >= _13022.z;
                                        }
                                        else
                                        {
                                            _13069 = _13061;
                                        }
                                        int _19504;
                                        if (_13069)
                                        {
                                            _19504 = (_12885.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19504 = (_12885.z > 0.0) ? 4 : 5;
                                        }
                                        _19502 = _19504;
                                    }
                                    float3 _19507;
                                    float3 _19512;
                                    if (_19502 == 0)
                                    {
                                        _19512 = float3(0.0, -1.0, 0.0);
                                        _19507 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19508;
                                        float3 _19513;
                                        if (_19502 == 1)
                                        {
                                            _19513 = float3(0.0, -1.0, 0.0);
                                            _19508 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19509;
                                            float3 _19514;
                                            if (_19502 == 2)
                                            {
                                                _19514 = float3(0.0, 0.0, 1.0);
                                                _19509 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _13133 = _19502 == 3;
                                                float3 _19510;
                                                if (_13133)
                                                {
                                                    _19510 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19510 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19502 == 4));
                                                }
                                                _19514 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_13133));
                                                _19509 = _19510;
                                            }
                                            _19513 = _19514;
                                            _19508 = _19509;
                                        }
                                        _19512 = _19513;
                                        _19507 = _19508;
                                    }
                                    float2 _12903 = float2(0.5) / _12834;
                                    float2 _12906 = _12841 + _12903;
                                    float2 _12912 = (_12841 + float2(0.03125)) - _12903;
                                    float _12919 = _12637 * fast::clamp(1.0 - (_4074 * 0.00048828125), 0.0, 1.0);
                                    int _19517;
                                    if (_12919 > 0.300000011920928955078125)
                                    {
                                        _19517 = 1;
                                    }
                                    else
                                    {
                                        _19517 = (_12919 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12932 = max(1, (_358._m18 / _19517));
                                    float _19519;
                                    _19519 = 0.0;
                                    float _13006;
                                    for (int _19518 = 0; _19518 < _12932; _19519 = _13006, _19518++)
                                    {
                                        float3 _12978 = _12885 + (((_19507 * ((_10939 * _2501[_19518].x) - (_10937 * _2501[_19518].y))) - (_19512 * ((_10937 * _2501[_19518].x) + (_10939 * _2501[_19518].y)))) * _12863);
                                        float3 _13150 = abs(_12978);
                                        float _13152 = _13150.x;
                                        float _13154 = _13150.y;
                                        bool _13155 = _13152 >= _13154;
                                        bool _13163;
                                        if (_13155)
                                        {
                                            _13163 = _13152 >= _13150.z;
                                        }
                                        else
                                        {
                                            _13163 = _13155;
                                        }
                                        float _19520;
                                        float _19525;
                                        float _19530;
                                        int _19535;
                                        if (_13163)
                                        {
                                            bool _13169 = _12978.x > 0.0;
                                            float _19521;
                                            if (_13169)
                                            {
                                                _19521 = -_12978.z;
                                            }
                                            else
                                            {
                                                _19521 = _12978.z;
                                            }
                                            _19535 = _13169 ? 0 : 1;
                                            _19530 = _13152;
                                            _19525 = -_12978.y;
                                            _19520 = _19521;
                                        }
                                        else
                                        {
                                            bool _13189 = _13154 >= _13152;
                                            bool _13197;
                                            if (_13189)
                                            {
                                                _13197 = _13154 >= _13150.z;
                                            }
                                            else
                                            {
                                                _13197 = _13189;
                                            }
                                            float _19522;
                                            float _19527;
                                            float _19532;
                                            int _19537;
                                            if (_13197)
                                            {
                                                bool _13203 = _12978.y > 0.0;
                                                float _19528;
                                                if (_13203)
                                                {
                                                    _19528 = _12978.z;
                                                }
                                                else
                                                {
                                                    _19528 = -_12978.z;
                                                }
                                                _19537 = _13203 ? 2 : 3;
                                                _19532 = _13154;
                                                _19527 = _19528;
                                                _19522 = _12978.x;
                                            }
                                            else
                                            {
                                                bool _13221 = _12978.z > 0.0;
                                                float _19524;
                                                if (_13221)
                                                {
                                                    _19524 = _12978.x;
                                                }
                                                else
                                                {
                                                    _19524 = -_12978.x;
                                                }
                                                _19537 = _13221 ? 4 : 5;
                                                _19532 = _13150.z;
                                                _19527 = -_12978.y;
                                                _19522 = _19524;
                                            }
                                            _19535 = _19537;
                                            _19530 = _19532;
                                            _19525 = _19527;
                                            _19520 = _19522;
                                        }
                                        float2 _13246 = (float2(_19520, _19525) / float2(2.0 * _19530)) + float2(0.5);
                                        _13246.y = 1.0 - _13246.y;
                                        float3 _13002 = float3(fast::clamp(_12841 + (_13246 * float2(0.03125)), _12906, _12912), _12891);
                                        float _19540;
                                        do
                                        {
                                            if (_19535 == 0)
                                            {
                                                _19540 = _2234.sample_compare(_2234Smplr, _13002.xy, _12891);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19535 == 1)
                                                {
                                                    _19540 = _2245.sample_compare(_2245Smplr, _13002.xy, _12891);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19535 == 2)
                                                    {
                                                        _19540 = _2256.sample_compare(_2256Smplr, _13002.xy, _12891);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19535 == 3)
                                                        {
                                                            _19540 = _2267.sample_compare(_2267Smplr, _13002.xy, _12891);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19535 == 4)
                                                            {
                                                                _19540 = _2278.sample_compare(_2278Smplr, _13002.xy, _12891);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19540 = _2285.sample_compare(_2285Smplr, _13002.xy, _12891);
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
                                        _13006 = _19519 + _19540;
                                    }
                                    _19557 = _19519 / float(_12932);
                                    break;
                                } while(false);
                                if (_19557 <= 0.0)
                                {
                                    _19684 = _19156;
                                    _19683 = _19153;
                                    break;
                                }
                                bool _12699 = !_12662;
                                bool _12705;
                                if (_12699)
                                {
                                    _12705 = _358._m19 != 0;
                                }
                                else
                                {
                                    _12705 = _12699;
                                }
                                float _19670;
                                if (_12705)
                                {
                                    float _19637;
                                    do
                                    {
                                        float3 _13340 = fast::normalize(float3(dot(_12651, _4064._m4), dot(_12651, _4064._m5), dot(_12651, _4064._m3)));
                                        float2 _13353 = ((_13340.xy / float2(fast::max(_13340.z, 0.100000001490116119384765625))) * _4740) * _4740;
                                        float _13359 = length(_13353) / exp2(_4081.y);
                                        float _13461 = fast::clamp((_13359 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_13461 <= 0.0)
                                        {
                                            _19637 = 1.0;
                                            break;
                                        }
                                        float3 _13468 = float3(_18832, 1.0);
                                        float4 _13470 = _1055.sample(_1055Smplr, _13468.xy, uint(rint(_13468.z)), level(_4081.y));
                                        float _13471 = _13470.w;
                                        float _13372 = 1.0 - _13471;
                                        float _13375 = _13461 * _13372;
                                        float _13392 = fast::clamp(ceil(((_13359 * _13375) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                        float3 _13409 = float3((_13353 * _13375) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _13372) / float3(_13392);
                                        float _19632;
                                        float3 _19635;
                                        _19635 = float3(_18832, _13471);
                                        _19632 = 0.0;
                                        int _19631 = 0;
                                        for (;;)
                                        {
                                            bool _13421 = _19631 < int(_13392);
                                            bool _13427;
                                            if (_13421)
                                            {
                                                _13427 = (_19632 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _13427 = _13421;
                                            }
                                            if (_13427)
                                            {
                                                float3 _13431 = _19635 + _13409;
                                                float3 _13478 = float3(_13431.xy, 1.0);
                                                _19635 = _13431;
                                                _19632 = fast::max(_19632, _1055.sample(_1055Smplr, _13478.xy, uint(rint(_13478.z)), level(_4081.y)).w - _13431.z);
                                                _19631++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19637 = fast::clamp(1.0 - (_19632 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12712 = _19557 * _19637;
                                    if (_12712 <= 0.0)
                                    {
                                        _19684 = _19156;
                                        _19683 = _19153;
                                        break;
                                    }
                                    _19670 = _12712;
                                }
                                else
                                {
                                    _19670 = _19557;
                                }
                                float _13500 = fast::max(0.0, _12666);
                                float3 _13505 = fast::normalize(_12651 + _4069);
                                float _13518 = fast::max(0.0, dot(_4069, _19140));
                                float _13520 = _19139.w + 2.0;
                                float _13521 = 2.0 / _13520;
                                float _13527 = 1.0 - _13521;
                                float _13580 = 1.0 - fast::clamp(fast::max(0.0, dot(_13505, _4069)), 0.0, 1.0);
                                float _13583 = _13580 * _13580;
                                _19684 = _19156 + ((_12771 * _19499) * _19670);
                                _19683 = _19153 + (((_12771 * _19670) * (_18479.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11051, fast::max(_11053, _11055)), 0.0, 1.0)) - _18479.xyz) * ((_13583 * _13583) * _13580)))) * ((((_13520 * 0.5) * powr(fast::max(0.0, dot(_13505, _19140)), _19139.w)) * (0.5 / fast::max((_13518 * sqrt(((_13500 * _13500) * _13527) + _13521)) + (_13500 * sqrt(((_13518 * _13518) * _13527) + _13521)), 9.9999997473787516355514526367188e-05))) * _13500));
                                break;
                            } while(false);
                            _20759 = _19684;
                            _20758 = _19683;
                        }
                        else
                        {
                            _20759 = _19156;
                            _20758 = _19153;
                        }
                    }
                    float3 _19207;
                    do
                    {
                        float4 _13699 = _1482.sample(_1482Smplr, _4064._m7);
                        float3 _13707 = ((_13699.xyz * 2.0) - float3(1.0)) * _358._m15;
                        float _13625 = length(_13707);
                        if (_13625 == 0.0)
                        {
                            _19207 = _19156;
                            break;
                        }
                        float _13651 = _13625 * ((dot(_4064._m3, fast::normalize(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz) * _13707)) < (-0.25)) ? 0.25 : 1.0);
                        if (_13651 == 0.0)
                        {
                            _19207 = _19156;
                            break;
                        }
                        float3 _13667 = (_4064._m0 * 0.0500000007450580596923828125) + float3(float(_358._m11) * 0.0005000000237487256526947021484375);
                        float3 _13722 = floor(_13667);
                        float3 _13725 = _13667 - _13722;
                        float3 _13733 = (_13725 * _13725) * (float3(3.0) - (_13725 * 2.0));
                        float3 _13807 = fract(_13722 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13816 = _13807 + float3(dot(_13807, _13807.yxz + float3(19.1900005340576171875)));
                        float _13818 = _13816.x;
                        float _13820 = _13816.y;
                        float _13823 = _13816.z;
                        float3 _13850 = fract((_13722 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13859 = _13850 + float3(dot(_13850, _13850.yxz + float3(19.1900005340576171875)));
                        float _13861 = _13859.x;
                        float _13863 = _13859.y;
                        float _13866 = _13859.z;
                        float _13747 = _13733.x;
                        float3 _13893 = fract((_13722 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13902 = _13893 + float3(dot(_13893, _13893.yxz + float3(19.1900005340576171875)));
                        float _13904 = _13902.x;
                        float _13906 = _13902.y;
                        float _13909 = _13902.z;
                        float3 _13936 = fract((_13722 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13945 = _13936 + float3(dot(_13936, _13936.yxz + float3(19.1900005340576171875)));
                        float _13947 = _13945.x;
                        float _13949 = _13945.y;
                        float _13952 = _13945.z;
                        float _13765 = _13733.z;
                        float3 _13979 = fract((_13722 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13988 = _13979 + float3(dot(_13979, _13979.yxz + float3(19.1900005340576171875)));
                        float _13990 = _13988.x;
                        float _13992 = _13988.y;
                        float _13995 = _13988.z;
                        float3 _14022 = fract((_13722 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14031 = _14022 + float3(dot(_14022, _14022.yxz + float3(19.1900005340576171875)));
                        float _14033 = _14031.x;
                        float _14035 = _14031.y;
                        float _14038 = _14031.z;
                        float3 _14065 = fract((_13722 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14074 = _14065 + float3(dot(_14065, _14065.yxz + float3(19.1900005340576171875)));
                        float _14076 = _14074.x;
                        float _14078 = _14074.y;
                        float _14081 = _14074.z;
                        float3 _14108 = fract((_13722 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _14117 = _14108 + float3(dot(_14108, _14108.yxz + float3(19.1900005340576171875)));
                        float _14119 = _14117.x;
                        float _14121 = _14117.y;
                        float _14124 = _14117.z;
                        float _13802 = mix(mix(mix(dot(_13725, float3(-1.0) + (fract(float3((_13818 + _13820) * _13823, (_13818 + _13823) * _13820, (_13820 + _13823) * _13818)) * 2.0)), dot(_13725 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13861 + _13863) * _13866, (_13861 + _13866) * _13863, (_13863 + _13866) * _13861)) * 2.0)), _13747), mix(dot(_13725 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13904 + _13906) * _13909, (_13904 + _13909) * _13906, (_13906 + _13909) * _13904)) * 2.0)), dot(_13725 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13947 + _13949) * _13952, (_13947 + _13952) * _13949, (_13949 + _13952) * _13947)) * 2.0)), _13747), _13765), mix(mix(dot(_13725 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13990 + _13992) * _13995, (_13990 + _13995) * _13992, (_13992 + _13995) * _13990)) * 2.0)), dot(_13725 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_14033 + _14035) * _14038, (_14033 + _14038) * _14035, (_14035 + _14038) * _14033)) * 2.0)), _13747), mix(dot(_13725 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_14076 + _14078) * _14081, (_14076 + _14081) * _14078, (_14078 + _14081) * _14076)) * 2.0)), dot(_13725 - float3(1.0), float3(-1.0) + (fract(float3((_14119 + _14121) * _14124, (_14119 + _14124) * _14121, (_14121 + _14124) * _14119)) * 2.0)), _13747), _13765), _13733.y);
                        _19207 = _19156 + fast::max(float3(0.0), ((_11432 + _19156) * _13651) * fast::clamp(powr(1.019999980926513671875 - abs(_13802), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _14174 = (_1079._m7 & 112) != int(0u);
                    bool _14178 = (_1079._m7 & 8) != int(0u);
                    bool _14181 = _1079._m13 != 0;
                    float _14319 = 1.0 - fast::clamp(_10923 * 0.001953125, 0.0, 1.0);
                    float3 _19209;
                    float3 _19210;
                    _19210 = _19207;
                    _19209 = _19153;
                    float3 _20772;
                    float3 _20773;
                    float _20928;
                    float _19357;
                    for (int _19208 = 0; _19208 < _358._m27; _19357 = _20928, _19210 = _20773, _19209 = _20772, _19208++)
                    {
                        float3 _14203 = fast::normalize(_358._m2 * float4(_358._m29[_19208]._m0.xyz, 0.0)).xyz;
                        float _14207 = dot(_14203, _19140);
                        float _19325;
                        if ((_14174 || _14178) || _14181)
                        {
                            _19325 = abs(_14207);
                        }
                        else
                        {
                            _19325 = fast::max(0.0, _14207);
                        }
                        if (_19325 <= 0.0)
                        {
                            _20928 = _19357;
                            _20773 = _19210;
                            _20772 = _19209;
                            continue;
                        }
                        float _19391;
                        if (_358._m29[_19208]._m5 > 0.0)
                        {
                            float _14363 = mix(1.0, _1676.sample(_1676Smplr, (((_4064._m0.xy + (_358._m41.xy * (_358._m41.z - _4064._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_19208]._m5 * fast::clamp(1.0 - ((_4064._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                            if (_14363 <= 0.0)
                            {
                                _20928 = _19357;
                                _20773 = _19210;
                                _20772 = _19209;
                                continue;
                            }
                            _19391 = _14363;
                        }
                        else
                        {
                            _19391 = 1.0;
                        }
                        float _19352;
                        do
                        {
                            if (_358._m29[_19208]._m3 == 0)
                            {
                                _19352 = 1.0;
                                break;
                            }
                            float2 _14415 = float2(1.0) / float2(int3(_1792.get_width(), _1792.get_height(), _1792.get_array_size()).xy);
                            bool _19344;
                            float _19353;
                            int _19328 = 0;
                            for (;;)
                            {
                                if (_19328 < _358._m29[_19208]._m3)
                                {
                                    int _14498 = _19328 / 4;
                                    int _14500 = spvSMod(_19328, 4);
                                    float4 _14516 = _358._m29[_19208]._m7[_19328] * float4(_4064._m0 + (_11377 * _358._m29[_19208]._m2[_14498][_14500]), 1.0);
                                    float _14519 = _14516.x * 0.5;
                                    float _14520 = _14519 + 0.5;
                                    float _14523 = _14516.y * 0.5;
                                    float _14524 = 0.5 - _14523;
                                    float _14526 = _14516.z;
                                    float3 _14527 = float3(_14520, _14524, _14526);
                                    float _14543 = _14415.x * 2.0;
                                    float _14544 = fast::min(fast::min(_14520, _14524), fast::min(0.5 - _14519, _14523 + 0.5)) - _14543;
                                    if ((isunordered(_14544, 0.0) || _14544 < 0.0))
                                    {
                                        _19328++;
                                        continue;
                                    }
                                    float _14592 = float(_358._m29[_19208]._m4 + _19328);
                                    int _19329;
                                    float _19330;
                                    _19330 = 0.0;
                                    _19329 = -1;
                                    float _19351;
                                    for (; _19329 <= 1; _19330 = _19351, _19329++)
                                    {
                                        _19351 = _19330;
                                        for (int _19349 = -1; _19349 <= 1; )
                                        {
                                            float4 _14619 = float4(_14527.xy + (float2(float(_19329), float(_19349)) * _14415), _14592, _14526);
                                            _19351 += _1792.sample_compare(_1792Smplr, _14619.xy, uint(rint(_14619.z)), _14526);
                                            _19349++;
                                            continue;
                                        }
                                    }
                                    float _14633 = _19330 * 0.111111111938953399658203125;
                                    int _14564 = _19328 + 1;
                                    bool _14570 = _358._m29[_19208]._m6 > 0.0;
                                    float _19331;
                                    if ((_14564 == _358._m29[_19208]._m3) && _14570)
                                    {
                                        _19331 = mix(1.0, _14633, fast::clamp(_14544 / _358._m29[_19208]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _19331 = _14633;
                                    }
                                    float _14440 = _14544 * 10.0;
                                    bool _14442 = _14440 < 1.0;
                                    bool _14449;
                                    if (_14442)
                                    {
                                        _14449 = _14564 < _358._m29[_19208]._m3;
                                    }
                                    else
                                    {
                                        _14449 = _14442;
                                    }
                                    float _19341;
                                    if (_14449)
                                    {
                                        float4 _14658 = _358._m29[_19208]._m7[_14564] * float4(_4064._m0 + (_11377 * _358._m29[_19208]._m2[_14564 / 4][spvSMod(_14564, 4)]), 1.0);
                                        float _14661 = _14658.x * 0.5;
                                        float _14662 = _14661 + 0.5;
                                        float _14665 = _14658.y * 0.5;
                                        float _14666 = 0.5 - _14665;
                                        float _14668 = _14658.z;
                                        float3 _14669 = float3(_14662, _14666, _14668);
                                        float _14686 = fast::min(fast::min(_14662, _14666), fast::min(0.5 - _14661, _14665 + 0.5)) - _14543;
                                        float _19342;
                                        if (_14686 >= 0.0)
                                        {
                                            float _14734 = float(_358._m29[_19208]._m4 + _14564);
                                            int _19336;
                                            float _19337;
                                            _19337 = 0.0;
                                            _19336 = -1;
                                            float _19348;
                                            for (; _19336 <= 1; _19337 = _19348, _19336++)
                                            {
                                                _19348 = _19337;
                                                for (int _19346 = -1; _19346 <= 1; )
                                                {
                                                    float4 _14761 = float4(_14669.xy + (float2(float(_19336), float(_19346)) * _14415), _14734, _14668);
                                                    _19348 += _1792.sample_compare(_1792Smplr, _14761.xy, uint(rint(_14761.z)), _14668);
                                                    _19346++;
                                                    continue;
                                                }
                                            }
                                            float _14775 = _19337 * 0.111111111938953399658203125;
                                            float _19338;
                                            if (((_19328 + 2) == _358._m29[_19208]._m3) && _14570)
                                            {
                                                _19338 = mix(1.0, _14775, fast::clamp(_14686 / _358._m29[_19208]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _19338 = _14775;
                                            }
                                            _19342 = mix(_19338, _19331, _14440);
                                        }
                                        else
                                        {
                                            float _19343;
                                            if (_14570)
                                            {
                                                _19343 = mix(1.0, _19331, _14440);
                                            }
                                            else
                                            {
                                                _19343 = _19331;
                                            }
                                            _19342 = _19343;
                                        }
                                        _19341 = _19342;
                                    }
                                    else
                                    {
                                        _19341 = _19331;
                                    }
                                    _19353 = _19341;
                                    _19344 = true;
                                    break;
                                }
                                else
                                {
                                    _19353 = _19357;
                                    _19344 = false;
                                    break;
                                }
                            }
                            if (_19344)
                            {
                                _19352 = _19353;
                                break;
                            }
                            _19352 = 1.0;
                            break;
                        } while(false);
                        float _14249 = _19391 * _19352;
                        if (_14249 <= 0.0)
                        {
                            _20928 = _19352;
                            _20773 = _19210;
                            _20772 = _19209;
                            continue;
                        }
                        bool _14255 = !_14181;
                        bool _14261;
                        if (_14255)
                        {
                            _14261 = _358._m19 != 0;
                        }
                        else
                        {
                            _14261 = _14255;
                        }
                        bool _14267;
                        if (_14261)
                        {
                            _14267 = _4740 != 0.0;
                        }
                        else
                        {
                            _14267 = _14261;
                        }
                        float _19489;
                        if (_14267 && (_14319 > 0.0))
                        {
                            float _19444;
                            do
                            {
                                float3 _14813 = fast::normalize(float3(dot(_14203, _4064._m4), dot(_14203, _4064._m5), dot(_14203, _4064._m3)));
                                float2 _14826 = ((_14813.xy / float2(fast::max(_14813.z, 0.100000001490116119384765625))) * _4740) * _4740;
                                float _14832 = length(_14826) / exp2(_4081.y);
                                float _14934 = fast::clamp((_14832 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14934 <= 0.0)
                                {
                                    _19444 = 1.0;
                                    break;
                                }
                                float3 _14941 = float3(_18832, 1.0);
                                float4 _14943 = _1055.sample(_1055Smplr, _14941.xy, uint(rint(_14941.z)), level(_4081.y));
                                float _14944 = _14943.w;
                                float _14845 = 1.0 - _14944;
                                float _14848 = _14934 * _14845;
                                float _14865 = fast::clamp(ceil(((_14832 * _14848) * 2.0) * _358._m21), 1.0, 16.0 * _358._m21);
                                float3 _14882 = float3((_14826 * _14848) * (float2(1.0) / float2(int3(_1055.get_width(), _1055.get_height(), _1055.get_array_size()).xy)), _14845) / float3(_14865);
                                float _19439;
                                float3 _19442;
                                _19442 = float3(_18832, _14944);
                                _19439 = 0.0;
                                int _19438 = 0;
                                for (;;)
                                {
                                    bool _14894 = _19438 < int(_14865);
                                    bool _14900;
                                    if (_14894)
                                    {
                                        _14900 = (_19439 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14900 = _14894;
                                    }
                                    if (_14900)
                                    {
                                        float3 _14904 = _19442 + _14882;
                                        float3 _14951 = float3(_14904.xy, 1.0);
                                        _19442 = _14904;
                                        _19439 = fast::max(_19439, _1055.sample(_1055Smplr, _14951.xy, uint(rint(_14951.z)), level(_4081.y)).w - _14904.z);
                                        _19438++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _19444 = fast::clamp(1.0 - (_19439 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _14279 = _14249 * mix(1.0, _19444, _14319);
                            if (_14279 <= 0.0)
                            {
                                _20928 = _19352;
                                _20773 = _19210;
                                _20772 = _19209;
                                continue;
                            }
                            _19489 = _14279;
                        }
                        else
                        {
                            _19489 = _14249;
                        }
                        float3 _14974 = (_358._m29[_19208]._m1.xyz * _358._m29[_19208]._m1.w) * _358._m13;
                        float3 _14987 = powr(fast::max(mix(float3(dot(_14974, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14974, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _15006 = fast::max(0.0, _14207);
                        float3 _15011 = fast::normalize(_14203 + _4069);
                        float _15024 = fast::max(0.0, dot(_4069, _19140));
                        float _15026 = _19139.w + 2.0;
                        float _15027 = 2.0 / _15026;
                        float _15033 = 1.0 - _15027;
                        float _15086 = 1.0 - fast::clamp(fast::max(0.0, dot(_15011, _4069)), 0.0, 1.0);
                        float _15089 = _15086 * _15086;
                        _20928 = _19352;
                        _20773 = _19210 + ((_14987 * _19325) * _19489);
                        _20772 = _19209 + (((_14987 * _19489) * (_18479.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_11051, fast::max(_11053, _11055)), 0.0, 1.0)) - _18479.xyz) * ((_15089 * _15089) * _15086)))) * ((((_15026 * 0.5) * powr(fast::max(0.0, dot(_15011, _19140)), _19139.w)) * (0.5 / fast::max((_15024 * sqrt(((_15006 * _15006) * _15033) + _15027)) + (_15006 * sqrt(((_15024 * _15024) * _15033) + _15027)), 9.9999997473787516355514526367188e-05))) * _15006));
                    }
                    _19217 = _19209;
                    _19212 = _19210;
                    _19211 = _11432;
                }
                else
                {
                    _19217 = float3(0.0);
                    _19212 = float3(0.0);
                    _19211 = float3(0.0);
                }
                float3 _19226;
                float3 _19227;
                float3 _19228;
                if (_10925 > 0.0)
                {
                    float3 _10963 = float3(_10925);
                    bool _15137;
                    if (_4003)
                    {
                        _15137 = (_1079._m7 & 120) == 0;
                    }
                    else
                    {
                        _15137 = _4003;
                    }
                    float3 _15140 = fast::normalize(_4064._m1);
                    float3 _19214;
                    _19214 = float3(0.0);
                    float3 _20774;
                    for (int _19213 = 0; _19213 < _358._m27; _19214 = _20774, _19213++)
                    {
                        float _15153 = dot(_358._m29[_19213]._m0.xyz, _15140);
                        float _19303;
                        if (_15137)
                        {
                            _19303 = fast::max(0.0, _15153);
                        }
                        else
                        {
                            _19303 = abs(_15153);
                        }
                        if (_19303 <= 0.0)
                        {
                            _20774 = _19214;
                            continue;
                        }
                        float _19305;
                        if (_358._m29[_19213]._m5 > 0.0)
                        {
                            _19305 = mix(1.0, _1676.sample(_1676Smplr, (((_4064._m0.xy + (_358._m41.xy * (_358._m41.z - _4064._m0.z))) - _358._m40.xy) * _358._m40.zw), level(0.0)).x, _358._m29[_19213]._m5 * fast::clamp(1.0 - ((_4064._m0.z - _358._m41.z) * _358._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _19305 = 1.0;
                        }
                        float _19318;
                        if (_19305 > 0.0)
                        {
                            float _19308;
                            do
                            {
                                int _15269 = _358._m29[_19213]._m3 - 1;
                                if (_15269 < 0)
                                {
                                    _19308 = 1.0;
                                    break;
                                }
                                float4 _15350 = _358._m29[_19213]._m7[_15269] * float4(_4064._m0 + (_15140 * _358._m29[_19213]._m2[_15269 / 4][spvSMod(_15269, 4)]), 1.0);
                                float _15353 = _15350.x * 0.5;
                                float _15354 = _15353 + 0.5;
                                float _15357 = _15350.y * 0.5;
                                float _15358 = 0.5 - _15357;
                                float _15360 = _15350.z;
                                float _15378 = fast::min(fast::min(_15354, _15358), fast::min(0.5 - _15353, _15357 + 0.5)) - ((float2(1.0) / float2(int3(_1792.get_width(), _1792.get_height(), _1792.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_15378, 0.0) || _15378 < 0.0))
                                {
                                    _19308 = 1.0;
                                    break;
                                }
                                float4 _15305 = float4(_15354, _15358, float(_358._m29[_19213]._m4 + _15269), _15360);
                                float _15307 = _1792.sample_compare(_1792Smplr, _15305.xy, uint(rint(_15305.z)), _15360);
                                float _19307;
                                if (_358._m29[_19213]._m6 > 0.0)
                                {
                                    _19307 = mix(1.0, _15307, fast::clamp(_15378 / _358._m29[_19213]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19307 = _15307;
                                }
                                _19308 = _19307;
                                break;
                            } while(false);
                            _19318 = _19305 * _19308;
                        }
                        else
                        {
                            _19318 = _19305;
                        }
                        float3 _15400 = (_358._m29[_19213]._m1.xyz * _358._m29[_19213]._m1.w) * _358._m13;
                        _20774 = _19214 + ((powr(fast::max(mix(float3(dot(_15400, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _15400, float3(_358._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19303) * _19318);
                    }
                    _19228 = mix(_19211, _4064._m9, _10963);
                    _19227 = mix(_19212, _4064._m10 + _19214, _10963);
                    _19226 = _19217 * (1.0 - _10925);
                }
                else
                {
                    _19228 = _19211;
                    _19227 = _19212;
                    _19226 = _19217;
                }
                float4 _4554 = out.m_3998;
                float3 _15434 = powr(fast::max((powr(fast::max(_4554.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _19228 + _19227, float3(_1079._m18))) + (_19226 * _1079._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3998.x = _15434.x;
                out.m_3998.y = _15434.y;
                out.m_3998.z = _15434.z;
            }
            if ((_1079._m13 & 262144) == 262144)
            {
                float4 _4579 = out.m_3998;
                float3 _4581 = _4579.xyz + (_18858.xyz * _1079._m19);
                out.m_3998.x = _4581.x;
                out.m_3998.y = _4581.y;
                out.m_3998.z = _4581.z;
            }
            float4 _4589 = out.m_3998;
            float4 _19301;
            do
            {
                float _15567 = _358._m6.w * _358._m34;
                float3 _15641 = transpose(float3x3(_358._m2[0].xyz, _358._m2[1].xyz, _358._m2[2].xyz)) * _358._m2[3].xyz;
                float3 _15642 = -_15641;
                float _15594 = _15642.z;
                float _15598 = fast::min(_15594, _4064._m0.z);
                float _15602 = fast::max(_15594, _4064._m0.z);
                float _15605 = _15602 - _15598;
                float _19278;
                if (_15605 > 1.0)
                {
                    _19278 = ((fast::min(_15602, _358._m35) - fast::min(_15598, _358._m35)) + (_358._m37 * (exp((-fast::max(fast::max(_15598, _358._m35) - _358._m35, 0.0)) / _358._m37) - exp((-fast::max(fast::max(_15602, _358._m35) - _358._m35, 0.0)) / _358._m37)))) / _15605;
                }
                else
                {
                    _19278 = exp((-fast::max((0.5 * (_15598 + _15602)) - _358._m35, 0.0)) / _358._m37);
                }
                float _15581 = _15567 * smoothstep(_358._m7.x, fast::max(_358._m7.y, _358._m7.x + 1.0), _4074 * mix(_19278, 1.0, _358._m36));
                float _19283;
                do
                {
                    if (_358._m6.w <= 0.0)
                    {
                        _19283 = 0.0;
                        break;
                    }
                    float _19279;
                    do
                    {
                        if (_358._m28.y <= 0.0)
                        {
                            _19279 = 0.0;
                            break;
                        }
                        _19279 = smoothstep(_358._m28.x, fast::max(_358._m28.y, _358._m28.x + 1.0), distance(_15642, _4064._m0));
                        break;
                    } while(false);
                    float _19282;
                    do
                    {
                        if (_358._m7.w <= 0.0)
                        {
                            _19282 = 0.0;
                            break;
                        }
                        float _19281;
                        _19281 = 0.0;
                        for (int _19280 = 0; _19280 < 16; )
                        {
                            float2 _15809 = mix(_15642.xy, _4064._m0.xy, float2((float(_19280) + 0.5) * 0.0625));
                            float2 _15820 = fast::min(_15809 - _358._m8.xy, _358._m8.zw - _15809);
                            _19281 += (1.0 - smoothstep(0.0, _358._m7.w, fast::min(_15820.x, _15820.y)));
                            _19280++;
                            continue;
                        }
                        _19282 = 1.0 - exp(-(((_19281 * 0.375) * distance(_15642.xy, _4064._m0.xy)) / _358._m7.w));
                        break;
                    } while(false);
                    _19283 = _358._m6.w * fast::max(_19279, _19282);
                    break;
                } while(false);
                float _19290;
                if ((_1079._m13 & 16777216) == 16777216)
                {
                    _19290 = 1.0 - smoothstep(_1079._m23, _1079._m24, _4074);
                }
                else
                {
                    _19290 = 1.0;
                }
                if ((_1079._m13 & 67108864) == 67108864)
                {
                    float3 _15476 = mix(_4589.xyz, _358._m6.xyz, float3(_15581));
                    float4 _18730;
                    _18730.x = _15476.x;
                    _18730.y = _15476.y;
                    _18730.z = _15476.z;
                    float3 _15860 = fast::normalize(_4064._m0 + _15641);
                    float4 _15894 = _950.sample(_950Smplr, float3(-_15860.x, _15860.yz));
                    float _15917 = fast::max(dot(_15860, _358._m31.xyz), 0.0);
                    float _15921 = 1.0 - abs(_15860.z);
                    float _19296;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _19296 = 0.0;
                            break;
                        }
                        float3 _15976 = fast::normalize(_15860);
                        float _15978 = _15976.z;
                        float _19295;
                        if (_15978 > 0.0)
                        {
                            _19295 = fast::clamp((fast::max(_358._m35 - _15594, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_15594, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_15978 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19295 = 1.0;
                        }
                        _19296 = (_15567 * (1.0 - smoothstep(0.0, _358._m7.z, _15978))) * mix(_19295, 1.0, _358._m36);
                        break;
                    } while(false);
                    _19301 = float4(mix(_18730.xyz, mix((_15894.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_15917 * _15917) * _15917) * _15917) * _15921) * _15921) + (0.5 * powr(_15917, 64.0)))), _358._m6.xyz, float3(fast::max(_19296, _358._m6.w * _358._m30.w))), float3(_19283)), _4589.w * _19290);
                    break;
                }
                float4 _19302;
                if (_1079._m25 < 0.0)
                {
                    if (_19290 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _15517 = mix(_4589.xyz, _358._m6.xyz, float3(_15581));
                    float4 _18752 = _4589;
                    _18752.x = _15517.x;
                    _18752.y = _15517.y;
                    _18752.z = _15517.z;
                    float3 _16061 = fast::normalize(_4064._m0 + _15641);
                    float4 _16095 = _950.sample(_950Smplr, float3(-_16061.x, _16061.yz));
                    float _16118 = fast::max(dot(_16061, _358._m31.xyz), 0.0);
                    float _16122 = 1.0 - abs(_16061.z);
                    float _19292;
                    do
                    {
                        if (_358._m7.z <= 0.0)
                        {
                            _19292 = 0.0;
                            break;
                        }
                        float3 _16177 = fast::normalize(_16061);
                        float _16179 = _16177.z;
                        float _19291;
                        if (_16179 > 0.0)
                        {
                            _19291 = fast::clamp((fast::max(_358._m35 - _15594, 0.0) + (_358._m37 * exp((-fast::max(fast::max(_15594, _358._m35) - _358._m35, 0.0)) / _358._m37))) / (_16179 * _358._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19291 = 1.0;
                        }
                        _19292 = (_15567 * (1.0 - smoothstep(0.0, _358._m7.z, _16179))) * mix(_19291, 1.0, _358._m36);
                        break;
                    } while(false);
                    float3 _15530 = mix(_18752.xyz, mix((_16095.xyz * _358._m30.xyz) + (_358._m33.xyz * ((((((_16118 * _16118) * _16118) * _16118) * _16122) * _16122) + (0.5 * powr(_16118, 64.0)))), _358._m6.xyz, float3(fast::max(_19292, _358._m6.w * _358._m30.w))), float3(_19283));
                    float4 _18765 = _18752;
                    _18765.x = _15530.x;
                    _18765.y = _15530.y;
                    _18765.z = _15530.z;
                    _19302 = _18765;
                }
                else
                {
                    _19302 = mix(float4(_1079._m25, _1079._m25, _1079._m25, _1079._m26), _4589, float4(((1.0 - _15581) * (1.0 - _19283)) * _19290));
                }
                _19301 = _19302;
                break;
            } while(false);
            out.m_3998 = _19301;
        }
        if (_358._m26 == 1)
        {
            float3 _20135;
            do
            {
                int3 _16306 = clamp(int3(floor(((_4064._m0 - _358._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_358._m5._m3.xyz) - int3(1));
                int _16333 = (((((_16306.z * int(_358._m5._m3.y)) + _16306.y) * int(_358._m5._m3.x)) + _16306.x) * 2) + 1;
                if (_1408._m0[_16333] < 3)
                {
                    _20135 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1408._m0[_16333] < 6)
                    {
                        _20135 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1408._m0[_16333] < 9)
                        {
                            _20135 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _20135 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3998.x = _20135.x;
            out.m_3998.y = _20135.y;
            out.m_3998.z = _20135.z;
        }
        break;
    } while(false);
    return out;
}

