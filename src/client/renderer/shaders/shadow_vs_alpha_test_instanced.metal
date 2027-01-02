#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _173
{
    float4x4 _m0;
    float4x4 _m1;
    float4 _m2;
    float _m3;
    float4 _m4;
};

struct _252
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _256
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

struct _258
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _252 _m5;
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
    _256 _m29[2];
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

struct main0_out
{
    float3 m_239 [[user(locn0)]];
    float m_242 [[user(locn1)]];
    float2 m_247 [[user(locn2)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_216 [[attribute(0)]];
    float3 m_218 [[attribute(1)]];
    float2 m_249 [[attribute(2)]];
    float4 m_157 [[attribute(9)]];
    float3 m_155 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _258& _260 [[buffer(0)]], constant _173& _175 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        if (distance(in.m_157.xyz, _175._m2.xyz) > (_175._m2.w + (_175._m4.z * in.m_157.w)))
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _302 = in.m_155 * 0.01745329238474369049072265625;
        float _304 = _302.x;
        float _305 = sin(_304);
        float _308 = cos(_304);
        float _310 = _302.y;
        float _311 = sin(_310);
        float _314 = cos(_310);
        float _316 = _302.z;
        float _317 = sin(_316);
        float _320 = cos(_316);
        float _323 = _308 * _314;
        float _325 = _323 * in.m_157.w;
        float _328 = _308 * _311;
        float _330 = _328 * in.m_157.w;
        float _332 = -_305;
        float _334 = _332 * in.m_157.w;
        float _338 = _317 * _305;
        float _340 = _338 * _314;
        float _343 = _320 * _311;
        float _344 = _340 - _343;
        float _346 = _344 * in.m_157.w;
        float _351 = _338 * _311;
        float _354 = _320 * _314;
        float _355 = _351 + _354;
        float _357 = _355 * in.m_157.w;
        float _360 = _317 * _308;
        float _362 = _360 * in.m_157.w;
        float _366 = _320 * _305;
        float _368 = _366 * _314;
        float _371 = _317 * _311;
        float _372 = _368 + _371;
        float _374 = _372 * in.m_157.w;
        float _379 = _366 * _311;
        float _382 = _317 * _314;
        float _383 = _379 - _382;
        float _385 = _383 * in.m_157.w;
        float _388 = _320 * _308;
        float _390 = _388 * in.m_157.w;
        float4 _413 = float4(_325, _330, _334, 0.0);
        float4 _414 = float4(_346, _357, _362, 0.0);
        float4 _415 = float4(_374, _385, _390, 0.0);
        float4 _416 = float4(in.m_157.xyz, 1.0);
        float4x4 _417 = float4x4(_413, _414, _415, _416);
        float4x4 _213 = _417 * _175._m0;
        float3 _223 = float3(_175._m3);
        float3 _224 = mix(in.m_216, in.m_218, _223);
        float _225 = _224.x;
        float _226 = _224.y;
        float _227 = _224.z;
        float4 _228 = float4(_225, _226, _227, 1.0);
        float4 _229 = _213 * _228;
        float _230 = _229.x;
        float _231 = _229.y;
        float _232 = _229.z;
        float3 _233 = float3(_230, _231, _232);
        float3 _237 = _233 - _175._m2.xyz;
        out.m_239 = _237;
        out.m_242 = _175._m2.w;
        out.m_247 = in.m_249;
        float4x4 _266 = _260._m4 * _175._m1;
        float _268 = _237.x;
        float _269 = _237.y;
        float _270 = _237.z;
        float4 _271 = float4(_268, _269, _270, 1.0);
        float4 _272 = _266 * _271;
        out.gl_Position = _272;
        break;
    } while(false);
    return out;
}

