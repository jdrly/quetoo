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

// Returns the determinant of a 2x2 matrix.
static inline __attribute__((always_inline))
float spvDet2x2(float a1, float a2, float b1, float b2)
{
    return a1 * b2 - b1 * a2;
}

// Returns the determinant of a 3x3 matrix.
static inline __attribute__((always_inline))
float spvDet3x3(float a1, float a2, float a3, float b1, float b2, float b3, float c1, float c2, float c3)
{
    return a1 * spvDet2x2(b2, b3, c2, c3) - b1 * spvDet2x2(a2, a3, c2, c3) + c1 * spvDet2x2(a2, a3, b2, b3);
}

// Returns the inverse of a matrix, by using the algorithm of calculating the classical
// adjoint and dividing by the determinant. The contents of the matrix are changed.
static inline __attribute__((always_inline))
float4x4 spvInverse4x4(float4x4 m)
{
    float4x4 adj;	// The adjoint matrix (inverse after dividing by determinant)

    // Create the transpose of the cofactors, as the classical adjoint of the matrix.
    adj[0][0] =  spvDet3x3(m[1][1], m[1][2], m[1][3], m[2][1], m[2][2], m[2][3], m[3][1], m[3][2], m[3][3]);
    adj[0][1] = -spvDet3x3(m[0][1], m[0][2], m[0][3], m[2][1], m[2][2], m[2][3], m[3][1], m[3][2], m[3][3]);
    adj[0][2] =  spvDet3x3(m[0][1], m[0][2], m[0][3], m[1][1], m[1][2], m[1][3], m[3][1], m[3][2], m[3][3]);
    adj[0][3] = -spvDet3x3(m[0][1], m[0][2], m[0][3], m[1][1], m[1][2], m[1][3], m[2][1], m[2][2], m[2][3]);

    adj[1][0] = -spvDet3x3(m[1][0], m[1][2], m[1][3], m[2][0], m[2][2], m[2][3], m[3][0], m[3][2], m[3][3]);
    adj[1][1] =  spvDet3x3(m[0][0], m[0][2], m[0][3], m[2][0], m[2][2], m[2][3], m[3][0], m[3][2], m[3][3]);
    adj[1][2] = -spvDet3x3(m[0][0], m[0][2], m[0][3], m[1][0], m[1][2], m[1][3], m[3][0], m[3][2], m[3][3]);
    adj[1][3] =  spvDet3x3(m[0][0], m[0][2], m[0][3], m[1][0], m[1][2], m[1][3], m[2][0], m[2][2], m[2][3]);

    adj[2][0] =  spvDet3x3(m[1][0], m[1][1], m[1][3], m[2][0], m[2][1], m[2][3], m[3][0], m[3][1], m[3][3]);
    adj[2][1] = -spvDet3x3(m[0][0], m[0][1], m[0][3], m[2][0], m[2][1], m[2][3], m[3][0], m[3][1], m[3][3]);
    adj[2][2] =  spvDet3x3(m[0][0], m[0][1], m[0][3], m[1][0], m[1][1], m[1][3], m[3][0], m[3][1], m[3][3]);
    adj[2][3] = -spvDet3x3(m[0][0], m[0][1], m[0][3], m[1][0], m[1][1], m[1][3], m[2][0], m[2][1], m[2][3]);

    adj[3][0] = -spvDet3x3(m[1][0], m[1][1], m[1][2], m[2][0], m[2][1], m[2][2], m[3][0], m[3][1], m[3][2]);
    adj[3][1] =  spvDet3x3(m[0][0], m[0][1], m[0][2], m[2][0], m[2][1], m[2][2], m[3][0], m[3][1], m[3][2]);
    adj[3][2] = -spvDet3x3(m[0][0], m[0][1], m[0][2], m[1][0], m[1][1], m[1][2], m[3][0], m[3][1], m[3][2]);
    adj[3][3] =  spvDet3x3(m[0][0], m[0][1], m[0][2], m[1][0], m[1][1], m[1][2], m[2][0], m[2][1], m[2][2]);

    // Calculate the determinant as a combination of the cofactors of the first row.
    float det = (adj[0][0] * m[0][0]) + (adj[0][1] * m[1][0]) + (adj[0][2] * m[2][0]) + (adj[0][3] * m[3][0]);

    // Divide the classical adjoint matrix by the determinant.
    // If determinant is zero, matrix is not invertable, so leave it unchanged.
    return (det != 0.0f) ? (adj * (1.0f / det)) : m;
}

struct _29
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

struct _160
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _165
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

struct _167
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _160 _m5;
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
    _165 _m29[2];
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

struct _210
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

struct _652
{
    int _m0[1];
};

struct _669
{
    int _m0[1];
};

struct _1500
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _1502
{
    int _m0;
    _1500 _m1[1];
};

struct _1533
{
    int _m0;
    _1500 _m1[1];
};

struct _1540
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _1542
{
    float4x4 _m0;
    float _m1;
    float _m2;
    float _m3;
    float _m4;
    float4 _m5;
    uint4 _m6[4];
    float4 _m7;
    float4 _m8;
    float4 _m9;
    _1540 _m10[4];
    float4 _m11;
};

constant spvUnsafeArray<float, 8> _578 = spvUnsafeArray<float, 8>({ 0.125, 0.25, 0.375, 0.5, 0.625, 0.75, 0.875, 1.0 });

struct main0_out
{
    float3 m_1813_m0 [[user(locn0)]];
    float3 m_1813_m1 [[user(locn1)]];
    float3 m_1813_m2 [[user(locn2)]];
    float3 m_1813_m3 [[user(locn3)]];
    float3 m_1813_m4 [[user(locn4)]];
    float3 m_1813_m5 [[user(locn5)]];
    float2 m_1813_m6 [[user(locn6)]];
    float3 m_1813_m7 [[user(locn7)]];
    float4 m_1813_m8 [[user(locn8)]];
    float3 m_1813_m9 [[user(locn9)]];
    float3 m_1813_m10 [[user(locn10)]];
    float m_1813_m11 [[user(locn11)]];
    float m_1587 [[user(locn12)]];
    float m_1872 [[user(locn13)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_1628 [[attribute(0)]];
    float3 m_1641 [[attribute(1)]];
    float3 m_1654 [[attribute(2)]];
    float3 m_1667 [[attribute(3)]];
    float2 m_1868 [[attribute(4)]];
    float3 m_1630 [[attribute(5)]];
    float3 m_1643 [[attribute(6)]];
    float3 m_1656 [[attribute(7)]];
    float3 m_1669 [[attribute(8)]];
    float4 m_839 [[attribute(9)]];
    float3 m_837 [[attribute(10)]];
    float4 m_1887 [[attribute(11)]];
    float m_1873 [[attribute(12)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _167& _169 [[buffer(0)]], constant _1542& _1544 [[buffer(1)]], constant _210& _212 [[buffer(2)]], const device _1502& _1504 [[buffer(3)]], const device _1533& _1535 [[buffer(4)]], const device _652& _654 [[buffer(5)]], const device _669& _671 [[buffer(6)]], texture3d<float> _681 [[texture(0)]], texture3d<float> _695 [[texture(1)]], texturecube<float> _1384 [[texture(2)]], sampler _681Smplr [[sampler(0)]], sampler _695Smplr [[sampler(1)]], sampler _1384Smplr [[sampler(2)]])
{
    main0_out out = {};
    _29 _1813 = {};
    do
    {
        float _3777;
        do
        {
            if (_1544._m11.x > 0.0)
            {
                float _1968 = distance(in.m_839.xyz, -(transpose(float3x3(_169._m2[0].xyz, _169._m2[1].xyz, _169._m2[2].xyz)) * _169._m2[3].xyz));
                if (_1968 < _1544._m11.x)
                {
                    _3777 = fast::clamp((_1968 - (_1544._m11.x - _1544._m11.y)) / _1544._m11.y, 0.0, 1.0) - 1.0;
                    break;
                }
            }
            float _3776;
            do
            {
                if (_1544._m7.x <= 0.0)
                {
                    _3776 = 0.0;
                    break;
                }
                _3776 = fast::clamp((distance(in.m_839.xyz, -(transpose(float3x3(_169._m2[0].xyz, _169._m2[1].xyz, _169._m2[2].xyz)) * _169._m2[3].xyz)) - (_1544._m7.x - _1544._m7.y)) / _1544._m7.y, 0.0, 1.0);
                break;
            } while(false);
            _3777 = _3776;
            break;
        } while(false);
        out.m_1587 = _3777;
        bool _1599 = out.m_1587 >= 1.0;
        bool _1606;
        if (!_1599)
        {
            _1606 = out.m_1587 <= (-1.0);
        }
        else
        {
            _1606 = _1599;
        }
        if (_1606)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _2074 = in.m_837 * 0.01745329238474369049072265625;
        float _2076 = _2074.x;
        float _2077 = sin(_2076);
        float _2080 = cos(_2076);
        float _2082 = _2074.y;
        float _2083 = sin(_2082);
        float _2086 = cos(_2082);
        float _2088 = _2074.z;
        float _2089 = sin(_2088);
        float _2092 = cos(_2088);
        float _2095 = _2080 * _2086;
        float _2097 = _2095 * in.m_839.w;
        float _2100 = _2080 * _2083;
        float _2102 = _2100 * in.m_839.w;
        float _2104 = -_2077;
        float _2106 = _2104 * in.m_839.w;
        float _2110 = _2089 * _2077;
        float _2112 = _2110 * _2086;
        float _2115 = _2092 * _2083;
        float _2116 = _2112 - _2115;
        float _2118 = _2116 * in.m_839.w;
        float _2123 = _2110 * _2083;
        float _2126 = _2092 * _2086;
        float _2127 = _2123 + _2126;
        float _2129 = _2127 * in.m_839.w;
        float _2132 = _2089 * _2080;
        float _2134 = _2132 * in.m_839.w;
        float _2138 = _2092 * _2077;
        float _2140 = _2138 * _2086;
        float _2143 = _2089 * _2083;
        float _2144 = _2140 + _2143;
        float _2146 = _2144 * in.m_839.w;
        float _2151 = _2138 * _2083;
        float _2154 = _2089 * _2086;
        float _2155 = _2151 - _2154;
        float _2157 = _2155 * in.m_839.w;
        float _2160 = _2092 * _2080;
        float _2162 = _2160 * in.m_839.w;
        float4 _2185 = float4(_2097, _2102, _2106, 0.0);
        float4 _2186 = float4(_2118, _2129, _2134, 0.0);
        float4 _2187 = float4(_2146, _2157, _2162, 0.0);
        float4 _2188 = float4(in.m_839.xyz, 1.0);
        float4x4 _2189 = float4x4(_2185, _2186, _2187, _2188);
        float4x4 _1621 = _2189 * _1544._m0;
        float4x4 _1626 = _169._m2 * _1621;
        float3 _1634 = float3(_1544._m1);
        float4 _1639 = float4(mix(in.m_1628, in.m_1630, _1634), 1.0);
        float3 _1648 = mix(in.m_1641, in.m_1643, _1634);
        float _1649 = _1648.x;
        float4 _1652 = float4(_1649, _1648.yz, 0.0);
        float3 _1661 = mix(in.m_1654, in.m_1656, _1634);
        float _1662 = _1661.x;
        float4 _1665 = float4(_1662, _1661.yz, 0.0);
        float3 _1674 = mix(in.m_1667, in.m_1669, _1634);
        float _1675 = _1674.x;
        float4 _1678 = float4(_1675, _1674.yz, 0.0);
        float3 _1681 = _1639.xyz;
        float3 _3778;
        if ((_212._m13 & 1048576) == 1048576)
        {
            _3778 = _1681 + (_1652.xyz * _212._m21);
        }
        else
        {
            _3778 = _1681;
        }
        _1639.x = _3778.x;
        _1639.y = _3778.y;
        _1639.z = _3778.z;
        _1652.x = _1649;
        _1652.y = _1648.y;
        _1652.z = _1648.z;
        _1665.x = _1662;
        _1665.y = _1661.y;
        _1665.z = _1661.z;
        _1678.x = _1675;
        _1678.y = _1674.y;
        _1678.z = _1674.z;
        float4 _1723 = _1621 * _1639;
        float3 _1727 = float3(_1723.xyz);
        float3 _3787;
        do
        {
            float _2227 = _1723.z - in.m_839.z;
            if ((_1544._m9.w <= 0.0) || (_2227 <= 0.0))
            {
                _3787 = float3(0.0);
                break;
            }
            float _2247 = (dot(in.m_839.xy, _1544._m8.xy) - _1544._m9.y) * _1544._m9.x;
            float _2258 = dot(in.m_839.xy, float2(-_1544._m8.y, _1544._m8.x)) * _1544._m9.x;
            float _2293 = float(_169._m11);
            float2 _3784;
            _3784 = float2(0.0);
            float2 _4129;
            for (int _3783 = 0; _3783 < 4; _3784 = _4129, _3783++)
            {
                if (_1544._m10[_3783]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _2409 = _1544._m10[_3783]._m1.xyz - _1544._m10[_3783]._m0.xyz;
                float _2422 = fast::clamp(dot(_1727 - _1544._m10[_3783]._m0.xyz, _2409) / fast::max(dot(_2409, _2409), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _2431 = _1727 - (_1544._m10[_3783]._m0.xyz + (_2409 * _2422));
                float _2437 = mix(_1544._m10[_3783]._m0.w, _1544._m10[_3783]._m1.w, _2422);
                float _2444 = dot(_2431, _2431) / (_2437 * _2437);
                float _2447 = exp(-_2444);
                float _2452 = fast::max(1.0 - (sqrt(_2444) * 0.3333333432674407958984375), 0.0);
                float2 _2488 = ((((_1544._m10[_3783]._m2.xyz * mix(_1544._m10[_3783]._m3.x, _1544._m10[_3783]._m3.y, _2422)) * _2447) * _2452) - (cross(_1544._m10[_3783]._m2.xyz, _2431) * ((((_1544._m10[_3783]._m2.w * (1.0 - _2447)) / fast::max(_2444, 9.9999997473787516355514526367188e-05)) * _2452) * _2452))).xy;
                _4129 = select(_3784, _2488, bool2(dot(_2488, _2488) > dot(_3784, _3784)));
            }
            float2 _2332 = ((_1544._m8.xy * fast::max(_1544._m8.z + (_1544._m8.w * (((sin((_2247 + (0.300000011920928955078125 * _2258)) + _1544._m9.z) + sin((((0.430000007152557373046875 * _2247) - (0.699999988079071044921875 * _2258)) + (0.589999973773956298828125 * _1544._m9.z)) + 1.0)) + sin((((1.89999997615814208984375 * _2247) + (0.20000000298023223876953125 * _2258)) - (1.60000002384185791015625 * _1544._m9.z)) + 2.0)) * 0.3333333432674407958984375)), 0.0)) * (1.0 + (0.300000011920928955078125 * sin(((_2293 * 0.001000000047497451305389404296875) * _1544._m7.w) + dot(in.m_839.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))))) + (_3784 * (1.0 + (0.4000000059604644775390625 * sin(((_2293 * 0.0040000001899898052215576171875) * _1544._m7.w) + dot(in.m_839.xy, float2(2.2999999523162841796875, 1.7000000476837158203125))))));
            float _2334 = length(_2332);
            if (_2334 <= 0.0)
            {
                _3787 = float3(0.0);
                break;
            }
            float _2340 = 0.699999988079071044921875 * _2227;
            float _2358 = _2340 * (1.0 - exp((((((-_1544._m9.w) * _2334) * _2227) * _2227) / in.m_839.w) / _2340));
            _3787 = float3((_2332 / float2(_2334)) * _2358, (((-0.5) * _2358) * _2358) / _2227);
            break;
        } while(false);
        float3 _1785 = _1621[0].xyz;
        float3 _1805 = _1639.xyz + ((transpose(float3x3(_1785, _1621[1].xyz, _1621[2].xyz)) * _3787) / float3(dot(_1785, _1785)));
        float4 _3707 = _1639;
        _3707.x = _1805.x;
        _3707.y = _1805.y;
        _3707.z = _1805.z;
        float3 _1820 = float3((_1621 * _3707).xyz);
        _1813._m0 = _1820;
        _1813._m1 = fast::normalize(float3((_1621 * _1652).xyz));
        _1813._m2 = float3((_1626 * _3707).xyz);
        _1813._m3 = fast::normalize(float3((_1626 * _1652).xyz));
        _1813._m4 = fast::normalize(float3((_1626 * _1665).xyz));
        _1813._m5 = fast::normalize(float3((_1626 * _1678).xyz));
        _1813._m6 = in.m_1868;
        out.m_1872 = in.m_1873;
        _1813._m7 = (_1820 - _169._m5._m0.xyz) / (_169._m5._m1.xyz - _169._m5._m0.xyz);
        _1813._m8 = _1544._m5 * in.m_1887;
        float _3804;
        do
        {
            if ((_212._m7 & 16) == 16)
            {
                _3804 = 0.3300000131130218505859375;
                break;
            }
            _3804 = ((_212._m7 & 32) == 32) ? 0.660000026226043701171875 : 1.0;
            break;
        } while(false);
        _1813._m8.w *= _3804;
        bool _2554 = (_212._m13 & 16384) == 16384;
        bool _2561;
        if (_2554)
        {
            _2561 = (_212._m13 & 6291456) == 0;
        }
        else
        {
            _2561 = _2554;
        }
        float2 _3833;
        if (_2561)
        {
            float3 _2571 = fast::normalize(spvInverse4x4(_1626)[3].xyz - _3707.xyz);
            float3 _2573 = fast::normalize(_1652.xyz);
            float3 _2581 = ((_2573 * 2.0) * dot(_2573, _2571)) - _2571;
            _3833 = float2(0.5 + (_2581.y * 0.5), 0.5 - (_2581.z * 0.5));
        }
        else
        {
            _3833 = _1813._m6;
        }
        float2 _3837;
        if ((_212._m13 & 256) == 256)
        {
            float _2611 = 1.0 + ((sin(((float(_169._m11) * 0.001000000047497451305389404296875) * _212._m2.y) * 3.1415927410125732421875) * _212._m2.x) * 0.5);
            _3837 = float2((_3833.x * _2611) + (_212._m1.x - (_212._m1.x * _2611)), (_3833.y * _2611) + (_212._m1.y - (_212._m1.y * _2611)));
        }
        else
        {
            _3837 = _3833;
        }
        float2 _3838;
        if ((_212._m13 & 128) == 128)
        {
            float _2677 = ((float(_169._m11) * 0.001000000047497451305389404296875) * _212._m16) * 6.283185482025146484375;
            float2 _3835;
            if (_2561)
            {
                _3835 = float2(0.5);
            }
            else
            {
                _3835 = _212._m1;
            }
            float _2691 = cos(_2677);
            float _2693 = sin(_2677);
            _3838 = (float2x2(float2(_2691, -_2693), float2(_2693, _2691)) * (_3837 - _3835)) + _3835;
        }
        else
        {
            _3838 = _3837;
        }
        float2 _3839;
        if ((_212._m13 & 8) == 8)
        {
            float2 _3742 = _3838;
            _3742.x = _3838.x + ((_212._m3.x * float(_169._m11)) * 0.001000000047497451305389404296875);
            _3839 = _3742;
        }
        else
        {
            _3839 = _3838;
        }
        float2 _3840;
        if ((_212._m13 & 16) == 16)
        {
            float2 _3745 = _3839;
            _3745.y = _3839.y + ((_212._m3.y * float(_169._m11)) * 0.001000000047497451305389404296875);
            _3840 = _3745;
        }
        else
        {
            _3840 = _3839;
        }
        float2 _3841;
        if ((_212._m13 & 32) == 32)
        {
            float2 _3748 = _3840;
            _3748.x = _3840.x * _212._m4.x;
            _3841 = _3748;
        }
        else
        {
            _3841 = _3840;
        }
        float2 _3859;
        if ((_212._m13 & 64) == 64)
        {
            float2 _3751 = _3841;
            _3751.y = _3841.y * _212._m4.y;
            _3859 = _3751;
        }
        else
        {
            _3859 = _3841;
        }
        float4 _3842;
        if ((_212._m13 & 4) == 4)
        {
            _3842 = _212._m0;
        }
        else
        {
            _3842 = _1813._m8;
        }
        float4 _3852;
        if ((_212._m13 & 512) == 512)
        {
            float4 _3754 = _3842;
            _3754.w = _3842.w * ((sin((((float(_169._m11) * 0.001000000047497451305389404296875) + _212._m15) * _212._m14) * 3.1415927410125732421875) + 1.0) * 0.5);
            _3852 = _3754;
        }
        else
        {
            _3852 = _3842;
        }
        float4 _3853;
        if ((_212._m13 & 4096) == 4096)
        {
            float4 _3758 = _3852;
            _3758.w = _3852.w * ((fast::clamp(in.m_1628.z, _212._m5.x, _212._m5.y) - _212._m5.x) / (_212._m5.y - _212._m5.x));
            _3853 = _3758;
        }
        else
        {
            _3853 = _3852;
        }
        float4 _3854;
        if ((_212._m13 & 8192) == 8192)
        {
            float4 _3764 = _3853;
            _3764.w = _3853.w * (_578[spvSMod((int(in.m_1628.x) + int(in.m_1628.y)) + int(in.m_1628.z), 8)] * _212._m17);
            _3854 = _3764;
        }
        else
        {
            _3854 = _3853;
        }
        _1813 = _29{ _1813._m0, _1813._m1, _1813._m2, _1813._m3, _1813._m4, _1813._m5, _3859, _1813._m7, _3854, _1813._m9, _1813._m10, _1813._m11 };
        float3 _2971 = fast::normalize(_1813._m1);
        float _2992 = 0.5 * _2971.z;
        float _3002 = fast::max(0.25, _695.sample(_695Smplr, _1813._m7, level(0.0)).y) * (1.0 - (_695.sample(_695Smplr, _1813._m7, level(0.0)).x * _169._m16));
        float3 _3861;
        _3861 = float3(0.0);
        for (int _3860 = 0; _3860 < _169._m27; )
        {
            float3 _3090 = (_169._m29[_3860]._m1.xyz * _169._m29[_3860]._m1.w) * _169._m13;
            _3861 += (powr(fast::max(mix(float3(dot(_3090, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3090, float3(_169._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_169._m29[_3860]._m0.z, 0.0));
            _3860++;
            continue;
        }
        float3 _3870;
        if (_169._m23 == 0)
        {
            int3 _3131 = clamp(int3(floor(((_1813._m0 - _169._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_169._m5._m3.xyz) - int3(1));
            int _3152 = ((((_3131.z * int(_169._m5._m3.y)) + _3131.y) * int(_169._m5._m3.x)) + _3131.x) * 2;
            int _3158 = _3152 + 1;
            float3 _3871;
            _3871 = float3(0.0);
            float3 _2913;
            for (int _3863 = 0; _3863 < _654._m0[_3158]; _3871 = _2913, _3863++)
            {
                int _2898 = _654._m0[_3152] + _3863;
                float3 _3935;
                do
                {
                    float3 _3185 = _1504._m1[_671._m0[_2898]]._m0.xyz - _1813._m0;
                    float _3194 = fast::clamp(1.0 - (length(_3185) / _1504._m1[_671._m0[_2898]]._m0.w), 0.0, 1.0);
                    if (_3194 <= 0.0)
                    {
                        _3935 = float3(0.0);
                        break;
                    }
                    float _3204 = dot(_1813._m1, fast::normalize(_3185));
                    float _3934;
                    if ((_212._m7 & 120) != int(0u))
                    {
                        _3934 = abs(_3204);
                    }
                    else
                    {
                        _3934 = fast::max(0.0, _3204);
                    }
                    float3 _3244 = (_1504._m1[_671._m0[_2898]]._m1.xyz * _1504._m1[_671._m0[_2898]]._m1.w) * _169._m13;
                    _3935 = powr(fast::max(mix(float3(dot(_3244, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3244, float3(_169._m14)) * _3194, float3(0.0)), float3(2.2000000476837158203125)) * _3934;
                    break;
                } while(false);
                _2913 = _3871 + _3935;
            }
            _3870 = _3871;
        }
        else
        {
            _3870 = float3(0.0);
        }
        float3 _3869;
        _3869 = _3870;
        spvUnsafeArray<uint4, 4> _2869;
        float3 _3946;
        for (int _3864 = 0; _3864 < _1535._m0; _3869 = _3946, _3864++)
        {
            _2869[0] = _1544._m6[0u];
            _2869[1] = _1544._m6[1u];
            _2869[2] = _1544._m6[2u];
            _2869[3] = _1544._m6[3u];
            if ((_2869[_3864 >> 7][(_3864 >> 5) & 3] & (1u << uint(_3864 & 31))) != 0u)
            {
                float3 _3928;
                do
                {
                    float3 _3290 = _1535._m1[_3864]._m0.xyz - _1813._m0;
                    float _3299 = fast::clamp(1.0 - (length(_3290) / _1535._m1[_3864]._m0.w), 0.0, 1.0);
                    if (_3299 <= 0.0)
                    {
                        _3928 = float3(0.0);
                        break;
                    }
                    float _3309 = dot(_1813._m1, fast::normalize(_3290));
                    float _3927;
                    if ((_212._m7 & 120) != int(0u))
                    {
                        _3927 = abs(_3309);
                    }
                    else
                    {
                        _3927 = fast::max(0.0, _3309);
                    }
                    float3 _3349 = (_1535._m1[_3864]._m1.xyz * _1535._m1[_3864]._m1.w) * _169._m13;
                    _3928 = powr(fast::max(mix(float3(dot(_3349, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _3349, float3(_169._m14)) * _3299, float3(0.0)), float3(2.2000000476837158203125)) * _3927;
                    break;
                } while(false);
                _3946 = _3869 + _3928;
            }
            else
            {
                _3946 = _3869;
            }
        }
        _1813 = _29{ _1813._m0, _1813._m1, _1813._m2, _1813._m3, _1813._m4, _1813._m5, _1813._m6, _1813._m7, _1813._m8, (powr(fast::max((powr(float3(2.0) + _1384.sample(_1384Smplr, _2971, level(6.0)).xyz, float3(2.0)) * float3(_169._m12)) * _3002, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _2992)) + (((_3861 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_3002), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _2992)), _3869, length(((_681.sample(_681Smplr, _1813._m7, level(0.0)).xyz * 2.0) - float3(1.0)) * _169._m15) };
        float4x4 _1920 = _169._m1 * _1626;
        float4 _1922 = _1920 * _3707;
        out.gl_Position = _1922;
        break;
    } while(false);
    out.m_1813_m0 = _1813._m0;
    out.m_1813_m1 = _1813._m1;
    out.m_1813_m2 = _1813._m2;
    out.m_1813_m3 = _1813._m3;
    out.m_1813_m4 = _1813._m4;
    out.m_1813_m5 = _1813._m5;
    out.m_1813_m6 = _1813._m6;
    out.m_1813_m7 = _1813._m7;
    out.m_1813_m8 = _1813._m8;
    out.m_1813_m9 = _1813._m9;
    out.m_1813_m10 = _1813._m10;
    out.m_1813_m11 = _1813._m11;
    return out;
}

