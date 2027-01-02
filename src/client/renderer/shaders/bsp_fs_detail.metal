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

struct _301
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

struct _378
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _383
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

struct _385
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _378 _m5;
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
    _383 _m29[2];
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

struct _1106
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

struct _1430
{
    int _m0[1];
};

struct _1447
{
    int _m0[1];
};

struct _4343
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4345
{
    int _m0;
    _4343 _m1[1];
};

struct _4375
{
    int _m0;
    _4343 _m1[1];
};

struct _4382
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _37402 = {};
constant float3 _37406 = {};
constant float4 _37416 = {};
constant float4 _40476 = {};

constant spvUnsafeArray<float2, 16> _3696 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5237 [[color(0)]];
    float m_5383 [[color(1)]];
};

struct main0_in
{
    float3 m_5205_m0 [[user(locn0)]];
    float3 m_5205_m1 [[user(locn1)]];
    float3 m_5205_m2 [[user(locn2)]];
    float3 m_5205_m3 [[user(locn3)]];
    float3 m_5205_m4 [[user(locn4)]];
    float3 m_5205_m5 [[user(locn5)]];
    float2 m_5205_m6 [[user(locn6)]];
    float3 m_5205_m7 [[user(locn7)]];
    float4 m_5205_m8 [[user(locn8)]];
    float3 m_5205_m9 [[user(locn9)]];
    float3 m_5205_m10 [[user(locn10)]];
    float m_5205_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _385& _387 [[buffer(0)]], constant _4382& _4384 [[buffer(1)]], constant _1106& _1108 [[buffer(2)]], const device _4345& _4347 [[buffer(3)]], const device _4375& _4377 [[buffer(4)]], const device _1430& _1432 [[buffer(5)]], const device _1447& _1449 [[buffer(6)]], texture2d_array<float> _1084 [[texture(0)]], depth2d<float> _3431 [[texture(1)]], depth2d<float> _3442 [[texture(2)]], depth2d<float> _3453 [[texture(3)]], depth2d<float> _3464 [[texture(4)]], depth2d<float> _3475 [[texture(5)]], depth2d<float> _3482 [[texture(6)]], texture3d<float> _1506 [[texture(7)]], texture3d<float> _1521 [[texture(8)]], texturecube<float> _979 [[texture(9)]], texture2d<float> _1242 [[texture(10)]], texture2d<float> _1246 [[texture(11)]], texture2d<float> _5202 [[texture(12)]], texture2d_array<float> _5439 [[texture(13)]], depth2d_array<float> _2991 [[texture(14)]], texture2d<float> _2875 [[texture(15)]], sampler _1084Smplr [[sampler(0)]], sampler _3431Smplr [[sampler(1)]], sampler _3442Smplr [[sampler(2)]], sampler _3453Smplr [[sampler(3)]], sampler _3464Smplr [[sampler(4)]], sampler _3475Smplr [[sampler(5)]], sampler _3482Smplr [[sampler(6)]], sampler _1506Smplr [[sampler(7)]], sampler _1521Smplr [[sampler(8)]], sampler _979Smplr [[sampler(9)]], sampler _1242Smplr [[sampler(10)]], sampler _1246Smplr [[sampler(11)]], sampler _5202Smplr [[sampler(12)]], sampler _5439Smplr [[sampler(13)]], sampler _2991Smplr [[sampler(14)]], sampler _2875Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _301 _5205 = {};
    _5205._m0 = in.m_5205_m0;
    _5205._m1 = in.m_5205_m1;
    _5205._m2 = in.m_5205_m2;
    _5205._m3 = in.m_5205_m3;
    _5205._m4 = in.m_5205_m4;
    _5205._m5 = in.m_5205_m5;
    _5205._m6 = in.m_5205_m6;
    _5205._m7 = in.m_5205_m7;
    _5205._m8 = in.m_5205_m8;
    _5205._m9 = in.m_5205_m9;
    _5205._m10 = in.m_5205_m10;
    _5205._m11 = in.m_5205_m11;
    do
    {
        out.m_5383 = gl_FragCoord.z;
        if (_387._m25 != 0)
        {
            out.m_5237 = float4(1.0);
            break;
        }
        bool _5397 = _1108._m13 == 0;
        bool _5405;
        if (_5397)
        {
            _5405 = (_1108._m7 & 24576) != 0;
        }
        else
        {
            _5405 = _5397;
        }
        bool _5412;
        if (_5405)
        {
            _5412 = (_1108._m7 & 112) == 0;
        }
        else
        {
            _5412 = _5405;
        }
        bool _5418;
        if (_5412)
        {
            _5418 = _4384._m2 >= 0;
        }
        else
        {
            _5418 = _5412;
        }
        if (_5418)
        {
            float2 _5429 = gl_FragCoord.xy / float2(_387._m0.zw);
            float2 _39655;
            if (_4384._m3 != 0)
            {
                float2 _33639 = _5429;
                _33639.x = 1.0 - _5429.x;
                _39655 = _33639;
            }
            else
            {
                _39655 = _5429;
            }
            float3 _5447 = float3(_39655, float(_4384._m2));
            out.m_5237 = float4(_5439.sample(_5439Smplr, _5447.xy, uint(rint(_5447.z))).xyz, 1.0);
            break;
        }
        float _6050;
        float3 _5458 = fast::normalize(-_5205._m2);
        float _5462 = length(_5205._m2);
        float2 _5467;
        _5467.x = _1084.calculate_clamped_lod(_1084Smplr, _5205._m6);
        _5467.y = _1084.calculate_unclamped_lod(_1084Smplr, _5205._m6);
        float2 _37454;
        do
        {
            _6050 = _1108._m11;
            if (_6050 == 0.0)
            {
                _37454 = _5205._m6;
                break;
            }
            float _6249 = 1.0 - fast::clamp((_5462 - _387._m17) * 0.001953125, 0.0, 1.0);
            if (_6249 <= 0.0)
            {
                _37454 = _5205._m6;
                break;
            }
            float3 _6082 = fast::normalize(_5458 * float3x3(_5205._m4, _5205._m5, _5205._m3));
            float2 _6095 = ((_6082.xy / float2(fast::max(_6082.z, 0.100000001490116119384765625))) * _6050) * _6050;
            float _6101 = length(_6095) / exp2(_5467.y);
            float _6105 = fast::clamp((_6101 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6249;
            if (_6105 <= 0.0)
            {
                _37454 = _5205._m6;
                break;
            }
            float _6125 = fast::clamp(ceil(((_6101 * _6105) * 2.0) * _387._m20), 1.0, 64.0 * _387._m20);
            float2 _6135 = (_6095 * _6105) * (float2(1.0) / float2(int3(_1084.get_width(), _1084.get_height(), _1084.get_array_size()).xy));
            float2 _6138 = _6135 / float2(_6125);
            float _6140 = 1.0 / _6125;
            float2 _6150 = _5205._m6 + (_6135 * (1.0 - _1108._m12));
            float3 _6274 = float3(_6150, 1.0);
            float _6267 = 1.0 - _1084.sample(_1084Smplr, _6274.xy, uint(rint(_6274.z)), level(_5467.y)).w;
            float _37440;
            float _37441;
            float _37444;
            float _37446;
            float2 _37450;
            float2 _37452;
            float2 _37452_copy;
            _37452 = _6150;
            _37450 = _6150;
            _37446 = 0.0;
            _37444 = _6267;
            _37441 = _6267;
            _37440 = 0.0;
            for (int _37439 = 0; (_37439 < int(_6125)) && (_37440 < _37441); )
            {
                float2 _6174 = _37452 - _6138;
                float3 _6292 = float3(_6174, 1.0);
                _37452_copy = _37452;
                _37452 = _6174;
                _37450 = _37452_copy;
                _37446 = _37440;
                _37444 = _37441;
                _37441 = 1.0 - _1084.sample(_1084Smplr, _6292.xy, uint(rint(_6292.z)), level(_5467.y)).w;
                _37440 += _6140;
                _37439++;
                continue;
            }
            float _37443;
            float _37445;
            float _37447;
            float _37448;
            float2 _37449;
            float2 _37451;
            _37451 = _37452;
            _37449 = _37450;
            _37448 = _37440;
            _37447 = _37441;
            _37445 = _37446;
            _37443 = _37444;
            for (int _37442 = 0; _37442 < _387._m22; )
            {
                float2 _6195 = _37449 + _37451;
                float2 _6196 = _6195 * 0.5;
                float _6199 = _37445 + _37448;
                float _6200 = _6199 * 0.5;
                float3 _6310 = float3(_6196, 1.0);
                float _6303 = 1.0 - _1084.sample(_1084Smplr, _6310.xy, uint(rint(_6310.z)), level(_5467.y)).w;
                bool _6207 = _6200 < _6303;
                bool2 _40478 = bool2(_6207);
                _37451 = select(_6196, _37451, _40478);
                _37449 = select(_37449, _6196, _40478);
                _37448 = _6207 ? _37448 : _6200;
                _37447 = _6207 ? _37447 : _6303;
                _37445 = _6207 ? _6200 : _37445;
                _37443 = _6207 ? _6303 : _37443;
                _37442++;
                continue;
            }
            float _6223 = _37443 - _37445;
            _37454 = mix(_37449, _37451, float2(fast::clamp(_6223 / fast::max(_6223 - (_37447 - _37448), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5397)
        {
            float3 _6320 = float3(_37454, 0.0);
            float4 _6321 = _1084.sample(_1084Smplr, _6320.xy, uint(rint(_6320.z)));
            float4 _38720;
            if (_387._m26 == 2)
            {
                float3 _38718;
                do
                {
                    int3 _6381 = clamp(int3(floor(((_5205._m0 - _387._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_387._m5._m3.xyz) - int3(1));
                    int _6408 = (((((_6381.z * int(_387._m5._m3.y)) + _6381.y) * int(_387._m5._m3.x)) + _6381.x) * 2) + 1;
                    if (_1432._m0[_6408] < 3)
                    {
                        _38718 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1432._m0[_6408] < 6)
                        {
                            _38718 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1432._m0[_6408] < 9)
                            {
                                _38718 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _38718 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6330 = _38718 * (0.5 + dot(_6321.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33645 = _6321;
                _33645.x = _6330.x;
                _33645.y = _6330.y;
                _33645.z = _6330.z;
                _38720 = _33645;
            }
            else
            {
                _38720 = _6321;
            }
            out.m_5237 = _38720;
            out.m_5237 *= _5205._m8;
            float _6427 = _5462 - _387._m17;
            float _6429 = fast::clamp(_6427 * 0.0078125, 0.0, 1.0);
            float3 _38823;
            float3 _38824;
            float3 _38829;
            float4 _38844;
            float3 _38848;
            if (_6429 < 1.0)
            {
                float4 _38751;
                float3 _38752;
                if ((_1108._m13 & 131072) == 131072)
                {
                    float _6506 = powr(1.0 + _1108._m10, 4.0);
                    _38752 = fast::normalize(_5205._m3);
                    _38751 = float4(_38720.xyz * powr(8.0 / (_6506 + 2.0), 0.4545454680919647216796875), _6506);
                }
                else
                {
                    float3 _6568 = float3(_37454, 1.0);
                    float3 _6579 = float3(_1108._m9, _1108._m9, 1.0);
                    float3 _6606 = float3(_37454, 2.0);
                    float4 _6607 = _1084.sample(_1084Smplr, _6606.xy, uint(rint(_6606.z)));
                    float2 _6616;
                    _6616.x = _1084.calculate_clamped_lod(_1084Smplr, _37454);
                    _6616.y = _1084.calculate_unclamped_lod(_1084Smplr, _37454);
                    float3 _6627 = (_1084.sample(_1084Smplr, _6568.xy, uint(rint(_6568.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                    float3 _6639 = (_1084.sample(_1084Smplr, _6568.xy, uint(rint(_6568.z)), level(fast::max(1.0, _6616.x))).xyz * 2.0) - float3(1.0);
                    float _6677 = length(_6627);
                    float _6683 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _6616.x, 0.0, 1.0);
                    float _6700 = length(_6639);
                    float _6656 = powr(1.0 + (_1108._m10 * _6607.w), 4.0);
                    _38752 = fast::normalize(float3x3(_5205._m4, _5205._m5, _5205._m3) * (((_1084.sample(_1084Smplr, _6568.xy, uint(rint(_6568.z))).xyz * 2.0) - float3(1.0)) * _6579));
                    _38751 = float4(_6607.xyz, _6656 * fast::min(1.0 / (1.0 + (_6656 * ((1.0 / fast::clamp(length((_6627 * (fast::min(_6677 + _6683, fast::max(_6677, 1.0)) / _6677)) * _6579), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6656 * ((1.0 / fast::clamp(length((_6639 * (fast::min(_6700 + _6683, fast::max(_6700, 1.0)) / _6700)) * _6579), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6758 = powr(fast::max(_38751.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _6555 = _6758.x;
                float4 _33652 = _38751;
                _33652.x = _6555;
                float _6557 = _6758.y;
                _33652.y = _6557;
                float _6559 = _6758.z;
                _33652.z = _6559;
                float _6766 = fract(sin(dot(_5205._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6441 = sin(_6766);
                float _6443 = cos(_6766);
                float3 _6881 = fast::normalize(_5205._m1);
                float _6902 = 0.5 * _6881.z;
                float4 _6941 = _1521.sample(_1521Smplr, _5205._m7);
                float4 _6947 = _1521.sample(_1521Smplr, _5205._m7);
                float _6913 = fast::max(0.25, _6941.y) * (1.0 - (_6947.x * _387._m16));
                float3 _38754;
                _38754 = float3(0.0);
                for (int _38753 = 0; _38753 < _387._m27; )
                {
                    float3 _7000 = (_387._m29[_38753]._m1.xyz * _387._m29[_38753]._m1.w) * _387._m13;
                    _38754 += (powr(fast::max(mix(float3(dot(_7000, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7000, float3(_387._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_387._m29[_38753]._m0.z, 0.0));
                    _38753++;
                    continue;
                }
                float3 _6936 = (powr(fast::max((powr(float3(2.0) + _979.sample(_979Smplr, _6881, level(6.0)).xyz, float3(2.0)) * float3(_387._m12)) * _6913, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6902)) + (((_38754 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6913), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6902));
                float3 _38766;
                float3 _38769;
                if (_387._m23 == 0)
                {
                    int3 _7041 = clamp(int3(floor(((_5205._m0 - _387._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_387._m5._m3.xyz) - int3(1));
                    int _7062 = ((((_7041.z * int(_387._m5._m3.y)) + _7041.y) * int(_387._m5._m3.x)) + _7041.x) * 2;
                    int _7068 = _7062 + 1;
                    float3 _38767;
                    float3 _38770;
                    _38770 = float3(0.0);
                    _38767 = float3(0.0);
                    float3 _39623;
                    float3 _39624;
                    for (int _38755 = 0; _38755 < _1432._m0[_7068]; _38770 = _39624, _38767 = _39623, _38755++)
                    {
                        int _6811 = _1432._m0[_7062] + _38755;
                        do
                        {
                            float3 _7108 = _4347._m1[_1449._m0[_6811]]._m0.xyz - _5205._m0;
                            float _7117 = fast::clamp(1.0 - (length(_7108) / _4347._m1[_1449._m0[_6811]]._m0.w), 0.0, 1.0);
                            if (_7117 <= 0.0)
                            {
                                _39624 = _38770;
                                _39623 = _38767;
                                break;
                            }
                            float3 _7131 = fast::normalize(_387._m2 * float4(_7108, 0.0)).xyz;
                            bool _7142 = _1108._m13 != 0;
                            float _7146 = dot(_7131, _38752);
                            float _39439;
                            if ((((_1108._m7 & 112) != int(0u)) || ((_1108._m7 & 8) != int(0u))) || _7142)
                            {
                                _39439 = abs(_7146);
                            }
                            else
                            {
                                _39439 = fast::max(0.0, _7146);
                            }
                            if ((_7117 * _39439) <= 0.0)
                            {
                                _39624 = _38770;
                                _39623 = _38767;
                                break;
                            }
                            float3 _7238 = (_4347._m1[_1449._m0[_6811]]._m1.xyz * _4347._m1[_1449._m0[_6811]]._m1.w) * _387._m13;
                            float3 _7251 = powr(fast::max(mix(float3(dot(_7238, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7238, float3(_387._m14)) * _7117, float3(0.0)), float3(2.2000000476837158203125));
                            float _39497;
                            do
                            {
                                if (_4347._m1[_1449._m0[_6811]]._m2.x < 0.0)
                                {
                                    _39497 = 1.0;
                                    break;
                                }
                                float2 _7314 = float2(int2(_3431.get_width(), _3431.get_height()));
                                float2 _7321 = _4347._m1[_1449._m0[_6811]]._m2 / _7314;
                                float3 _7331 = _5205._m0 - _4347._m1[_1449._m0[_6811]]._m0.xyz;
                                float _7343 = ((_4347._m1[_1449._m0[_6811]]._m0.w * 3.0) * (length(_7331) / _4347._m1[_1449._m0[_6811]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7365 = (_5205._m0 + ((_5205._m1 * _7343) * (1.0 - fast::max(dot(_5205._m1, fast::normalize(-_7331)), 0.0)))) - _4347._m1[_1449._m0[_6811]]._m0.xyz;
                                float _7371 = length(_7365) / _4347._m1[_1449._m0[_6811]]._m0.w;
                                float3 _7502 = abs(_7365);
                                float _7504 = _7502.x;
                                float _7506 = _7502.y;
                                bool _7507 = _7504 >= _7506;
                                bool _7515;
                                if (_7507)
                                {
                                    _7515 = _7504 >= _7502.z;
                                }
                                else
                                {
                                    _7515 = _7507;
                                }
                                int _39442;
                                if (_7515)
                                {
                                    _39442 = (_7365.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7541 = _7506 >= _7504;
                                    bool _7549;
                                    if (_7541)
                                    {
                                        _7549 = _7506 >= _7502.z;
                                    }
                                    else
                                    {
                                        _7549 = _7541;
                                    }
                                    int _39444;
                                    if (_7549)
                                    {
                                        _39444 = (_7365.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _39444 = (_7365.z > 0.0) ? 4 : 5;
                                    }
                                    _39442 = _39444;
                                }
                                float3 _39447;
                                float3 _39452;
                                if (_39442 == 0)
                                {
                                    _39452 = float3(0.0, -1.0, 0.0);
                                    _39447 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _39448;
                                    float3 _39453;
                                    if (_39442 == 1)
                                    {
                                        _39453 = float3(0.0, -1.0, 0.0);
                                        _39448 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _39449;
                                        float3 _39454;
                                        if (_39442 == 2)
                                        {
                                            _39454 = float3(0.0, 0.0, 1.0);
                                            _39449 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7613 = _39442 == 3;
                                            float3 _39450;
                                            if (_7613)
                                            {
                                                _39450 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _39450 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_39442 == 4));
                                            }
                                            _39454 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7613));
                                            _39449 = _39450;
                                        }
                                        _39453 = _39454;
                                        _39448 = _39449;
                                    }
                                    _39452 = _39453;
                                    _39447 = _39448;
                                }
                                float2 _7383 = float2(0.5) / _7314;
                                float2 _7386 = _7321 + _7383;
                                float2 _7392 = (_7321 + float2(0.03125)) - _7383;
                                float _7399 = _7117 * fast::clamp(1.0 - (_5462 * 0.00048828125), 0.0, 1.0);
                                int _39457;
                                if (_7399 > 0.300000011920928955078125)
                                {
                                    _39457 = 1;
                                }
                                else
                                {
                                    _39457 = (_7399 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7412 = max(1, (_387._m18 / _39457));
                                float _39459;
                                _39459 = 0.0;
                                float _7486;
                                for (int _39458 = 0; _39458 < _7412; _39459 = _7486, _39458++)
                                {
                                    float3 _7458 = _7365 + (((_39447 * ((_6443 * _3696[_39458].x) - (_6441 * _3696[_39458].y))) - (_39452 * ((_6441 * _3696[_39458].x) + (_6443 * _3696[_39458].y)))) * _7343);
                                    float3 _7630 = abs(_7458);
                                    float _7632 = _7630.x;
                                    float _7634 = _7630.y;
                                    bool _7635 = _7632 >= _7634;
                                    bool _7643;
                                    if (_7635)
                                    {
                                        _7643 = _7632 >= _7630.z;
                                    }
                                    else
                                    {
                                        _7643 = _7635;
                                    }
                                    float _39460;
                                    float _39465;
                                    float _39470;
                                    int _39475;
                                    if (_7643)
                                    {
                                        bool _7649 = _7458.x > 0.0;
                                        float _39461;
                                        if (_7649)
                                        {
                                            _39461 = -_7458.z;
                                        }
                                        else
                                        {
                                            _39461 = _7458.z;
                                        }
                                        _39475 = _7649 ? 0 : 1;
                                        _39470 = _7632;
                                        _39465 = -_7458.y;
                                        _39460 = _39461;
                                    }
                                    else
                                    {
                                        bool _7669 = _7634 >= _7632;
                                        bool _7677;
                                        if (_7669)
                                        {
                                            _7677 = _7634 >= _7630.z;
                                        }
                                        else
                                        {
                                            _7677 = _7669;
                                        }
                                        float _39462;
                                        float _39467;
                                        float _39472;
                                        int _39477;
                                        if (_7677)
                                        {
                                            bool _7683 = _7458.y > 0.0;
                                            float _39468;
                                            if (_7683)
                                            {
                                                _39468 = _7458.z;
                                            }
                                            else
                                            {
                                                _39468 = -_7458.z;
                                            }
                                            _39477 = _7683 ? 2 : 3;
                                            _39472 = _7634;
                                            _39467 = _39468;
                                            _39462 = _7458.x;
                                        }
                                        else
                                        {
                                            bool _7701 = _7458.z > 0.0;
                                            float _39464;
                                            if (_7701)
                                            {
                                                _39464 = _7458.x;
                                            }
                                            else
                                            {
                                                _39464 = -_7458.x;
                                            }
                                            _39477 = _7701 ? 4 : 5;
                                            _39472 = _7630.z;
                                            _39467 = -_7458.y;
                                            _39462 = _39464;
                                        }
                                        _39475 = _39477;
                                        _39470 = _39472;
                                        _39465 = _39467;
                                        _39460 = _39462;
                                    }
                                    float2 _7726 = (float2(_39460, _39465) / float2(2.0 * _39470)) + float2(0.5);
                                    _7726.y = 1.0 - _7726.y;
                                    float3 _7482 = float3(fast::clamp(_7321 + (_7726 * float2(0.03125)), _7386, _7392), _7371);
                                    float _39480;
                                    do
                                    {
                                        if (_39475 == 0)
                                        {
                                            _39480 = _3431.sample_compare(_3431Smplr, _7482.xy, _7371);
                                            break;
                                        }
                                        else
                                        {
                                            if (_39475 == 1)
                                            {
                                                _39480 = _3442.sample_compare(_3442Smplr, _7482.xy, _7371);
                                                break;
                                            }
                                            else
                                            {
                                                if (_39475 == 2)
                                                {
                                                    _39480 = _3453.sample_compare(_3453Smplr, _7482.xy, _7371);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_39475 == 3)
                                                    {
                                                        _39480 = _3464.sample_compare(_3464Smplr, _7482.xy, _7371);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_39475 == 4)
                                                        {
                                                            _39480 = _3475.sample_compare(_3475Smplr, _7482.xy, _7371);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _39480 = _3482.sample_compare(_3482Smplr, _7482.xy, _7371);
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
                                    _7486 = _39459 + _39480;
                                }
                                _39497 = _39459 / float(_7412);
                                break;
                            } while(false);
                            if (_39497 <= 0.0)
                            {
                                _39624 = _38770;
                                _39623 = _38767;
                                break;
                            }
                            bool _7179 = !_7142;
                            bool _7185;
                            if (_7179)
                            {
                                _7185 = _387._m19 != 0;
                            }
                            else
                            {
                                _7185 = _7179;
                            }
                            float _39610;
                            if (_7185)
                            {
                                float _39577;
                                do
                                {
                                    float3 _7820 = fast::normalize(float3(dot(_7131, _5205._m4), dot(_7131, _5205._m5), dot(_7131, _5205._m3)));
                                    float2 _7833 = ((_7820.xy / float2(fast::max(_7820.z, 0.100000001490116119384765625))) * _6050) * _6050;
                                    float _7839 = length(_7833) / exp2(_5467.y);
                                    float _7941 = fast::clamp((_7839 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7941 <= 0.0)
                                    {
                                        _39577 = 1.0;
                                        break;
                                    }
                                    float3 _7948 = float3(_37454, 1.0);
                                    float4 _7950 = _1084.sample(_1084Smplr, _7948.xy, uint(rint(_7948.z)), level(_5467.y));
                                    float _7951 = _7950.w;
                                    float _7852 = 1.0 - _7951;
                                    float _7855 = _7941 * _7852;
                                    float _7872 = fast::clamp(ceil(((_7839 * _7855) * 2.0) * _387._m21), 1.0, 16.0 * _387._m21);
                                    float3 _7889 = float3((_7833 * _7855) * (float2(1.0) / float2(int3(_1084.get_width(), _1084.get_height(), _1084.get_array_size()).xy)), _7852) / float3(_7872);
                                    float _39572;
                                    float3 _39575;
                                    _39575 = float3(_37454, _7951);
                                    _39572 = 0.0;
                                    int _39571 = 0;
                                    for (;;)
                                    {
                                        bool _7901 = _39571 < int(_7872);
                                        bool _7907;
                                        if (_7901)
                                        {
                                            _7907 = (_39572 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7907 = _7901;
                                        }
                                        if (_7907)
                                        {
                                            float3 _7911 = _39575 + _7889;
                                            float3 _7958 = float3(_7911.xy, 1.0);
                                            _39575 = _7911;
                                            _39572 = fast::max(_39572, _1084.sample(_1084Smplr, _7958.xy, uint(rint(_7958.z)), level(_5467.y)).w - _7911.z);
                                            _39571++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39577 = fast::clamp(1.0 - (_39572 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7192 = _39497 * _39577;
                                if (_7192 <= 0.0)
                                {
                                    _39624 = _38770;
                                    _39623 = _38767;
                                    break;
                                }
                                _39610 = _7192;
                            }
                            else
                            {
                                _39610 = _39497;
                            }
                            float _7980 = fast::max(0.0, _7146);
                            float3 _7985 = fast::normalize(_7131 + _5458);
                            float _7998 = fast::max(0.0, dot(_5458, _38752));
                            float _8000 = _38751.w + 2.0;
                            float _8001 = 2.0 / _8000;
                            float _8007 = 1.0 - _8001;
                            float _8060 = 1.0 - fast::clamp(fast::max(0.0, dot(_7985, _5458)), 0.0, 1.0);
                            float _8063 = _8060 * _8060;
                            _39624 = _38770 + ((_7251 * _39439) * _39610);
                            _39623 = _38767 + (((_7251 * _39610) * (_33652.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6555, fast::max(_6557, _6559)), 0.0, 1.0)) - _33652.xyz) * ((_8063 * _8063) * _8060)))) * ((((_8000 * 0.5) * powr(fast::max(0.0, dot(_7985, _38752)), _38751.w)) * (0.5 / fast::max((_7998 * sqrt(((_7980 * _7980) * _8007) + _8001)) + (_7980 * sqrt(((_7998 * _7998) * _8007) + _8001)), 9.9999997473787516355514526367188e-05))) * _7980));
                            break;
                        } while(false);
                    }
                    _38769 = _38770;
                    _38766 = _38767;
                }
                else
                {
                    _38769 = float3(0.0);
                    _38766 = float3(0.0);
                }
                float3 _38765;
                float3 _38768;
                _38768 = _38769;
                _38765 = _38766;
                spvUnsafeArray<uint4, 4> _6779;
                float3 _39844;
                float3 _39845;
                for (int _38756 = 0; _38756 < _4377._m0; _38768 = _39845, _38765 = _39844, _38756++)
                {
                    _6779[0] = _4384._m1[0u];
                    _6779[1] = _4384._m1[1u];
                    _6779[2] = _4384._m1[2u];
                    _6779[3] = _4384._m1[3u];
                    if ((_6779[_38756 >> 7][(_38756 >> 5) & 3] & (1u << uint(_38756 & 31))) != 0u)
                    {
                        float3 _39406;
                        float3 _39407;
                        do
                        {
                            float3 _8132 = _4377._m1[_38756]._m0.xyz - _5205._m0;
                            float _8141 = fast::clamp(1.0 - (length(_8132) / _4377._m1[_38756]._m0.w), 0.0, 1.0);
                            if (_8141 <= 0.0)
                            {
                                _39407 = _38768;
                                _39406 = _38765;
                                break;
                            }
                            float3 _8155 = fast::normalize(_387._m2 * float4(_8132, 0.0)).xyz;
                            bool _8166 = _1108._m13 != 0;
                            float _8170 = dot(_8155, _38752);
                            float _39222;
                            if ((((_1108._m7 & 112) != int(0u)) || ((_1108._m7 & 8) != int(0u))) || _8166)
                            {
                                _39222 = abs(_8170);
                            }
                            else
                            {
                                _39222 = fast::max(0.0, _8170);
                            }
                            if ((_8141 * _39222) <= 0.0)
                            {
                                _39407 = _38768;
                                _39406 = _38765;
                                break;
                            }
                            float3 _8262 = (_4377._m1[_38756]._m1.xyz * _4377._m1[_38756]._m1.w) * _387._m13;
                            float3 _8275 = powr(fast::max(mix(float3(dot(_8262, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8262, float3(_387._m14)) * _8141, float3(0.0)), float3(2.2000000476837158203125));
                            float _39280;
                            do
                            {
                                if (_4377._m1[_38756]._m2.x < 0.0)
                                {
                                    _39280 = 1.0;
                                    break;
                                }
                                float2 _8338 = float2(int2(_3431.get_width(), _3431.get_height()));
                                float2 _8345 = _4377._m1[_38756]._m2 / _8338;
                                float3 _8355 = _5205._m0 - _4377._m1[_38756]._m0.xyz;
                                float _8367 = ((_4377._m1[_38756]._m0.w * 3.0) * (length(_8355) / _4377._m1[_38756]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8389 = (_5205._m0 + ((_5205._m1 * _8367) * (1.0 - fast::max(dot(_5205._m1, fast::normalize(-_8355)), 0.0)))) - _4377._m1[_38756]._m0.xyz;
                                float _8395 = length(_8389) / _4377._m1[_38756]._m0.w;
                                float3 _8526 = abs(_8389);
                                float _8528 = _8526.x;
                                float _8530 = _8526.y;
                                bool _8531 = _8528 >= _8530;
                                bool _8539;
                                if (_8531)
                                {
                                    _8539 = _8528 >= _8526.z;
                                }
                                else
                                {
                                    _8539 = _8531;
                                }
                                int _39225;
                                if (_8539)
                                {
                                    _39225 = (_8389.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8565 = _8530 >= _8528;
                                    bool _8573;
                                    if (_8565)
                                    {
                                        _8573 = _8530 >= _8526.z;
                                    }
                                    else
                                    {
                                        _8573 = _8565;
                                    }
                                    int _39227;
                                    if (_8573)
                                    {
                                        _39227 = (_8389.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _39227 = (_8389.z > 0.0) ? 4 : 5;
                                    }
                                    _39225 = _39227;
                                }
                                float3 _39230;
                                float3 _39235;
                                if (_39225 == 0)
                                {
                                    _39235 = float3(0.0, -1.0, 0.0);
                                    _39230 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _39231;
                                    float3 _39236;
                                    if (_39225 == 1)
                                    {
                                        _39236 = float3(0.0, -1.0, 0.0);
                                        _39231 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _39232;
                                        float3 _39237;
                                        if (_39225 == 2)
                                        {
                                            _39237 = float3(0.0, 0.0, 1.0);
                                            _39232 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8637 = _39225 == 3;
                                            float3 _39233;
                                            if (_8637)
                                            {
                                                _39233 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _39233 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_39225 == 4));
                                            }
                                            _39237 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8637));
                                            _39232 = _39233;
                                        }
                                        _39236 = _39237;
                                        _39231 = _39232;
                                    }
                                    _39235 = _39236;
                                    _39230 = _39231;
                                }
                                float2 _8407 = float2(0.5) / _8338;
                                float2 _8410 = _8345 + _8407;
                                float2 _8416 = (_8345 + float2(0.03125)) - _8407;
                                float _8423 = _8141 * fast::clamp(1.0 - (_5462 * 0.00048828125), 0.0, 1.0);
                                int _39240;
                                if (_8423 > 0.300000011920928955078125)
                                {
                                    _39240 = 1;
                                }
                                else
                                {
                                    _39240 = (_8423 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8436 = max(1, (_387._m18 / _39240));
                                float _39242;
                                _39242 = 0.0;
                                float _8510;
                                for (int _39241 = 0; _39241 < _8436; _39242 = _8510, _39241++)
                                {
                                    float3 _8482 = _8389 + (((_39230 * ((_6443 * _3696[_39241].x) - (_6441 * _3696[_39241].y))) - (_39235 * ((_6441 * _3696[_39241].x) + (_6443 * _3696[_39241].y)))) * _8367);
                                    float3 _8654 = abs(_8482);
                                    float _8656 = _8654.x;
                                    float _8658 = _8654.y;
                                    bool _8659 = _8656 >= _8658;
                                    bool _8667;
                                    if (_8659)
                                    {
                                        _8667 = _8656 >= _8654.z;
                                    }
                                    else
                                    {
                                        _8667 = _8659;
                                    }
                                    float _39243;
                                    float _39248;
                                    float _39253;
                                    int _39258;
                                    if (_8667)
                                    {
                                        bool _8673 = _8482.x > 0.0;
                                        float _39244;
                                        if (_8673)
                                        {
                                            _39244 = -_8482.z;
                                        }
                                        else
                                        {
                                            _39244 = _8482.z;
                                        }
                                        _39258 = _8673 ? 0 : 1;
                                        _39253 = _8656;
                                        _39248 = -_8482.y;
                                        _39243 = _39244;
                                    }
                                    else
                                    {
                                        bool _8693 = _8658 >= _8656;
                                        bool _8701;
                                        if (_8693)
                                        {
                                            _8701 = _8658 >= _8654.z;
                                        }
                                        else
                                        {
                                            _8701 = _8693;
                                        }
                                        float _39245;
                                        float _39250;
                                        float _39255;
                                        int _39260;
                                        if (_8701)
                                        {
                                            bool _8707 = _8482.y > 0.0;
                                            float _39251;
                                            if (_8707)
                                            {
                                                _39251 = _8482.z;
                                            }
                                            else
                                            {
                                                _39251 = -_8482.z;
                                            }
                                            _39260 = _8707 ? 2 : 3;
                                            _39255 = _8658;
                                            _39250 = _39251;
                                            _39245 = _8482.x;
                                        }
                                        else
                                        {
                                            bool _8725 = _8482.z > 0.0;
                                            float _39247;
                                            if (_8725)
                                            {
                                                _39247 = _8482.x;
                                            }
                                            else
                                            {
                                                _39247 = -_8482.x;
                                            }
                                            _39260 = _8725 ? 4 : 5;
                                            _39255 = _8654.z;
                                            _39250 = -_8482.y;
                                            _39245 = _39247;
                                        }
                                        _39258 = _39260;
                                        _39253 = _39255;
                                        _39248 = _39250;
                                        _39243 = _39245;
                                    }
                                    float2 _8750 = (float2(_39243, _39248) / float2(2.0 * _39253)) + float2(0.5);
                                    _8750.y = 1.0 - _8750.y;
                                    float3 _8506 = float3(fast::clamp(_8345 + (_8750 * float2(0.03125)), _8410, _8416), _8395);
                                    float _39263;
                                    do
                                    {
                                        if (_39258 == 0)
                                        {
                                            _39263 = _3431.sample_compare(_3431Smplr, _8506.xy, _8395);
                                            break;
                                        }
                                        else
                                        {
                                            if (_39258 == 1)
                                            {
                                                _39263 = _3442.sample_compare(_3442Smplr, _8506.xy, _8395);
                                                break;
                                            }
                                            else
                                            {
                                                if (_39258 == 2)
                                                {
                                                    _39263 = _3453.sample_compare(_3453Smplr, _8506.xy, _8395);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_39258 == 3)
                                                    {
                                                        _39263 = _3464.sample_compare(_3464Smplr, _8506.xy, _8395);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_39258 == 4)
                                                        {
                                                            _39263 = _3475.sample_compare(_3475Smplr, _8506.xy, _8395);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _39263 = _3482.sample_compare(_3482Smplr, _8506.xy, _8395);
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
                                    _8510 = _39242 + _39263;
                                }
                                _39280 = _39242 / float(_8436);
                                break;
                            } while(false);
                            if (_39280 <= 0.0)
                            {
                                _39407 = _38768;
                                _39406 = _38765;
                                break;
                            }
                            bool _8203 = !_8166;
                            bool _8209;
                            if (_8203)
                            {
                                _8209 = _387._m19 != 0;
                            }
                            else
                            {
                                _8209 = _8203;
                            }
                            float _39393;
                            if (_8209)
                            {
                                float _39360;
                                do
                                {
                                    float3 _8844 = fast::normalize(float3(dot(_8155, _5205._m4), dot(_8155, _5205._m5), dot(_8155, _5205._m3)));
                                    float2 _8857 = ((_8844.xy / float2(fast::max(_8844.z, 0.100000001490116119384765625))) * _6050) * _6050;
                                    float _8863 = length(_8857) / exp2(_5467.y);
                                    float _8965 = fast::clamp((_8863 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8965 <= 0.0)
                                    {
                                        _39360 = 1.0;
                                        break;
                                    }
                                    float3 _8972 = float3(_37454, 1.0);
                                    float4 _8974 = _1084.sample(_1084Smplr, _8972.xy, uint(rint(_8972.z)), level(_5467.y));
                                    float _8975 = _8974.w;
                                    float _8876 = 1.0 - _8975;
                                    float _8879 = _8965 * _8876;
                                    float _8896 = fast::clamp(ceil(((_8863 * _8879) * 2.0) * _387._m21), 1.0, 16.0 * _387._m21);
                                    float3 _8913 = float3((_8857 * _8879) * (float2(1.0) / float2(int3(_1084.get_width(), _1084.get_height(), _1084.get_array_size()).xy)), _8876) / float3(_8896);
                                    float _39355;
                                    float3 _39358;
                                    _39358 = float3(_37454, _8975);
                                    _39355 = 0.0;
                                    int _39354 = 0;
                                    for (;;)
                                    {
                                        bool _8925 = _39354 < int(_8896);
                                        bool _8931;
                                        if (_8925)
                                        {
                                            _8931 = (_39355 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8931 = _8925;
                                        }
                                        if (_8931)
                                        {
                                            float3 _8935 = _39358 + _8913;
                                            float3 _8982 = float3(_8935.xy, 1.0);
                                            _39358 = _8935;
                                            _39355 = fast::max(_39355, _1084.sample(_1084Smplr, _8982.xy, uint(rint(_8982.z)), level(_5467.y)).w - _8935.z);
                                            _39354++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39360 = fast::clamp(1.0 - (_39355 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _8216 = _39280 * _39360;
                                if (_8216 <= 0.0)
                                {
                                    _39407 = _38768;
                                    _39406 = _38765;
                                    break;
                                }
                                _39393 = _8216;
                            }
                            else
                            {
                                _39393 = _39280;
                            }
                            float _9004 = fast::max(0.0, _8170);
                            float3 _9009 = fast::normalize(_8155 + _5458);
                            float _9022 = fast::max(0.0, dot(_5458, _38752));
                            float _9024 = _38751.w + 2.0;
                            float _9025 = 2.0 / _9024;
                            float _9031 = 1.0 - _9025;
                            float _9084 = 1.0 - fast::clamp(fast::max(0.0, dot(_9009, _5458)), 0.0, 1.0);
                            float _9087 = _9084 * _9084;
                            _39407 = _38768 + ((_8275 * _39222) * _39393);
                            _39406 = _38765 + (((_8275 * _39393) * (_33652.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6555, fast::max(_6557, _6559)), 0.0, 1.0)) - _33652.xyz) * ((_9087 * _9087) * _9084)))) * ((((_9024 * 0.5) * powr(fast::max(0.0, dot(_9009, _38752)), _38751.w)) * (0.5 / fast::max((_9022 * sqrt(((_9004 * _9004) * _9031) + _9025)) + (_9004 * sqrt(((_9022 * _9022) * _9031) + _9025)), 9.9999997473787516355514526367188e-05))) * _9004));
                            break;
                        } while(false);
                        _39845 = _39407;
                        _39844 = _39406;
                    }
                    else
                    {
                        _39845 = _38768;
                        _39844 = _38765;
                    }
                }
                float3 _38819;
                do
                {
                    float4 _9203 = _1506.sample(_1506Smplr, _5205._m7);
                    float3 _9211 = ((_9203.xyz * 2.0) - float3(1.0)) * _387._m15;
                    float _9129 = length(_9211);
                    if (_9129 == 0.0)
                    {
                        _38819 = _38768;
                        break;
                    }
                    float _9155 = _9129 * ((dot(_5205._m3, fast::normalize(float3x3(_387._m2[0].xyz, _387._m2[1].xyz, _387._m2[2].xyz) * _9211)) < (-0.25)) ? 0.25 : 1.0);
                    if (_9155 == 0.0)
                    {
                        _38819 = _38768;
                        break;
                    }
                    float3 _9171 = (_5205._m0 * 0.0500000007450580596923828125) + float3(float(_387._m11) * 0.0005000000237487256526947021484375);
                    float3 _9226 = floor(_9171);
                    float3 _9229 = _9171 - _9226;
                    float3 _9237 = (_9229 * _9229) * (float3(3.0) - (_9229 * 2.0));
                    float3 _9311 = fract(_9226 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9320 = _9311 + float3(dot(_9311, _9311.yxz + float3(19.1900005340576171875)));
                    float _9322 = _9320.x;
                    float _9324 = _9320.y;
                    float _9327 = _9320.z;
                    float3 _9354 = fract((_9226 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9363 = _9354 + float3(dot(_9354, _9354.yxz + float3(19.1900005340576171875)));
                    float _9365 = _9363.x;
                    float _9367 = _9363.y;
                    float _9370 = _9363.z;
                    float _9251 = _9237.x;
                    float3 _9397 = fract((_9226 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9406 = _9397 + float3(dot(_9397, _9397.yxz + float3(19.1900005340576171875)));
                    float _9408 = _9406.x;
                    float _9410 = _9406.y;
                    float _9413 = _9406.z;
                    float3 _9440 = fract((_9226 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9449 = _9440 + float3(dot(_9440, _9440.yxz + float3(19.1900005340576171875)));
                    float _9451 = _9449.x;
                    float _9453 = _9449.y;
                    float _9456 = _9449.z;
                    float _9269 = _9237.z;
                    float3 _9483 = fract((_9226 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9492 = _9483 + float3(dot(_9483, _9483.yxz + float3(19.1900005340576171875)));
                    float _9494 = _9492.x;
                    float _9496 = _9492.y;
                    float _9499 = _9492.z;
                    float3 _9526 = fract((_9226 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9535 = _9526 + float3(dot(_9526, _9526.yxz + float3(19.1900005340576171875)));
                    float _9537 = _9535.x;
                    float _9539 = _9535.y;
                    float _9542 = _9535.z;
                    float3 _9569 = fract((_9226 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9578 = _9569 + float3(dot(_9569, _9569.yxz + float3(19.1900005340576171875)));
                    float _9580 = _9578.x;
                    float _9582 = _9578.y;
                    float _9585 = _9578.z;
                    float3 _9612 = fract((_9226 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9621 = _9612 + float3(dot(_9612, _9612.yxz + float3(19.1900005340576171875)));
                    float _9623 = _9621.x;
                    float _9625 = _9621.y;
                    float _9628 = _9621.z;
                    float _9306 = mix(mix(mix(dot(_9229, float3(-1.0) + (fract(float3((_9322 + _9324) * _9327, (_9322 + _9327) * _9324, (_9324 + _9327) * _9322)) * 2.0)), dot(_9229 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9365 + _9367) * _9370, (_9365 + _9370) * _9367, (_9367 + _9370) * _9365)) * 2.0)), _9251), mix(dot(_9229 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9408 + _9410) * _9413, (_9408 + _9413) * _9410, (_9410 + _9413) * _9408)) * 2.0)), dot(_9229 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9451 + _9453) * _9456, (_9451 + _9456) * _9453, (_9453 + _9456) * _9451)) * 2.0)), _9251), _9269), mix(mix(dot(_9229 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9494 + _9496) * _9499, (_9494 + _9499) * _9496, (_9496 + _9499) * _9494)) * 2.0)), dot(_9229 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9537 + _9539) * _9542, (_9537 + _9542) * _9539, (_9539 + _9542) * _9537)) * 2.0)), _9251), mix(dot(_9229 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9580 + _9582) * _9585, (_9580 + _9585) * _9582, (_9582 + _9585) * _9580)) * 2.0)), dot(_9229 - float3(1.0), float3(-1.0) + (fract(float3((_9623 + _9625) * _9628, (_9623 + _9628) * _9625, (_9625 + _9628) * _9623)) * 2.0)), _9251), _9269), _9237.y);
                    _38819 = _38768 + fast::max(float3(0.0), ((_6936 + _38768) * _9155) * fast::clamp(powr(1.019999980926513671875 - abs(_9306), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9678 = (_1108._m7 & 112) != int(0u);
                bool _9682 = (_1108._m7 & 8) != int(0u);
                bool _9685 = _1108._m13 != 0;
                float _9823 = 1.0 - fast::clamp(_6427 * 0.001953125, 0.0, 1.0);
                float3 _38821;
                float3 _38822;
                _38822 = _38819;
                _38821 = _38765;
                float3 _39858;
                float3 _39859;
                float _40022;
                float _39097;
                for (int _38820 = 0; _38820 < _387._m27; _39097 = _40022, _38822 = _39859, _38821 = _39858, _38820++)
                {
                    float3 _9707 = fast::normalize(_387._m2 * float4(_387._m29[_38820]._m0.xyz, 0.0)).xyz;
                    float _9711 = dot(_9707, _38752);
                    float _39065;
                    if ((_9678 || _9682) || _9685)
                    {
                        _39065 = abs(_9711);
                    }
                    else
                    {
                        _39065 = fast::max(0.0, _9711);
                    }
                    if (_39065 <= 0.0)
                    {
                        _40022 = _39097;
                        _39859 = _38822;
                        _39858 = _38821;
                        continue;
                    }
                    float _39114;
                    if (_387._m29[_38820]._m5 > 0.0)
                    {
                        float _9867 = mix(1.0, _2875.sample(_2875Smplr, (((_5205._m0.xy + (_387._m41.xy * (_387._m41.z - _5205._m0.z))) - _387._m40.xy) * _387._m40.zw), level(0.0)).x, _387._m29[_38820]._m5 * fast::clamp(1.0 - ((_5205._m0.z - _387._m41.z) * _387._m41.w), 0.0, 1.0));
                        if (_9867 <= 0.0)
                        {
                            _40022 = _39097;
                            _39859 = _38822;
                            _39858 = _38821;
                            continue;
                        }
                        _39114 = _9867;
                    }
                    else
                    {
                        _39114 = 1.0;
                    }
                    float _39092;
                    do
                    {
                        if (_387._m29[_38820]._m3 == 0)
                        {
                            _39092 = 1.0;
                            break;
                        }
                        float2 _9919 = float2(1.0) / float2(int3(_2991.get_width(), _2991.get_height(), _2991.get_array_size()).xy);
                        bool _39084;
                        float _39093;
                        int _39068 = 0;
                        for (;;)
                        {
                            if (_39068 < _387._m29[_38820]._m3)
                            {
                                int _10002 = _39068 / 4;
                                int _10004 = spvSMod(_39068, 4);
                                float4 _10020 = _387._m29[_38820]._m7[_39068] * float4(_5205._m0 + (_6881 * _387._m29[_38820]._m2[_10002][_10004]), 1.0);
                                float _10023 = _10020.x * 0.5;
                                float _10024 = _10023 + 0.5;
                                float _10027 = _10020.y * 0.5;
                                float _10028 = 0.5 - _10027;
                                float _10030 = _10020.z;
                                float3 _10031 = float3(_10024, _10028, _10030);
                                float _10047 = _9919.x * 2.0;
                                float _10048 = fast::min(fast::min(_10024, _10028), fast::min(0.5 - _10023, _10027 + 0.5)) - _10047;
                                if ((isunordered(_10048, 0.0) || _10048 < 0.0))
                                {
                                    _39068++;
                                    continue;
                                }
                                float _10096 = float(_387._m29[_38820]._m4 + _39068);
                                int _39069;
                                float _39070;
                                _39070 = 0.0;
                                _39069 = -1;
                                float _39091;
                                for (; _39069 <= 1; _39070 = _39091, _39069++)
                                {
                                    _39091 = _39070;
                                    for (int _39089 = -1; _39089 <= 1; )
                                    {
                                        float4 _10123 = float4(_10031.xy + (float2(float(_39069), float(_39089)) * _9919), _10096, _10030);
                                        _39091 += _2991.sample_compare(_2991Smplr, _10123.xy, uint(rint(_10123.z)), _10030);
                                        _39089++;
                                        continue;
                                    }
                                }
                                float _10137 = _39070 * 0.111111111938953399658203125;
                                int _10068 = _39068 + 1;
                                bool _10074 = _387._m29[_38820]._m6 > 0.0;
                                float _39071;
                                if ((_10068 == _387._m29[_38820]._m3) && _10074)
                                {
                                    _39071 = mix(1.0, _10137, fast::clamp(_10048 / _387._m29[_38820]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _39071 = _10137;
                                }
                                float _9944 = _10048 * 10.0;
                                bool _9946 = _9944 < 1.0;
                                bool _9953;
                                if (_9946)
                                {
                                    _9953 = _10068 < _387._m29[_38820]._m3;
                                }
                                else
                                {
                                    _9953 = _9946;
                                }
                                float _39081;
                                if (_9953)
                                {
                                    float4 _10162 = _387._m29[_38820]._m7[_10068] * float4(_5205._m0 + (_6881 * _387._m29[_38820]._m2[_10068 / 4][spvSMod(_10068, 4)]), 1.0);
                                    float _10165 = _10162.x * 0.5;
                                    float _10166 = _10165 + 0.5;
                                    float _10169 = _10162.y * 0.5;
                                    float _10170 = 0.5 - _10169;
                                    float _10172 = _10162.z;
                                    float3 _10173 = float3(_10166, _10170, _10172);
                                    float _10190 = fast::min(fast::min(_10166, _10170), fast::min(0.5 - _10165, _10169 + 0.5)) - _10047;
                                    float _39082;
                                    if (_10190 >= 0.0)
                                    {
                                        float _10238 = float(_387._m29[_38820]._m4 + _10068);
                                        int _39076;
                                        float _39077;
                                        _39077 = 0.0;
                                        _39076 = -1;
                                        float _39088;
                                        for (; _39076 <= 1; _39077 = _39088, _39076++)
                                        {
                                            _39088 = _39077;
                                            for (int _39086 = -1; _39086 <= 1; )
                                            {
                                                float4 _10265 = float4(_10173.xy + (float2(float(_39076), float(_39086)) * _9919), _10238, _10172);
                                                _39088 += _2991.sample_compare(_2991Smplr, _10265.xy, uint(rint(_10265.z)), _10172);
                                                _39086++;
                                                continue;
                                            }
                                        }
                                        float _10279 = _39077 * 0.111111111938953399658203125;
                                        float _39078;
                                        if (((_39068 + 2) == _387._m29[_38820]._m3) && _10074)
                                        {
                                            _39078 = mix(1.0, _10279, fast::clamp(_10190 / _387._m29[_38820]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _39078 = _10279;
                                        }
                                        _39082 = mix(_39078, _39071, _9944);
                                    }
                                    else
                                    {
                                        float _39083;
                                        if (_10074)
                                        {
                                            _39083 = mix(1.0, _39071, _9944);
                                        }
                                        else
                                        {
                                            _39083 = _39071;
                                        }
                                        _39082 = _39083;
                                    }
                                    _39081 = _39082;
                                }
                                else
                                {
                                    _39081 = _39071;
                                }
                                _39093 = _39081;
                                _39084 = true;
                                break;
                            }
                            else
                            {
                                _39093 = _39097;
                                _39084 = false;
                                break;
                            }
                        }
                        if (_39084)
                        {
                            _39092 = _39093;
                            break;
                        }
                        _39092 = 1.0;
                        break;
                    } while(false);
                    float _9753 = _39114 * _39092;
                    if (_9753 <= 0.0)
                    {
                        _40022 = _39092;
                        _39859 = _38822;
                        _39858 = _38821;
                        continue;
                    }
                    bool _9759 = !_9685;
                    bool _9765;
                    if (_9759)
                    {
                        _9765 = _387._m19 != 0;
                    }
                    else
                    {
                        _9765 = _9759;
                    }
                    bool _9771;
                    if (_9765)
                    {
                        _9771 = _6050 != 0.0;
                    }
                    else
                    {
                        _9771 = _9765;
                    }
                    float _39212;
                    if (_9771 && (_9823 > 0.0))
                    {
                        float _39167;
                        do
                        {
                            float3 _10317 = fast::normalize(float3(dot(_9707, _5205._m4), dot(_9707, _5205._m5), dot(_9707, _5205._m3)));
                            float2 _10330 = ((_10317.xy / float2(fast::max(_10317.z, 0.100000001490116119384765625))) * _6050) * _6050;
                            float _10336 = length(_10330) / exp2(_5467.y);
                            float _10438 = fast::clamp((_10336 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10438 <= 0.0)
                            {
                                _39167 = 1.0;
                                break;
                            }
                            float3 _10445 = float3(_37454, 1.0);
                            float4 _10447 = _1084.sample(_1084Smplr, _10445.xy, uint(rint(_10445.z)), level(_5467.y));
                            float _10448 = _10447.w;
                            float _10349 = 1.0 - _10448;
                            float _10352 = _10438 * _10349;
                            float _10369 = fast::clamp(ceil(((_10336 * _10352) * 2.0) * _387._m21), 1.0, 16.0 * _387._m21);
                            float3 _10386 = float3((_10330 * _10352) * (float2(1.0) / float2(int3(_1084.get_width(), _1084.get_height(), _1084.get_array_size()).xy)), _10349) / float3(_10369);
                            float _39162;
                            float3 _39165;
                            _39165 = float3(_37454, _10448);
                            _39162 = 0.0;
                            int _39161 = 0;
                            for (;;)
                            {
                                bool _10398 = _39161 < int(_10369);
                                bool _10404;
                                if (_10398)
                                {
                                    _10404 = (_39162 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10404 = _10398;
                                }
                                if (_10404)
                                {
                                    float3 _10408 = _39165 + _10386;
                                    float3 _10455 = float3(_10408.xy, 1.0);
                                    _39165 = _10408;
                                    _39162 = fast::max(_39162, _1084.sample(_1084Smplr, _10455.xy, uint(rint(_10455.z)), level(_5467.y)).w - _10408.z);
                                    _39161++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _39167 = fast::clamp(1.0 - (_39162 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9783 = _9753 * mix(1.0, _39167, _9823);
                        if (_9783 <= 0.0)
                        {
                            _40022 = _39092;
                            _39859 = _38822;
                            _39858 = _38821;
                            continue;
                        }
                        _39212 = _9783;
                    }
                    else
                    {
                        _39212 = _9753;
                    }
                    float3 _10478 = (_387._m29[_38820]._m1.xyz * _387._m29[_38820]._m1.w) * _387._m13;
                    float3 _10491 = powr(fast::max(mix(float3(dot(_10478, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10478, float3(_387._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _10510 = fast::max(0.0, _9711);
                    float3 _10515 = fast::normalize(_9707 + _5458);
                    float _10528 = fast::max(0.0, dot(_5458, _38752));
                    float _10530 = _38751.w + 2.0;
                    float _10531 = 2.0 / _10530;
                    float _10537 = 1.0 - _10531;
                    float _10590 = 1.0 - fast::clamp(fast::max(0.0, dot(_10515, _5458)), 0.0, 1.0);
                    float _10593 = _10590 * _10590;
                    _40022 = _39092;
                    _39859 = _38822 + ((_10491 * _39065) * _39212);
                    _39858 = _38821 + (((_10491 * _39212) * (_33652.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6555, fast::max(_6557, _6559)), 0.0, 1.0)) - _33652.xyz) * ((_10593 * _10593) * _10590)))) * ((((_10530 * 0.5) * powr(fast::max(0.0, dot(_10515, _38752)), _38751.w)) * (0.5 / fast::max((_10528 * sqrt(((_10510 * _10510) * _10537) + _10531)) + (_10510 * sqrt(((_10528 * _10528) * _10537) + _10531)), 9.9999997473787516355514526367188e-05))) * _10510));
                }
                _38848 = _38752;
                _38844 = _33652;
                _38829 = _38821;
                _38824 = _38822;
                _38823 = _6936;
            }
            else
            {
                _38848 = _37406;
                _38844 = _37416;
                _38829 = float3(0.0);
                _38824 = float3(0.0);
                _38823 = float3(0.0);
            }
            float3 _38838;
            float3 _38839;
            float3 _38840;
            if (_6429 > 0.0)
            {
                float3 _6467 = float3(_6429);
                bool _10641;
                if (_5397)
                {
                    _10641 = (_1108._m7 & 120) == 0;
                }
                else
                {
                    _10641 = _5397;
                }
                float3 _10644 = fast::normalize(_5205._m1);
                float3 _38826;
                _38826 = float3(0.0);
                float3 _39860;
                for (int _38825 = 0; _38825 < _387._m27; _38826 = _39860, _38825++)
                {
                    float _10657 = dot(_387._m29[_38825]._m0.xyz, _10644);
                    float _39043;
                    if (_10641)
                    {
                        _39043 = fast::max(0.0, _10657);
                    }
                    else
                    {
                        _39043 = abs(_10657);
                    }
                    if (_39043 <= 0.0)
                    {
                        _39860 = _38826;
                        continue;
                    }
                    float _39045;
                    if (_387._m29[_38825]._m5 > 0.0)
                    {
                        _39045 = mix(1.0, _2875.sample(_2875Smplr, (((_5205._m0.xy + (_387._m41.xy * (_387._m41.z - _5205._m0.z))) - _387._m40.xy) * _387._m40.zw), level(0.0)).x, _387._m29[_38825]._m5 * fast::clamp(1.0 - ((_5205._m0.z - _387._m41.z) * _387._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _39045 = 1.0;
                    }
                    float _39058;
                    if (_39045 > 0.0)
                    {
                        float _39048;
                        do
                        {
                            int _10773 = _387._m29[_38825]._m3 - 1;
                            if (_10773 < 0)
                            {
                                _39048 = 1.0;
                                break;
                            }
                            float4 _10854 = _387._m29[_38825]._m7[_10773] * float4(_5205._m0 + (_10644 * _387._m29[_38825]._m2[_10773 / 4][spvSMod(_10773, 4)]), 1.0);
                            float _10857 = _10854.x * 0.5;
                            float _10858 = _10857 + 0.5;
                            float _10861 = _10854.y * 0.5;
                            float _10862 = 0.5 - _10861;
                            float _10864 = _10854.z;
                            float _10882 = fast::min(fast::min(_10858, _10862), fast::min(0.5 - _10857, _10861 + 0.5)) - ((float2(1.0) / float2(int3(_2991.get_width(), _2991.get_height(), _2991.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10882, 0.0) || _10882 < 0.0))
                            {
                                _39048 = 1.0;
                                break;
                            }
                            float4 _10809 = float4(_10858, _10862, float(_387._m29[_38825]._m4 + _10773), _10864);
                            float _10811 = _2991.sample_compare(_2991Smplr, _10809.xy, uint(rint(_10809.z)), _10864);
                            float _39047;
                            if (_387._m29[_38825]._m6 > 0.0)
                            {
                                _39047 = mix(1.0, _10811, fast::clamp(_10882 / _387._m29[_38825]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _39047 = _10811;
                            }
                            _39048 = _39047;
                            break;
                        } while(false);
                        _39058 = _39045 * _39048;
                    }
                    else
                    {
                        _39058 = _39045;
                    }
                    float3 _10904 = (_387._m29[_38825]._m1.xyz * _387._m29[_38825]._m1.w) * _387._m13;
                    _39860 = _38826 + ((powr(fast::max(mix(float3(dot(_10904, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10904, float3(_387._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _39043) * _39058);
                }
                _38840 = mix(_38823, _5205._m9, _6467);
                _38839 = mix(_38824, _5205._m10 + _38826, _6467);
                _38838 = _38829 * (1.0 - _6429);
            }
            else
            {
                _38840 = _38823;
                _38839 = _38824;
                _38838 = _38829;
            }
            float3 _5523 = _38840 + _38839;
            float4 _5525 = out.m_5237;
            float3 _10938 = powr(fast::max((powr(fast::max(_5525.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5523) + _38838, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5237.x = _10938.x;
            out.m_5237.y = _10938.y;
            out.m_5237.z = _10938.z;
            if ((_1108._m7 & 65536) != int(0u))
            {
                float4 _10943 = _1521.sample(_1521Smplr, _5205._m7);
                float4 _10949 = _1521.sample(_1521Smplr, _5205._m7);
                float3 _38891;
                do
                {
                    float _10978 = 1.0 - _6429;
                    if (_10978 <= 0.0)
                    {
                        _38891 = out.m_5237.xyz;
                        break;
                    }
                    float3 _10989 = float3(_37454, 2.0);
                    float4 _10990 = _1084.sample(_1084Smplr, _10989.xy, uint(rint(_10989.z)));
                    float3x3 _11002 = transpose(float3x3(_387._m2[0].xyz, _387._m2[1].xyz, _387._m2[2].xyz));
                    float3 _11009 = _11002 * reflect(-_5458, _38848);
                    float _11077 = _11009.z;
                    float _11103 = fast::max(dot(_11009, _387._m31.xyz), 0.0);
                    float _11107 = 1.0 - abs(_11077);
                    float _38888;
                    do
                    {
                        if (_387._m7.z <= 0.0)
                        {
                            _38888 = 0.0;
                            break;
                        }
                        float3 _11162 = fast::normalize(_11009);
                        float _11164 = _11162.z;
                        float _38887;
                        if (_11164 > 0.0)
                        {
                            float3 _11228 = -(_11002 * _387._m2[3].xyz);
                            float _11168 = _11228.z;
                            _38887 = fast::clamp((fast::max(_387._m35 - _11168, 0.0) + (_387._m37 * exp((-fast::max(fast::max(_11168, _387._m35) - _387._m35, 0.0)) / _387._m37))) / (_11164 * _387._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38887 = 1.0;
                        }
                        _38888 = ((_387._m6.w * _387._m34) * (1.0 - smoothstep(0.0, _387._m7.z, _11164))) * mix(_38887, 1.0, _387._m36);
                        break;
                    } while(false);
                    float3 _38890;
                    _38890 = float3(0.0);
                    for (int _38889 = 0; _38889 < _387._m27; )
                    {
                        float3 _11292 = (_387._m29[_38889]._m1.xyz * _387._m29[_38889]._m1.w) * _387._m13;
                        _38890 += (powr(fast::max(mix(float3(dot(_11292, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11292, float3(_387._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_387._m29[_38889]._m0.z, 0.0));
                        _38889++;
                        continue;
                    }
                    float3 _11026 = mix(_38890 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_979.sample(_979Smplr, float3(-_11009.x, _11009.y, _11077), level(fast::clamp(7.0 - log2(_38844.w + 1.0), 0.0, 6.0))).xyz * _387._m30.xyz) + (_387._m33.xyz * ((((((_11103 * _11103) * _11103) * _11103) * _11107) * _11107) + (0.5 * powr(_11103, 64.0)))), _387._m6.xyz, float3(fast::max(_38888, _387._m6.w * _387._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _11077)));
                    float _11313 = 1.0 - fast::clamp(dot(_38848, _5458), 0.0, 1.0);
                    float _11316 = _11313 * _11313;
                    _38891 = powr(fast::max(powr(fast::max(out.m_5237.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((((_38844.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_38844.x, fast::max(_38844.y, _38844.z)), 0.0, 1.0)) - _38844.xyz) * ((_11316 * _11316) * _11313))) * mix(float3(dot(_11026, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11026, float3(0.1500000059604644775390625))) * powr(_10990.w, 4.0)) * _10949.y) * (1.0 - (_10943.x * _387._m16))) * _10978), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5237.x = _38891.x;
                out.m_5237.y = _38891.y;
                out.m_5237.z = _38891.z;
            }
            float _11357 = _387._m6.w * _387._m34;
            float3 _11431 = transpose(float3x3(_387._m2[0].xyz, _387._m2[1].xyz, _387._m2[2].xyz)) * _387._m2[3].xyz;
            float3 _11432 = -_11431;
            float _11384 = _11432.z;
            float _11388 = fast::min(_11384, _5205._m0.z);
            float _11392 = fast::max(_11384, _5205._m0.z);
            float _11395 = _11392 - _11388;
            float _38897;
            if (_11395 > 1.0)
            {
                _38897 = ((fast::min(_11392, _387._m35) - fast::min(_11388, _387._m35)) + (_387._m37 * (exp((-fast::max(fast::max(_11388, _387._m35) - _387._m35, 0.0)) / _387._m37) - exp((-fast::max(fast::max(_11392, _387._m35) - _387._m35, 0.0)) / _387._m37)))) / _11395;
            }
            else
            {
                _38897 = exp((-fast::max((0.5 * (_11388 + _11392)) - _387._m35, 0.0)) / _387._m37);
            }
            float _11371 = _11357 * smoothstep(_387._m7.x, fast::max(_387._m7.y, _387._m7.x + 1.0), _5462 * mix(_38897, 1.0, _387._m36));
            float4 _5575 = out.m_5237;
            float3 _5581 = float3(_11371);
            float3 _5582 = mix(_5575.xyz, _387._m6.xyz, _5581);
            out.m_5237.x = _5582.x;
            out.m_5237.y = _5582.y;
            out.m_5237.z = _5582.z;
            float _38902;
            do
            {
                if (_387._m6.w <= 0.0)
                {
                    _38902 = 0.0;
                    break;
                }
                float _38898;
                do
                {
                    if (_387._m28.y <= 0.0)
                    {
                        _38898 = 0.0;
                        break;
                    }
                    _38898 = smoothstep(_387._m28.x, fast::max(_387._m28.y, _387._m28.x + 1.0), distance(_11432, _5205._m0));
                    break;
                } while(false);
                float _38901;
                do
                {
                    if (_387._m7.w <= 0.0)
                    {
                        _38901 = 0.0;
                        break;
                    }
                    float _38900;
                    _38900 = 0.0;
                    for (int _38899 = 0; _38899 < 16; )
                    {
                        float2 _11599 = mix(_11432.xy, _5205._m0.xy, float2((float(_38899) + 0.5) * 0.0625));
                        float2 _11610 = fast::min(_11599 - _387._m8.xy, _387._m8.zw - _11599);
                        _38900 += (1.0 - smoothstep(0.0, _387._m7.w, fast::min(_11610.x, _11610.y)));
                        _38899++;
                        continue;
                    }
                    _38901 = 1.0 - exp(-(((_38900 * 0.375) * distance(_11432.xy, _5205._m0.xy)) / _387._m7.w));
                    break;
                } while(false);
                _38902 = _387._m6.w * fast::max(_38898, _38901);
                break;
            } while(false);
            bool _5595 = _38902 > 0.0;
            if (_5595)
            {
                float4 _5598 = out.m_5237;
                float3 _11650 = fast::normalize(_5205._m0 + _11431);
                float4 _11684 = _979.sample(_979Smplr, float3(-_11650.x, _11650.yz));
                float _11707 = fast::max(dot(_11650, _387._m31.xyz), 0.0);
                float _11711 = 1.0 - abs(_11650.z);
                float _38904;
                do
                {
                    if (_387._m7.z <= 0.0)
                    {
                        _38904 = 0.0;
                        break;
                    }
                    float3 _11766 = fast::normalize(_11650);
                    float _11768 = _11766.z;
                    float _38903;
                    if (_11768 > 0.0)
                    {
                        _38903 = fast::clamp((fast::max(_387._m35 - _11384, 0.0) + (_387._m37 * exp((-fast::max(fast::max(_11384, _387._m35) - _387._m35, 0.0)) / _387._m37))) / (_11768 * _387._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38903 = 1.0;
                    }
                    _38904 = (_11357 * (1.0 - smoothstep(0.0, _387._m7.z, _11768))) * mix(_38903, 1.0, _387._m36);
                    break;
                } while(false);
                float3 _5606 = mix(_5598.xyz, mix((_11684.xyz * _387._m30.xyz) + (_387._m33.xyz * ((((((_11707 * _11707) * _11707) * _11707) * _11711) * _11711) + (0.5 * powr(_11707, 64.0)))), _387._m6.xyz, float3(fast::max(_38904, _387._m6.w * _387._m30.w))), float3(_38902));
                out.m_5237.x = _5606.x;
                out.m_5237.y = _5606.y;
                out.m_5237.z = _5606.z;
            }
            if (_1108._m30 != 0)
            {
                do
                {
                    float _11867 = (1.0 - _11371) * (1.0 - _38902);
                    for (int _38905 = 0; _38905 < 2; _38905++)
                    {
                        if ((_1108._m30 & (1 << _38905)) == 0)
                        {
                            continue;
                        }
                        float4 _11890 = _5202.sample(_5202Smplr, (_5205._m6 * _1108._m31[_38905].xy));
                        float _39040;
                        if (_1108._m31[_38905].w > 0.0)
                        {
                            _39040 = 1.0 - smoothstep(_1108._m31[_38905].z, _1108._m31[_38905].w, _5462);
                        }
                        else
                        {
                            _39040 = 1.0;
                        }
                        float4 _11916 = out.m_5237;
                        float3 _11918 = _11916.xyz * (float3(1.0) - ((_11890.xyz * _5205._m8.xyz) * (_11867 * _39040)));
                        out.m_5237.x = _11918.x;
                        out.m_5237.y = _11918.y;
                        out.m_5237.z = _11918.z;
                    }
                    if ((_1108._m30 & 4) == 0)
                    {
                        break;
                    }
                    bool _11937 = _1108._m24 > 0.0;
                    bool _11945;
                    if (_11937)
                    {
                        _11945 = _5462 >= _1108._m24;
                    }
                    else
                    {
                        _11945 = _11937;
                    }
                    if (_11945)
                    {
                        break;
                    }
                    float2 _12181 = float2(_5205._m0.x - _1108._m27, _1108._m28 - _5205._m0.y) * _1108._m29;
                    float2 _12185 = fast::clamp(_12181, float2(0.0), float2(1.0));
                    float2 _12193 = (_12185 * float2(int2(_1246.get_width(), _1246.get_height()))) - float2(0.5);
                    int2 _12196 = int2(floor(_12193));
                    float2 _12198 = fract(_12193);
                    float4 _12904 = _1246.read(uint2(clamp(_12196, int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                    float _12907 = _12904.z * 255.0;
                    bool _12908 = _12907 > 254.5;
                    bool _12915;
                    if (_12908)
                    {
                        _12915 = (_12904.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12915 = _12908;
                    }
                    float _38915;
                    if (_12915)
                    {
                        _38915 = _12904.x * 255.0;
                    }
                    else
                    {
                        _38915 = _12907;
                    }
                    float4 _38916;
                    if (_12915)
                    {
                        _38916 = float4(0.0, 0.0, 0.0, _12904.w);
                    }
                    else
                    {
                        _38916 = _12904;
                    }
                    float4 _12955 = _1246.read(uint2(clamp(_12196 + int2(1, 0), int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                    float _12958 = _12955.z * 255.0;
                    bool _12959 = _12958 > 254.5;
                    bool _12966;
                    if (_12959)
                    {
                        _12966 = (_12955.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12966 = _12959;
                    }
                    float _38917;
                    if (_12966)
                    {
                        _38917 = _12955.x * 255.0;
                    }
                    else
                    {
                        _38917 = _12958;
                    }
                    float4 _38918;
                    if (_12966)
                    {
                        _38918 = float4(0.0, 0.0, 0.0, _12955.w);
                    }
                    else
                    {
                        _38918 = _12955;
                    }
                    float4 _13006 = _1246.read(uint2(clamp(_12196 + int2(0, 1), int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                    float _13009 = _13006.z * 255.0;
                    bool _13010 = _13009 > 254.5;
                    bool _13017;
                    if (_13010)
                    {
                        _13017 = (_13006.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _13017 = _13010;
                    }
                    float _38919;
                    if (_13017)
                    {
                        _38919 = _13006.x * 255.0;
                    }
                    else
                    {
                        _38919 = _13009;
                    }
                    float4 _38920;
                    if (_13017)
                    {
                        _38920 = float4(0.0, 0.0, 0.0, _13006.w);
                    }
                    else
                    {
                        _38920 = _13006;
                    }
                    float4 _13057 = _1246.read(uint2(clamp(_12196 + int2(1), int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                    float _13060 = _13057.z * 255.0;
                    bool _13061 = _13060 > 254.5;
                    bool _13068;
                    if (_13061)
                    {
                        _13068 = (_13057.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _13068 = _13061;
                    }
                    float _38921;
                    if (_13068)
                    {
                        _38921 = _13057.x * 255.0;
                    }
                    else
                    {
                        _38921 = _13060;
                    }
                    float4 _38922;
                    if (_13068)
                    {
                        _38922 = float4(0.0, 0.0, 0.0, _13057.w);
                    }
                    else
                    {
                        _38922 = _13057;
                    }
                    float _12221 = _12198.x;
                    float4 _12222 = float4(_12221);
                    float _12231 = _12198.y;
                    float4 _12233 = mix(mix(_38916, _38918, _12222), mix(_38920, _38922, _12222), float4(_12231));
                    float _12259 = mix(mix(float(_12915), float(_12966), _12221), mix(float(_13017), float(_13068), _12221), _12231);
                    float2 _12261 = _5205._m0.xy * 1.7000000476837158203125;
                    float2 _13106 = fract(_12261);
                    int2 _13109 = int2(floor(_12261));
                    float2 _13117 = (_13106 * _13106) * (float2(3.0) - (_13106 * 2.0));
                    uint2 _13162 = (uint2(_13109) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13164 = _13162.y;
                    uint _13168 = _13162.x + (_13164 * 1664525u);
                    uint2 _40304 = uint2(_13168, _13164 + (_13168 * 1664525u));
                    uint2 _13181 = _40304 ^ (_40304 >> uint2(16u));
                    uint _13183 = _13181.y;
                    uint _13187 = _13181.x + (_13183 * 1664525u);
                    uint2 _40305 = uint2(_13187, _13183 + (_13187 * 1664525u));
                    uint2 _13200 = _40305 ^ (_40305 >> uint2(16u));
                    uint2 _13214 = (uint2(_13109 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13216 = _13214.y;
                    uint _13220 = _13214.x + (_13216 * 1664525u);
                    uint2 _40306 = uint2(_13220, _13216 + (_13220 * 1664525u));
                    uint2 _13233 = _40306 ^ (_40306 >> uint2(16u));
                    uint _13235 = _13233.y;
                    uint _13239 = _13233.x + (_13235 * 1664525u);
                    uint2 _40307 = uint2(_13239, _13235 + (_13239 * 1664525u));
                    uint2 _13252 = _40307 ^ (_40307 >> uint2(16u));
                    uint2 _13266 = (uint2(_13109 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13268 = _13266.y;
                    uint _13272 = _13266.x + (_13268 * 1664525u);
                    uint2 _40308 = uint2(_13272, _13268 + (_13272 * 1664525u));
                    uint2 _13285 = _40308 ^ (_40308 >> uint2(16u));
                    uint _13287 = _13285.y;
                    uint _13291 = _13285.x + (_13287 * 1664525u);
                    uint2 _40309 = uint2(_13291, _13287 + (_13291 * 1664525u));
                    uint2 _13304 = _40309 ^ (_40309 >> uint2(16u));
                    uint2 _13318 = (uint2(_13109 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13320 = _13318.y;
                    uint _13324 = _13318.x + (_13320 * 1664525u);
                    uint2 _40310 = uint2(_13324, _13320 + (_13324 * 1664525u));
                    uint2 _13337 = _40310 ^ (_40310 >> uint2(16u));
                    uint _13339 = _13337.y;
                    uint _13343 = _13337.x + (_13339 * 1664525u);
                    uint2 _40311 = uint2(_13343, _13339 + (_13343 * 1664525u));
                    uint2 _13356 = _40311 ^ (_40311 >> uint2(16u));
                    float _13144 = _13117.x;
                    float2 _12268 = (_5205._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _13376 = fract(_12268);
                    int2 _13379 = int2(floor(_12268));
                    float2 _13387 = (_13376 * _13376) * (float2(3.0) - (_13376 * 2.0));
                    uint2 _13432 = (uint2(_13379) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13434 = _13432.y;
                    uint _13438 = _13432.x + (_13434 * 1664525u);
                    uint2 _40312 = uint2(_13438, _13434 + (_13438 * 1664525u));
                    uint2 _13451 = _40312 ^ (_40312 >> uint2(16u));
                    uint _13453 = _13451.y;
                    uint _13457 = _13451.x + (_13453 * 1664525u);
                    uint2 _40313 = uint2(_13457, _13453 + (_13457 * 1664525u));
                    uint2 _13470 = _40313 ^ (_40313 >> uint2(16u));
                    uint2 _13484 = (uint2(_13379 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13486 = _13484.y;
                    uint _13490 = _13484.x + (_13486 * 1664525u);
                    uint2 _40314 = uint2(_13490, _13486 + (_13490 * 1664525u));
                    uint2 _13503 = _40314 ^ (_40314 >> uint2(16u));
                    uint _13505 = _13503.y;
                    uint _13509 = _13503.x + (_13505 * 1664525u);
                    uint2 _40315 = uint2(_13509, _13505 + (_13509 * 1664525u));
                    uint2 _13522 = _40315 ^ (_40315 >> uint2(16u));
                    uint2 _13536 = (uint2(_13379 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13538 = _13536.y;
                    uint _13542 = _13536.x + (_13538 * 1664525u);
                    uint2 _40316 = uint2(_13542, _13538 + (_13542 * 1664525u));
                    uint2 _13555 = _40316 ^ (_40316 >> uint2(16u));
                    uint _13557 = _13555.y;
                    uint _13561 = _13555.x + (_13557 * 1664525u);
                    uint2 _40317 = uint2(_13561, _13557 + (_13561 * 1664525u));
                    uint2 _13574 = _40317 ^ (_40317 >> uint2(16u));
                    uint2 _13588 = (uint2(_13379 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13590 = _13588.y;
                    uint _13594 = _13588.x + (_13590 * 1664525u);
                    uint2 _40318 = uint2(_13594, _13590 + (_13594 * 1664525u));
                    uint2 _13607 = _40318 ^ (_40318 >> uint2(16u));
                    uint _13609 = _13607.y;
                    uint _13613 = _13607.x + (_13609 * 1664525u);
                    uint2 _40319 = uint2(_13613, _13609 + (_13613 * 1664525u));
                    uint2 _13626 = _40319 ^ (_40319 >> uint2(16u));
                    float _13414 = _13387.x;
                    float _12272 = ((mix(mix(float((_13200.x ^ _13200.y) >> 8u) * 5.9604644775390625e-08, float((_13252.x ^ _13252.y) >> 8u) * 5.9604644775390625e-08, _13144), mix(float((_13304.x ^ _13304.y) >> 8u) * 5.9604644775390625e-08, float((_13356.x ^ _13356.y) >> 8u) * 5.9604644775390625e-08, _13144), _13117.y) - 0.5) * 0.5) + ((mix(mix(float((_13470.x ^ _13470.y) >> 8u) * 5.9604644775390625e-08, float((_13522.x ^ _13522.y) >> 8u) * 5.9604644775390625e-08, _13414), mix(float((_13574.x ^ _13574.y) >> 8u) * 5.9604644775390625e-08, float((_13626.x ^ _13626.y) >> 8u) * 5.9604644775390625e-08, _13414), _13387.y) - 0.5) * 0.89999997615814208984375);
                    float _12277 = ((_12233.z * 255.0) - 128.0) * 0.25;
                    float _12280 = _12277 + _12272;
                    float _12282 = fwidth(_12280);
                    float _12283 = fast::max(_12282, 0.0199999995529651641845703125);
                    float _12287 = _12233.x * 15.9375;
                    float _12292 = smoothstep(-_12283, _12283, _12280);
                    float2 _12296 = (_5205._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13646 = fract(_12296);
                    int2 _13649 = int2(floor(_12296));
                    float2 _13657 = (_13646 * _13646) * (float2(3.0) - (_13646 * 2.0));
                    uint2 _13702 = (uint2(_13649) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13704 = _13702.y;
                    uint _13708 = _13702.x + (_13704 * 1664525u);
                    uint2 _40320 = uint2(_13708, _13704 + (_13708 * 1664525u));
                    uint2 _13721 = _40320 ^ (_40320 >> uint2(16u));
                    uint _13723 = _13721.y;
                    uint _13727 = _13721.x + (_13723 * 1664525u);
                    uint2 _40321 = uint2(_13727, _13723 + (_13727 * 1664525u));
                    uint2 _13740 = _40321 ^ (_40321 >> uint2(16u));
                    uint2 _13754 = (uint2(_13649 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13756 = _13754.y;
                    uint _13760 = _13754.x + (_13756 * 1664525u);
                    uint2 _40322 = uint2(_13760, _13756 + (_13760 * 1664525u));
                    uint2 _13773 = _40322 ^ (_40322 >> uint2(16u));
                    uint _13775 = _13773.y;
                    uint _13779 = _13773.x + (_13775 * 1664525u);
                    uint2 _40323 = uint2(_13779, _13775 + (_13779 * 1664525u));
                    uint2 _13792 = _40323 ^ (_40323 >> uint2(16u));
                    uint2 _13806 = (uint2(_13649 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13808 = _13806.y;
                    uint _13812 = _13806.x + (_13808 * 1664525u);
                    uint2 _40324 = uint2(_13812, _13808 + (_13812 * 1664525u));
                    uint2 _13825 = _40324 ^ (_40324 >> uint2(16u));
                    uint _13827 = _13825.y;
                    uint _13831 = _13825.x + (_13827 * 1664525u);
                    uint2 _40325 = uint2(_13831, _13827 + (_13831 * 1664525u));
                    uint2 _13844 = _40325 ^ (_40325 >> uint2(16u));
                    uint2 _13858 = (uint2(_13649 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13860 = _13858.y;
                    uint _13864 = _13858.x + (_13860 * 1664525u);
                    uint2 _40326 = uint2(_13864, _13860 + (_13864 * 1664525u));
                    uint2 _13877 = _40326 ^ (_40326 >> uint2(16u));
                    uint _13879 = _13877.y;
                    uint _13883 = _13877.x + (_13879 * 1664525u);
                    uint2 _40327 = uint2(_13883, _13879 + (_13883 * 1664525u));
                    uint2 _13896 = _40327 ^ (_40327 >> uint2(16u));
                    float _13684 = _13657.x;
                    float _13693 = mix(mix(float((_13740.x ^ _13740.y) >> 8u) * 5.9604644775390625e-08, float((_13792.x ^ _13792.y) >> 8u) * 5.9604644775390625e-08, _13684), mix(float((_13844.x ^ _13844.y) >> 8u) * 5.9604644775390625e-08, float((_13896.x ^ _13896.y) >> 8u) * 5.9604644775390625e-08, _13684), _13657.y);
                    float2 _12312 = (_5205._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13916 = fract(_12312);
                    int2 _13919 = int2(floor(_12312));
                    float2 _13927 = (_13916 * _13916) * (float2(3.0) - (_13916 * 2.0));
                    uint2 _13972 = (uint2(_13919) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13974 = _13972.y;
                    uint _13978 = _13972.x + (_13974 * 1664525u);
                    uint2 _40328 = uint2(_13978, _13974 + (_13978 * 1664525u));
                    uint2 _13991 = _40328 ^ (_40328 >> uint2(16u));
                    uint _13993 = _13991.y;
                    uint _13997 = _13991.x + (_13993 * 1664525u);
                    uint2 _40329 = uint2(_13997, _13993 + (_13997 * 1664525u));
                    uint2 _14010 = _40329 ^ (_40329 >> uint2(16u));
                    uint2 _14024 = (uint2(_13919 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14026 = _14024.y;
                    uint _14030 = _14024.x + (_14026 * 1664525u);
                    uint2 _40330 = uint2(_14030, _14026 + (_14030 * 1664525u));
                    uint2 _14043 = _40330 ^ (_40330 >> uint2(16u));
                    uint _14045 = _14043.y;
                    uint _14049 = _14043.x + (_14045 * 1664525u);
                    uint2 _40331 = uint2(_14049, _14045 + (_14049 * 1664525u));
                    uint2 _14062 = _40331 ^ (_40331 >> uint2(16u));
                    uint2 _14076 = (uint2(_13919 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14078 = _14076.y;
                    uint _14082 = _14076.x + (_14078 * 1664525u);
                    uint2 _40332 = uint2(_14082, _14078 + (_14082 * 1664525u));
                    uint2 _14095 = _40332 ^ (_40332 >> uint2(16u));
                    uint _14097 = _14095.y;
                    uint _14101 = _14095.x + (_14097 * 1664525u);
                    uint2 _40333 = uint2(_14101, _14097 + (_14101 * 1664525u));
                    uint2 _14114 = _40333 ^ (_40333 >> uint2(16u));
                    uint2 _14128 = (uint2(_13919 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14130 = _14128.y;
                    uint _14134 = _14128.x + (_14130 * 1664525u);
                    uint2 _40334 = uint2(_14134, _14130 + (_14134 * 1664525u));
                    uint2 _14147 = _40334 ^ (_40334 >> uint2(16u));
                    uint _14149 = _14147.y;
                    uint _14153 = _14147.x + (_14149 * 1664525u);
                    uint2 _40335 = uint2(_14153, _14149 + (_14153 * 1664525u));
                    uint2 _14166 = _40335 ^ (_40335 >> uint2(16u));
                    float _13954 = _13927.x;
                    float _12316 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13693), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13693), _12280) * (1.0 - _12292)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_14010.x ^ _14010.y) >> 8u) * 5.9604644775390625e-08, float((_14062.x ^ _14062.y) >> 8u) * 5.9604644775390625e-08, _13954), mix(float((_14114.x ^ _14114.y) >> 8u) * 5.9604644775390625e-08, float((_14166.x ^ _14166.y) >> 8u) * 5.9604644775390625e-08, _13954), _13927.y)));
                    float2 _12318 = _5205._m0.xy * 0.23299999535083770751953125;
                    float2 _14182 = dfdx(_12318);
                    float2 _14184 = dfdy(_12318);
                    float2 _14188 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _14192 = _14188.x;
                    float _14195 = floor((_14188.y / _14192) + 0.5);
                    float _14211 = (0.5 * exp2(log2(fast::max(fast::max(length(_14182), length(_14184)) * _14192, 1.0)))) / _14192;
                    float2 _14219 = fast::clamp(fract(_12318), float2(_14211), float2(1.0 - _14211));
                    float2 _14233 = float2(1.0, 1.0 / _14195);
                    float3 _14241 = _1242.sample(_1242Smplr, float2(_14219.x, _14219.y / _14195), gradient2d(_14182 * _14233, _14184 * _14233)).xyz;
                    float2 _12325 = float2(_5205._m0.y, -_5205._m0.x);
                    float2 _12328 = (_12325 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _14252 = dfdx(_12328);
                    float2 _14254 = dfdy(_12328);
                    float2 _14258 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _14262 = _14258.x;
                    float _14265 = floor((_14258.y / _14262) + 0.5);
                    float _14281 = (0.5 * exp2(log2(fast::max(fast::max(length(_14252), length(_14254)) * _14262, 1.0)))) / _14262;
                    float2 _14289 = fast::clamp(fract(_12328), float2(_14281), float2(1.0 - _14281));
                    float2 _14303 = float2(1.0, 1.0 / _14265);
                    float2 _12342 = float2(1.0) / float2(int2(_1246.get_width(), _1246.get_height()));
                    float2 _12347 = float2(_12342.x, 0.0);
                    float2 _12364 = float2(0.0, _12342.y);
                    float _12382 = floor((_12233.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _12403 = (_5205._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _14326 = fract(_12403);
                    int2 _14329 = int2(floor(_12403));
                    float2 _14337 = (_14326 * _14326) * (float2(3.0) - (_14326 * 2.0));
                    uint2 _14382 = (uint2(_14329) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14384 = _14382.y;
                    uint _14388 = _14382.x + (_14384 * 1664525u);
                    uint2 _40336 = uint2(_14388, _14384 + (_14388 * 1664525u));
                    uint2 _14401 = _40336 ^ (_40336 >> uint2(16u));
                    uint _14403 = _14401.y;
                    uint _14407 = _14401.x + (_14403 * 1664525u);
                    uint2 _40337 = uint2(_14407, _14403 + (_14407 * 1664525u));
                    uint2 _14420 = _40337 ^ (_40337 >> uint2(16u));
                    uint2 _14434 = (uint2(_14329 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14436 = _14434.y;
                    uint _14440 = _14434.x + (_14436 * 1664525u);
                    uint2 _40338 = uint2(_14440, _14436 + (_14440 * 1664525u));
                    uint2 _14453 = _40338 ^ (_40338 >> uint2(16u));
                    uint _14455 = _14453.y;
                    uint _14459 = _14453.x + (_14455 * 1664525u);
                    uint2 _40339 = uint2(_14459, _14455 + (_14459 * 1664525u));
                    uint2 _14472 = _40339 ^ (_40339 >> uint2(16u));
                    uint2 _14486 = (uint2(_14329 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14488 = _14486.y;
                    uint _14492 = _14486.x + (_14488 * 1664525u);
                    uint2 _40340 = uint2(_14492, _14488 + (_14492 * 1664525u));
                    uint2 _14505 = _40340 ^ (_40340 >> uint2(16u));
                    uint _14507 = _14505.y;
                    uint _14511 = _14505.x + (_14507 * 1664525u);
                    uint2 _40341 = uint2(_14511, _14507 + (_14511 * 1664525u));
                    uint2 _14524 = _40341 ^ (_40341 >> uint2(16u));
                    uint2 _14538 = (uint2(_14329 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14540 = _14538.y;
                    uint _14544 = _14538.x + (_14540 * 1664525u);
                    uint2 _40342 = uint2(_14544, _14540 + (_14544 * 1664525u));
                    uint2 _14557 = _40342 ^ (_40342 >> uint2(16u));
                    uint _14559 = _14557.y;
                    uint _14563 = _14557.x + (_14559 * 1664525u);
                    uint2 _40343 = uint2(_14563, _14559 + (_14563 * 1664525u));
                    uint2 _14576 = _40343 ^ (_40343 >> uint2(16u));
                    float _14364 = _14337.x;
                    float _12407 = ((_12287 - _12277) * ((dot(float2(_1246.sample(_1246Smplr, (_12185 + _12347)).z - _1246.sample(_1246Smplr, (_12185 - _12347)).z, _1246.sample(_1246Smplr, (_12185 - _12364)).z - _1246.sample(_1246Smplr, (_12185 + _12364)).z), float2(-sin(_12382), cos(_12382))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_14420.x ^ _14420.y) >> 8u) * 5.9604644775390625e-08, float((_14472.x ^ _14472.y) >> 8u) * 5.9604644775390625e-08, _14364), mix(float((_14524.x ^ _14524.y) >> 8u) * 5.9604644775390625e-08, float((_14576.x ^ _14576.y) >> 8u) * 5.9604644775390625e-08, _14364), _14337.y) - 0.5));
                    float _12410 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _12287);
                    float2 _12424 = (_5205._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14596 = fract(_12424);
                    int2 _14599 = int2(floor(_12424));
                    float2 _14607 = (_14596 * _14596) * (float2(3.0) - (_14596 * 2.0));
                    uint2 _14652 = (uint2(_14599) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14654 = _14652.y;
                    uint _14658 = _14652.x + (_14654 * 1664525u);
                    uint2 _40344 = uint2(_14658, _14654 + (_14658 * 1664525u));
                    uint2 _14671 = _40344 ^ (_40344 >> uint2(16u));
                    uint _14673 = _14671.y;
                    uint _14677 = _14671.x + (_14673 * 1664525u);
                    uint2 _40345 = uint2(_14677, _14673 + (_14677 * 1664525u));
                    uint2 _14690 = _40345 ^ (_40345 >> uint2(16u));
                    uint2 _14704 = (uint2(_14599 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14706 = _14704.y;
                    uint _14710 = _14704.x + (_14706 * 1664525u);
                    uint2 _40346 = uint2(_14710, _14706 + (_14710 * 1664525u));
                    uint2 _14723 = _40346 ^ (_40346 >> uint2(16u));
                    uint _14725 = _14723.y;
                    uint _14729 = _14723.x + (_14725 * 1664525u);
                    uint2 _40347 = uint2(_14729, _14725 + (_14729 * 1664525u));
                    uint2 _14742 = _40347 ^ (_40347 >> uint2(16u));
                    uint2 _14756 = (uint2(_14599 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14758 = _14756.y;
                    uint _14762 = _14756.x + (_14758 * 1664525u);
                    uint2 _40348 = uint2(_14762, _14758 + (_14762 * 1664525u));
                    uint2 _14775 = _40348 ^ (_40348 >> uint2(16u));
                    uint _14777 = _14775.y;
                    uint _14781 = _14775.x + (_14777 * 1664525u);
                    uint2 _40349 = uint2(_14781, _14777 + (_14781 * 1664525u));
                    uint2 _14794 = _40349 ^ (_40349 >> uint2(16u));
                    uint2 _14808 = (uint2(_14599 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14810 = _14808.y;
                    uint _14814 = _14808.x + (_14810 * 1664525u);
                    uint2 _40350 = uint2(_14814, _14810 + (_14814 * 1664525u));
                    uint2 _14827 = _40350 ^ (_40350 >> uint2(16u));
                    uint _14829 = _14827.y;
                    uint _14833 = _14827.x + (_14829 * 1664525u);
                    uint2 _40351 = uint2(_14833, _14829 + (_14833 * 1664525u));
                    uint2 _14846 = _40351 ^ (_40351 >> uint2(16u));
                    float _14634 = _14607.x;
                    float2 _12439 = (_5205._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14866 = fract(_12439);
                    int2 _14869 = int2(floor(_12439));
                    float2 _14877 = (_14866 * _14866) * (float2(3.0) - (_14866 * 2.0));
                    uint2 _14922 = (uint2(_14869) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14924 = _14922.y;
                    uint _14928 = _14922.x + (_14924 * 1664525u);
                    uint2 _40352 = uint2(_14928, _14924 + (_14928 * 1664525u));
                    uint2 _14941 = _40352 ^ (_40352 >> uint2(16u));
                    uint _14943 = _14941.y;
                    uint _14947 = _14941.x + (_14943 * 1664525u);
                    uint2 _40353 = uint2(_14947, _14943 + (_14947 * 1664525u));
                    uint2 _14960 = _40353 ^ (_40353 >> uint2(16u));
                    uint2 _14974 = (uint2(_14869 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14976 = _14974.y;
                    uint _14980 = _14974.x + (_14976 * 1664525u);
                    uint2 _40354 = uint2(_14980, _14976 + (_14980 * 1664525u));
                    uint2 _14993 = _40354 ^ (_40354 >> uint2(16u));
                    uint _14995 = _14993.y;
                    uint _14999 = _14993.x + (_14995 * 1664525u);
                    uint2 _40355 = uint2(_14999, _14995 + (_14999 * 1664525u));
                    uint2 _15012 = _40355 ^ (_40355 >> uint2(16u));
                    uint2 _15026 = (uint2(_14869 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15028 = _15026.y;
                    uint _15032 = _15026.x + (_15028 * 1664525u);
                    uint2 _40356 = uint2(_15032, _15028 + (_15032 * 1664525u));
                    uint2 _15045 = _40356 ^ (_40356 >> uint2(16u));
                    uint _15047 = _15045.y;
                    uint _15051 = _15045.x + (_15047 * 1664525u);
                    uint2 _40357 = uint2(_15051, _15047 + (_15051 * 1664525u));
                    uint2 _15064 = _40357 ^ (_40357 >> uint2(16u));
                    uint2 _15078 = (uint2(_14869 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15080 = _15078.y;
                    uint _15084 = _15078.x + (_15080 * 1664525u);
                    uint2 _40358 = uint2(_15084, _15080 + (_15084 * 1664525u));
                    uint2 _15097 = _40358 ^ (_40358 >> uint2(16u));
                    uint _15099 = _15097.y;
                    uint _15103 = _15097.x + (_15099 * 1664525u);
                    uint2 _40359 = uint2(_15103, _15099 + (_15103 * 1664525u));
                    uint2 _15116 = _40359 ^ (_40359 >> uint2(16u));
                    float _14904 = _14877.x;
                    float2 _12445 = (_5205._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _15136 = fract(_12445);
                    int2 _15139 = int2(floor(_12445));
                    float2 _15147 = (_15136 * _15136) * (float2(3.0) - (_15136 * 2.0));
                    uint2 _15192 = (uint2(_15139) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15194 = _15192.y;
                    uint _15198 = _15192.x + (_15194 * 1664525u);
                    uint2 _40360 = uint2(_15198, _15194 + (_15198 * 1664525u));
                    uint2 _15211 = _40360 ^ (_40360 >> uint2(16u));
                    uint _15213 = _15211.y;
                    uint _15217 = _15211.x + (_15213 * 1664525u);
                    uint2 _40361 = uint2(_15217, _15213 + (_15217 * 1664525u));
                    uint2 _15230 = _40361 ^ (_40361 >> uint2(16u));
                    uint2 _15244 = (uint2(_15139 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15246 = _15244.y;
                    uint _15250 = _15244.x + (_15246 * 1664525u);
                    uint2 _40362 = uint2(_15250, _15246 + (_15250 * 1664525u));
                    uint2 _15263 = _40362 ^ (_40362 >> uint2(16u));
                    uint _15265 = _15263.y;
                    uint _15269 = _15263.x + (_15265 * 1664525u);
                    uint2 _40363 = uint2(_15269, _15265 + (_15269 * 1664525u));
                    uint2 _15282 = _40363 ^ (_40363 >> uint2(16u));
                    uint2 _15296 = (uint2(_15139 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15298 = _15296.y;
                    uint _15302 = _15296.x + (_15298 * 1664525u);
                    uint2 _40364 = uint2(_15302, _15298 + (_15302 * 1664525u));
                    uint2 _15315 = _40364 ^ (_40364 >> uint2(16u));
                    uint _15317 = _15315.y;
                    uint _15321 = _15315.x + (_15317 * 1664525u);
                    uint2 _40365 = uint2(_15321, _15317 + (_15321 * 1664525u));
                    uint2 _15334 = _40365 ^ (_40365 >> uint2(16u));
                    uint2 _15348 = (uint2(_15139 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15350 = _15348.y;
                    uint _15354 = _15348.x + (_15350 * 1664525u);
                    uint2 _40366 = uint2(_15354, _15350 + (_15354 * 1664525u));
                    uint2 _15367 = _40366 ^ (_40366 >> uint2(16u));
                    uint _15369 = _15367.y;
                    uint _15373 = _15367.x + (_15369 * 1664525u);
                    uint2 _40367 = uint2(_15373, _15369 + (_15373 * 1664525u));
                    uint2 _15386 = _40367 ^ (_40367 >> uint2(16u));
                    float _15174 = _15147.x;
                    float _12462 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_12407))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _12287))) * _12410) * _12292) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14960.x ^ _14960.y) >> 8u) * 5.9604644775390625e-08, float((_15012.x ^ _15012.y) >> 8u) * 5.9604644775390625e-08, _14904), mix(float((_15064.x ^ _15064.y) >> 8u) * 5.9604644775390625e-08, float((_15116.x ^ _15116.y) >> 8u) * 5.9604644775390625e-08, _14904), _14877.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_15230.x ^ _15230.y) >> 8u) * 5.9604644775390625e-08, float((_15282.x ^ _15282.y) >> 8u) * 5.9604644775390625e-08, _15174), mix(float((_15334.x ^ _15334.y) >> 8u) * 5.9604644775390625e-08, float((_15386.x ^ _15386.y) >> 8u) * 5.9604644775390625e-08, _15174), _15147.y)));
                    float3 _12467 = (_14241 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1242.sample(_1242Smplr, float2(_14289.x, _14289.y / _14265), gradient2d(_14252 * _14303, _14254 * _14303)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12407 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12407 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14690.x ^ _14690.y) >> 8u) * 5.9604644775390625e-08, float((_14742.x ^ _14742.y) >> 8u) * 5.9604644775390625e-08, _14634), mix(float((_14794.x ^ _14794.y) >> 8u) * 5.9604644775390625e-08, float((_14846.x ^ _14846.y) >> 8u) * 5.9604644775390625e-08, _14634), _14607.y))) * _12410) * _12292)));
                    float3 _12474 = mix(_12467, _12467 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12462));
                    float3 _12481 = mix(_12474, _12474 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_12316 * 0.89999997615814208984375));
                    float _12488 = _12181.x;
                    float _12489 = step(0.0, _12488);
                    float _12492 = step(_12488, 1.0);
                    float _12495 = _12181.y;
                    float _12496 = step(0.0, _12495);
                    float _12500 = step(_12495, 1.0);
                    float _12503 = fast::max(_12292 * 0.949999988079071044921875, _12316 * 0.550000011920928955078125) * (((_12489 * _12492) * _12496) * _12500);
                    float3 _38923;
                    float _38924;
                    if ((floor((float(int2(_1242.get_width(), _1242.get_height()).y) / float(int2(_1242.get_width(), _1242.get_height()).x)) + 0.5) > 2.5) && (_12259 > 0.00999999977648258209228515625))
                    {
                        float _12528 = ((mix(mix(_38915, _38917, _12221), mix(_38919, _38921, _12221), _12231) - 128.0) * 0.25) + (0.300000011920928955078125 * _12272);
                        float _12531 = fast::max(fwidth(_12528), 0.0199999995529651641845703125);
                        float _12556 = ((((smoothstep(-_12531, _12531, _12528) * smoothstep(0.0199999995529651641845703125, 0.25, _12259)) * _12489) * _12492) * _12496) * _12500;
                        float2 _12560 = (_5205._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _15402 = dfdx(_12560);
                        float2 _15404 = dfdy(_12560);
                        float2 _15408 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _15412 = _15408.x;
                        float _15415 = floor((_15408.y / _15412) + 0.5);
                        float _15431 = (0.5 * exp2(log2(fast::max(fast::max(length(_15402), length(_15404)) * _15412, 1.0)))) / _15412;
                        float2 _15439 = fast::clamp(fract(_12560), float2(_15431), float2(1.0 - _15431));
                        float2 _15453 = float2(1.0, 1.0 / _15415);
                        float2 _12570 = (_12325 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15472 = dfdx(_12570);
                        float2 _15474 = dfdy(_12570);
                        float2 _15478 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _15482 = _15478.x;
                        float _15485 = floor((_15478.y / _15482) + 0.5);
                        float _15501 = (0.5 * exp2(log2(fast::max(fast::max(length(_15472), length(_15474)) * _15482, 1.0)))) / _15482;
                        float2 _15509 = fast::clamp(fract(_12570), float2(_15501), float2(1.0 - _15501));
                        float2 _15523 = float2(1.0, 1.0 / _15485);
                        _38924 = fast::max(_12503 * (1.0 - _12556), _12556 * 0.9700000286102294921875);
                        _38923 = mix(_12481, (_1242.sample(_1242Smplr, float2(_15439.x, (_15439.y + 2.0) / _15415), gradient2d(_15402 * _15453, _15404 * _15453)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1242.sample(_1242Smplr, float2(_15509.x, (_15509.y + 2.0) / _15485), gradient2d(_15472 * _15523, _15474 * _15523)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1108._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12556));
                    }
                    else
                    {
                        _38924 = _12503;
                        _38923 = _12481;
                    }
                    float _12599 = _12233.w * 63.75;
                    float2 _12603 = (_5205._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15546 = fract(_12603);
                    int2 _15549 = int2(floor(_12603));
                    float2 _15557 = (_15546 * _15546) * (float2(3.0) - (_15546 * 2.0));
                    uint2 _15602 = (uint2(_15549) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15604 = _15602.y;
                    uint _15608 = _15602.x + (_15604 * 1664525u);
                    uint2 _40368 = uint2(_15608, _15604 + (_15608 * 1664525u));
                    uint2 _15621 = _40368 ^ (_40368 >> uint2(16u));
                    uint _15623 = _15621.y;
                    uint _15627 = _15621.x + (_15623 * 1664525u);
                    uint2 _40369 = uint2(_15627, _15623 + (_15627 * 1664525u));
                    uint2 _15640 = _40369 ^ (_40369 >> uint2(16u));
                    uint2 _15654 = (uint2(_15549 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15656 = _15654.y;
                    uint _15660 = _15654.x + (_15656 * 1664525u);
                    uint2 _40370 = uint2(_15660, _15656 + (_15660 * 1664525u));
                    uint2 _15673 = _40370 ^ (_40370 >> uint2(16u));
                    uint _15675 = _15673.y;
                    uint _15679 = _15673.x + (_15675 * 1664525u);
                    uint2 _40371 = uint2(_15679, _15675 + (_15679 * 1664525u));
                    uint2 _15692 = _40371 ^ (_40371 >> uint2(16u));
                    uint2 _15706 = (uint2(_15549 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15708 = _15706.y;
                    uint _15712 = _15706.x + (_15708 * 1664525u);
                    uint2 _40372 = uint2(_15712, _15708 + (_15712 * 1664525u));
                    uint2 _15725 = _40372 ^ (_40372 >> uint2(16u));
                    uint _15727 = _15725.y;
                    uint _15731 = _15725.x + (_15727 * 1664525u);
                    uint2 _40373 = uint2(_15731, _15727 + (_15731 * 1664525u));
                    uint2 _15744 = _40373 ^ (_40373 >> uint2(16u));
                    uint2 _15758 = (uint2(_15549 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15760 = _15758.y;
                    uint _15764 = _15758.x + (_15760 * 1664525u);
                    uint2 _40374 = uint2(_15764, _15760 + (_15764 * 1664525u));
                    uint2 _15777 = _40374 ^ (_40374 >> uint2(16u));
                    uint _15779 = _15777.y;
                    uint _15783 = _15777.x + (_15779 * 1664525u);
                    uint2 _40375 = uint2(_15783, _15779 + (_15783 * 1664525u));
                    uint2 _15796 = _40375 ^ (_40375 >> uint2(16u));
                    float _15584 = _15557.x;
                    float _12606 = (mix(mix(float((_15640.x ^ _15640.y) >> 8u) * 5.9604644775390625e-08, float((_15692.x ^ _15692.y) >> 8u) * 5.9604644775390625e-08, _15584), mix(float((_15744.x ^ _15744.y) >> 8u) * 5.9604644775390625e-08, float((_15796.x ^ _15796.y) >> 8u) * 5.9604644775390625e-08, _15584), _15557.y) - 0.5) * 1.60000002384185791015625;
                    float _12617 = (1.0 - smoothstep(1.0 + _12606, 3.0 + _12606, _12599)) * (1.0 - step(60.0, _12599));
                    float3 _12629 = fast::normalize(_5205._m1);
                    float2 _12633 = (_5205._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15816 = fract(_12633);
                    int2 _15819 = int2(floor(_12633));
                    float2 _15827 = (_15816 * _15816) * (float2(3.0) - (_15816 * 2.0));
                    uint2 _15872 = (uint2(_15819) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15874 = _15872.y;
                    uint _15878 = _15872.x + (_15874 * 1664525u);
                    uint2 _40376 = uint2(_15878, _15874 + (_15878 * 1664525u));
                    uint2 _15891 = _40376 ^ (_40376 >> uint2(16u));
                    uint _15893 = _15891.y;
                    uint _15897 = _15891.x + (_15893 * 1664525u);
                    uint2 _40377 = uint2(_15897, _15893 + (_15897 * 1664525u));
                    uint2 _15910 = _40377 ^ (_40377 >> uint2(16u));
                    uint2 _15924 = (uint2(_15819 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15926 = _15924.y;
                    uint _15930 = _15924.x + (_15926 * 1664525u);
                    uint2 _40378 = uint2(_15930, _15926 + (_15930 * 1664525u));
                    uint2 _15943 = _40378 ^ (_40378 >> uint2(16u));
                    uint _15945 = _15943.y;
                    uint _15949 = _15943.x + (_15945 * 1664525u);
                    uint2 _40379 = uint2(_15949, _15945 + (_15949 * 1664525u));
                    uint2 _15962 = _40379 ^ (_40379 >> uint2(16u));
                    uint2 _15976 = (uint2(_15819 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15978 = _15976.y;
                    uint _15982 = _15976.x + (_15978 * 1664525u);
                    uint2 _40380 = uint2(_15982, _15978 + (_15982 * 1664525u));
                    uint2 _15995 = _40380 ^ (_40380 >> uint2(16u));
                    uint _15997 = _15995.y;
                    uint _16001 = _15995.x + (_15997 * 1664525u);
                    uint2 _40381 = uint2(_16001, _15997 + (_16001 * 1664525u));
                    uint2 _16014 = _40381 ^ (_40381 >> uint2(16u));
                    uint2 _16028 = (uint2(_15819 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16030 = _16028.y;
                    uint _16034 = _16028.x + (_16030 * 1664525u);
                    uint2 _40382 = uint2(_16034, _16030 + (_16034 * 1664525u));
                    uint2 _16047 = _40382 ^ (_40382 >> uint2(16u));
                    uint _16049 = _16047.y;
                    uint _16053 = _16047.x + (_16049 * 1664525u);
                    uint2 _40383 = uint2(_16053, _16049 + (_16053 * 1664525u));
                    uint2 _16066 = _40383 ^ (_40383 >> uint2(16u));
                    float _15854 = _15827.x;
                    float2 _12640 = (_5205._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _16086 = fract(_12640);
                    int2 _16089 = int2(floor(_12640));
                    float2 _16097 = (_16086 * _16086) * (float2(3.0) - (_16086 * 2.0));
                    uint2 _16142 = (uint2(_16089) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16144 = _16142.y;
                    uint _16148 = _16142.x + (_16144 * 1664525u);
                    uint2 _40384 = uint2(_16148, _16144 + (_16148 * 1664525u));
                    uint2 _16161 = _40384 ^ (_40384 >> uint2(16u));
                    uint _16163 = _16161.y;
                    uint _16167 = _16161.x + (_16163 * 1664525u);
                    uint2 _40385 = uint2(_16167, _16163 + (_16167 * 1664525u));
                    uint2 _16180 = _40385 ^ (_40385 >> uint2(16u));
                    uint2 _16194 = (uint2(_16089 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16196 = _16194.y;
                    uint _16200 = _16194.x + (_16196 * 1664525u);
                    uint2 _40386 = uint2(_16200, _16196 + (_16200 * 1664525u));
                    uint2 _16213 = _40386 ^ (_40386 >> uint2(16u));
                    uint _16215 = _16213.y;
                    uint _16219 = _16213.x + (_16215 * 1664525u);
                    uint2 _40387 = uint2(_16219, _16215 + (_16219 * 1664525u));
                    uint2 _16232 = _40387 ^ (_40387 >> uint2(16u));
                    uint2 _16246 = (uint2(_16089 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16248 = _16246.y;
                    uint _16252 = _16246.x + (_16248 * 1664525u);
                    uint2 _40388 = uint2(_16252, _16248 + (_16252 * 1664525u));
                    uint2 _16265 = _40388 ^ (_40388 >> uint2(16u));
                    uint _16267 = _16265.y;
                    uint _16271 = _16265.x + (_16267 * 1664525u);
                    uint2 _40389 = uint2(_16271, _16267 + (_16271 * 1664525u));
                    uint2 _16284 = _40389 ^ (_40389 >> uint2(16u));
                    uint2 _16298 = (uint2(_16089 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16300 = _16298.y;
                    uint _16304 = _16298.x + (_16300 * 1664525u);
                    uint2 _40390 = uint2(_16304, _16300 + (_16304 * 1664525u));
                    uint2 _16317 = _40390 ^ (_40390 >> uint2(16u));
                    uint _16319 = _16317.y;
                    uint _16323 = _16317.x + (_16319 * 1664525u);
                    uint2 _40391 = uint2(_16323, _16319 + (_16323 * 1664525u));
                    uint2 _16336 = _40391 ^ (_40391 >> uint2(16u));
                    float _16124 = _16097.x;
                    float2 _12648 = (_5205._m0.xy * 9.0) + float2(71.0);
                    float2 _16356 = fract(_12648);
                    int2 _16359 = int2(floor(_12648));
                    float2 _16367 = (_16356 * _16356) * (float2(3.0) - (_16356 * 2.0));
                    uint2 _16412 = (uint2(_16359) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16414 = _16412.y;
                    uint _16418 = _16412.x + (_16414 * 1664525u);
                    uint2 _40392 = uint2(_16418, _16414 + (_16418 * 1664525u));
                    uint2 _16431 = _40392 ^ (_40392 >> uint2(16u));
                    uint _16433 = _16431.y;
                    uint _16437 = _16431.x + (_16433 * 1664525u);
                    uint2 _40393 = uint2(_16437, _16433 + (_16437 * 1664525u));
                    uint2 _16450 = _40393 ^ (_40393 >> uint2(16u));
                    uint2 _16464 = (uint2(_16359 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16466 = _16464.y;
                    uint _16470 = _16464.x + (_16466 * 1664525u);
                    uint2 _40394 = uint2(_16470, _16466 + (_16470 * 1664525u));
                    uint2 _16483 = _40394 ^ (_40394 >> uint2(16u));
                    uint _16485 = _16483.y;
                    uint _16489 = _16483.x + (_16485 * 1664525u);
                    uint2 _40395 = uint2(_16489, _16485 + (_16489 * 1664525u));
                    uint2 _16502 = _40395 ^ (_40395 >> uint2(16u));
                    uint2 _16516 = (uint2(_16359 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16518 = _16516.y;
                    uint _16522 = _16516.x + (_16518 * 1664525u);
                    uint2 _40396 = uint2(_16522, _16518 + (_16522 * 1664525u));
                    uint2 _16535 = _40396 ^ (_40396 >> uint2(16u));
                    uint _16537 = _16535.y;
                    uint _16541 = _16535.x + (_16537 * 1664525u);
                    uint2 _40397 = uint2(_16541, _16537 + (_16541 * 1664525u));
                    uint2 _16554 = _40397 ^ (_40397 >> uint2(16u));
                    uint2 _16568 = (uint2(_16359 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16570 = _16568.y;
                    uint _16574 = _16568.x + (_16570 * 1664525u);
                    uint2 _40398 = uint2(_16574, _16570 + (_16574 * 1664525u));
                    uint2 _16587 = _40398 ^ (_40398 >> uint2(16u));
                    uint _16589 = _16587.y;
                    uint _16593 = _16587.x + (_16589 * 1664525u);
                    uint2 _40399 = uint2(_16593, _16589 + (_16593 * 1664525u));
                    uint2 _16606 = _40399 ^ (_40399 >> uint2(16u));
                    float _16394 = _16367.x;
                    float _12652 = (((mix(mix(float((_15910.x ^ _15910.y) >> 8u) * 5.9604644775390625e-08, float((_15962.x ^ _15962.y) >> 8u) * 5.9604644775390625e-08, _15854), mix(float((_16014.x ^ _16014.y) >> 8u) * 5.9604644775390625e-08, float((_16066.x ^ _16066.y) >> 8u) * 5.9604644775390625e-08, _15854), _15827.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_16180.x ^ _16180.y) >> 8u) * 5.9604644775390625e-08, float((_16232.x ^ _16232.y) >> 8u) * 5.9604644775390625e-08, _16124), mix(float((_16284.x ^ _16284.y) >> 8u) * 5.9604644775390625e-08, float((_16336.x ^ _16336.y) >> 8u) * 5.9604644775390625e-08, _16124), _16097.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16450.x ^ _16450.y) >> 8u) * 5.9604644775390625e-08, float((_16502.x ^ _16502.y) >> 8u) * 5.9604644775390625e-08, _16394), mix(float((_16554.x ^ _16554.y) >> 8u) * 5.9604644775390625e-08, float((_16606.x ^ _16606.y) >> 8u) * 5.9604644775390625e-08, _16394), _16367.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12655 = _12629.z;
                    float _12658 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12655 + fast::clamp(_12652, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12662 = powr(abs(_12629.xy), float2(4.0));
                    float2 _12671 = _12662 / float2((_12662.x + _12662.y) + 9.9999997473787516355514526367188e-05);
                    float _12677 = _12671.x;
                    float _12678 = mix(_5205._m0.y, _5205._m0.x, _12677);
                    float2 _12689 = float2(_5205._m0.xz);
                    float2 _12690 = _12689 * 0.20000000298023223876953125;
                    float2 _16622 = dfdx(_12690);
                    float2 _16624 = dfdy(_12690);
                    float2 _16628 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _16632 = _16628.x;
                    float _16635 = floor((_16628.y / _16632) + 0.5);
                    float _16651 = (0.5 * exp2(log2(fast::max(fast::max(length(_16622), length(_16624)) * _16632, 1.0)))) / _16632;
                    float2 _16659 = fast::clamp(fract(_12690), float2(_16651), float2(1.0 - _16651));
                    float2 _16673 = float2(1.0, 1.0 / _16635);
                    float2 _12696 = float2(_5205._m0.yz);
                    float2 _12697 = _12696 * 0.20000000298023223876953125;
                    float2 _16692 = dfdx(_12697);
                    float2 _16694 = dfdy(_12697);
                    float2 _16698 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _16702 = _16698.x;
                    float _16705 = floor((_16698.y / _16702) + 0.5);
                    float _16721 = (0.5 * exp2(log2(fast::max(fast::max(length(_16692), length(_16694)) * _16702, 1.0)))) / _16702;
                    float2 _16729 = fast::clamp(fract(_12697), float2(_16721), float2(1.0 - _16721));
                    float2 _16743 = float2(1.0, 1.0 / _16705);
                    float3 _12701 = float3(_12677);
                    float2 _12704 = _5205._m0.xy * 0.20000000298023223876953125;
                    float2 _16762 = dfdx(_12704);
                    float2 _16764 = dfdy(_12704);
                    float2 _16768 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _16772 = _16768.x;
                    float _16775 = floor((_16768.y / _16772) + 0.5);
                    float _16791 = (0.5 * exp2(log2(fast::max(fast::max(length(_16762), length(_16764)) * _16772, 1.0)))) / _16772;
                    float2 _16799 = fast::clamp(fract(_12704), float2(_16791), float2(1.0 - _16791));
                    float2 _16813 = float2(1.0, 1.0 / _16775);
                    float3 _12707 = float3(smoothstep(0.5, 0.800000011920928955078125, _12655));
                    float2 _12716 = (_12689 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16832 = dfdx(_12716);
                    float2 _16834 = dfdy(_12716);
                    float2 _16838 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _16842 = _16838.x;
                    float _16845 = floor((_16838.y / _16842) + 0.5);
                    float _16861 = (0.5 * exp2(log2(fast::max(fast::max(length(_16832), length(_16834)) * _16842, 1.0)))) / _16842;
                    float2 _16869 = fast::clamp(fract(_12716), float2(_16861), float2(1.0 - _16861));
                    float2 _16883 = float2(1.0, 1.0 / _16845);
                    float2 _12725 = (_12696 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16902 = dfdx(_12725);
                    float2 _16904 = dfdy(_12725);
                    float2 _16908 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _16912 = _16908.x;
                    float _16915 = floor((_16908.y / _16912) + 0.5);
                    float _16931 = (0.5 * exp2(log2(fast::max(fast::max(length(_16902), length(_16904)) * _16912, 1.0)))) / _16912;
                    float2 _16939 = fast::clamp(fract(_12725), float2(_16931), float2(1.0 - _16931));
                    float2 _16953 = float2(1.0, 1.0 / _16915);
                    float2 _12734 = (_5205._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16972 = dfdx(_12734);
                    float2 _16974 = dfdy(_12734);
                    float2 _16978 = float2(int2(_1242.get_width(), _1242.get_height()));
                    float _16982 = _16978.x;
                    float _16985 = floor((_16978.y / _16982) + 0.5);
                    float _17001 = (0.5 * exp2(log2(fast::max(fast::max(length(_16972), length(_16974)) * _16982, 1.0)))) / _16982;
                    float2 _17009 = fast::clamp(fract(_12734), float2(_17001), float2(1.0 - _17001));
                    float2 _17023 = float2(1.0, 1.0 / _16985);
                    float2 _12742 = (_5205._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _17046 = fract(_12742);
                    int2 _17049 = int2(floor(_12742));
                    float2 _17057 = (_17046 * _17046) * (float2(3.0) - (_17046 * 2.0));
                    uint2 _17102 = (uint2(_17049) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17104 = _17102.y;
                    uint _17108 = _17102.x + (_17104 * 1664525u);
                    uint2 _40400 = uint2(_17108, _17104 + (_17108 * 1664525u));
                    uint2 _17121 = _40400 ^ (_40400 >> uint2(16u));
                    uint _17123 = _17121.y;
                    uint _17127 = _17121.x + (_17123 * 1664525u);
                    uint2 _40401 = uint2(_17127, _17123 + (_17127 * 1664525u));
                    uint2 _17140 = _40401 ^ (_40401 >> uint2(16u));
                    uint2 _17154 = (uint2(_17049 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17156 = _17154.y;
                    uint _17160 = _17154.x + (_17156 * 1664525u);
                    uint2 _40402 = uint2(_17160, _17156 + (_17160 * 1664525u));
                    uint2 _17173 = _40402 ^ (_40402 >> uint2(16u));
                    uint _17175 = _17173.y;
                    uint _17179 = _17173.x + (_17175 * 1664525u);
                    uint2 _40403 = uint2(_17179, _17175 + (_17179 * 1664525u));
                    uint2 _17192 = _40403 ^ (_40403 >> uint2(16u));
                    uint2 _17206 = (uint2(_17049 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17208 = _17206.y;
                    uint _17212 = _17206.x + (_17208 * 1664525u);
                    uint2 _40404 = uint2(_17212, _17208 + (_17212 * 1664525u));
                    uint2 _17225 = _40404 ^ (_40404 >> uint2(16u));
                    uint _17227 = _17225.y;
                    uint _17231 = _17225.x + (_17227 * 1664525u);
                    uint2 _40405 = uint2(_17231, _17227 + (_17231 * 1664525u));
                    uint2 _17244 = _40405 ^ (_40405 >> uint2(16u));
                    uint2 _17258 = (uint2(_17049 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17260 = _17258.y;
                    uint _17264 = _17258.x + (_17260 * 1664525u);
                    uint2 _40406 = uint2(_17264, _17260 + (_17264 * 1664525u));
                    uint2 _17277 = _40406 ^ (_40406 >> uint2(16u));
                    uint _17279 = _17277.y;
                    uint _17283 = _17277.x + (_17279 * 1664525u);
                    uint2 _40407 = uint2(_17283, _17279 + (_17283 * 1664525u));
                    uint2 _17296 = _40407 ^ (_40407 >> uint2(16u));
                    float _17084 = _17057.x;
                    float2 _12755 = (float2(_5205._m0.x + _5205._m0.y, _5205._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _17316 = fract(_12755);
                    int2 _17319 = int2(floor(_12755));
                    float2 _17327 = (_17316 * _17316) * (float2(3.0) - (_17316 * 2.0));
                    uint2 _17372 = (uint2(_17319) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17374 = _17372.y;
                    uint _17378 = _17372.x + (_17374 * 1664525u);
                    uint2 _40408 = uint2(_17378, _17374 + (_17378 * 1664525u));
                    uint2 _17391 = _40408 ^ (_40408 >> uint2(16u));
                    uint _17393 = _17391.y;
                    uint _17397 = _17391.x + (_17393 * 1664525u);
                    uint2 _40409 = uint2(_17397, _17393 + (_17397 * 1664525u));
                    uint2 _17410 = _40409 ^ (_40409 >> uint2(16u));
                    uint2 _17424 = (uint2(_17319 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17426 = _17424.y;
                    uint _17430 = _17424.x + (_17426 * 1664525u);
                    uint2 _40410 = uint2(_17430, _17426 + (_17430 * 1664525u));
                    uint2 _17443 = _40410 ^ (_40410 >> uint2(16u));
                    uint _17445 = _17443.y;
                    uint _17449 = _17443.x + (_17445 * 1664525u);
                    uint2 _40411 = uint2(_17449, _17445 + (_17449 * 1664525u));
                    uint2 _17462 = _40411 ^ (_40411 >> uint2(16u));
                    uint2 _17476 = (uint2(_17319 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17478 = _17476.y;
                    uint _17482 = _17476.x + (_17478 * 1664525u);
                    uint2 _40412 = uint2(_17482, _17478 + (_17482 * 1664525u));
                    uint2 _17495 = _40412 ^ (_40412 >> uint2(16u));
                    uint _17497 = _17495.y;
                    uint _17501 = _17495.x + (_17497 * 1664525u);
                    uint2 _40413 = uint2(_17501, _17497 + (_17501 * 1664525u));
                    uint2 _17514 = _40413 ^ (_40413 >> uint2(16u));
                    uint2 _17528 = (uint2(_17319 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17530 = _17528.y;
                    uint _17534 = _17528.x + (_17530 * 1664525u);
                    uint2 _40414 = uint2(_17534, _17530 + (_17534 * 1664525u));
                    uint2 _17547 = _40414 ^ (_40414 >> uint2(16u));
                    uint _17549 = _17547.y;
                    uint _17553 = _17547.x + (_17549 * 1664525u);
                    uint2 _40415 = uint2(_17553, _17549 + (_17553 * 1664525u));
                    uint2 _17566 = _40415 ^ (_40415 >> uint2(16u));
                    float _17354 = _17327.x;
                    float2 _12778 = float2(_12678 * 0.17000000178813934326171875, _5205._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17586 = fract(_12778);
                    int2 _17589 = int2(floor(_12778));
                    float2 _17597 = (_17586 * _17586) * (float2(3.0) - (_17586 * 2.0));
                    uint2 _17642 = (uint2(_17589) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17644 = _17642.y;
                    uint _17648 = _17642.x + (_17644 * 1664525u);
                    uint2 _40416 = uint2(_17648, _17644 + (_17648 * 1664525u));
                    uint2 _17661 = _40416 ^ (_40416 >> uint2(16u));
                    uint _17663 = _17661.y;
                    uint _17667 = _17661.x + (_17663 * 1664525u);
                    uint2 _40417 = uint2(_17667, _17663 + (_17667 * 1664525u));
                    uint2 _17680 = _40417 ^ (_40417 >> uint2(16u));
                    uint2 _17694 = (uint2(_17589 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17696 = _17694.y;
                    uint _17700 = _17694.x + (_17696 * 1664525u);
                    uint2 _40418 = uint2(_17700, _17696 + (_17700 * 1664525u));
                    uint2 _17713 = _40418 ^ (_40418 >> uint2(16u));
                    uint _17715 = _17713.y;
                    uint _17719 = _17713.x + (_17715 * 1664525u);
                    uint2 _40419 = uint2(_17719, _17715 + (_17719 * 1664525u));
                    uint2 _17732 = _40419 ^ (_40419 >> uint2(16u));
                    uint2 _17746 = (uint2(_17589 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17748 = _17746.y;
                    uint _17752 = _17746.x + (_17748 * 1664525u);
                    uint2 _40420 = uint2(_17752, _17748 + (_17752 * 1664525u));
                    uint2 _17765 = _40420 ^ (_40420 >> uint2(16u));
                    uint _17767 = _17765.y;
                    uint _17771 = _17765.x + (_17767 * 1664525u);
                    uint2 _40421 = uint2(_17771, _17767 + (_17771 * 1664525u));
                    uint2 _17784 = _40421 ^ (_40421 >> uint2(16u));
                    uint2 _17798 = (uint2(_17589 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17800 = _17798.y;
                    uint _17804 = _17798.x + (_17800 * 1664525u);
                    uint2 _40422 = uint2(_17804, _17800 + (_17804 * 1664525u));
                    uint2 _17817 = _40422 ^ (_40422 >> uint2(16u));
                    uint _17819 = _17817.y;
                    uint _17823 = _17817.x + (_17819 * 1664525u);
                    uint2 _40423 = uint2(_17823, _17819 + (_17823 * 1664525u));
                    uint2 _17836 = _40423 ^ (_40423 >> uint2(16u));
                    float _17624 = _17597.x;
                    float2 _12789 = float2(_12678 * 0.300000011920928955078125, 3.0);
                    float2 _17856 = fract(_12789);
                    int2 _17859 = int2(floor(_12789));
                    float2 _17867 = (_17856 * _17856) * (float2(3.0) - (_17856 * 2.0));
                    uint2 _17912 = (uint2(_17859) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17914 = _17912.y;
                    uint _17918 = _17912.x + (_17914 * 1664525u);
                    uint2 _40424 = uint2(_17918, _17914 + (_17918 * 1664525u));
                    uint2 _17931 = _40424 ^ (_40424 >> uint2(16u));
                    uint _17933 = _17931.y;
                    uint _17937 = _17931.x + (_17933 * 1664525u);
                    uint2 _40425 = uint2(_17937, _17933 + (_17937 * 1664525u));
                    uint2 _17950 = _40425 ^ (_40425 >> uint2(16u));
                    uint2 _17964 = (uint2(_17859 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17966 = _17964.y;
                    uint _17970 = _17964.x + (_17966 * 1664525u);
                    uint2 _40426 = uint2(_17970, _17966 + (_17970 * 1664525u));
                    uint2 _17983 = _40426 ^ (_40426 >> uint2(16u));
                    uint _17985 = _17983.y;
                    uint _17989 = _17983.x + (_17985 * 1664525u);
                    uint2 _40427 = uint2(_17989, _17985 + (_17989 * 1664525u));
                    uint2 _18002 = _40427 ^ (_40427 >> uint2(16u));
                    uint2 _18016 = (uint2(_17859 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18018 = _18016.y;
                    uint _18022 = _18016.x + (_18018 * 1664525u);
                    uint2 _40428 = uint2(_18022, _18018 + (_18022 * 1664525u));
                    uint2 _18035 = _40428 ^ (_40428 >> uint2(16u));
                    uint _18037 = _18035.y;
                    uint _18041 = _18035.x + (_18037 * 1664525u);
                    uint2 _40429 = uint2(_18041, _18037 + (_18041 * 1664525u));
                    uint2 _18054 = _40429 ^ (_40429 >> uint2(16u));
                    uint2 _18068 = (uint2(_17859 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18070 = _18068.y;
                    uint _18074 = _18068.x + (_18070 * 1664525u);
                    uint2 _40430 = uint2(_18074, _18070 + (_18074 * 1664525u));
                    uint2 _18087 = _40430 ^ (_40430 >> uint2(16u));
                    uint _18089 = _18087.y;
                    uint _18093 = _18087.x + (_18089 * 1664525u);
                    uint2 _40431 = uint2(_18093, _18089 + (_18093 * 1664525u));
                    uint2 _18106 = _40431 ^ (_40431 >> uint2(16u));
                    float _17894 = _17867.x;
                    float _12793 = fract(((_5205._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17680.x ^ _17680.y) >> 8u) * 5.9604644775390625e-08, float((_17732.x ^ _17732.y) >> 8u) * 5.9604644775390625e-08, _17624), mix(float((_17784.x ^ _17784.y) >> 8u) * 5.9604644775390625e-08, float((_17836.x ^ _17836.y) >> 8u) * 5.9604644775390625e-08, _17624), _17597.y))) + (0.5 * mix(mix(float((_17950.x ^ _17950.y) >> 8u) * 5.9604644775390625e-08, float((_18002.x ^ _18002.y) >> 8u) * 5.9604644775390625e-08, _17894), mix(float((_18054.x ^ _18054.y) >> 8u) * 5.9604644775390625e-08, float((_18106.x ^ _18106.y) >> 8u) * 5.9604644775390625e-08, _17894), _17867.y)));
                    float2 _12802 = float2(_12678 * 0.3300000131130218505859375, _5205._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _18126 = fract(_12802);
                    int2 _18129 = int2(floor(_12802));
                    float2 _18137 = (_18126 * _18126) * (float2(3.0) - (_18126 * 2.0));
                    uint2 _18182 = (uint2(_18129) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18184 = _18182.y;
                    uint _18188 = _18182.x + (_18184 * 1664525u);
                    uint2 _40432 = uint2(_18188, _18184 + (_18188 * 1664525u));
                    uint2 _18201 = _40432 ^ (_40432 >> uint2(16u));
                    uint _18203 = _18201.y;
                    uint _18207 = _18201.x + (_18203 * 1664525u);
                    uint2 _40433 = uint2(_18207, _18203 + (_18207 * 1664525u));
                    uint2 _18220 = _40433 ^ (_40433 >> uint2(16u));
                    uint2 _18234 = (uint2(_18129 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18236 = _18234.y;
                    uint _18240 = _18234.x + (_18236 * 1664525u);
                    uint2 _40434 = uint2(_18240, _18236 + (_18240 * 1664525u));
                    uint2 _18253 = _40434 ^ (_40434 >> uint2(16u));
                    uint _18255 = _18253.y;
                    uint _18259 = _18253.x + (_18255 * 1664525u);
                    uint2 _40435 = uint2(_18259, _18255 + (_18259 * 1664525u));
                    uint2 _18272 = _40435 ^ (_40435 >> uint2(16u));
                    uint2 _18286 = (uint2(_18129 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18288 = _18286.y;
                    uint _18292 = _18286.x + (_18288 * 1664525u);
                    uint2 _40436 = uint2(_18292, _18288 + (_18292 * 1664525u));
                    uint2 _18305 = _40436 ^ (_40436 >> uint2(16u));
                    uint _18307 = _18305.y;
                    uint _18311 = _18305.x + (_18307 * 1664525u);
                    uint2 _40437 = uint2(_18311, _18307 + (_18311 * 1664525u));
                    uint2 _18324 = _40437 ^ (_40437 >> uint2(16u));
                    uint2 _18338 = (uint2(_18129 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18340 = _18338.y;
                    uint _18344 = _18338.x + (_18340 * 1664525u);
                    uint2 _40438 = uint2(_18344, _18340 + (_18344 * 1664525u));
                    uint2 _18357 = _40438 ^ (_40438 >> uint2(16u));
                    uint _18359 = _18357.y;
                    uint _18363 = _18357.x + (_18359 * 1664525u);
                    uint2 _40439 = uint2(_18363, _18359 + (_18363 * 1664525u));
                    uint2 _18376 = _40439 ^ (_40439 >> uint2(16u));
                    float _18164 = _18137.x;
                    float2 _12830 = float2((_12678 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5205._m0.z), _5205._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _18396 = fract(_12830);
                    int2 _18399 = int2(floor(_12830));
                    float2 _18407 = (_18396 * _18396) * (float2(3.0) - (_18396 * 2.0));
                    uint2 _18452 = (uint2(_18399) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18454 = _18452.y;
                    uint _18458 = _18452.x + (_18454 * 1664525u);
                    uint2 _40440 = uint2(_18458, _18454 + (_18458 * 1664525u));
                    uint2 _18471 = _40440 ^ (_40440 >> uint2(16u));
                    uint _18473 = _18471.y;
                    uint _18477 = _18471.x + (_18473 * 1664525u);
                    uint2 _40441 = uint2(_18477, _18473 + (_18477 * 1664525u));
                    uint2 _18490 = _40441 ^ (_40441 >> uint2(16u));
                    uint2 _18504 = (uint2(_18399 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18506 = _18504.y;
                    uint _18510 = _18504.x + (_18506 * 1664525u);
                    uint2 _40442 = uint2(_18510, _18506 + (_18510 * 1664525u));
                    uint2 _18523 = _40442 ^ (_40442 >> uint2(16u));
                    uint _18525 = _18523.y;
                    uint _18529 = _18523.x + (_18525 * 1664525u);
                    uint2 _40443 = uint2(_18529, _18525 + (_18529 * 1664525u));
                    uint2 _18542 = _40443 ^ (_40443 >> uint2(16u));
                    uint2 _18556 = (uint2(_18399 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18558 = _18556.y;
                    uint _18562 = _18556.x + (_18558 * 1664525u);
                    uint2 _40444 = uint2(_18562, _18558 + (_18562 * 1664525u));
                    uint2 _18575 = _40444 ^ (_40444 >> uint2(16u));
                    uint _18577 = _18575.y;
                    uint _18581 = _18575.x + (_18577 * 1664525u);
                    uint2 _40445 = uint2(_18581, _18577 + (_18581 * 1664525u));
                    uint2 _18594 = _40445 ^ (_40445 >> uint2(16u));
                    uint2 _18608 = (uint2(_18399 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18610 = _18608.y;
                    uint _18614 = _18608.x + (_18610 * 1664525u);
                    uint2 _40446 = uint2(_18614, _18610 + (_18614 * 1664525u));
                    uint2 _18627 = _40446 ^ (_40446 >> uint2(16u));
                    uint _18629 = _18627.y;
                    uint _18633 = _18627.x + (_18629 * 1664525u);
                    uint2 _40447 = uint2(_18633, _18629 + (_18633 * 1664525u));
                    uint2 _18646 = _40447 ^ (_40447 >> uint2(16u));
                    float _18434 = _18407.x;
                    float2 _12844 = float2(_12678 * 2.099999904632568359375, _5205._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18666 = fract(_12844);
                    int2 _18669 = int2(floor(_12844));
                    float2 _18677 = (_18666 * _18666) * (float2(3.0) - (_18666 * 2.0));
                    uint2 _18722 = (uint2(_18669) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18724 = _18722.y;
                    uint _18728 = _18722.x + (_18724 * 1664525u);
                    uint2 _40448 = uint2(_18728, _18724 + (_18728 * 1664525u));
                    uint2 _18741 = _40448 ^ (_40448 >> uint2(16u));
                    uint _18743 = _18741.y;
                    uint _18747 = _18741.x + (_18743 * 1664525u);
                    uint2 _40449 = uint2(_18747, _18743 + (_18747 * 1664525u));
                    uint2 _18760 = _40449 ^ (_40449 >> uint2(16u));
                    uint2 _18774 = (uint2(_18669 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18776 = _18774.y;
                    uint _18780 = _18774.x + (_18776 * 1664525u);
                    uint2 _40450 = uint2(_18780, _18776 + (_18780 * 1664525u));
                    uint2 _18793 = _40450 ^ (_40450 >> uint2(16u));
                    uint _18795 = _18793.y;
                    uint _18799 = _18793.x + (_18795 * 1664525u);
                    uint2 _40451 = uint2(_18799, _18795 + (_18799 * 1664525u));
                    uint2 _18812 = _40451 ^ (_40451 >> uint2(16u));
                    uint2 _18826 = (uint2(_18669 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18828 = _18826.y;
                    uint _18832 = _18826.x + (_18828 * 1664525u);
                    uint2 _40452 = uint2(_18832, _18828 + (_18832 * 1664525u));
                    uint2 _18845 = _40452 ^ (_40452 >> uint2(16u));
                    uint _18847 = _18845.y;
                    uint _18851 = _18845.x + (_18847 * 1664525u);
                    uint2 _40453 = uint2(_18851, _18847 + (_18851 * 1664525u));
                    uint2 _18864 = _40453 ^ (_40453 >> uint2(16u));
                    uint2 _18878 = (uint2(_18669 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18880 = _18878.y;
                    uint _18884 = _18878.x + (_18880 * 1664525u);
                    uint2 _40454 = uint2(_18884, _18880 + (_18884 * 1664525u));
                    uint2 _18897 = _40454 ^ (_40454 >> uint2(16u));
                    uint _18899 = _18897.y;
                    uint _18903 = _18897.x + (_18899 * 1664525u);
                    uint2 _40455 = uint2(_18903, _18899 + (_18903 * 1664525u));
                    uint2 _18916 = _40455 ^ (_40455 >> uint2(16u));
                    float _18704 = _18677.x;
                    float3 _12854 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1242.sample(_1242Smplr, float2(_16659.x, (_16659.y + 1.0) / _16635), gradient2d(_16622 * _16673, _16624 * _16673)).xyz, _1242.sample(_1242Smplr, float2(_16729.x, (_16729.y + 1.0) / _16705), gradient2d(_16692 * _16743, _16694 * _16743)).xyz, _12701), _1242.sample(_1242Smplr, float2(_16799.x, (_16799.y + 1.0) / _16775), gradient2d(_16762 * _16813, _16764 * _16813)).xyz, _12707), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1242.sample(_1242Smplr, float2(_16869.x, (_16869.y + 1.0) / _16845), gradient2d(_16832 * _16883, _16834 * _16883)).xyz, _1242.sample(_1242Smplr, float2(_16939.x, (_16939.y + 1.0) / _16915), gradient2d(_16902 * _16953, _16904 * _16953)).xyz, _12701), _1242.sample(_1242Smplr, float2(_17009.x, (_17009.y + 1.0) / _16985), gradient2d(_16972 * _17023, _16974 * _17023)).xyz, _12707), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12793) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12793))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12793) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_18220.x ^ _18220.y) >> 8u) * 5.9604644775390625e-08, float((_18272.x ^ _18272.y) >> 8u) * 5.9604644775390625e-08, _18164), mix(float((_18324.x ^ _18324.y) >> 8u) * 5.9604644775390625e-08, float((_18376.x ^ _18376.y) >> 8u) * 5.9604644775390625e-08, _18164), _18137.y)))));
                    float _12859 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18490.x ^ _18490.y) >> 8u) * 5.9604644775390625e-08, float((_18542.x ^ _18542.y) >> 8u) * 5.9604644775390625e-08, _18434), mix(float((_18594.x ^ _18594.y) >> 8u) * 5.9604644775390625e-08, float((_18646.x ^ _18646.y) >> 8u) * 5.9604644775390625e-08, _18434), _18407.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18760.x ^ _18760.y) >> 8u) * 5.9604644775390625e-08, float((_18812.x ^ _18812.y) >> 8u) * 5.9604644775390625e-08, _18704), mix(float((_18864.x ^ _18864.y) >> 8u) * 5.9604644775390625e-08, float((_18916.x ^ _18916.y) >> 8u) * 5.9604644775390625e-08, _18704), _18677.y) - 0.5))));
                    float _12864 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_17140.x ^ _17140.y) >> 8u) * 5.9604644775390625e-08, float((_17192.x ^ _17192.y) >> 8u) * 5.9604644775390625e-08, _17084), mix(float((_17244.x ^ _17244.y) >> 8u) * 5.9604644775390625e-08, float((_17296.x ^ _17296.y) >> 8u) * 5.9604644775390625e-08, _17084), _17057.y)) + (0.4000000059604644775390625 * mix(mix(float((_17410.x ^ _17410.y) >> 8u) * 5.9604644775390625e-08, float((_17462.x ^ _17462.y) >> 8u) * 5.9604644775390625e-08, _17354), mix(float((_17514.x ^ _17514.y) >> 8u) * 5.9604644775390625e-08, float((_17566.x ^ _17566.y) >> 8u) * 5.9604644775390625e-08, _17354), _17327.y)));
                    float4 _11966 = float4(mix(mix(_38923, _14241 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12617)), ((_12854 * (1.0 - _12859)) * (0.800000011920928955078125 + _12864)) / fast::max(_1108._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12658)), fast::max(fast::max(_38924, _12617 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12658))) * select(_5205._m8, _1108._m0, bool4((_1108._m30 & 8) != 0));
                    float4 _38942;
                    if (_11937)
                    {
                        float4 _35495 = _11966;
                        _35495.w = _11966.w * (1.0 - smoothstep(_1108._m23, _1108._m24, _5462));
                        _38942 = _35495;
                    }
                    else
                    {
                        _38942 = _11966;
                    }
                    if ((isunordered(_38942.w, 0.0040000001899898052215576171875) || _38942.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _12014 = mix(powr(fast::max((powr(fast::max(_38942.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5523, float3(_1108._m18))) + (_38838 * _1108._m18), float3(0.0)), float3(0.4545454680919647216796875)), _387._m6.xyz, _5581);
                    float3 _39035;
                    if (_5595)
                    {
                        float3 _18949 = fast::normalize(_5205._m0 + _11431);
                        float4 _18983 = _979.sample(_979Smplr, float3(-_18949.x, _18949.yz));
                        float _19006 = fast::max(dot(_18949, _387._m31.xyz), 0.0);
                        float _19010 = 1.0 - abs(_18949.z);
                        float _39034;
                        do
                        {
                            if (_387._m7.z <= 0.0)
                            {
                                _39034 = 0.0;
                                break;
                            }
                            float3 _19065 = fast::normalize(_18949);
                            float _19067 = _19065.z;
                            float _39033;
                            if (_19067 > 0.0)
                            {
                                _39033 = fast::clamp((fast::max(_387._m35 - _11384, 0.0) + (_387._m37 * exp((-fast::max(fast::max(_11384, _387._m35) - _387._m35, 0.0)) / _387._m37))) / (_19067 * _387._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _39033 = 1.0;
                            }
                            _39034 = (_11357 * (1.0 - smoothstep(0.0, _387._m7.z, _19067))) * mix(_39033, 1.0, _387._m36);
                            break;
                        } while(false);
                        _39035 = mix(_12014, mix((_18983.xyz * _387._m30.xyz) + (_387._m33.xyz * ((((((_19006 * _19006) * _19006) * _19006) * _19010) * _19010) + (0.5 * powr(_19006, 64.0)))), _387._m6.xyz, float3(fast::max(_39034, _387._m6.w * _387._m30.w))), float3(_38902));
                    }
                    else
                    {
                        _39035 = _12014;
                    }
                    float4 _12026 = out.m_5237;
                    float3 _12032 = mix(_12026.xyz, _39035, float3(_38942.w));
                    out.m_5237.x = _12032.x;
                    out.m_5237.y = _12032.y;
                    out.m_5237.z = _12032.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5629 = (_1108._m13 & 6291456) != 0;
            bool _5635;
            if (_5629)
            {
                _5635 = _4384._m2 >= 0;
            }
            else
            {
                _5635 = _5629;
            }
            bool _5643;
            if (_5635)
            {
                _5643 = _4384._m3 != 0;
            }
            else
            {
                _5643 = _5635;
            }
            float2 _37457;
            if (_5635)
            {
                _37457 = gl_FragCoord.xy / float2(_387._m0.zw);
            }
            else
            {
                _37457 = _37454;
            }
            float2 _37464;
            if (_5643)
            {
                float2 _35507 = _37457;
                _35507.x = 1.0 - _37457.x;
                _37464 = _35507;
            }
            else
            {
                _37464 = _37457;
            }
            bool _5675;
            if (_5635)
            {
                _5675 = (_1108._m13 & 16384) == 16384;
            }
            else
            {
                _5675 = _5635;
            }
            float2 _37465;
            if (_5675)
            {
                float3 _5681 = fast::normalize(_5205._m3);
                float3 _19152 = float3(_37454, 1.0);
                float4 _19153 = _1084.sample(_1084Smplr, _19152.xy, uint(rint(_19152.z)));
                float2 _5713 = (fast::normalize(float3x3(_5205._m4, _5205._m5, _5681) * (((_19153.xyz * 2.0) - float3(1.0)) * float3(_1108._m9, _1108._m9, 1.0))) - _5681).xy * _1108._m22;
                float _5716 = -_5713.y;
                float2 _35510 = _5713;
                _35510.y = _5716;
                float2 _37461;
                if (_5643)
                {
                    _37461 = float2(-_5713.x, _5716);
                }
                else
                {
                    _37461 = _35510;
                }
                _37465 = _37464 + _37461;
            }
            else
            {
                _37465 = _37464;
            }
            float4 _37486;
            if (_5635)
            {
                float3 _5738 = float3(_37465, float(_4384._m2));
                _37486 = float4(_5439.sample(_5439Smplr, _5738.xy, uint(rint(_5738.z))).xyz, 1.0);
            }
            else
            {
                float4 _37487;
                if ((_1108._m13 & 33554432) == 33554432)
                {
                    float3 _19223 = transpose(float3x3(_387._m2[0].xyz, _387._m2[1].xyz, _387._m2[2].xyz)) * _387._m2[3].xyz;
                    float3 _19224 = -_19223;
                    float3 _19179 = fast::normalize(_5205._m0 + _19223);
                    float3 _19184 = faceforward(fast::normalize(_5205._m1), _19179, _5205._m1);
                    float _19189 = fast::clamp(1.0 + dot(_19184, _19179), 0.0, 1.0);
                    float3 _19192 = reflect(_19179, _19184);
                    float4 _19240 = _979.sample(_979Smplr, float3(-_19192.x, _19192.yz));
                    float _19263 = fast::max(dot(_19192, _387._m31.xyz), 0.0);
                    float _19267 = 1.0 - abs(_19192.z);
                    float _37485;
                    do
                    {
                        if (_387._m7.z <= 0.0)
                        {
                            _37485 = 0.0;
                            break;
                        }
                        float3 _19322 = fast::normalize(_19192);
                        float _19324 = _19322.z;
                        float _37484;
                        if (_19324 > 0.0)
                        {
                            float _19328 = _19224.z;
                            _37484 = fast::clamp((fast::max(_387._m35 - _19328, 0.0) + (_387._m37 * exp((-fast::max(fast::max(_19328, _387._m35) - _387._m35, 0.0)) / _387._m37))) / (_19324 * _387._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37484 = 1.0;
                        }
                        _37485 = ((_387._m6.w * _387._m34) * (1.0 - smoothstep(0.0, _387._m7.z, _19324))) * mix(_37484, 1.0, _387._m36);
                        break;
                    } while(false);
                    float3 _19251 = mix((_19240.xyz * _387._m30.xyz) + (_387._m33.xyz * ((((((_19263 * _19263) * _19263) * _19263) * _19267) * _19267) + (0.5 * powr(_19263, 64.0)))), _387._m6.xyz, float3(fast::max(_37485, _387._m6.w * _387._m30.w)));
                    _37487 = float4(_19251, mix(0.07999999821186065673828125, 1.0, (((_19189 * _19189) * _19189) * _19189) * _19189));
                }
                else
                {
                    float4 _37488;
                    if ((_1108._m13 & 67108864) == 67108864)
                    {
                        bool _5772 = (_1108._m13 & 16777216) == 16777216;
                        bool _5780;
                        if (_5772)
                        {
                            _5780 = _5462 >= _1108._m24;
                        }
                        else
                        {
                            _5780 = _5772;
                        }
                        if (_5780)
                        {
                            out.m_5237 = float4(0.0);
                            break;
                        }
                        float2 _19542 = float2(_5205._m0.x - _1108._m27, _1108._m28 - _5205._m0.y) * _1108._m29;
                        float2 _19546 = fast::clamp(_19542, float2(0.0), float2(1.0));
                        float2 _19554 = (_19546 * float2(int2(_1246.get_width(), _1246.get_height()))) - float2(0.5);
                        int2 _19557 = int2(floor(_19554));
                        float2 _19559 = fract(_19554);
                        float4 _20265 = _1246.read(uint2(clamp(_19557, int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                        float _20268 = _20265.z * 255.0;
                        bool _20269 = _20268 > 254.5;
                        bool _20276;
                        if (_20269)
                        {
                            _20276 = (_20265.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20276 = _20269;
                        }
                        float _37474;
                        if (_20276)
                        {
                            _37474 = _20265.x * 255.0;
                        }
                        else
                        {
                            _37474 = _20268;
                        }
                        float4 _37475;
                        if (_20276)
                        {
                            _37475 = float4(0.0, 0.0, 0.0, _20265.w);
                        }
                        else
                        {
                            _37475 = _20265;
                        }
                        float4 _20316 = _1246.read(uint2(clamp(_19557 + int2(1, 0), int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                        float _20319 = _20316.z * 255.0;
                        bool _20320 = _20319 > 254.5;
                        bool _20327;
                        if (_20320)
                        {
                            _20327 = (_20316.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20327 = _20320;
                        }
                        float _37476;
                        if (_20327)
                        {
                            _37476 = _20316.x * 255.0;
                        }
                        else
                        {
                            _37476 = _20319;
                        }
                        float4 _37477;
                        if (_20327)
                        {
                            _37477 = float4(0.0, 0.0, 0.0, _20316.w);
                        }
                        else
                        {
                            _37477 = _20316;
                        }
                        float4 _20367 = _1246.read(uint2(clamp(_19557 + int2(0, 1), int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                        float _20370 = _20367.z * 255.0;
                        bool _20371 = _20370 > 254.5;
                        bool _20378;
                        if (_20371)
                        {
                            _20378 = (_20367.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20378 = _20371;
                        }
                        float _37478;
                        if (_20378)
                        {
                            _37478 = _20367.x * 255.0;
                        }
                        else
                        {
                            _37478 = _20370;
                        }
                        float4 _37479;
                        if (_20378)
                        {
                            _37479 = float4(0.0, 0.0, 0.0, _20367.w);
                        }
                        else
                        {
                            _37479 = _20367;
                        }
                        float4 _20418 = _1246.read(uint2(clamp(_19557 + int2(1), int2(0), int2(_1246.get_width(), _1246.get_height()) - int2(1))), 0);
                        float _20421 = _20418.z * 255.0;
                        bool _20422 = _20421 > 254.5;
                        bool _20429;
                        if (_20422)
                        {
                            _20429 = (_20418.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20429 = _20422;
                        }
                        float _37480;
                        if (_20429)
                        {
                            _37480 = _20418.x * 255.0;
                        }
                        else
                        {
                            _37480 = _20421;
                        }
                        float4 _37481;
                        if (_20429)
                        {
                            _37481 = float4(0.0, 0.0, 0.0, _20418.w);
                        }
                        else
                        {
                            _37481 = _20418;
                        }
                        float _19582 = _19559.x;
                        float4 _19583 = float4(_19582);
                        float _19592 = _19559.y;
                        float4 _19594 = mix(mix(_37475, _37477, _19583), mix(_37479, _37481, _19583), float4(_19592));
                        float _19620 = mix(mix(float(_20276), float(_20327), _19582), mix(float(_20378), float(_20429), _19582), _19592);
                        float2 _19622 = _5205._m0.xy * 1.7000000476837158203125;
                        float2 _20467 = fract(_19622);
                        int2 _20470 = int2(floor(_19622));
                        float2 _20478 = (_20467 * _20467) * (float2(3.0) - (_20467 * 2.0));
                        uint2 _20523 = (uint2(_20470) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20525 = _20523.y;
                        uint _20529 = _20523.x + (_20525 * 1664525u);
                        uint2 _40081 = uint2(_20529, _20525 + (_20529 * 1664525u));
                        uint2 _20542 = _40081 ^ (_40081 >> uint2(16u));
                        uint _20544 = _20542.y;
                        uint _20548 = _20542.x + (_20544 * 1664525u);
                        uint2 _40082 = uint2(_20548, _20544 + (_20548 * 1664525u));
                        uint2 _20561 = _40082 ^ (_40082 >> uint2(16u));
                        uint2 _20575 = (uint2(_20470 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20577 = _20575.y;
                        uint _20581 = _20575.x + (_20577 * 1664525u);
                        uint2 _40083 = uint2(_20581, _20577 + (_20581 * 1664525u));
                        uint2 _20594 = _40083 ^ (_40083 >> uint2(16u));
                        uint _20596 = _20594.y;
                        uint _20600 = _20594.x + (_20596 * 1664525u);
                        uint2 _40084 = uint2(_20600, _20596 + (_20600 * 1664525u));
                        uint2 _20613 = _40084 ^ (_40084 >> uint2(16u));
                        uint2 _20627 = (uint2(_20470 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20629 = _20627.y;
                        uint _20633 = _20627.x + (_20629 * 1664525u);
                        uint2 _40085 = uint2(_20633, _20629 + (_20633 * 1664525u));
                        uint2 _20646 = _40085 ^ (_40085 >> uint2(16u));
                        uint _20648 = _20646.y;
                        uint _20652 = _20646.x + (_20648 * 1664525u);
                        uint2 _40086 = uint2(_20652, _20648 + (_20652 * 1664525u));
                        uint2 _20665 = _40086 ^ (_40086 >> uint2(16u));
                        uint2 _20679 = (uint2(_20470 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20681 = _20679.y;
                        uint _20685 = _20679.x + (_20681 * 1664525u);
                        uint2 _40087 = uint2(_20685, _20681 + (_20685 * 1664525u));
                        uint2 _20698 = _40087 ^ (_40087 >> uint2(16u));
                        uint _20700 = _20698.y;
                        uint _20704 = _20698.x + (_20700 * 1664525u);
                        uint2 _40088 = uint2(_20704, _20700 + (_20704 * 1664525u));
                        uint2 _20717 = _40088 ^ (_40088 >> uint2(16u));
                        float _20505 = _20478.x;
                        float2 _19629 = (_5205._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20737 = fract(_19629);
                        int2 _20740 = int2(floor(_19629));
                        float2 _20748 = (_20737 * _20737) * (float2(3.0) - (_20737 * 2.0));
                        uint2 _20793 = (uint2(_20740) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20795 = _20793.y;
                        uint _20799 = _20793.x + (_20795 * 1664525u);
                        uint2 _40089 = uint2(_20799, _20795 + (_20799 * 1664525u));
                        uint2 _20812 = _40089 ^ (_40089 >> uint2(16u));
                        uint _20814 = _20812.y;
                        uint _20818 = _20812.x + (_20814 * 1664525u);
                        uint2 _40090 = uint2(_20818, _20814 + (_20818 * 1664525u));
                        uint2 _20831 = _40090 ^ (_40090 >> uint2(16u));
                        uint2 _20845 = (uint2(_20740 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20847 = _20845.y;
                        uint _20851 = _20845.x + (_20847 * 1664525u);
                        uint2 _40091 = uint2(_20851, _20847 + (_20851 * 1664525u));
                        uint2 _20864 = _40091 ^ (_40091 >> uint2(16u));
                        uint _20866 = _20864.y;
                        uint _20870 = _20864.x + (_20866 * 1664525u);
                        uint2 _40092 = uint2(_20870, _20866 + (_20870 * 1664525u));
                        uint2 _20883 = _40092 ^ (_40092 >> uint2(16u));
                        uint2 _20897 = (uint2(_20740 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20899 = _20897.y;
                        uint _20903 = _20897.x + (_20899 * 1664525u);
                        uint2 _40093 = uint2(_20903, _20899 + (_20903 * 1664525u));
                        uint2 _20916 = _40093 ^ (_40093 >> uint2(16u));
                        uint _20918 = _20916.y;
                        uint _20922 = _20916.x + (_20918 * 1664525u);
                        uint2 _40094 = uint2(_20922, _20918 + (_20922 * 1664525u));
                        uint2 _20935 = _40094 ^ (_40094 >> uint2(16u));
                        uint2 _20949 = (uint2(_20740 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20951 = _20949.y;
                        uint _20955 = _20949.x + (_20951 * 1664525u);
                        uint2 _40095 = uint2(_20955, _20951 + (_20955 * 1664525u));
                        uint2 _20968 = _40095 ^ (_40095 >> uint2(16u));
                        uint _20970 = _20968.y;
                        uint _20974 = _20968.x + (_20970 * 1664525u);
                        uint2 _40096 = uint2(_20974, _20970 + (_20974 * 1664525u));
                        uint2 _20987 = _40096 ^ (_40096 >> uint2(16u));
                        float _20775 = _20748.x;
                        float _19633 = ((mix(mix(float((_20561.x ^ _20561.y) >> 8u) * 5.9604644775390625e-08, float((_20613.x ^ _20613.y) >> 8u) * 5.9604644775390625e-08, _20505), mix(float((_20665.x ^ _20665.y) >> 8u) * 5.9604644775390625e-08, float((_20717.x ^ _20717.y) >> 8u) * 5.9604644775390625e-08, _20505), _20478.y) - 0.5) * 0.5) + ((mix(mix(float((_20831.x ^ _20831.y) >> 8u) * 5.9604644775390625e-08, float((_20883.x ^ _20883.y) >> 8u) * 5.9604644775390625e-08, _20775), mix(float((_20935.x ^ _20935.y) >> 8u) * 5.9604644775390625e-08, float((_20987.x ^ _20987.y) >> 8u) * 5.9604644775390625e-08, _20775), _20748.y) - 0.5) * 0.89999997615814208984375);
                        float _19638 = ((_19594.z * 255.0) - 128.0) * 0.25;
                        float _19641 = _19638 + _19633;
                        float _19643 = fwidth(_19641);
                        float _19644 = fast::max(_19643, 0.0199999995529651641845703125);
                        float _19648 = _19594.x * 15.9375;
                        float _19653 = smoothstep(-_19644, _19644, _19641);
                        float2 _19657 = (_5205._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _21007 = fract(_19657);
                        int2 _21010 = int2(floor(_19657));
                        float2 _21018 = (_21007 * _21007) * (float2(3.0) - (_21007 * 2.0));
                        uint2 _21063 = (uint2(_21010) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21065 = _21063.y;
                        uint _21069 = _21063.x + (_21065 * 1664525u);
                        uint2 _40099 = uint2(_21069, _21065 + (_21069 * 1664525u));
                        uint2 _21082 = _40099 ^ (_40099 >> uint2(16u));
                        uint _21084 = _21082.y;
                        uint _21088 = _21082.x + (_21084 * 1664525u);
                        uint2 _40100 = uint2(_21088, _21084 + (_21088 * 1664525u));
                        uint2 _21101 = _40100 ^ (_40100 >> uint2(16u));
                        uint2 _21115 = (uint2(_21010 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21117 = _21115.y;
                        uint _21121 = _21115.x + (_21117 * 1664525u);
                        uint2 _40101 = uint2(_21121, _21117 + (_21121 * 1664525u));
                        uint2 _21134 = _40101 ^ (_40101 >> uint2(16u));
                        uint _21136 = _21134.y;
                        uint _21140 = _21134.x + (_21136 * 1664525u);
                        uint2 _40102 = uint2(_21140, _21136 + (_21140 * 1664525u));
                        uint2 _21153 = _40102 ^ (_40102 >> uint2(16u));
                        uint2 _21167 = (uint2(_21010 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21169 = _21167.y;
                        uint _21173 = _21167.x + (_21169 * 1664525u);
                        uint2 _40103 = uint2(_21173, _21169 + (_21173 * 1664525u));
                        uint2 _21186 = _40103 ^ (_40103 >> uint2(16u));
                        uint _21188 = _21186.y;
                        uint _21192 = _21186.x + (_21188 * 1664525u);
                        uint2 _40104 = uint2(_21192, _21188 + (_21192 * 1664525u));
                        uint2 _21205 = _40104 ^ (_40104 >> uint2(16u));
                        uint2 _21219 = (uint2(_21010 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21221 = _21219.y;
                        uint _21225 = _21219.x + (_21221 * 1664525u);
                        uint2 _40105 = uint2(_21225, _21221 + (_21225 * 1664525u));
                        uint2 _21238 = _40105 ^ (_40105 >> uint2(16u));
                        uint _21240 = _21238.y;
                        uint _21244 = _21238.x + (_21240 * 1664525u);
                        uint2 _40106 = uint2(_21244, _21240 + (_21244 * 1664525u));
                        uint2 _21257 = _40106 ^ (_40106 >> uint2(16u));
                        float _21045 = _21018.x;
                        float _21054 = mix(mix(float((_21101.x ^ _21101.y) >> 8u) * 5.9604644775390625e-08, float((_21153.x ^ _21153.y) >> 8u) * 5.9604644775390625e-08, _21045), mix(float((_21205.x ^ _21205.y) >> 8u) * 5.9604644775390625e-08, float((_21257.x ^ _21257.y) >> 8u) * 5.9604644775390625e-08, _21045), _21018.y);
                        float2 _19673 = (_5205._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _21277 = fract(_19673);
                        int2 _21280 = int2(floor(_19673));
                        float2 _21288 = (_21277 * _21277) * (float2(3.0) - (_21277 * 2.0));
                        uint2 _21333 = (uint2(_21280) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21335 = _21333.y;
                        uint _21339 = _21333.x + (_21335 * 1664525u);
                        uint2 _40107 = uint2(_21339, _21335 + (_21339 * 1664525u));
                        uint2 _21352 = _40107 ^ (_40107 >> uint2(16u));
                        uint _21354 = _21352.y;
                        uint _21358 = _21352.x + (_21354 * 1664525u);
                        uint2 _40108 = uint2(_21358, _21354 + (_21358 * 1664525u));
                        uint2 _21371 = _40108 ^ (_40108 >> uint2(16u));
                        uint2 _21385 = (uint2(_21280 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21387 = _21385.y;
                        uint _21391 = _21385.x + (_21387 * 1664525u);
                        uint2 _40109 = uint2(_21391, _21387 + (_21391 * 1664525u));
                        uint2 _21404 = _40109 ^ (_40109 >> uint2(16u));
                        uint _21406 = _21404.y;
                        uint _21410 = _21404.x + (_21406 * 1664525u);
                        uint2 _40110 = uint2(_21410, _21406 + (_21410 * 1664525u));
                        uint2 _21423 = _40110 ^ (_40110 >> uint2(16u));
                        uint2 _21437 = (uint2(_21280 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21439 = _21437.y;
                        uint _21443 = _21437.x + (_21439 * 1664525u);
                        uint2 _40111 = uint2(_21443, _21439 + (_21443 * 1664525u));
                        uint2 _21456 = _40111 ^ (_40111 >> uint2(16u));
                        uint _21458 = _21456.y;
                        uint _21462 = _21456.x + (_21458 * 1664525u);
                        uint2 _40112 = uint2(_21462, _21458 + (_21462 * 1664525u));
                        uint2 _21475 = _40112 ^ (_40112 >> uint2(16u));
                        uint2 _21489 = (uint2(_21280 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21491 = _21489.y;
                        uint _21495 = _21489.x + (_21491 * 1664525u);
                        uint2 _40113 = uint2(_21495, _21491 + (_21495 * 1664525u));
                        uint2 _21508 = _40113 ^ (_40113 >> uint2(16u));
                        uint _21510 = _21508.y;
                        uint _21514 = _21508.x + (_21510 * 1664525u);
                        uint2 _40114 = uint2(_21514, _21510 + (_21514 * 1664525u));
                        uint2 _21527 = _40114 ^ (_40114 >> uint2(16u));
                        float _21315 = _21288.x;
                        float _19677 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _21054), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _21054), _19641) * (1.0 - _19653)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_21371.x ^ _21371.y) >> 8u) * 5.9604644775390625e-08, float((_21423.x ^ _21423.y) >> 8u) * 5.9604644775390625e-08, _21315), mix(float((_21475.x ^ _21475.y) >> 8u) * 5.9604644775390625e-08, float((_21527.x ^ _21527.y) >> 8u) * 5.9604644775390625e-08, _21315), _21288.y)));
                        float2 _19679 = _5205._m0.xy * 0.23299999535083770751953125;
                        float2 _21543 = dfdx(_19679);
                        float2 _21545 = dfdy(_19679);
                        float2 _21549 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _21553 = _21549.x;
                        float _21556 = floor((_21549.y / _21553) + 0.5);
                        float _21572 = (0.5 * exp2(log2(fast::max(fast::max(length(_21543), length(_21545)) * _21553, 1.0)))) / _21553;
                        float2 _21580 = fast::clamp(fract(_19679), float2(_21572), float2(1.0 - _21572));
                        float2 _21594 = float2(1.0, 1.0 / _21556);
                        float3 _21602 = _1242.sample(_1242Smplr, float2(_21580.x, _21580.y / _21556), gradient2d(_21543 * _21594, _21545 * _21594)).xyz;
                        float2 _19686 = float2(_5205._m0.y, -_5205._m0.x);
                        float2 _19689 = (_19686 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21613 = dfdx(_19689);
                        float2 _21615 = dfdy(_19689);
                        float2 _21619 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _21623 = _21619.x;
                        float _21626 = floor((_21619.y / _21623) + 0.5);
                        float _21642 = (0.5 * exp2(log2(fast::max(fast::max(length(_21613), length(_21615)) * _21623, 1.0)))) / _21623;
                        float2 _21650 = fast::clamp(fract(_19689), float2(_21642), float2(1.0 - _21642));
                        float2 _21664 = float2(1.0, 1.0 / _21626);
                        float2 _19703 = float2(1.0) / float2(int2(_1246.get_width(), _1246.get_height()));
                        float2 _19708 = float2(_19703.x, 0.0);
                        float2 _19725 = float2(0.0, _19703.y);
                        float _19743 = floor((_19594.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19764 = (_5205._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21687 = fract(_19764);
                        int2 _21690 = int2(floor(_19764));
                        float2 _21698 = (_21687 * _21687) * (float2(3.0) - (_21687 * 2.0));
                        uint2 _21743 = (uint2(_21690) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21745 = _21743.y;
                        uint _21749 = _21743.x + (_21745 * 1664525u);
                        uint2 _40115 = uint2(_21749, _21745 + (_21749 * 1664525u));
                        uint2 _21762 = _40115 ^ (_40115 >> uint2(16u));
                        uint _21764 = _21762.y;
                        uint _21768 = _21762.x + (_21764 * 1664525u);
                        uint2 _40116 = uint2(_21768, _21764 + (_21768 * 1664525u));
                        uint2 _21781 = _40116 ^ (_40116 >> uint2(16u));
                        uint2 _21795 = (uint2(_21690 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21797 = _21795.y;
                        uint _21801 = _21795.x + (_21797 * 1664525u);
                        uint2 _40117 = uint2(_21801, _21797 + (_21801 * 1664525u));
                        uint2 _21814 = _40117 ^ (_40117 >> uint2(16u));
                        uint _21816 = _21814.y;
                        uint _21820 = _21814.x + (_21816 * 1664525u);
                        uint2 _40118 = uint2(_21820, _21816 + (_21820 * 1664525u));
                        uint2 _21833 = _40118 ^ (_40118 >> uint2(16u));
                        uint2 _21847 = (uint2(_21690 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21849 = _21847.y;
                        uint _21853 = _21847.x + (_21849 * 1664525u);
                        uint2 _40119 = uint2(_21853, _21849 + (_21853 * 1664525u));
                        uint2 _21866 = _40119 ^ (_40119 >> uint2(16u));
                        uint _21868 = _21866.y;
                        uint _21872 = _21866.x + (_21868 * 1664525u);
                        uint2 _40120 = uint2(_21872, _21868 + (_21872 * 1664525u));
                        uint2 _21885 = _40120 ^ (_40120 >> uint2(16u));
                        uint2 _21899 = (uint2(_21690 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21901 = _21899.y;
                        uint _21905 = _21899.x + (_21901 * 1664525u);
                        uint2 _40121 = uint2(_21905, _21901 + (_21905 * 1664525u));
                        uint2 _21918 = _40121 ^ (_40121 >> uint2(16u));
                        uint _21920 = _21918.y;
                        uint _21924 = _21918.x + (_21920 * 1664525u);
                        uint2 _40122 = uint2(_21924, _21920 + (_21924 * 1664525u));
                        uint2 _21937 = _40122 ^ (_40122 >> uint2(16u));
                        float _21725 = _21698.x;
                        float _19768 = ((_19648 - _19638) * ((dot(float2(_1246.sample(_1246Smplr, (_19546 + _19708)).z - _1246.sample(_1246Smplr, (_19546 - _19708)).z, _1246.sample(_1246Smplr, (_19546 - _19725)).z - _1246.sample(_1246Smplr, (_19546 + _19725)).z), float2(-sin(_19743), cos(_19743))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21781.x ^ _21781.y) >> 8u) * 5.9604644775390625e-08, float((_21833.x ^ _21833.y) >> 8u) * 5.9604644775390625e-08, _21725), mix(float((_21885.x ^ _21885.y) >> 8u) * 5.9604644775390625e-08, float((_21937.x ^ _21937.y) >> 8u) * 5.9604644775390625e-08, _21725), _21698.y) - 0.5));
                        float _19771 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19648);
                        float2 _19785 = (_5205._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21957 = fract(_19785);
                        int2 _21960 = int2(floor(_19785));
                        float2 _21968 = (_21957 * _21957) * (float2(3.0) - (_21957 * 2.0));
                        uint2 _22013 = (uint2(_21960) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22015 = _22013.y;
                        uint _22019 = _22013.x + (_22015 * 1664525u);
                        uint2 _40123 = uint2(_22019, _22015 + (_22019 * 1664525u));
                        uint2 _22032 = _40123 ^ (_40123 >> uint2(16u));
                        uint _22034 = _22032.y;
                        uint _22038 = _22032.x + (_22034 * 1664525u);
                        uint2 _40124 = uint2(_22038, _22034 + (_22038 * 1664525u));
                        uint2 _22051 = _40124 ^ (_40124 >> uint2(16u));
                        uint2 _22065 = (uint2(_21960 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22067 = _22065.y;
                        uint _22071 = _22065.x + (_22067 * 1664525u);
                        uint2 _40125 = uint2(_22071, _22067 + (_22071 * 1664525u));
                        uint2 _22084 = _40125 ^ (_40125 >> uint2(16u));
                        uint _22086 = _22084.y;
                        uint _22090 = _22084.x + (_22086 * 1664525u);
                        uint2 _40126 = uint2(_22090, _22086 + (_22090 * 1664525u));
                        uint2 _22103 = _40126 ^ (_40126 >> uint2(16u));
                        uint2 _22117 = (uint2(_21960 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22119 = _22117.y;
                        uint _22123 = _22117.x + (_22119 * 1664525u);
                        uint2 _40127 = uint2(_22123, _22119 + (_22123 * 1664525u));
                        uint2 _22136 = _40127 ^ (_40127 >> uint2(16u));
                        uint _22138 = _22136.y;
                        uint _22142 = _22136.x + (_22138 * 1664525u);
                        uint2 _40128 = uint2(_22142, _22138 + (_22142 * 1664525u));
                        uint2 _22155 = _40128 ^ (_40128 >> uint2(16u));
                        uint2 _22169 = (uint2(_21960 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22171 = _22169.y;
                        uint _22175 = _22169.x + (_22171 * 1664525u);
                        uint2 _40129 = uint2(_22175, _22171 + (_22175 * 1664525u));
                        uint2 _22188 = _40129 ^ (_40129 >> uint2(16u));
                        uint _22190 = _22188.y;
                        uint _22194 = _22188.x + (_22190 * 1664525u);
                        uint2 _40130 = uint2(_22194, _22190 + (_22194 * 1664525u));
                        uint2 _22207 = _40130 ^ (_40130 >> uint2(16u));
                        float _21995 = _21968.x;
                        float2 _19800 = (_5205._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _22227 = fract(_19800);
                        int2 _22230 = int2(floor(_19800));
                        float2 _22238 = (_22227 * _22227) * (float2(3.0) - (_22227 * 2.0));
                        uint2 _22283 = (uint2(_22230) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22285 = _22283.y;
                        uint _22289 = _22283.x + (_22285 * 1664525u);
                        uint2 _40131 = uint2(_22289, _22285 + (_22289 * 1664525u));
                        uint2 _22302 = _40131 ^ (_40131 >> uint2(16u));
                        uint _22304 = _22302.y;
                        uint _22308 = _22302.x + (_22304 * 1664525u);
                        uint2 _40132 = uint2(_22308, _22304 + (_22308 * 1664525u));
                        uint2 _22321 = _40132 ^ (_40132 >> uint2(16u));
                        uint2 _22335 = (uint2(_22230 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22337 = _22335.y;
                        uint _22341 = _22335.x + (_22337 * 1664525u);
                        uint2 _40133 = uint2(_22341, _22337 + (_22341 * 1664525u));
                        uint2 _22354 = _40133 ^ (_40133 >> uint2(16u));
                        uint _22356 = _22354.y;
                        uint _22360 = _22354.x + (_22356 * 1664525u);
                        uint2 _40134 = uint2(_22360, _22356 + (_22360 * 1664525u));
                        uint2 _22373 = _40134 ^ (_40134 >> uint2(16u));
                        uint2 _22387 = (uint2(_22230 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22389 = _22387.y;
                        uint _22393 = _22387.x + (_22389 * 1664525u);
                        uint2 _40135 = uint2(_22393, _22389 + (_22393 * 1664525u));
                        uint2 _22406 = _40135 ^ (_40135 >> uint2(16u));
                        uint _22408 = _22406.y;
                        uint _22412 = _22406.x + (_22408 * 1664525u);
                        uint2 _40136 = uint2(_22412, _22408 + (_22412 * 1664525u));
                        uint2 _22425 = _40136 ^ (_40136 >> uint2(16u));
                        uint2 _22439 = (uint2(_22230 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22441 = _22439.y;
                        uint _22445 = _22439.x + (_22441 * 1664525u);
                        uint2 _40137 = uint2(_22445, _22441 + (_22445 * 1664525u));
                        uint2 _22458 = _40137 ^ (_40137 >> uint2(16u));
                        uint _22460 = _22458.y;
                        uint _22464 = _22458.x + (_22460 * 1664525u);
                        uint2 _40138 = uint2(_22464, _22460 + (_22464 * 1664525u));
                        uint2 _22477 = _40138 ^ (_40138 >> uint2(16u));
                        float _22265 = _22238.x;
                        float2 _19806 = (_5205._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22497 = fract(_19806);
                        int2 _22500 = int2(floor(_19806));
                        float2 _22508 = (_22497 * _22497) * (float2(3.0) - (_22497 * 2.0));
                        uint2 _22553 = (uint2(_22500) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22555 = _22553.y;
                        uint _22559 = _22553.x + (_22555 * 1664525u);
                        uint2 _40139 = uint2(_22559, _22555 + (_22559 * 1664525u));
                        uint2 _22572 = _40139 ^ (_40139 >> uint2(16u));
                        uint _22574 = _22572.y;
                        uint _22578 = _22572.x + (_22574 * 1664525u);
                        uint2 _40140 = uint2(_22578, _22574 + (_22578 * 1664525u));
                        uint2 _22591 = _40140 ^ (_40140 >> uint2(16u));
                        uint2 _22605 = (uint2(_22500 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22607 = _22605.y;
                        uint _22611 = _22605.x + (_22607 * 1664525u);
                        uint2 _40141 = uint2(_22611, _22607 + (_22611 * 1664525u));
                        uint2 _22624 = _40141 ^ (_40141 >> uint2(16u));
                        uint _22626 = _22624.y;
                        uint _22630 = _22624.x + (_22626 * 1664525u);
                        uint2 _40142 = uint2(_22630, _22626 + (_22630 * 1664525u));
                        uint2 _22643 = _40142 ^ (_40142 >> uint2(16u));
                        uint2 _22657 = (uint2(_22500 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22659 = _22657.y;
                        uint _22663 = _22657.x + (_22659 * 1664525u);
                        uint2 _40143 = uint2(_22663, _22659 + (_22663 * 1664525u));
                        uint2 _22676 = _40143 ^ (_40143 >> uint2(16u));
                        uint _22678 = _22676.y;
                        uint _22682 = _22676.x + (_22678 * 1664525u);
                        uint2 _40144 = uint2(_22682, _22678 + (_22682 * 1664525u));
                        uint2 _22695 = _40144 ^ (_40144 >> uint2(16u));
                        uint2 _22709 = (uint2(_22500 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22711 = _22709.y;
                        uint _22715 = _22709.x + (_22711 * 1664525u);
                        uint2 _40145 = uint2(_22715, _22711 + (_22715 * 1664525u));
                        uint2 _22728 = _40145 ^ (_40145 >> uint2(16u));
                        uint _22730 = _22728.y;
                        uint _22734 = _22728.x + (_22730 * 1664525u);
                        uint2 _40146 = uint2(_22734, _22730 + (_22734 * 1664525u));
                        uint2 _22747 = _40146 ^ (_40146 >> uint2(16u));
                        float _22535 = _22508.x;
                        float _19823 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19768))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19648))) * _19771) * _19653) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_22321.x ^ _22321.y) >> 8u) * 5.9604644775390625e-08, float((_22373.x ^ _22373.y) >> 8u) * 5.9604644775390625e-08, _22265), mix(float((_22425.x ^ _22425.y) >> 8u) * 5.9604644775390625e-08, float((_22477.x ^ _22477.y) >> 8u) * 5.9604644775390625e-08, _22265), _22238.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22591.x ^ _22591.y) >> 8u) * 5.9604644775390625e-08, float((_22643.x ^ _22643.y) >> 8u) * 5.9604644775390625e-08, _22535), mix(float((_22695.x ^ _22695.y) >> 8u) * 5.9604644775390625e-08, float((_22747.x ^ _22747.y) >> 8u) * 5.9604644775390625e-08, _22535), _22508.y)));
                        float3 _19828 = (_21602 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1242.sample(_1242Smplr, float2(_21650.x, _21650.y / _21626), gradient2d(_21613 * _21664, _21615 * _21664)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19768 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19768 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_22051.x ^ _22051.y) >> 8u) * 5.9604644775390625e-08, float((_22103.x ^ _22103.y) >> 8u) * 5.9604644775390625e-08, _21995), mix(float((_22155.x ^ _22155.y) >> 8u) * 5.9604644775390625e-08, float((_22207.x ^ _22207.y) >> 8u) * 5.9604644775390625e-08, _21995), _21968.y))) * _19771) * _19653)));
                        float3 _19835 = mix(_19828, _19828 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19823));
                        float3 _19842 = mix(_19835, _19835 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19677 * 0.89999997615814208984375));
                        float _19849 = _19542.x;
                        float _19850 = step(0.0, _19849);
                        float _19853 = step(_19849, 1.0);
                        float _19856 = _19542.y;
                        float _19857 = step(0.0, _19856);
                        float _19861 = step(_19856, 1.0);
                        float _19864 = fast::max(_19653 * 0.949999988079071044921875, _19677 * 0.550000011920928955078125) * (((_19850 * _19853) * _19857) * _19861);
                        float3 _37482;
                        float _37483;
                        if ((floor((float(int2(_1242.get_width(), _1242.get_height()).y) / float(int2(_1242.get_width(), _1242.get_height()).x)) + 0.5) > 2.5) && (_19620 > 0.00999999977648258209228515625))
                        {
                            float _19889 = ((mix(mix(_37474, _37476, _19582), mix(_37478, _37480, _19582), _19592) - 128.0) * 0.25) + (0.300000011920928955078125 * _19633);
                            float _19892 = fast::max(fwidth(_19889), 0.0199999995529651641845703125);
                            float _19917 = ((((smoothstep(-_19892, _19892, _19889) * smoothstep(0.0199999995529651641845703125, 0.25, _19620)) * _19850) * _19853) * _19857) * _19861;
                            float2 _19921 = (_5205._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22763 = dfdx(_19921);
                            float2 _22765 = dfdy(_19921);
                            float2 _22769 = float2(int2(_1242.get_width(), _1242.get_height()));
                            float _22773 = _22769.x;
                            float _22776 = floor((_22769.y / _22773) + 0.5);
                            float _22792 = (0.5 * exp2(log2(fast::max(fast::max(length(_22763), length(_22765)) * _22773, 1.0)))) / _22773;
                            float2 _22800 = fast::clamp(fract(_19921), float2(_22792), float2(1.0 - _22792));
                            float2 _22814 = float2(1.0, 1.0 / _22776);
                            float2 _19931 = (_19686 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22833 = dfdx(_19931);
                            float2 _22835 = dfdy(_19931);
                            float2 _22839 = float2(int2(_1242.get_width(), _1242.get_height()));
                            float _22843 = _22839.x;
                            float _22846 = floor((_22839.y / _22843) + 0.5);
                            float _22862 = (0.5 * exp2(log2(fast::max(fast::max(length(_22833), length(_22835)) * _22843, 1.0)))) / _22843;
                            float2 _22870 = fast::clamp(fract(_19931), float2(_22862), float2(1.0 - _22862));
                            float2 _22884 = float2(1.0, 1.0 / _22846);
                            _37483 = fast::max(_19864 * (1.0 - _19917), _19917 * 0.9700000286102294921875);
                            _37482 = mix(_19842, (_1242.sample(_1242Smplr, float2(_22800.x, (_22800.y + 2.0) / _22776), gradient2d(_22763 * _22814, _22765 * _22814)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1242.sample(_1242Smplr, float2(_22870.x, (_22870.y + 2.0) / _22846), gradient2d(_22833 * _22884, _22835 * _22884)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1108._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19917));
                        }
                        else
                        {
                            _37483 = _19864;
                            _37482 = _19842;
                        }
                        float _19960 = _19594.w * 63.75;
                        float2 _19964 = (_5205._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22907 = fract(_19964);
                        int2 _22910 = int2(floor(_19964));
                        float2 _22918 = (_22907 * _22907) * (float2(3.0) - (_22907 * 2.0));
                        uint2 _22963 = (uint2(_22910) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22965 = _22963.y;
                        uint _22969 = _22963.x + (_22965 * 1664525u);
                        uint2 _40148 = uint2(_22969, _22965 + (_22969 * 1664525u));
                        uint2 _22982 = _40148 ^ (_40148 >> uint2(16u));
                        uint _22984 = _22982.y;
                        uint _22988 = _22982.x + (_22984 * 1664525u);
                        uint2 _40149 = uint2(_22988, _22984 + (_22988 * 1664525u));
                        uint2 _23001 = _40149 ^ (_40149 >> uint2(16u));
                        uint2 _23015 = (uint2(_22910 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23017 = _23015.y;
                        uint _23021 = _23015.x + (_23017 * 1664525u);
                        uint2 _40150 = uint2(_23021, _23017 + (_23021 * 1664525u));
                        uint2 _23034 = _40150 ^ (_40150 >> uint2(16u));
                        uint _23036 = _23034.y;
                        uint _23040 = _23034.x + (_23036 * 1664525u);
                        uint2 _40151 = uint2(_23040, _23036 + (_23040 * 1664525u));
                        uint2 _23053 = _40151 ^ (_40151 >> uint2(16u));
                        uint2 _23067 = (uint2(_22910 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23069 = _23067.y;
                        uint _23073 = _23067.x + (_23069 * 1664525u);
                        uint2 _40152 = uint2(_23073, _23069 + (_23073 * 1664525u));
                        uint2 _23086 = _40152 ^ (_40152 >> uint2(16u));
                        uint _23088 = _23086.y;
                        uint _23092 = _23086.x + (_23088 * 1664525u);
                        uint2 _40153 = uint2(_23092, _23088 + (_23092 * 1664525u));
                        uint2 _23105 = _40153 ^ (_40153 >> uint2(16u));
                        uint2 _23119 = (uint2(_22910 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23121 = _23119.y;
                        uint _23125 = _23119.x + (_23121 * 1664525u);
                        uint2 _40154 = uint2(_23125, _23121 + (_23125 * 1664525u));
                        uint2 _23138 = _40154 ^ (_40154 >> uint2(16u));
                        uint _23140 = _23138.y;
                        uint _23144 = _23138.x + (_23140 * 1664525u);
                        uint2 _40155 = uint2(_23144, _23140 + (_23144 * 1664525u));
                        uint2 _23157 = _40155 ^ (_40155 >> uint2(16u));
                        float _22945 = _22918.x;
                        float _19967 = (mix(mix(float((_23001.x ^ _23001.y) >> 8u) * 5.9604644775390625e-08, float((_23053.x ^ _23053.y) >> 8u) * 5.9604644775390625e-08, _22945), mix(float((_23105.x ^ _23105.y) >> 8u) * 5.9604644775390625e-08, float((_23157.x ^ _23157.y) >> 8u) * 5.9604644775390625e-08, _22945), _22918.y) - 0.5) * 1.60000002384185791015625;
                        float _19978 = (1.0 - smoothstep(1.0 + _19967, 3.0 + _19967, _19960)) * (1.0 - step(60.0, _19960));
                        float3 _19990 = fast::normalize(_5205._m1);
                        float2 _19994 = (_5205._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _23177 = fract(_19994);
                        int2 _23180 = int2(floor(_19994));
                        float2 _23188 = (_23177 * _23177) * (float2(3.0) - (_23177 * 2.0));
                        uint2 _23233 = (uint2(_23180) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23235 = _23233.y;
                        uint _23239 = _23233.x + (_23235 * 1664525u);
                        uint2 _40156 = uint2(_23239, _23235 + (_23239 * 1664525u));
                        uint2 _23252 = _40156 ^ (_40156 >> uint2(16u));
                        uint _23254 = _23252.y;
                        uint _23258 = _23252.x + (_23254 * 1664525u);
                        uint2 _40157 = uint2(_23258, _23254 + (_23258 * 1664525u));
                        uint2 _23271 = _40157 ^ (_40157 >> uint2(16u));
                        uint2 _23285 = (uint2(_23180 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23287 = _23285.y;
                        uint _23291 = _23285.x + (_23287 * 1664525u);
                        uint2 _40158 = uint2(_23291, _23287 + (_23291 * 1664525u));
                        uint2 _23304 = _40158 ^ (_40158 >> uint2(16u));
                        uint _23306 = _23304.y;
                        uint _23310 = _23304.x + (_23306 * 1664525u);
                        uint2 _40159 = uint2(_23310, _23306 + (_23310 * 1664525u));
                        uint2 _23323 = _40159 ^ (_40159 >> uint2(16u));
                        uint2 _23337 = (uint2(_23180 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23339 = _23337.y;
                        uint _23343 = _23337.x + (_23339 * 1664525u);
                        uint2 _40160 = uint2(_23343, _23339 + (_23343 * 1664525u));
                        uint2 _23356 = _40160 ^ (_40160 >> uint2(16u));
                        uint _23358 = _23356.y;
                        uint _23362 = _23356.x + (_23358 * 1664525u);
                        uint2 _40161 = uint2(_23362, _23358 + (_23362 * 1664525u));
                        uint2 _23375 = _40161 ^ (_40161 >> uint2(16u));
                        uint2 _23389 = (uint2(_23180 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23391 = _23389.y;
                        uint _23395 = _23389.x + (_23391 * 1664525u);
                        uint2 _40162 = uint2(_23395, _23391 + (_23395 * 1664525u));
                        uint2 _23408 = _40162 ^ (_40162 >> uint2(16u));
                        uint _23410 = _23408.y;
                        uint _23414 = _23408.x + (_23410 * 1664525u);
                        uint2 _40163 = uint2(_23414, _23410 + (_23414 * 1664525u));
                        uint2 _23427 = _40163 ^ (_40163 >> uint2(16u));
                        float _23215 = _23188.x;
                        float2 _20001 = (_5205._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23447 = fract(_20001);
                        int2 _23450 = int2(floor(_20001));
                        float2 _23458 = (_23447 * _23447) * (float2(3.0) - (_23447 * 2.0));
                        uint2 _23503 = (uint2(_23450) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23505 = _23503.y;
                        uint _23509 = _23503.x + (_23505 * 1664525u);
                        uint2 _40164 = uint2(_23509, _23505 + (_23509 * 1664525u));
                        uint2 _23522 = _40164 ^ (_40164 >> uint2(16u));
                        uint _23524 = _23522.y;
                        uint _23528 = _23522.x + (_23524 * 1664525u);
                        uint2 _40165 = uint2(_23528, _23524 + (_23528 * 1664525u));
                        uint2 _23541 = _40165 ^ (_40165 >> uint2(16u));
                        uint2 _23555 = (uint2(_23450 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23557 = _23555.y;
                        uint _23561 = _23555.x + (_23557 * 1664525u);
                        uint2 _40166 = uint2(_23561, _23557 + (_23561 * 1664525u));
                        uint2 _23574 = _40166 ^ (_40166 >> uint2(16u));
                        uint _23576 = _23574.y;
                        uint _23580 = _23574.x + (_23576 * 1664525u);
                        uint2 _40167 = uint2(_23580, _23576 + (_23580 * 1664525u));
                        uint2 _23593 = _40167 ^ (_40167 >> uint2(16u));
                        uint2 _23607 = (uint2(_23450 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23609 = _23607.y;
                        uint _23613 = _23607.x + (_23609 * 1664525u);
                        uint2 _40168 = uint2(_23613, _23609 + (_23613 * 1664525u));
                        uint2 _23626 = _40168 ^ (_40168 >> uint2(16u));
                        uint _23628 = _23626.y;
                        uint _23632 = _23626.x + (_23628 * 1664525u);
                        uint2 _40169 = uint2(_23632, _23628 + (_23632 * 1664525u));
                        uint2 _23645 = _40169 ^ (_40169 >> uint2(16u));
                        uint2 _23659 = (uint2(_23450 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23661 = _23659.y;
                        uint _23665 = _23659.x + (_23661 * 1664525u);
                        uint2 _40170 = uint2(_23665, _23661 + (_23665 * 1664525u));
                        uint2 _23678 = _40170 ^ (_40170 >> uint2(16u));
                        uint _23680 = _23678.y;
                        uint _23684 = _23678.x + (_23680 * 1664525u);
                        uint2 _40171 = uint2(_23684, _23680 + (_23684 * 1664525u));
                        uint2 _23697 = _40171 ^ (_40171 >> uint2(16u));
                        float _23485 = _23458.x;
                        float2 _20009 = (_5205._m0.xy * 9.0) + float2(71.0);
                        float2 _23717 = fract(_20009);
                        int2 _23720 = int2(floor(_20009));
                        float2 _23728 = (_23717 * _23717) * (float2(3.0) - (_23717 * 2.0));
                        uint2 _23773 = (uint2(_23720) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23775 = _23773.y;
                        uint _23779 = _23773.x + (_23775 * 1664525u);
                        uint2 _40172 = uint2(_23779, _23775 + (_23779 * 1664525u));
                        uint2 _23792 = _40172 ^ (_40172 >> uint2(16u));
                        uint _23794 = _23792.y;
                        uint _23798 = _23792.x + (_23794 * 1664525u);
                        uint2 _40173 = uint2(_23798, _23794 + (_23798 * 1664525u));
                        uint2 _23811 = _40173 ^ (_40173 >> uint2(16u));
                        uint2 _23825 = (uint2(_23720 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23827 = _23825.y;
                        uint _23831 = _23825.x + (_23827 * 1664525u);
                        uint2 _40174 = uint2(_23831, _23827 + (_23831 * 1664525u));
                        uint2 _23844 = _40174 ^ (_40174 >> uint2(16u));
                        uint _23846 = _23844.y;
                        uint _23850 = _23844.x + (_23846 * 1664525u);
                        uint2 _40175 = uint2(_23850, _23846 + (_23850 * 1664525u));
                        uint2 _23863 = _40175 ^ (_40175 >> uint2(16u));
                        uint2 _23877 = (uint2(_23720 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23879 = _23877.y;
                        uint _23883 = _23877.x + (_23879 * 1664525u);
                        uint2 _40176 = uint2(_23883, _23879 + (_23883 * 1664525u));
                        uint2 _23896 = _40176 ^ (_40176 >> uint2(16u));
                        uint _23898 = _23896.y;
                        uint _23902 = _23896.x + (_23898 * 1664525u);
                        uint2 _40177 = uint2(_23902, _23898 + (_23902 * 1664525u));
                        uint2 _23915 = _40177 ^ (_40177 >> uint2(16u));
                        uint2 _23929 = (uint2(_23720 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23931 = _23929.y;
                        uint _23935 = _23929.x + (_23931 * 1664525u);
                        uint2 _40178 = uint2(_23935, _23931 + (_23935 * 1664525u));
                        uint2 _23948 = _40178 ^ (_40178 >> uint2(16u));
                        uint _23950 = _23948.y;
                        uint _23954 = _23948.x + (_23950 * 1664525u);
                        uint2 _40179 = uint2(_23954, _23950 + (_23954 * 1664525u));
                        uint2 _23967 = _40179 ^ (_40179 >> uint2(16u));
                        float _23755 = _23728.x;
                        float _20013 = (((mix(mix(float((_23271.x ^ _23271.y) >> 8u) * 5.9604644775390625e-08, float((_23323.x ^ _23323.y) >> 8u) * 5.9604644775390625e-08, _23215), mix(float((_23375.x ^ _23375.y) >> 8u) * 5.9604644775390625e-08, float((_23427.x ^ _23427.y) >> 8u) * 5.9604644775390625e-08, _23215), _23188.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23541.x ^ _23541.y) >> 8u) * 5.9604644775390625e-08, float((_23593.x ^ _23593.y) >> 8u) * 5.9604644775390625e-08, _23485), mix(float((_23645.x ^ _23645.y) >> 8u) * 5.9604644775390625e-08, float((_23697.x ^ _23697.y) >> 8u) * 5.9604644775390625e-08, _23485), _23458.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23811.x ^ _23811.y) >> 8u) * 5.9604644775390625e-08, float((_23863.x ^ _23863.y) >> 8u) * 5.9604644775390625e-08, _23755), mix(float((_23915.x ^ _23915.y) >> 8u) * 5.9604644775390625e-08, float((_23967.x ^ _23967.y) >> 8u) * 5.9604644775390625e-08, _23755), _23728.y) - 0.5) * 0.02999999932944774627685546875);
                        float _20016 = _19990.z;
                        float _20019 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _20016 + fast::clamp(_20013, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _20023 = powr(abs(_19990.xy), float2(4.0));
                        float2 _20032 = _20023 / float2((_20023.x + _20023.y) + 9.9999997473787516355514526367188e-05);
                        float _20038 = _20032.x;
                        float _20039 = mix(_5205._m0.y, _5205._m0.x, _20038);
                        float2 _20050 = float2(_5205._m0.xz);
                        float2 _20051 = _20050 * 0.20000000298023223876953125;
                        float2 _23983 = dfdx(_20051);
                        float2 _23985 = dfdy(_20051);
                        float2 _23989 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _23993 = _23989.x;
                        float _23996 = floor((_23989.y / _23993) + 0.5);
                        float _24012 = (0.5 * exp2(log2(fast::max(fast::max(length(_23983), length(_23985)) * _23993, 1.0)))) / _23993;
                        float2 _24020 = fast::clamp(fract(_20051), float2(_24012), float2(1.0 - _24012));
                        float2 _24034 = float2(1.0, 1.0 / _23996);
                        float2 _20057 = float2(_5205._m0.yz);
                        float2 _20058 = _20057 * 0.20000000298023223876953125;
                        float2 _24053 = dfdx(_20058);
                        float2 _24055 = dfdy(_20058);
                        float2 _24059 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _24063 = _24059.x;
                        float _24066 = floor((_24059.y / _24063) + 0.5);
                        float _24082 = (0.5 * exp2(log2(fast::max(fast::max(length(_24053), length(_24055)) * _24063, 1.0)))) / _24063;
                        float2 _24090 = fast::clamp(fract(_20058), float2(_24082), float2(1.0 - _24082));
                        float2 _24104 = float2(1.0, 1.0 / _24066);
                        float3 _20062 = float3(_20038);
                        float2 _20065 = _5205._m0.xy * 0.20000000298023223876953125;
                        float2 _24123 = dfdx(_20065);
                        float2 _24125 = dfdy(_20065);
                        float2 _24129 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _24133 = _24129.x;
                        float _24136 = floor((_24129.y / _24133) + 0.5);
                        float _24152 = (0.5 * exp2(log2(fast::max(fast::max(length(_24123), length(_24125)) * _24133, 1.0)))) / _24133;
                        float2 _24160 = fast::clamp(fract(_20065), float2(_24152), float2(1.0 - _24152));
                        float2 _24174 = float2(1.0, 1.0 / _24136);
                        float3 _20068 = float3(smoothstep(0.5, 0.800000011920928955078125, _20016));
                        float2 _20077 = (_20050 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24193 = dfdx(_20077);
                        float2 _24195 = dfdy(_20077);
                        float2 _24199 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _24203 = _24199.x;
                        float _24206 = floor((_24199.y / _24203) + 0.5);
                        float _24222 = (0.5 * exp2(log2(fast::max(fast::max(length(_24193), length(_24195)) * _24203, 1.0)))) / _24203;
                        float2 _24230 = fast::clamp(fract(_20077), float2(_24222), float2(1.0 - _24222));
                        float2 _24244 = float2(1.0, 1.0 / _24206);
                        float2 _20086 = (_20057 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24263 = dfdx(_20086);
                        float2 _24265 = dfdy(_20086);
                        float2 _24269 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _24273 = _24269.x;
                        float _24276 = floor((_24269.y / _24273) + 0.5);
                        float _24292 = (0.5 * exp2(log2(fast::max(fast::max(length(_24263), length(_24265)) * _24273, 1.0)))) / _24273;
                        float2 _24300 = fast::clamp(fract(_20086), float2(_24292), float2(1.0 - _24292));
                        float2 _24314 = float2(1.0, 1.0 / _24276);
                        float2 _20095 = (_5205._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24333 = dfdx(_20095);
                        float2 _24335 = dfdy(_20095);
                        float2 _24339 = float2(int2(_1242.get_width(), _1242.get_height()));
                        float _24343 = _24339.x;
                        float _24346 = floor((_24339.y / _24343) + 0.5);
                        float _24362 = (0.5 * exp2(log2(fast::max(fast::max(length(_24333), length(_24335)) * _24343, 1.0)))) / _24343;
                        float2 _24370 = fast::clamp(fract(_20095), float2(_24362), float2(1.0 - _24362));
                        float2 _24384 = float2(1.0, 1.0 / _24346);
                        float2 _20103 = (_5205._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _24407 = fract(_20103);
                        int2 _24410 = int2(floor(_20103));
                        float2 _24418 = (_24407 * _24407) * (float2(3.0) - (_24407 * 2.0));
                        uint2 _24463 = (uint2(_24410) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24465 = _24463.y;
                        uint _24469 = _24463.x + (_24465 * 1664525u);
                        uint2 _40180 = uint2(_24469, _24465 + (_24469 * 1664525u));
                        uint2 _24482 = _40180 ^ (_40180 >> uint2(16u));
                        uint _24484 = _24482.y;
                        uint _24488 = _24482.x + (_24484 * 1664525u);
                        uint2 _40181 = uint2(_24488, _24484 + (_24488 * 1664525u));
                        uint2 _24501 = _40181 ^ (_40181 >> uint2(16u));
                        uint2 _24515 = (uint2(_24410 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24517 = _24515.y;
                        uint _24521 = _24515.x + (_24517 * 1664525u);
                        uint2 _40182 = uint2(_24521, _24517 + (_24521 * 1664525u));
                        uint2 _24534 = _40182 ^ (_40182 >> uint2(16u));
                        uint _24536 = _24534.y;
                        uint _24540 = _24534.x + (_24536 * 1664525u);
                        uint2 _40183 = uint2(_24540, _24536 + (_24540 * 1664525u));
                        uint2 _24553 = _40183 ^ (_40183 >> uint2(16u));
                        uint2 _24567 = (uint2(_24410 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24569 = _24567.y;
                        uint _24573 = _24567.x + (_24569 * 1664525u);
                        uint2 _40184 = uint2(_24573, _24569 + (_24573 * 1664525u));
                        uint2 _24586 = _40184 ^ (_40184 >> uint2(16u));
                        uint _24588 = _24586.y;
                        uint _24592 = _24586.x + (_24588 * 1664525u);
                        uint2 _40185 = uint2(_24592, _24588 + (_24592 * 1664525u));
                        uint2 _24605 = _40185 ^ (_40185 >> uint2(16u));
                        uint2 _24619 = (uint2(_24410 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24621 = _24619.y;
                        uint _24625 = _24619.x + (_24621 * 1664525u);
                        uint2 _40186 = uint2(_24625, _24621 + (_24625 * 1664525u));
                        uint2 _24638 = _40186 ^ (_40186 >> uint2(16u));
                        uint _24640 = _24638.y;
                        uint _24644 = _24638.x + (_24640 * 1664525u);
                        uint2 _40187 = uint2(_24644, _24640 + (_24644 * 1664525u));
                        uint2 _24657 = _40187 ^ (_40187 >> uint2(16u));
                        float _24445 = _24418.x;
                        float2 _20116 = (float2(_5205._m0.x + _5205._m0.y, _5205._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24677 = fract(_20116);
                        int2 _24680 = int2(floor(_20116));
                        float2 _24688 = (_24677 * _24677) * (float2(3.0) - (_24677 * 2.0));
                        uint2 _24733 = (uint2(_24680) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24735 = _24733.y;
                        uint _24739 = _24733.x + (_24735 * 1664525u);
                        uint2 _40188 = uint2(_24739, _24735 + (_24739 * 1664525u));
                        uint2 _24752 = _40188 ^ (_40188 >> uint2(16u));
                        uint _24754 = _24752.y;
                        uint _24758 = _24752.x + (_24754 * 1664525u);
                        uint2 _40189 = uint2(_24758, _24754 + (_24758 * 1664525u));
                        uint2 _24771 = _40189 ^ (_40189 >> uint2(16u));
                        uint2 _24785 = (uint2(_24680 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24787 = _24785.y;
                        uint _24791 = _24785.x + (_24787 * 1664525u);
                        uint2 _40190 = uint2(_24791, _24787 + (_24791 * 1664525u));
                        uint2 _24804 = _40190 ^ (_40190 >> uint2(16u));
                        uint _24806 = _24804.y;
                        uint _24810 = _24804.x + (_24806 * 1664525u);
                        uint2 _40191 = uint2(_24810, _24806 + (_24810 * 1664525u));
                        uint2 _24823 = _40191 ^ (_40191 >> uint2(16u));
                        uint2 _24837 = (uint2(_24680 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24839 = _24837.y;
                        uint _24843 = _24837.x + (_24839 * 1664525u);
                        uint2 _40192 = uint2(_24843, _24839 + (_24843 * 1664525u));
                        uint2 _24856 = _40192 ^ (_40192 >> uint2(16u));
                        uint _24858 = _24856.y;
                        uint _24862 = _24856.x + (_24858 * 1664525u);
                        uint2 _40193 = uint2(_24862, _24858 + (_24862 * 1664525u));
                        uint2 _24875 = _40193 ^ (_40193 >> uint2(16u));
                        uint2 _24889 = (uint2(_24680 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24891 = _24889.y;
                        uint _24895 = _24889.x + (_24891 * 1664525u);
                        uint2 _40194 = uint2(_24895, _24891 + (_24895 * 1664525u));
                        uint2 _24908 = _40194 ^ (_40194 >> uint2(16u));
                        uint _24910 = _24908.y;
                        uint _24914 = _24908.x + (_24910 * 1664525u);
                        uint2 _40195 = uint2(_24914, _24910 + (_24914 * 1664525u));
                        uint2 _24927 = _40195 ^ (_40195 >> uint2(16u));
                        float _24715 = _24688.x;
                        float2 _20139 = float2(_20039 * 0.17000000178813934326171875, _5205._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24947 = fract(_20139);
                        int2 _24950 = int2(floor(_20139));
                        float2 _24958 = (_24947 * _24947) * (float2(3.0) - (_24947 * 2.0));
                        uint2 _25003 = (uint2(_24950) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25005 = _25003.y;
                        uint _25009 = _25003.x + (_25005 * 1664525u);
                        uint2 _40196 = uint2(_25009, _25005 + (_25009 * 1664525u));
                        uint2 _25022 = _40196 ^ (_40196 >> uint2(16u));
                        uint _25024 = _25022.y;
                        uint _25028 = _25022.x + (_25024 * 1664525u);
                        uint2 _40197 = uint2(_25028, _25024 + (_25028 * 1664525u));
                        uint2 _25041 = _40197 ^ (_40197 >> uint2(16u));
                        uint2 _25055 = (uint2(_24950 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25057 = _25055.y;
                        uint _25061 = _25055.x + (_25057 * 1664525u);
                        uint2 _40198 = uint2(_25061, _25057 + (_25061 * 1664525u));
                        uint2 _25074 = _40198 ^ (_40198 >> uint2(16u));
                        uint _25076 = _25074.y;
                        uint _25080 = _25074.x + (_25076 * 1664525u);
                        uint2 _40199 = uint2(_25080, _25076 + (_25080 * 1664525u));
                        uint2 _25093 = _40199 ^ (_40199 >> uint2(16u));
                        uint2 _25107 = (uint2(_24950 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25109 = _25107.y;
                        uint _25113 = _25107.x + (_25109 * 1664525u);
                        uint2 _40200 = uint2(_25113, _25109 + (_25113 * 1664525u));
                        uint2 _25126 = _40200 ^ (_40200 >> uint2(16u));
                        uint _25128 = _25126.y;
                        uint _25132 = _25126.x + (_25128 * 1664525u);
                        uint2 _40201 = uint2(_25132, _25128 + (_25132 * 1664525u));
                        uint2 _25145 = _40201 ^ (_40201 >> uint2(16u));
                        uint2 _25159 = (uint2(_24950 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25161 = _25159.y;
                        uint _25165 = _25159.x + (_25161 * 1664525u);
                        uint2 _40202 = uint2(_25165, _25161 + (_25165 * 1664525u));
                        uint2 _25178 = _40202 ^ (_40202 >> uint2(16u));
                        uint _25180 = _25178.y;
                        uint _25184 = _25178.x + (_25180 * 1664525u);
                        uint2 _40203 = uint2(_25184, _25180 + (_25184 * 1664525u));
                        uint2 _25197 = _40203 ^ (_40203 >> uint2(16u));
                        float _24985 = _24958.x;
                        float2 _20150 = float2(_20039 * 0.300000011920928955078125, 3.0);
                        float2 _25217 = fract(_20150);
                        int2 _25220 = int2(floor(_20150));
                        float2 _25228 = (_25217 * _25217) * (float2(3.0) - (_25217 * 2.0));
                        uint2 _25273 = (uint2(_25220) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25275 = _25273.y;
                        uint _25279 = _25273.x + (_25275 * 1664525u);
                        uint2 _40204 = uint2(_25279, _25275 + (_25279 * 1664525u));
                        uint2 _25292 = _40204 ^ (_40204 >> uint2(16u));
                        uint _25294 = _25292.y;
                        uint _25298 = _25292.x + (_25294 * 1664525u);
                        uint2 _40205 = uint2(_25298, _25294 + (_25298 * 1664525u));
                        uint2 _25311 = _40205 ^ (_40205 >> uint2(16u));
                        uint2 _25325 = (uint2(_25220 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25327 = _25325.y;
                        uint _25331 = _25325.x + (_25327 * 1664525u);
                        uint2 _40206 = uint2(_25331, _25327 + (_25331 * 1664525u));
                        uint2 _25344 = _40206 ^ (_40206 >> uint2(16u));
                        uint _25346 = _25344.y;
                        uint _25350 = _25344.x + (_25346 * 1664525u);
                        uint2 _40207 = uint2(_25350, _25346 + (_25350 * 1664525u));
                        uint2 _25363 = _40207 ^ (_40207 >> uint2(16u));
                        uint2 _25377 = (uint2(_25220 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25379 = _25377.y;
                        uint _25383 = _25377.x + (_25379 * 1664525u);
                        uint2 _40208 = uint2(_25383, _25379 + (_25383 * 1664525u));
                        uint2 _25396 = _40208 ^ (_40208 >> uint2(16u));
                        uint _25398 = _25396.y;
                        uint _25402 = _25396.x + (_25398 * 1664525u);
                        uint2 _40209 = uint2(_25402, _25398 + (_25402 * 1664525u));
                        uint2 _25415 = _40209 ^ (_40209 >> uint2(16u));
                        uint2 _25429 = (uint2(_25220 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25431 = _25429.y;
                        uint _25435 = _25429.x + (_25431 * 1664525u);
                        uint2 _40210 = uint2(_25435, _25431 + (_25435 * 1664525u));
                        uint2 _25448 = _40210 ^ (_40210 >> uint2(16u));
                        uint _25450 = _25448.y;
                        uint _25454 = _25448.x + (_25450 * 1664525u);
                        uint2 _40211 = uint2(_25454, _25450 + (_25454 * 1664525u));
                        uint2 _25467 = _40211 ^ (_40211 >> uint2(16u));
                        float _25255 = _25228.x;
                        float _20154 = fract(((_5205._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_25041.x ^ _25041.y) >> 8u) * 5.9604644775390625e-08, float((_25093.x ^ _25093.y) >> 8u) * 5.9604644775390625e-08, _24985), mix(float((_25145.x ^ _25145.y) >> 8u) * 5.9604644775390625e-08, float((_25197.x ^ _25197.y) >> 8u) * 5.9604644775390625e-08, _24985), _24958.y))) + (0.5 * mix(mix(float((_25311.x ^ _25311.y) >> 8u) * 5.9604644775390625e-08, float((_25363.x ^ _25363.y) >> 8u) * 5.9604644775390625e-08, _25255), mix(float((_25415.x ^ _25415.y) >> 8u) * 5.9604644775390625e-08, float((_25467.x ^ _25467.y) >> 8u) * 5.9604644775390625e-08, _25255), _25228.y)));
                        float2 _20163 = float2(_20039 * 0.3300000131130218505859375, _5205._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25487 = fract(_20163);
                        int2 _25490 = int2(floor(_20163));
                        float2 _25498 = (_25487 * _25487) * (float2(3.0) - (_25487 * 2.0));
                        uint2 _25543 = (uint2(_25490) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25545 = _25543.y;
                        uint _25549 = _25543.x + (_25545 * 1664525u);
                        uint2 _40212 = uint2(_25549, _25545 + (_25549 * 1664525u));
                        uint2 _25562 = _40212 ^ (_40212 >> uint2(16u));
                        uint _25564 = _25562.y;
                        uint _25568 = _25562.x + (_25564 * 1664525u);
                        uint2 _40213 = uint2(_25568, _25564 + (_25568 * 1664525u));
                        uint2 _25581 = _40213 ^ (_40213 >> uint2(16u));
                        uint2 _25595 = (uint2(_25490 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25597 = _25595.y;
                        uint _25601 = _25595.x + (_25597 * 1664525u);
                        uint2 _40214 = uint2(_25601, _25597 + (_25601 * 1664525u));
                        uint2 _25614 = _40214 ^ (_40214 >> uint2(16u));
                        uint _25616 = _25614.y;
                        uint _25620 = _25614.x + (_25616 * 1664525u);
                        uint2 _40215 = uint2(_25620, _25616 + (_25620 * 1664525u));
                        uint2 _25633 = _40215 ^ (_40215 >> uint2(16u));
                        uint2 _25647 = (uint2(_25490 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25649 = _25647.y;
                        uint _25653 = _25647.x + (_25649 * 1664525u);
                        uint2 _40216 = uint2(_25653, _25649 + (_25653 * 1664525u));
                        uint2 _25666 = _40216 ^ (_40216 >> uint2(16u));
                        uint _25668 = _25666.y;
                        uint _25672 = _25666.x + (_25668 * 1664525u);
                        uint2 _40217 = uint2(_25672, _25668 + (_25672 * 1664525u));
                        uint2 _25685 = _40217 ^ (_40217 >> uint2(16u));
                        uint2 _25699 = (uint2(_25490 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25701 = _25699.y;
                        uint _25705 = _25699.x + (_25701 * 1664525u);
                        uint2 _40218 = uint2(_25705, _25701 + (_25705 * 1664525u));
                        uint2 _25718 = _40218 ^ (_40218 >> uint2(16u));
                        uint _25720 = _25718.y;
                        uint _25724 = _25718.x + (_25720 * 1664525u);
                        uint2 _40219 = uint2(_25724, _25720 + (_25724 * 1664525u));
                        uint2 _25737 = _40219 ^ (_40219 >> uint2(16u));
                        float _25525 = _25498.x;
                        float2 _20191 = float2((_20039 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5205._m0.z), _5205._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25757 = fract(_20191);
                        int2 _25760 = int2(floor(_20191));
                        float2 _25768 = (_25757 * _25757) * (float2(3.0) - (_25757 * 2.0));
                        uint2 _25813 = (uint2(_25760) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25815 = _25813.y;
                        uint _25819 = _25813.x + (_25815 * 1664525u);
                        uint2 _40220 = uint2(_25819, _25815 + (_25819 * 1664525u));
                        uint2 _25832 = _40220 ^ (_40220 >> uint2(16u));
                        uint _25834 = _25832.y;
                        uint _25838 = _25832.x + (_25834 * 1664525u);
                        uint2 _40221 = uint2(_25838, _25834 + (_25838 * 1664525u));
                        uint2 _25851 = _40221 ^ (_40221 >> uint2(16u));
                        uint2 _25865 = (uint2(_25760 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25867 = _25865.y;
                        uint _25871 = _25865.x + (_25867 * 1664525u);
                        uint2 _40222 = uint2(_25871, _25867 + (_25871 * 1664525u));
                        uint2 _25884 = _40222 ^ (_40222 >> uint2(16u));
                        uint _25886 = _25884.y;
                        uint _25890 = _25884.x + (_25886 * 1664525u);
                        uint2 _40223 = uint2(_25890, _25886 + (_25890 * 1664525u));
                        uint2 _25903 = _40223 ^ (_40223 >> uint2(16u));
                        uint2 _25917 = (uint2(_25760 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25919 = _25917.y;
                        uint _25923 = _25917.x + (_25919 * 1664525u);
                        uint2 _40224 = uint2(_25923, _25919 + (_25923 * 1664525u));
                        uint2 _25936 = _40224 ^ (_40224 >> uint2(16u));
                        uint _25938 = _25936.y;
                        uint _25942 = _25936.x + (_25938 * 1664525u);
                        uint2 _40225 = uint2(_25942, _25938 + (_25942 * 1664525u));
                        uint2 _25955 = _40225 ^ (_40225 >> uint2(16u));
                        uint2 _25969 = (uint2(_25760 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25971 = _25969.y;
                        uint _25975 = _25969.x + (_25971 * 1664525u);
                        uint2 _40226 = uint2(_25975, _25971 + (_25975 * 1664525u));
                        uint2 _25988 = _40226 ^ (_40226 >> uint2(16u));
                        uint _25990 = _25988.y;
                        uint _25994 = _25988.x + (_25990 * 1664525u);
                        uint2 _40227 = uint2(_25994, _25990 + (_25994 * 1664525u));
                        uint2 _26007 = _40227 ^ (_40227 >> uint2(16u));
                        float _25795 = _25768.x;
                        float2 _20205 = float2(_20039 * 2.099999904632568359375, _5205._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _26027 = fract(_20205);
                        int2 _26030 = int2(floor(_20205));
                        float2 _26038 = (_26027 * _26027) * (float2(3.0) - (_26027 * 2.0));
                        uint2 _26083 = (uint2(_26030) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26085 = _26083.y;
                        uint _26089 = _26083.x + (_26085 * 1664525u);
                        uint2 _40228 = uint2(_26089, _26085 + (_26089 * 1664525u));
                        uint2 _26102 = _40228 ^ (_40228 >> uint2(16u));
                        uint _26104 = _26102.y;
                        uint _26108 = _26102.x + (_26104 * 1664525u);
                        uint2 _40229 = uint2(_26108, _26104 + (_26108 * 1664525u));
                        uint2 _26121 = _40229 ^ (_40229 >> uint2(16u));
                        uint2 _26135 = (uint2(_26030 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26137 = _26135.y;
                        uint _26141 = _26135.x + (_26137 * 1664525u);
                        uint2 _40230 = uint2(_26141, _26137 + (_26141 * 1664525u));
                        uint2 _26154 = _40230 ^ (_40230 >> uint2(16u));
                        uint _26156 = _26154.y;
                        uint _26160 = _26154.x + (_26156 * 1664525u);
                        uint2 _40231 = uint2(_26160, _26156 + (_26160 * 1664525u));
                        uint2 _26173 = _40231 ^ (_40231 >> uint2(16u));
                        uint2 _26187 = (uint2(_26030 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26189 = _26187.y;
                        uint _26193 = _26187.x + (_26189 * 1664525u);
                        uint2 _40232 = uint2(_26193, _26189 + (_26193 * 1664525u));
                        uint2 _26206 = _40232 ^ (_40232 >> uint2(16u));
                        uint _26208 = _26206.y;
                        uint _26212 = _26206.x + (_26208 * 1664525u);
                        uint2 _40233 = uint2(_26212, _26208 + (_26212 * 1664525u));
                        uint2 _26225 = _40233 ^ (_40233 >> uint2(16u));
                        uint2 _26239 = (uint2(_26030 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26241 = _26239.y;
                        uint _26245 = _26239.x + (_26241 * 1664525u);
                        uint2 _40234 = uint2(_26245, _26241 + (_26245 * 1664525u));
                        uint2 _26258 = _40234 ^ (_40234 >> uint2(16u));
                        uint _26260 = _26258.y;
                        uint _26264 = _26258.x + (_26260 * 1664525u);
                        uint2 _40235 = uint2(_26264, _26260 + (_26264 * 1664525u));
                        uint2 _26277 = _40235 ^ (_40235 >> uint2(16u));
                        float _26065 = _26038.x;
                        float3 _20215 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1242.sample(_1242Smplr, float2(_24020.x, (_24020.y + 1.0) / _23996), gradient2d(_23983 * _24034, _23985 * _24034)).xyz, _1242.sample(_1242Smplr, float2(_24090.x, (_24090.y + 1.0) / _24066), gradient2d(_24053 * _24104, _24055 * _24104)).xyz, _20062), _1242.sample(_1242Smplr, float2(_24160.x, (_24160.y + 1.0) / _24136), gradient2d(_24123 * _24174, _24125 * _24174)).xyz, _20068), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1242.sample(_1242Smplr, float2(_24230.x, (_24230.y + 1.0) / _24206), gradient2d(_24193 * _24244, _24195 * _24244)).xyz, _1242.sample(_1242Smplr, float2(_24300.x, (_24300.y + 1.0) / _24276), gradient2d(_24263 * _24314, _24265 * _24314)).xyz, _20062), _1242.sample(_1242Smplr, float2(_24370.x, (_24370.y + 1.0) / _24346), gradient2d(_24333 * _24384, _24335 * _24384)).xyz, _20068), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _20154) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _20154))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _20154) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25581.x ^ _25581.y) >> 8u) * 5.9604644775390625e-08, float((_25633.x ^ _25633.y) >> 8u) * 5.9604644775390625e-08, _25525), mix(float((_25685.x ^ _25685.y) >> 8u) * 5.9604644775390625e-08, float((_25737.x ^ _25737.y) >> 8u) * 5.9604644775390625e-08, _25525), _25498.y)))));
                        float _20220 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25851.x ^ _25851.y) >> 8u) * 5.9604644775390625e-08, float((_25903.x ^ _25903.y) >> 8u) * 5.9604644775390625e-08, _25795), mix(float((_25955.x ^ _25955.y) >> 8u) * 5.9604644775390625e-08, float((_26007.x ^ _26007.y) >> 8u) * 5.9604644775390625e-08, _25795), _25768.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_26121.x ^ _26121.y) >> 8u) * 5.9604644775390625e-08, float((_26173.x ^ _26173.y) >> 8u) * 5.9604644775390625e-08, _26065), mix(float((_26225.x ^ _26225.y) >> 8u) * 5.9604644775390625e-08, float((_26277.x ^ _26277.y) >> 8u) * 5.9604644775390625e-08, _26065), _26038.y) - 0.5))));
                        float _20225 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24501.x ^ _24501.y) >> 8u) * 5.9604644775390625e-08, float((_24553.x ^ _24553.y) >> 8u) * 5.9604644775390625e-08, _24445), mix(float((_24605.x ^ _24605.y) >> 8u) * 5.9604644775390625e-08, float((_24657.x ^ _24657.y) >> 8u) * 5.9604644775390625e-08, _24445), _24418.y)) + (0.4000000059604644775390625 * mix(mix(float((_24771.x ^ _24771.y) >> 8u) * 5.9604644775390625e-08, float((_24823.x ^ _24823.y) >> 8u) * 5.9604644775390625e-08, _24715), mix(float((_24875.x ^ _24875.y) >> 8u) * 5.9604644775390625e-08, float((_24927.x ^ _24927.y) >> 8u) * 5.9604644775390625e-08, _24715), _24688.y)));
                        float _20242 = fast::max(fast::max(_37483, _19978 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _20019));
                        if ((_20242 * _5205._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5237 = float4(0.0);
                            break;
                        }
                        _37488 = float4(mix(mix(_37482, _21602 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19978)), ((_20215 * (1.0 - _20220)) * (0.800000011920928955078125 + _20225)) / fast::max(_1108._m0.xyz, float3(0.0500000007450580596923828125)), float3(_20019)), _20242);
                    }
                    else
                    {
                        float4 _37466;
                        do
                        {
                            if ((_1108._m13 & 2048) == 2048)
                            {
                                _37466 = mix(_1242.sample(_1242Smplr, _37465), _1246.sample(_1246Smplr, _37465), float4(_1108._m20));
                                break;
                            }
                            _37466 = _1242.sample(_1242Smplr, _37465);
                            break;
                        } while(false);
                        _37488 = _37466;
                    }
                    _37487 = _37488;
                }
                _37486 = _37487;
            }
            float4 _5811 = _37486 * _5205._m8;
            float4 _37491;
            if (_387._m26 == 2)
            {
                float3 _37489;
                do
                {
                    int3 _26368 = clamp(int3(floor(((_5205._m0 - _387._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_387._m5._m3.xyz) - int3(1));
                    int _26395 = (((((_26368.z * int(_387._m5._m3.y)) + _26368.y) * int(_387._m5._m3.x)) + _26368.x) * 2) + 1;
                    if (_1432._m0[_26395] < 3)
                    {
                        _37489 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1432._m0[_26395] < 6)
                        {
                            _37489 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1432._m0[_26395] < 9)
                            {
                                _37489 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _37489 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _26317 = _37489 * (0.5 + dot(_5811.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _37094 = _5811;
                _37094.x = _26317.x;
                _37094.y = _26317.y;
                _37094.z = _26317.z;
                _37491 = _37094;
            }
            else
            {
                _37491 = _5811;
            }
            out.m_5237 = _37491;
            if ((_1108._m13 & 65536) == 65536)
            {
                float _26414 = _5462 - _387._m17;
                float _26416 = fast::clamp(_26414 * 0.0078125, 0.0, 1.0);
                float3 _37987;
                float3 _37988;
                float3 _37993;
                if (_26416 < 1.0)
                {
                    float4 _37915;
                    float3 _37916;
                    if ((_1108._m13 & 131072) == 131072)
                    {
                        float _26493 = powr(1.0 + _1108._m10, 4.0);
                        _37916 = fast::normalize(_5205._m3);
                        _37915 = float4(_37491.xyz * powr(8.0 / (_26493 + 2.0), 0.4545454680919647216796875), _26493);
                    }
                    else
                    {
                        float3 _26555 = float3(_37454, 1.0);
                        float3 _26566 = float3(_1108._m9, _1108._m9, 1.0);
                        float3 _26593 = float3(_37454, 2.0);
                        float4 _26594 = _1084.sample(_1084Smplr, _26593.xy, uint(rint(_26593.z)));
                        float2 _26603;
                        _26603.x = _1084.calculate_clamped_lod(_1084Smplr, _37454);
                        _26603.y = _1084.calculate_unclamped_lod(_1084Smplr, _37454);
                        float3 _26614 = (_1084.sample(_1084Smplr, _26555.xy, uint(rint(_26555.z)), level(0.0)).xyz * 2.0) - float3(1.0);
                        float3 _26626 = (_1084.sample(_1084Smplr, _26555.xy, uint(rint(_26555.z)), level(fast::max(1.0, _26603.x))).xyz * 2.0) - float3(1.0);
                        float _26664 = length(_26614);
                        float _26670 = 0.007843137718737125396728515625 * fast::clamp(1.0 - _26603.x, 0.0, 1.0);
                        float _26687 = length(_26626);
                        float _26643 = powr(1.0 + (_1108._m10 * _26594.w), 4.0);
                        _37916 = fast::normalize(float3x3(_5205._m4, _5205._m5, _5205._m3) * (((_1084.sample(_1084Smplr, _26555.xy, uint(rint(_26555.z))).xyz * 2.0) - float3(1.0)) * _26566));
                        _37915 = float4(_26594.xyz, _26643 * fast::min(1.0 / (1.0 + (_26643 * ((1.0 / fast::clamp(length((_26614 * (fast::min(_26664 + _26670, fast::max(_26664, 1.0)) / _26664)) * _26566), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26643 * ((1.0 / fast::clamp(length((_26626 * (fast::min(_26687 + _26670, fast::max(_26687, 1.0)) / _26687)) * _26566), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _26745 = powr(fast::max(_37915.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _26542 = _26745.x;
                    float4 _37101;
                    _37101.x = _26542;
                    float _26544 = _26745.y;
                    _37101.y = _26544;
                    float _26546 = _26745.z;
                    _37101.z = _26546;
                    float _26753 = fract(sin(dot(_5205._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _26428 = sin(_26753);
                    float _26430 = cos(_26753);
                    float3 _26868 = fast::normalize(_5205._m1);
                    float _26889 = 0.5 * _26868.z;
                    float4 _26928 = _1521.sample(_1521Smplr, _5205._m7);
                    float4 _26934 = _1521.sample(_1521Smplr, _5205._m7);
                    float _26900 = fast::max(0.25, _26928.y) * (1.0 - (_26934.x * _387._m16));
                    float3 _37918;
                    _37918 = float3(0.0);
                    for (int _37917 = 0; _37917 < _387._m27; )
                    {
                        float3 _26987 = (_387._m29[_37917]._m1.xyz * _387._m29[_37917]._m1.w) * _387._m13;
                        _37918 += (powr(fast::max(mix(float3(dot(_26987, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26987, float3(_387._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_387._m29[_37917]._m0.z, 0.0));
                        _37917++;
                        continue;
                    }
                    float3 _26923 = (powr(fast::max((powr(float3(2.0) + _979.sample(_979Smplr, _26868, level(6.0)).xyz, float3(2.0)) * float3(_387._m12)) * _26900, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26889)) + (((_37918 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26900), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26889));
                    float3 _37930;
                    float3 _37933;
                    if (_387._m23 == 0)
                    {
                        int3 _27028 = clamp(int3(floor(((_5205._m0 - _387._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_387._m5._m3.xyz) - int3(1));
                        int _27049 = ((((_27028.z * int(_387._m5._m3.y)) + _27028.y) * int(_387._m5._m3.x)) + _27028.x) * 2;
                        int _27055 = _27049 + 1;
                        float3 _37931;
                        float3 _37934;
                        _37934 = float3(0.0);
                        _37931 = float3(0.0);
                        float3 _38686;
                        float3 _38687;
                        for (int _37919 = 0; _37919 < _1432._m0[_27055]; _37934 = _38687, _37931 = _38686, _37919++)
                        {
                            int _26798 = _1432._m0[_27049] + _37919;
                            do
                            {
                                float3 _27095 = _4347._m1[_1449._m0[_26798]]._m0.xyz - _5205._m0;
                                float _27104 = fast::clamp(1.0 - (length(_27095) / _4347._m1[_1449._m0[_26798]]._m0.w), 0.0, 1.0);
                                if (_27104 <= 0.0)
                                {
                                    _38687 = _37934;
                                    _38686 = _37931;
                                    break;
                                }
                                float3 _27118 = fast::normalize(_387._m2 * float4(_27095, 0.0)).xyz;
                                bool _27129 = _1108._m13 != 0;
                                float _27133 = dot(_27118, _37916);
                                float _38502;
                                if ((((_1108._m7 & 112) != int(0u)) || ((_1108._m7 & 8) != int(0u))) || _27129)
                                {
                                    _38502 = abs(_27133);
                                }
                                else
                                {
                                    _38502 = fast::max(0.0, _27133);
                                }
                                if ((_27104 * _38502) <= 0.0)
                                {
                                    _38687 = _37934;
                                    _38686 = _37931;
                                    break;
                                }
                                float3 _27225 = (_4347._m1[_1449._m0[_26798]]._m1.xyz * _4347._m1[_1449._m0[_26798]]._m1.w) * _387._m13;
                                float3 _27238 = powr(fast::max(mix(float3(dot(_27225, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27225, float3(_387._m14)) * _27104, float3(0.0)), float3(2.2000000476837158203125));
                                float _38560;
                                do
                                {
                                    if (_4347._m1[_1449._m0[_26798]]._m2.x < 0.0)
                                    {
                                        _38560 = 1.0;
                                        break;
                                    }
                                    float2 _27301 = float2(int2(_3431.get_width(), _3431.get_height()));
                                    float2 _27308 = _4347._m1[_1449._m0[_26798]]._m2 / _27301;
                                    float3 _27318 = _5205._m0 - _4347._m1[_1449._m0[_26798]]._m0.xyz;
                                    float _27330 = ((_4347._m1[_1449._m0[_26798]]._m0.w * 3.0) * (length(_27318) / _4347._m1[_1449._m0[_26798]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27352 = (_5205._m0 + ((_5205._m1 * _27330) * (1.0 - fast::max(dot(_5205._m1, fast::normalize(-_27318)), 0.0)))) - _4347._m1[_1449._m0[_26798]]._m0.xyz;
                                    float _27358 = length(_27352) / _4347._m1[_1449._m0[_26798]]._m0.w;
                                    float3 _27489 = abs(_27352);
                                    float _27491 = _27489.x;
                                    float _27493 = _27489.y;
                                    bool _27494 = _27491 >= _27493;
                                    bool _27502;
                                    if (_27494)
                                    {
                                        _27502 = _27491 >= _27489.z;
                                    }
                                    else
                                    {
                                        _27502 = _27494;
                                    }
                                    int _38505;
                                    if (_27502)
                                    {
                                        _38505 = (_27352.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27528 = _27493 >= _27491;
                                        bool _27536;
                                        if (_27528)
                                        {
                                            _27536 = _27493 >= _27489.z;
                                        }
                                        else
                                        {
                                            _27536 = _27528;
                                        }
                                        int _38507;
                                        if (_27536)
                                        {
                                            _38507 = (_27352.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38507 = (_27352.z > 0.0) ? 4 : 5;
                                        }
                                        _38505 = _38507;
                                    }
                                    float3 _38510;
                                    float3 _38515;
                                    if (_38505 == 0)
                                    {
                                        _38515 = float3(0.0, -1.0, 0.0);
                                        _38510 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _38511;
                                        float3 _38516;
                                        if (_38505 == 1)
                                        {
                                            _38516 = float3(0.0, -1.0, 0.0);
                                            _38511 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _38512;
                                            float3 _38517;
                                            if (_38505 == 2)
                                            {
                                                _38517 = float3(0.0, 0.0, 1.0);
                                                _38512 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27600 = _38505 == 3;
                                                float3 _38513;
                                                if (_27600)
                                                {
                                                    _38513 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _38513 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38505 == 4));
                                                }
                                                _38517 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27600));
                                                _38512 = _38513;
                                            }
                                            _38516 = _38517;
                                            _38511 = _38512;
                                        }
                                        _38515 = _38516;
                                        _38510 = _38511;
                                    }
                                    float2 _27370 = float2(0.5) / _27301;
                                    float2 _27373 = _27308 + _27370;
                                    float2 _27379 = (_27308 + float2(0.03125)) - _27370;
                                    float _27386 = _27104 * fast::clamp(1.0 - (_5462 * 0.00048828125), 0.0, 1.0);
                                    int _38520;
                                    if (_27386 > 0.300000011920928955078125)
                                    {
                                        _38520 = 1;
                                    }
                                    else
                                    {
                                        _38520 = (_27386 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27399 = max(1, (_387._m18 / _38520));
                                    float _38522;
                                    _38522 = 0.0;
                                    float _27473;
                                    for (int _38521 = 0; _38521 < _27399; _38522 = _27473, _38521++)
                                    {
                                        float3 _27445 = _27352 + (((_38510 * ((_26430 * _3696[_38521].x) - (_26428 * _3696[_38521].y))) - (_38515 * ((_26428 * _3696[_38521].x) + (_26430 * _3696[_38521].y)))) * _27330);
                                        float3 _27617 = abs(_27445);
                                        float _27619 = _27617.x;
                                        float _27621 = _27617.y;
                                        bool _27622 = _27619 >= _27621;
                                        bool _27630;
                                        if (_27622)
                                        {
                                            _27630 = _27619 >= _27617.z;
                                        }
                                        else
                                        {
                                            _27630 = _27622;
                                        }
                                        float _38523;
                                        float _38528;
                                        float _38533;
                                        int _38538;
                                        if (_27630)
                                        {
                                            bool _27636 = _27445.x > 0.0;
                                            float _38524;
                                            if (_27636)
                                            {
                                                _38524 = -_27445.z;
                                            }
                                            else
                                            {
                                                _38524 = _27445.z;
                                            }
                                            _38538 = _27636 ? 0 : 1;
                                            _38533 = _27619;
                                            _38528 = -_27445.y;
                                            _38523 = _38524;
                                        }
                                        else
                                        {
                                            bool _27656 = _27621 >= _27619;
                                            bool _27664;
                                            if (_27656)
                                            {
                                                _27664 = _27621 >= _27617.z;
                                            }
                                            else
                                            {
                                                _27664 = _27656;
                                            }
                                            float _38525;
                                            float _38530;
                                            float _38535;
                                            int _38540;
                                            if (_27664)
                                            {
                                                bool _27670 = _27445.y > 0.0;
                                                float _38531;
                                                if (_27670)
                                                {
                                                    _38531 = _27445.z;
                                                }
                                                else
                                                {
                                                    _38531 = -_27445.z;
                                                }
                                                _38540 = _27670 ? 2 : 3;
                                                _38535 = _27621;
                                                _38530 = _38531;
                                                _38525 = _27445.x;
                                            }
                                            else
                                            {
                                                bool _27688 = _27445.z > 0.0;
                                                float _38527;
                                                if (_27688)
                                                {
                                                    _38527 = _27445.x;
                                                }
                                                else
                                                {
                                                    _38527 = -_27445.x;
                                                }
                                                _38540 = _27688 ? 4 : 5;
                                                _38535 = _27617.z;
                                                _38530 = -_27445.y;
                                                _38525 = _38527;
                                            }
                                            _38538 = _38540;
                                            _38533 = _38535;
                                            _38528 = _38530;
                                            _38523 = _38525;
                                        }
                                        float2 _27713 = (float2(_38523, _38528) / float2(2.0 * _38533)) + float2(0.5);
                                        _27713.y = 1.0 - _27713.y;
                                        float3 _27469 = float3(fast::clamp(_27308 + (_27713 * float2(0.03125)), _27373, _27379), _27358);
                                        float _38543;
                                        do
                                        {
                                            if (_38538 == 0)
                                            {
                                                _38543 = _3431.sample_compare(_3431Smplr, _27469.xy, _27358);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38538 == 1)
                                                {
                                                    _38543 = _3442.sample_compare(_3442Smplr, _27469.xy, _27358);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38538 == 2)
                                                    {
                                                        _38543 = _3453.sample_compare(_3453Smplr, _27469.xy, _27358);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38538 == 3)
                                                        {
                                                            _38543 = _3464.sample_compare(_3464Smplr, _27469.xy, _27358);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_38538 == 4)
                                                            {
                                                                _38543 = _3475.sample_compare(_3475Smplr, _27469.xy, _27358);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _38543 = _3482.sample_compare(_3482Smplr, _27469.xy, _27358);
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
                                        _27473 = _38522 + _38543;
                                    }
                                    _38560 = _38522 / float(_27399);
                                    break;
                                } while(false);
                                if (_38560 <= 0.0)
                                {
                                    _38687 = _37934;
                                    _38686 = _37931;
                                    break;
                                }
                                bool _27166 = !_27129;
                                bool _27172;
                                if (_27166)
                                {
                                    _27172 = _387._m19 != 0;
                                }
                                else
                                {
                                    _27172 = _27166;
                                }
                                float _38673;
                                if (_27172)
                                {
                                    float _38640;
                                    do
                                    {
                                        float3 _27807 = fast::normalize(float3(dot(_27118, _5205._m4), dot(_27118, _5205._m5), dot(_27118, _5205._m3)));
                                        float2 _27820 = ((_27807.xy / float2(fast::max(_27807.z, 0.100000001490116119384765625))) * _6050) * _6050;
                                        float _27826 = length(_27820) / exp2(_5467.y);
                                        float _27928 = fast::clamp((_27826 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27928 <= 0.0)
                                        {
                                            _38640 = 1.0;
                                            break;
                                        }
                                        float3 _27935 = float3(_37454, 1.0);
                                        float4 _27937 = _1084.sample(_1084Smplr, _27935.xy, uint(rint(_27935.z)), level(_5467.y));
                                        float _27938 = _27937.w;
                                        float _27839 = 1.0 - _27938;
                                        float _27842 = _27928 * _27839;
                                        float _27859 = fast::clamp(ceil(((_27826 * _27842) * 2.0) * _387._m21), 1.0, 16.0 * _387._m21);
                                        float3 _27876 = float3((_27820 * _27842) * (float2(1.0) / float2(int3(_1084.get_width(), _1084.get_height(), _1084.get_array_size()).xy)), _27839) / float3(_27859);
                                        float _38635;
                                        float3 _38638;
                                        _38638 = float3(_37454, _27938);
                                        _38635 = 0.0;
                                        int _38634 = 0;
                                        for (;;)
                                        {
                                            bool _27888 = _38634 < int(_27859);
                                            bool _27894;
                                            if (_27888)
                                            {
                                                _27894 = (_38635 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27894 = _27888;
                                            }
                                            if (_27894)
                                            {
                                                float3 _27898 = _38638 + _27876;
                                                float3 _27945 = float3(_27898.xy, 1.0);
                                                _38638 = _27898;
                                                _38635 = fast::max(_38635, _1084.sample(_1084Smplr, _27945.xy, uint(rint(_27945.z)), level(_5467.y)).w - _27898.z);
                                                _38634++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38640 = fast::clamp(1.0 - (_38635 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27179 = _38560 * _38640;
                                    if (_27179 <= 0.0)
                                    {
                                        _38687 = _37934;
                                        _38686 = _37931;
                                        break;
                                    }
                                    _38673 = _27179;
                                }
                                else
                                {
                                    _38673 = _38560;
                                }
                                float _27967 = fast::max(0.0, _27133);
                                float3 _27972 = fast::normalize(_27118 + _5458);
                                float _27985 = fast::max(0.0, dot(_5458, _37916));
                                float _27987 = _37915.w + 2.0;
                                float _27988 = 2.0 / _27987;
                                float _27994 = 1.0 - _27988;
                                float _28047 = 1.0 - fast::clamp(fast::max(0.0, dot(_27972, _5458)), 0.0, 1.0);
                                float _28050 = _28047 * _28047;
                                _38687 = _37934 + ((_27238 * _38502) * _38673);
                                _38686 = _37931 + (((_27238 * _38673) * (_37101.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26542, fast::max(_26544, _26546)), 0.0, 1.0)) - _37101.xyz) * ((_28050 * _28050) * _28047)))) * ((((_27987 * 0.5) * powr(fast::max(0.0, dot(_27972, _37916)), _37915.w)) * (0.5 / fast::max((_27985 * sqrt(((_27967 * _27967) * _27994) + _27988)) + (_27967 * sqrt(((_27985 * _27985) * _27994) + _27988)), 9.9999997473787516355514526367188e-05))) * _27967));
                                break;
                            } while(false);
                        }
                        _37933 = _37934;
                        _37930 = _37931;
                    }
                    else
                    {
                        _37933 = float3(0.0);
                        _37930 = float3(0.0);
                    }
                    float3 _37929;
                    float3 _37932;
                    _37932 = _37933;
                    _37929 = _37930;
                    spvUnsafeArray<uint4, 4> _26766;
                    float3 _39664;
                    float3 _39665;
                    for (int _37920 = 0; _37920 < _4377._m0; _37932 = _39665, _37929 = _39664, _37920++)
                    {
                        _26766[0] = _4384._m1[0u];
                        _26766[1] = _4384._m1[1u];
                        _26766[2] = _4384._m1[2u];
                        _26766[3] = _4384._m1[3u];
                        if ((_26766[_37920 >> 7][(_37920 >> 5) & 3] & (1u << uint(_37920 & 31))) != 0u)
                        {
                            float3 _38469;
                            float3 _38470;
                            do
                            {
                                float3 _28119 = _4377._m1[_37920]._m0.xyz - _5205._m0;
                                float _28128 = fast::clamp(1.0 - (length(_28119) / _4377._m1[_37920]._m0.w), 0.0, 1.0);
                                if (_28128 <= 0.0)
                                {
                                    _38470 = _37932;
                                    _38469 = _37929;
                                    break;
                                }
                                float3 _28142 = fast::normalize(_387._m2 * float4(_28119, 0.0)).xyz;
                                bool _28153 = _1108._m13 != 0;
                                float _28157 = dot(_28142, _37916);
                                float _38285;
                                if ((((_1108._m7 & 112) != int(0u)) || ((_1108._m7 & 8) != int(0u))) || _28153)
                                {
                                    _38285 = abs(_28157);
                                }
                                else
                                {
                                    _38285 = fast::max(0.0, _28157);
                                }
                                if ((_28128 * _38285) <= 0.0)
                                {
                                    _38470 = _37932;
                                    _38469 = _37929;
                                    break;
                                }
                                float3 _28249 = (_4377._m1[_37920]._m1.xyz * _4377._m1[_37920]._m1.w) * _387._m13;
                                float3 _28262 = powr(fast::max(mix(float3(dot(_28249, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28249, float3(_387._m14)) * _28128, float3(0.0)), float3(2.2000000476837158203125));
                                float _38343;
                                do
                                {
                                    if (_4377._m1[_37920]._m2.x < 0.0)
                                    {
                                        _38343 = 1.0;
                                        break;
                                    }
                                    float2 _28325 = float2(int2(_3431.get_width(), _3431.get_height()));
                                    float2 _28332 = _4377._m1[_37920]._m2 / _28325;
                                    float3 _28342 = _5205._m0 - _4377._m1[_37920]._m0.xyz;
                                    float _28354 = ((_4377._m1[_37920]._m0.w * 3.0) * (length(_28342) / _4377._m1[_37920]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _28376 = (_5205._m0 + ((_5205._m1 * _28354) * (1.0 - fast::max(dot(_5205._m1, fast::normalize(-_28342)), 0.0)))) - _4377._m1[_37920]._m0.xyz;
                                    float _28382 = length(_28376) / _4377._m1[_37920]._m0.w;
                                    float3 _28513 = abs(_28376);
                                    float _28515 = _28513.x;
                                    float _28517 = _28513.y;
                                    bool _28518 = _28515 >= _28517;
                                    bool _28526;
                                    if (_28518)
                                    {
                                        _28526 = _28515 >= _28513.z;
                                    }
                                    else
                                    {
                                        _28526 = _28518;
                                    }
                                    int _38288;
                                    if (_28526)
                                    {
                                        _38288 = (_28376.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _28552 = _28517 >= _28515;
                                        bool _28560;
                                        if (_28552)
                                        {
                                            _28560 = _28517 >= _28513.z;
                                        }
                                        else
                                        {
                                            _28560 = _28552;
                                        }
                                        int _38290;
                                        if (_28560)
                                        {
                                            _38290 = (_28376.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38290 = (_28376.z > 0.0) ? 4 : 5;
                                        }
                                        _38288 = _38290;
                                    }
                                    float3 _38293;
                                    float3 _38298;
                                    if (_38288 == 0)
                                    {
                                        _38298 = float3(0.0, -1.0, 0.0);
                                        _38293 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _38294;
                                        float3 _38299;
                                        if (_38288 == 1)
                                        {
                                            _38299 = float3(0.0, -1.0, 0.0);
                                            _38294 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _38295;
                                            float3 _38300;
                                            if (_38288 == 2)
                                            {
                                                _38300 = float3(0.0, 0.0, 1.0);
                                                _38295 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28624 = _38288 == 3;
                                                float3 _38296;
                                                if (_28624)
                                                {
                                                    _38296 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _38296 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38288 == 4));
                                                }
                                                _38300 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28624));
                                                _38295 = _38296;
                                            }
                                            _38299 = _38300;
                                            _38294 = _38295;
                                        }
                                        _38298 = _38299;
                                        _38293 = _38294;
                                    }
                                    float2 _28394 = float2(0.5) / _28325;
                                    float2 _28397 = _28332 + _28394;
                                    float2 _28403 = (_28332 + float2(0.03125)) - _28394;
                                    float _28410 = _28128 * fast::clamp(1.0 - (_5462 * 0.00048828125), 0.0, 1.0);
                                    int _38303;
                                    if (_28410 > 0.300000011920928955078125)
                                    {
                                        _38303 = 1;
                                    }
                                    else
                                    {
                                        _38303 = (_28410 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _28423 = max(1, (_387._m18 / _38303));
                                    float _38305;
                                    _38305 = 0.0;
                                    float _28497;
                                    for (int _38304 = 0; _38304 < _28423; _38305 = _28497, _38304++)
                                    {
                                        float3 _28469 = _28376 + (((_38293 * ((_26430 * _3696[_38304].x) - (_26428 * _3696[_38304].y))) - (_38298 * ((_26428 * _3696[_38304].x) + (_26430 * _3696[_38304].y)))) * _28354);
                                        float3 _28641 = abs(_28469);
                                        float _28643 = _28641.x;
                                        float _28645 = _28641.y;
                                        bool _28646 = _28643 >= _28645;
                                        bool _28654;
                                        if (_28646)
                                        {
                                            _28654 = _28643 >= _28641.z;
                                        }
                                        else
                                        {
                                            _28654 = _28646;
                                        }
                                        float _38306;
                                        float _38311;
                                        float _38316;
                                        int _38321;
                                        if (_28654)
                                        {
                                            bool _28660 = _28469.x > 0.0;
                                            float _38307;
                                            if (_28660)
                                            {
                                                _38307 = -_28469.z;
                                            }
                                            else
                                            {
                                                _38307 = _28469.z;
                                            }
                                            _38321 = _28660 ? 0 : 1;
                                            _38316 = _28643;
                                            _38311 = -_28469.y;
                                            _38306 = _38307;
                                        }
                                        else
                                        {
                                            bool _28680 = _28645 >= _28643;
                                            bool _28688;
                                            if (_28680)
                                            {
                                                _28688 = _28645 >= _28641.z;
                                            }
                                            else
                                            {
                                                _28688 = _28680;
                                            }
                                            float _38308;
                                            float _38313;
                                            float _38318;
                                            int _38323;
                                            if (_28688)
                                            {
                                                bool _28694 = _28469.y > 0.0;
                                                float _38314;
                                                if (_28694)
                                                {
                                                    _38314 = _28469.z;
                                                }
                                                else
                                                {
                                                    _38314 = -_28469.z;
                                                }
                                                _38323 = _28694 ? 2 : 3;
                                                _38318 = _28645;
                                                _38313 = _38314;
                                                _38308 = _28469.x;
                                            }
                                            else
                                            {
                                                bool _28712 = _28469.z > 0.0;
                                                float _38310;
                                                if (_28712)
                                                {
                                                    _38310 = _28469.x;
                                                }
                                                else
                                                {
                                                    _38310 = -_28469.x;
                                                }
                                                _38323 = _28712 ? 4 : 5;
                                                _38318 = _28641.z;
                                                _38313 = -_28469.y;
                                                _38308 = _38310;
                                            }
                                            _38321 = _38323;
                                            _38316 = _38318;
                                            _38311 = _38313;
                                            _38306 = _38308;
                                        }
                                        float2 _28737 = (float2(_38306, _38311) / float2(2.0 * _38316)) + float2(0.5);
                                        _28737.y = 1.0 - _28737.y;
                                        float3 _28493 = float3(fast::clamp(_28332 + (_28737 * float2(0.03125)), _28397, _28403), _28382);
                                        float _38326;
                                        do
                                        {
                                            if (_38321 == 0)
                                            {
                                                _38326 = _3431.sample_compare(_3431Smplr, _28493.xy, _28382);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38321 == 1)
                                                {
                                                    _38326 = _3442.sample_compare(_3442Smplr, _28493.xy, _28382);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38321 == 2)
                                                    {
                                                        _38326 = _3453.sample_compare(_3453Smplr, _28493.xy, _28382);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38321 == 3)
                                                        {
                                                            _38326 = _3464.sample_compare(_3464Smplr, _28493.xy, _28382);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_38321 == 4)
                                                            {
                                                                _38326 = _3475.sample_compare(_3475Smplr, _28493.xy, _28382);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _38326 = _3482.sample_compare(_3482Smplr, _28493.xy, _28382);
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
                                        _28497 = _38305 + _38326;
                                    }
                                    _38343 = _38305 / float(_28423);
                                    break;
                                } while(false);
                                if (_38343 <= 0.0)
                                {
                                    _38470 = _37932;
                                    _38469 = _37929;
                                    break;
                                }
                                bool _28190 = !_28153;
                                bool _28196;
                                if (_28190)
                                {
                                    _28196 = _387._m19 != 0;
                                }
                                else
                                {
                                    _28196 = _28190;
                                }
                                float _38456;
                                if (_28196)
                                {
                                    float _38423;
                                    do
                                    {
                                        float3 _28831 = fast::normalize(float3(dot(_28142, _5205._m4), dot(_28142, _5205._m5), dot(_28142, _5205._m3)));
                                        float2 _28844 = ((_28831.xy / float2(fast::max(_28831.z, 0.100000001490116119384765625))) * _6050) * _6050;
                                        float _28850 = length(_28844) / exp2(_5467.y);
                                        float _28952 = fast::clamp((_28850 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28952 <= 0.0)
                                        {
                                            _38423 = 1.0;
                                            break;
                                        }
                                        float3 _28959 = float3(_37454, 1.0);
                                        float4 _28961 = _1084.sample(_1084Smplr, _28959.xy, uint(rint(_28959.z)), level(_5467.y));
                                        float _28962 = _28961.w;
                                        float _28863 = 1.0 - _28962;
                                        float _28866 = _28952 * _28863;
                                        float _28883 = fast::clamp(ceil(((_28850 * _28866) * 2.0) * _387._m21), 1.0, 16.0 * _387._m21);
                                        float3 _28900 = float3((_28844 * _28866) * (float2(1.0) / float2(int3(_1084.get_width(), _1084.get_height(), _1084.get_array_size()).xy)), _28863) / float3(_28883);
                                        float _38418;
                                        float3 _38421;
                                        _38421 = float3(_37454, _28962);
                                        _38418 = 0.0;
                                        int _38417 = 0;
                                        for (;;)
                                        {
                                            bool _28912 = _38417 < int(_28883);
                                            bool _28918;
                                            if (_28912)
                                            {
                                                _28918 = (_38418 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28918 = _28912;
                                            }
                                            if (_28918)
                                            {
                                                float3 _28922 = _38421 + _28900;
                                                float3 _28969 = float3(_28922.xy, 1.0);
                                                _38421 = _28922;
                                                _38418 = fast::max(_38418, _1084.sample(_1084Smplr, _28969.xy, uint(rint(_28969.z)), level(_5467.y)).w - _28922.z);
                                                _38417++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38423 = fast::clamp(1.0 - (_38418 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _28203 = _38343 * _38423;
                                    if (_28203 <= 0.0)
                                    {
                                        _38470 = _37932;
                                        _38469 = _37929;
                                        break;
                                    }
                                    _38456 = _28203;
                                }
                                else
                                {
                                    _38456 = _38343;
                                }
                                float _28991 = fast::max(0.0, _28157);
                                float3 _28996 = fast::normalize(_28142 + _5458);
                                float _29009 = fast::max(0.0, dot(_5458, _37916));
                                float _29011 = _37915.w + 2.0;
                                float _29012 = 2.0 / _29011;
                                float _29018 = 1.0 - _29012;
                                float _29071 = 1.0 - fast::clamp(fast::max(0.0, dot(_28996, _5458)), 0.0, 1.0);
                                float _29074 = _29071 * _29071;
                                _38470 = _37932 + ((_28262 * _38285) * _38456);
                                _38469 = _37929 + (((_28262 * _38456) * (_37101.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26542, fast::max(_26544, _26546)), 0.0, 1.0)) - _37101.xyz) * ((_29074 * _29074) * _29071)))) * ((((_29011 * 0.5) * powr(fast::max(0.0, dot(_28996, _37916)), _37915.w)) * (0.5 / fast::max((_29009 * sqrt(((_28991 * _28991) * _29018) + _29012)) + (_28991 * sqrt(((_29009 * _29009) * _29018) + _29012)), 9.9999997473787516355514526367188e-05))) * _28991));
                                break;
                            } while(false);
                            _39665 = _38470;
                            _39664 = _38469;
                        }
                        else
                        {
                            _39665 = _37932;
                            _39664 = _37929;
                        }
                    }
                    float3 _37983;
                    do
                    {
                        float4 _29190 = _1506.sample(_1506Smplr, _5205._m7);
                        float3 _29198 = ((_29190.xyz * 2.0) - float3(1.0)) * _387._m15;
                        float _29116 = length(_29198);
                        if (_29116 == 0.0)
                        {
                            _37983 = _37932;
                            break;
                        }
                        float _29142 = _29116 * ((dot(_5205._m3, fast::normalize(float3x3(_387._m2[0].xyz, _387._m2[1].xyz, _387._m2[2].xyz) * _29198)) < (-0.25)) ? 0.25 : 1.0);
                        if (_29142 == 0.0)
                        {
                            _37983 = _37932;
                            break;
                        }
                        float3 _29158 = (_5205._m0 * 0.0500000007450580596923828125) + float3(float(_387._m11) * 0.0005000000237487256526947021484375);
                        float3 _29213 = floor(_29158);
                        float3 _29216 = _29158 - _29213;
                        float3 _29224 = (_29216 * _29216) * (float3(3.0) - (_29216 * 2.0));
                        float3 _29298 = fract(_29213 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29307 = _29298 + float3(dot(_29298, _29298.yxz + float3(19.1900005340576171875)));
                        float _29309 = _29307.x;
                        float _29311 = _29307.y;
                        float _29314 = _29307.z;
                        float3 _29341 = fract((_29213 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29350 = _29341 + float3(dot(_29341, _29341.yxz + float3(19.1900005340576171875)));
                        float _29352 = _29350.x;
                        float _29354 = _29350.y;
                        float _29357 = _29350.z;
                        float _29238 = _29224.x;
                        float3 _29384 = fract((_29213 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29393 = _29384 + float3(dot(_29384, _29384.yxz + float3(19.1900005340576171875)));
                        float _29395 = _29393.x;
                        float _29397 = _29393.y;
                        float _29400 = _29393.z;
                        float3 _29427 = fract((_29213 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29436 = _29427 + float3(dot(_29427, _29427.yxz + float3(19.1900005340576171875)));
                        float _29438 = _29436.x;
                        float _29440 = _29436.y;
                        float _29443 = _29436.z;
                        float _29256 = _29224.z;
                        float3 _29470 = fract((_29213 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29479 = _29470 + float3(dot(_29470, _29470.yxz + float3(19.1900005340576171875)));
                        float _29481 = _29479.x;
                        float _29483 = _29479.y;
                        float _29486 = _29479.z;
                        float3 _29513 = fract((_29213 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29522 = _29513 + float3(dot(_29513, _29513.yxz + float3(19.1900005340576171875)));
                        float _29524 = _29522.x;
                        float _29526 = _29522.y;
                        float _29529 = _29522.z;
                        float3 _29556 = fract((_29213 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29565 = _29556 + float3(dot(_29556, _29556.yxz + float3(19.1900005340576171875)));
                        float _29567 = _29565.x;
                        float _29569 = _29565.y;
                        float _29572 = _29565.z;
                        float3 _29599 = fract((_29213 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29608 = _29599 + float3(dot(_29599, _29599.yxz + float3(19.1900005340576171875)));
                        float _29610 = _29608.x;
                        float _29612 = _29608.y;
                        float _29615 = _29608.z;
                        float _29293 = mix(mix(mix(dot(_29216, float3(-1.0) + (fract(float3((_29309 + _29311) * _29314, (_29309 + _29314) * _29311, (_29311 + _29314) * _29309)) * 2.0)), dot(_29216 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_29352 + _29354) * _29357, (_29352 + _29357) * _29354, (_29354 + _29357) * _29352)) * 2.0)), _29238), mix(dot(_29216 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29395 + _29397) * _29400, (_29395 + _29400) * _29397, (_29397 + _29400) * _29395)) * 2.0)), dot(_29216 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29438 + _29440) * _29443, (_29438 + _29443) * _29440, (_29440 + _29443) * _29438)) * 2.0)), _29238), _29256), mix(mix(dot(_29216 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29481 + _29483) * _29486, (_29481 + _29486) * _29483, (_29483 + _29486) * _29481)) * 2.0)), dot(_29216 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29524 + _29526) * _29529, (_29524 + _29529) * _29526, (_29526 + _29529) * _29524)) * 2.0)), _29238), mix(dot(_29216 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_29567 + _29569) * _29572, (_29567 + _29572) * _29569, (_29569 + _29572) * _29567)) * 2.0)), dot(_29216 - float3(1.0), float3(-1.0) + (fract(float3((_29610 + _29612) * _29615, (_29610 + _29615) * _29612, (_29612 + _29615) * _29610)) * 2.0)), _29238), _29256), _29224.y);
                        _37983 = _37932 + fast::max(float3(0.0), ((_26923 + _37932) * _29142) * fast::clamp(powr(1.019999980926513671875 - abs(_29293), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _29665 = (_1108._m7 & 112) != int(0u);
                    bool _29669 = (_1108._m7 & 8) != int(0u);
                    bool _29672 = _1108._m13 != 0;
                    float _29810 = 1.0 - fast::clamp(_26414 * 0.001953125, 0.0, 1.0);
                    float3 _37985;
                    float3 _37986;
                    _37986 = _37983;
                    _37985 = _37929;
                    float3 _39678;
                    float3 _39679;
                    float _39834;
                    float _38133;
                    for (int _37984 = 0; _37984 < _387._m27; _38133 = _39834, _37986 = _39679, _37985 = _39678, _37984++)
                    {
                        float3 _29694 = fast::normalize(_387._m2 * float4(_387._m29[_37984]._m0.xyz, 0.0)).xyz;
                        float _29698 = dot(_29694, _37916);
                        float _38101;
                        if ((_29665 || _29669) || _29672)
                        {
                            _38101 = abs(_29698);
                        }
                        else
                        {
                            _38101 = fast::max(0.0, _29698);
                        }
                        if (_38101 <= 0.0)
                        {
                            _39834 = _38133;
                            _39679 = _37986;
                            _39678 = _37985;
                            continue;
                        }
                        float _38177;
                        if (_387._m29[_37984]._m5 > 0.0)
                        {
                            float _29854 = mix(1.0, _2875.sample(_2875Smplr, (((_5205._m0.xy + (_387._m41.xy * (_387._m41.z - _5205._m0.z))) - _387._m40.xy) * _387._m40.zw), level(0.0)).x, _387._m29[_37984]._m5 * fast::clamp(1.0 - ((_5205._m0.z - _387._m41.z) * _387._m41.w), 0.0, 1.0));
                            if (_29854 <= 0.0)
                            {
                                _39834 = _38133;
                                _39679 = _37986;
                                _39678 = _37985;
                                continue;
                            }
                            _38177 = _29854;
                        }
                        else
                        {
                            _38177 = 1.0;
                        }
                        float _38128;
                        do
                        {
                            if (_387._m29[_37984]._m3 == 0)
                            {
                                _38128 = 1.0;
                                break;
                            }
                            float2 _29906 = float2(1.0) / float2(int3(_2991.get_width(), _2991.get_height(), _2991.get_array_size()).xy);
                            bool _38120;
                            float _38129;
                            int _38104 = 0;
                            for (;;)
                            {
                                if (_38104 < _387._m29[_37984]._m3)
                                {
                                    int _29989 = _38104 / 4;
                                    int _29991 = spvSMod(_38104, 4);
                                    float4 _30007 = _387._m29[_37984]._m7[_38104] * float4(_5205._m0 + (_26868 * _387._m29[_37984]._m2[_29989][_29991]), 1.0);
                                    float _30010 = _30007.x * 0.5;
                                    float _30011 = _30010 + 0.5;
                                    float _30014 = _30007.y * 0.5;
                                    float _30015 = 0.5 - _30014;
                                    float _30017 = _30007.z;
                                    float3 _30018 = float3(_30011, _30015, _30017);
                                    float _30034 = _29906.x * 2.0;
                                    float _30035 = fast::min(fast::min(_30011, _30015), fast::min(0.5 - _30010, _30014 + 0.5)) - _30034;
                                    if ((isunordered(_30035, 0.0) || _30035 < 0.0))
                                    {
                                        _38104++;
                                        continue;
                                    }
                                    float _30083 = float(_387._m29[_37984]._m4 + _38104);
                                    int _38105;
                                    float _38106;
                                    _38106 = 0.0;
                                    _38105 = -1;
                                    float _38127;
                                    for (; _38105 <= 1; _38106 = _38127, _38105++)
                                    {
                                        _38127 = _38106;
                                        for (int _38125 = -1; _38125 <= 1; )
                                        {
                                            float4 _30110 = float4(_30018.xy + (float2(float(_38105), float(_38125)) * _29906), _30083, _30017);
                                            _38127 += _2991.sample_compare(_2991Smplr, _30110.xy, uint(rint(_30110.z)), _30017);
                                            _38125++;
                                            continue;
                                        }
                                    }
                                    float _30124 = _38106 * 0.111111111938953399658203125;
                                    int _30055 = _38104 + 1;
                                    bool _30061 = _387._m29[_37984]._m6 > 0.0;
                                    float _38107;
                                    if ((_30055 == _387._m29[_37984]._m3) && _30061)
                                    {
                                        _38107 = mix(1.0, _30124, fast::clamp(_30035 / _387._m29[_37984]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _38107 = _30124;
                                    }
                                    float _29931 = _30035 * 10.0;
                                    bool _29933 = _29931 < 1.0;
                                    bool _29940;
                                    if (_29933)
                                    {
                                        _29940 = _30055 < _387._m29[_37984]._m3;
                                    }
                                    else
                                    {
                                        _29940 = _29933;
                                    }
                                    float _38117;
                                    if (_29940)
                                    {
                                        float4 _30149 = _387._m29[_37984]._m7[_30055] * float4(_5205._m0 + (_26868 * _387._m29[_37984]._m2[_30055 / 4][spvSMod(_30055, 4)]), 1.0);
                                        float _30152 = _30149.x * 0.5;
                                        float _30153 = _30152 + 0.5;
                                        float _30156 = _30149.y * 0.5;
                                        float _30157 = 0.5 - _30156;
                                        float _30159 = _30149.z;
                                        float3 _30160 = float3(_30153, _30157, _30159);
                                        float _30177 = fast::min(fast::min(_30153, _30157), fast::min(0.5 - _30152, _30156 + 0.5)) - _30034;
                                        float _38118;
                                        if (_30177 >= 0.0)
                                        {
                                            float _30225 = float(_387._m29[_37984]._m4 + _30055);
                                            int _38112;
                                            float _38113;
                                            _38113 = 0.0;
                                            _38112 = -1;
                                            float _38124;
                                            for (; _38112 <= 1; _38113 = _38124, _38112++)
                                            {
                                                _38124 = _38113;
                                                for (int _38122 = -1; _38122 <= 1; )
                                                {
                                                    float4 _30252 = float4(_30160.xy + (float2(float(_38112), float(_38122)) * _29906), _30225, _30159);
                                                    _38124 += _2991.sample_compare(_2991Smplr, _30252.xy, uint(rint(_30252.z)), _30159);
                                                    _38122++;
                                                    continue;
                                                }
                                            }
                                            float _30266 = _38113 * 0.111111111938953399658203125;
                                            float _38114;
                                            if (((_38104 + 2) == _387._m29[_37984]._m3) && _30061)
                                            {
                                                _38114 = mix(1.0, _30266, fast::clamp(_30177 / _387._m29[_37984]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _38114 = _30266;
                                            }
                                            _38118 = mix(_38114, _38107, _29931);
                                        }
                                        else
                                        {
                                            float _38119;
                                            if (_30061)
                                            {
                                                _38119 = mix(1.0, _38107, _29931);
                                            }
                                            else
                                            {
                                                _38119 = _38107;
                                            }
                                            _38118 = _38119;
                                        }
                                        _38117 = _38118;
                                    }
                                    else
                                    {
                                        _38117 = _38107;
                                    }
                                    _38129 = _38117;
                                    _38120 = true;
                                    break;
                                }
                                else
                                {
                                    _38129 = _38133;
                                    _38120 = false;
                                    break;
                                }
                            }
                            if (_38120)
                            {
                                _38128 = _38129;
                                break;
                            }
                            _38128 = 1.0;
                            break;
                        } while(false);
                        float _29740 = _38177 * _38128;
                        if (_29740 <= 0.0)
                        {
                            _39834 = _38128;
                            _39679 = _37986;
                            _39678 = _37985;
                            continue;
                        }
                        bool _29746 = !_29672;
                        bool _29752;
                        if (_29746)
                        {
                            _29752 = _387._m19 != 0;
                        }
                        else
                        {
                            _29752 = _29746;
                        }
                        bool _29758;
                        if (_29752)
                        {
                            _29758 = _6050 != 0.0;
                        }
                        else
                        {
                            _29758 = _29752;
                        }
                        float _38275;
                        if (_29758 && (_29810 > 0.0))
                        {
                            float _38230;
                            do
                            {
                                float3 _30304 = fast::normalize(float3(dot(_29694, _5205._m4), dot(_29694, _5205._m5), dot(_29694, _5205._m3)));
                                float2 _30317 = ((_30304.xy / float2(fast::max(_30304.z, 0.100000001490116119384765625))) * _6050) * _6050;
                                float _30323 = length(_30317) / exp2(_5467.y);
                                float _30425 = fast::clamp((_30323 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_30425 <= 0.0)
                                {
                                    _38230 = 1.0;
                                    break;
                                }
                                float3 _30432 = float3(_37454, 1.0);
                                float4 _30434 = _1084.sample(_1084Smplr, _30432.xy, uint(rint(_30432.z)), level(_5467.y));
                                float _30435 = _30434.w;
                                float _30336 = 1.0 - _30435;
                                float _30339 = _30425 * _30336;
                                float _30356 = fast::clamp(ceil(((_30323 * _30339) * 2.0) * _387._m21), 1.0, 16.0 * _387._m21);
                                float3 _30373 = float3((_30317 * _30339) * (float2(1.0) / float2(int3(_1084.get_width(), _1084.get_height(), _1084.get_array_size()).xy)), _30336) / float3(_30356);
                                float _38225;
                                float3 _38228;
                                _38228 = float3(_37454, _30435);
                                _38225 = 0.0;
                                int _38224 = 0;
                                for (;;)
                                {
                                    bool _30385 = _38224 < int(_30356);
                                    bool _30391;
                                    if (_30385)
                                    {
                                        _30391 = (_38225 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _30391 = _30385;
                                    }
                                    if (_30391)
                                    {
                                        float3 _30395 = _38228 + _30373;
                                        float3 _30442 = float3(_30395.xy, 1.0);
                                        _38228 = _30395;
                                        _38225 = fast::max(_38225, _1084.sample(_1084Smplr, _30442.xy, uint(rint(_30442.z)), level(_5467.y)).w - _30395.z);
                                        _38224++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _38230 = fast::clamp(1.0 - (_38225 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29770 = _29740 * mix(1.0, _38230, _29810);
                            if (_29770 <= 0.0)
                            {
                                _39834 = _38128;
                                _39679 = _37986;
                                _39678 = _37985;
                                continue;
                            }
                            _38275 = _29770;
                        }
                        else
                        {
                            _38275 = _29740;
                        }
                        float3 _30465 = (_387._m29[_37984]._m1.xyz * _387._m29[_37984]._m1.w) * _387._m13;
                        float3 _30478 = powr(fast::max(mix(float3(dot(_30465, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30465, float3(_387._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _30497 = fast::max(0.0, _29698);
                        float3 _30502 = fast::normalize(_29694 + _5458);
                        float _30515 = fast::max(0.0, dot(_5458, _37916));
                        float _30517 = _37915.w + 2.0;
                        float _30518 = 2.0 / _30517;
                        float _30524 = 1.0 - _30518;
                        float _30577 = 1.0 - fast::clamp(fast::max(0.0, dot(_30502, _5458)), 0.0, 1.0);
                        float _30580 = _30577 * _30577;
                        _39834 = _38128;
                        _39679 = _37986 + ((_30478 * _38101) * _38275);
                        _39678 = _37985 + (((_30478 * _38275) * (_37101.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26542, fast::max(_26544, _26546)), 0.0, 1.0)) - _37101.xyz) * ((_30580 * _30580) * _30577)))) * ((((_30517 * 0.5) * powr(fast::max(0.0, dot(_30502, _37916)), _37915.w)) * (0.5 / fast::max((_30515 * sqrt(((_30497 * _30497) * _30524) + _30518)) + (_30497 * sqrt(((_30515 * _30515) * _30524) + _30518)), 9.9999997473787516355514526367188e-05))) * _30497));
                    }
                    _37993 = _37985;
                    _37988 = _37986;
                    _37987 = _26923;
                }
                else
                {
                    _37993 = float3(0.0);
                    _37988 = float3(0.0);
                    _37987 = float3(0.0);
                }
                float3 _38002;
                float3 _38003;
                float3 _38004;
                if (_26416 > 0.0)
                {
                    float3 _26454 = float3(_26416);
                    bool _30628;
                    if (_5397)
                    {
                        _30628 = (_1108._m7 & 120) == 0;
                    }
                    else
                    {
                        _30628 = _5397;
                    }
                    float3 _30631 = fast::normalize(_5205._m1);
                    float3 _37990;
                    _37990 = float3(0.0);
                    float3 _39680;
                    for (int _37989 = 0; _37989 < _387._m27; _37990 = _39680, _37989++)
                    {
                        float _30644 = dot(_387._m29[_37989]._m0.xyz, _30631);
                        float _38079;
                        if (_30628)
                        {
                            _38079 = fast::max(0.0, _30644);
                        }
                        else
                        {
                            _38079 = abs(_30644);
                        }
                        if (_38079 <= 0.0)
                        {
                            _39680 = _37990;
                            continue;
                        }
                        float _38081;
                        if (_387._m29[_37989]._m5 > 0.0)
                        {
                            _38081 = mix(1.0, _2875.sample(_2875Smplr, (((_5205._m0.xy + (_387._m41.xy * (_387._m41.z - _5205._m0.z))) - _387._m40.xy) * _387._m40.zw), level(0.0)).x, _387._m29[_37989]._m5 * fast::clamp(1.0 - ((_5205._m0.z - _387._m41.z) * _387._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _38081 = 1.0;
                        }
                        float _38094;
                        if (_38081 > 0.0)
                        {
                            float _38084;
                            do
                            {
                                int _30760 = _387._m29[_37989]._m3 - 1;
                                if (_30760 < 0)
                                {
                                    _38084 = 1.0;
                                    break;
                                }
                                float4 _30841 = _387._m29[_37989]._m7[_30760] * float4(_5205._m0 + (_30631 * _387._m29[_37989]._m2[_30760 / 4][spvSMod(_30760, 4)]), 1.0);
                                float _30844 = _30841.x * 0.5;
                                float _30845 = _30844 + 0.5;
                                float _30848 = _30841.y * 0.5;
                                float _30849 = 0.5 - _30848;
                                float _30851 = _30841.z;
                                float _30869 = fast::min(fast::min(_30845, _30849), fast::min(0.5 - _30844, _30848 + 0.5)) - ((float2(1.0) / float2(int3(_2991.get_width(), _2991.get_height(), _2991.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30869, 0.0) || _30869 < 0.0))
                                {
                                    _38084 = 1.0;
                                    break;
                                }
                                float4 _30796 = float4(_30845, _30849, float(_387._m29[_37989]._m4 + _30760), _30851);
                                float _30798 = _2991.sample_compare(_2991Smplr, _30796.xy, uint(rint(_30796.z)), _30851);
                                float _38083;
                                if (_387._m29[_37989]._m6 > 0.0)
                                {
                                    _38083 = mix(1.0, _30798, fast::clamp(_30869 / _387._m29[_37989]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38083 = _30798;
                                }
                                _38084 = _38083;
                                break;
                            } while(false);
                            _38094 = _38081 * _38084;
                        }
                        else
                        {
                            _38094 = _38081;
                        }
                        float3 _30891 = (_387._m29[_37989]._m1.xyz * _387._m29[_37989]._m1.w) * _387._m13;
                        _39680 = _37990 + ((powr(fast::max(mix(float3(dot(_30891, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30891, float3(_387._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38079) * _38094);
                    }
                    _38004 = mix(_37987, _5205._m9, _26454);
                    _38003 = mix(_37988, _5205._m10 + _37990, _26454);
                    _38002 = _37993 * (1.0 - _26416);
                }
                else
                {
                    _38004 = _37987;
                    _38003 = _37988;
                    _38002 = _37993;
                }
                float4 _5862 = out.m_5237;
                float3 _30925 = powr(fast::max((powr(fast::max(_5862.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _38004 + _38003, float3(_1108._m18))) + (_38002 * _1108._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5237.x = _30925.x;
                out.m_5237.y = _30925.y;
                out.m_5237.z = _30925.z;
            }
            if ((_1108._m13 & 262144) == 262144)
            {
                float4 _5887 = out.m_5237;
                float3 _5889 = _5887.xyz + (_37491.xyz * _1108._m19);
                out.m_5237.x = _5889.x;
                out.m_5237.y = _5889.y;
                out.m_5237.z = _5889.z;
            }
            float4 _5897 = out.m_5237;
            float4 _38077;
            do
            {
                float _31053 = _387._m6.w * _387._m34;
                float3 _31127 = transpose(float3x3(_387._m2[0].xyz, _387._m2[1].xyz, _387._m2[2].xyz)) * _387._m2[3].xyz;
                float3 _31128 = -_31127;
                float _31080 = _31128.z;
                float _31084 = fast::min(_31080, _5205._m0.z);
                float _31088 = fast::max(_31080, _5205._m0.z);
                float _31091 = _31088 - _31084;
                float _38054;
                if (_31091 > 1.0)
                {
                    _38054 = ((fast::min(_31088, _387._m35) - fast::min(_31084, _387._m35)) + (_387._m37 * (exp((-fast::max(fast::max(_31084, _387._m35) - _387._m35, 0.0)) / _387._m37) - exp((-fast::max(fast::max(_31088, _387._m35) - _387._m35, 0.0)) / _387._m37)))) / _31091;
                }
                else
                {
                    _38054 = exp((-fast::max((0.5 * (_31084 + _31088)) - _387._m35, 0.0)) / _387._m37);
                }
                float _31067 = _31053 * smoothstep(_387._m7.x, fast::max(_387._m7.y, _387._m7.x + 1.0), _5462 * mix(_38054, 1.0, _387._m36));
                float _38059;
                do
                {
                    if (_387._m6.w <= 0.0)
                    {
                        _38059 = 0.0;
                        break;
                    }
                    float _38055;
                    do
                    {
                        if (_387._m28.y <= 0.0)
                        {
                            _38055 = 0.0;
                            break;
                        }
                        _38055 = smoothstep(_387._m28.x, fast::max(_387._m28.y, _387._m28.x + 1.0), distance(_31128, _5205._m0));
                        break;
                    } while(false);
                    float _38058;
                    do
                    {
                        if (_387._m7.w <= 0.0)
                        {
                            _38058 = 0.0;
                            break;
                        }
                        float _38057;
                        _38057 = 0.0;
                        for (int _38056 = 0; _38056 < 16; )
                        {
                            float2 _31295 = mix(_31128.xy, _5205._m0.xy, float2((float(_38056) + 0.5) * 0.0625));
                            float2 _31306 = fast::min(_31295 - _387._m8.xy, _387._m8.zw - _31295);
                            _38057 += (1.0 - smoothstep(0.0, _387._m7.w, fast::min(_31306.x, _31306.y)));
                            _38056++;
                            continue;
                        }
                        _38058 = 1.0 - exp(-(((_38057 * 0.375) * distance(_31128.xy, _5205._m0.xy)) / _387._m7.w));
                        break;
                    } while(false);
                    _38059 = _387._m6.w * fast::max(_38055, _38058);
                    break;
                } while(false);
                float _38066;
                if ((_1108._m13 & 16777216) == 16777216)
                {
                    _38066 = 1.0 - smoothstep(_1108._m23, _1108._m24, _5462);
                }
                else
                {
                    _38066 = 1.0;
                }
                if ((_1108._m13 & 67108864) == 67108864)
                {
                    float3 _30967 = mix(_5897.xyz, _387._m6.xyz, float3(_31067));
                    float4 _37352;
                    _37352.x = _30967.x;
                    _37352.y = _30967.y;
                    _37352.z = _30967.z;
                    float3 _31346 = fast::normalize(_5205._m0 + _31127);
                    float4 _31380 = _979.sample(_979Smplr, float3(-_31346.x, _31346.yz));
                    float _31403 = fast::max(dot(_31346, _387._m31.xyz), 0.0);
                    float _31407 = 1.0 - abs(_31346.z);
                    float _38072;
                    do
                    {
                        if (_387._m7.z <= 0.0)
                        {
                            _38072 = 0.0;
                            break;
                        }
                        float3 _31462 = fast::normalize(_31346);
                        float _31464 = _31462.z;
                        float _38071;
                        if (_31464 > 0.0)
                        {
                            _38071 = fast::clamp((fast::max(_387._m35 - _31080, 0.0) + (_387._m37 * exp((-fast::max(fast::max(_31080, _387._m35) - _387._m35, 0.0)) / _387._m37))) / (_31464 * _387._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38071 = 1.0;
                        }
                        _38072 = (_31053 * (1.0 - smoothstep(0.0, _387._m7.z, _31464))) * mix(_38071, 1.0, _387._m36);
                        break;
                    } while(false);
                    _38077 = float4(mix(_37352.xyz, mix((_31380.xyz * _387._m30.xyz) + (_387._m33.xyz * ((((((_31403 * _31403) * _31403) * _31403) * _31407) * _31407) + (0.5 * powr(_31403, 64.0)))), _387._m6.xyz, float3(fast::max(_38072, _387._m6.w * _387._m30.w))), float3(_38059)), _5897.w * _38066);
                    break;
                }
                float4 _38078;
                if (_1108._m25 < 0.0)
                {
                    float3 _31004 = mix(_5897.xyz, _387._m6.xyz, float3(_31067));
                    float4 _37374 = _5897;
                    _37374.x = _31004.x;
                    _37374.y = _31004.y;
                    _37374.z = _31004.z;
                    float3 _31547 = fast::normalize(_5205._m0 + _31127);
                    float4 _31581 = _979.sample(_979Smplr, float3(-_31547.x, _31547.yz));
                    float _31604 = fast::max(dot(_31547, _387._m31.xyz), 0.0);
                    float _31608 = 1.0 - abs(_31547.z);
                    float _38068;
                    do
                    {
                        if (_387._m7.z <= 0.0)
                        {
                            _38068 = 0.0;
                            break;
                        }
                        float3 _31663 = fast::normalize(_31547);
                        float _31665 = _31663.z;
                        float _38067;
                        if (_31665 > 0.0)
                        {
                            _38067 = fast::clamp((fast::max(_387._m35 - _31080, 0.0) + (_387._m37 * exp((-fast::max(fast::max(_31080, _387._m35) - _387._m35, 0.0)) / _387._m37))) / (_31665 * _387._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38067 = 1.0;
                        }
                        _38068 = (_31053 * (1.0 - smoothstep(0.0, _387._m7.z, _31665))) * mix(_38067, 1.0, _387._m36);
                        break;
                    } while(false);
                    float3 _31017 = mix(_37374.xyz, mix((_31581.xyz * _387._m30.xyz) + (_387._m33.xyz * ((((((_31604 * _31604) * _31604) * _31604) * _31608) * _31608) + (0.5 * powr(_31604, 64.0)))), _387._m6.xyz, float3(fast::max(_38068, _387._m6.w * _387._m30.w))), float3(_38059));
                    float4 _37387 = _37374;
                    _37387.x = _31017.x;
                    _37387.y = _31017.y;
                    _37387.z = _31017.z;
                    _38078 = _37387;
                }
                else
                {
                    _38078 = mix(float4(_1108._m25, _1108._m25, _1108._m25, _1108._m26), _5897, float4(((1.0 - _31067) * (1.0 - _38059)) * _38066));
                }
                _38077 = _38078;
                break;
            } while(false);
            out.m_5237 = _38077;
        }
        if (_387._m26 == 1)
        {
            float3 _39039;
            do
            {
                int3 _31792 = clamp(int3(floor(((_5205._m0 - _387._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_387._m5._m3.xyz) - int3(1));
                int _31819 = (((((_31792.z * int(_387._m5._m3.y)) + _31792.y) * int(_387._m5._m3.x)) + _31792.x) * 2) + 1;
                if (_1432._m0[_31819] < 3)
                {
                    _39039 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1432._m0[_31819] < 6)
                    {
                        _39039 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1432._m0[_31819] < 9)
                        {
                            _39039 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _39039 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5237.x = _39039.x;
            out.m_5237.y = _39039.y;
            out.m_5237.z = _39039.z;
        }
        break;
    } while(false);
    return out;
}

