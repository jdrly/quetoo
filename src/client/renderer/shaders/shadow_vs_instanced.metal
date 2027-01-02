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

struct _246
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _251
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

struct _253
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _246 _m5;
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
    _251 _m29[2];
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
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_216 [[attribute(0)]];
    float3 m_218 [[attribute(1)]];
    float4 m_157 [[attribute(9)]];
    float3 m_155 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _253& _255 [[buffer(0)]], constant _173& _175 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        if (distance(in.m_157.xyz, _175._m2.xyz) > (_175._m2.w + (_175._m4.z * in.m_157.w)))
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _297 = in.m_155 * 0.01745329238474369049072265625;
        float _299 = _297.x;
        float _300 = sin(_299);
        float _303 = cos(_299);
        float _305 = _297.y;
        float _306 = sin(_305);
        float _309 = cos(_305);
        float _311 = _297.z;
        float _312 = sin(_311);
        float _315 = cos(_311);
        float _318 = _303 * _309;
        float _320 = _318 * in.m_157.w;
        float _323 = _303 * _306;
        float _325 = _323 * in.m_157.w;
        float _327 = -_300;
        float _329 = _327 * in.m_157.w;
        float _333 = _312 * _300;
        float _335 = _333 * _309;
        float _338 = _315 * _306;
        float _339 = _335 - _338;
        float _341 = _339 * in.m_157.w;
        float _346 = _333 * _306;
        float _349 = _315 * _309;
        float _350 = _346 + _349;
        float _352 = _350 * in.m_157.w;
        float _355 = _312 * _303;
        float _357 = _355 * in.m_157.w;
        float _361 = _315 * _300;
        float _363 = _361 * _309;
        float _366 = _312 * _306;
        float _367 = _363 + _366;
        float _369 = _367 * in.m_157.w;
        float _374 = _361 * _306;
        float _377 = _312 * _309;
        float _378 = _374 - _377;
        float _380 = _378 * in.m_157.w;
        float _383 = _315 * _303;
        float _385 = _383 * in.m_157.w;
        float4 _408 = float4(_320, _325, _329, 0.0);
        float4 _409 = float4(_341, _352, _357, 0.0);
        float4 _410 = float4(_369, _380, _385, 0.0);
        float4 _411 = float4(in.m_157.xyz, 1.0);
        float4x4 _412 = float4x4(_408, _409, _410, _411);
        float4x4 _213 = _412 * _175._m0;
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
        float4x4 _261 = _255._m4 * _175._m1;
        float _263 = _237.x;
        float _264 = _237.y;
        float _265 = _237.z;
        float4 _266 = float4(_263, _264, _265, 1.0);
        float4 _267 = _261 * _266;
        out.gl_Position = _267;
        break;
    } while(false);
    return out;
}

