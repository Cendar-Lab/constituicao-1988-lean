#include "cf88_sha256.h"

#include <stdio.h>
#include <string.h>

static const uint32_t K[64] = {
    0x428a2f98u, 0x71374491u, 0xb5c0fbcfu, 0xe9b5dba5u,
    0x3956c25bu, 0x59f111f1u, 0x923f82a4u, 0xab1c5ed5u,
    0xd807aa98u, 0x12835b01u, 0x243185beu, 0x550c7dc3u,
    0x72be5d74u, 0x80deb1feu, 0x9bdc06a7u, 0xc19bf174u,
    0xe49b69c1u, 0xefbe4786u, 0x0fc19dc6u, 0x240ca1ccu,
    0x2de92c6fu, 0x4a7484aau, 0x5cb0a9dcu, 0x76f988dau,
    0x983e5152u, 0xa831c66du, 0xb00327c8u, 0xbf597fc7u,
    0xc6e00bf3u, 0xd5a79147u, 0x06ca6351u, 0x14292967u,
    0x27b70a85u, 0x2e1b2138u, 0x4d2c6dfcu, 0x53380d13u,
    0x650a7354u, 0x766a0abbu, 0x81c2c92eu, 0x92722c85u,
    0xa2bfe8a1u, 0xa81a664bu, 0xc24b8b70u, 0xc76c51a3u,
    0xd192e819u, 0xd6990624u, 0xf40e3585u, 0x106aa070u,
    0x19a4c116u, 0x1e376c08u, 0x2748774cu, 0x34b0bcb5u,
    0x391c0cb3u, 0x4ed8aa4au, 0x5b9cca4fu, 0x682e6ff3u,
    0x748f82eeu, 0x78a5636fu, 0x84c87814u, 0x8cc70208u,
    0x90befffau, 0xa4506cebu, 0xbef9a3f7u, 0xc67178f2u
};

static inline uint32_t rotr32(uint32_t x, unsigned int n) {
    return (x >> n) | (x << (32u - n));
}

static void transformar_bloco(Cf88Sha256Ctx *ctx, const uint8_t bloco[64]) {
    uint32_t w[64];
    for (int i = 0; i < 16; ++i) {
        w[i] = ((uint32_t)bloco[i * 4] << 24) |
               ((uint32_t)bloco[i * 4 + 1] << 16) |
               ((uint32_t)bloco[i * 4 + 2] << 8) |
               ((uint32_t)bloco[i * 4 + 3]);
    }
    for (int i = 16; i < 64; ++i) {
        uint32_t s0 = rotr32(w[i - 15], 7u) ^ rotr32(w[i - 15], 18u) ^ (w[i - 15] >> 3);
        uint32_t s1 = rotr32(w[i - 2], 17u) ^ rotr32(w[i - 2], 19u) ^ (w[i - 2] >> 10);
        w[i] = w[i - 16] + s0 + w[i - 7] + s1;
    }

    uint32_t a = ctx->estado[0];
    uint32_t b = ctx->estado[1];
    uint32_t c = ctx->estado[2];
    uint32_t d = ctx->estado[3];
    uint32_t e = ctx->estado[4];
    uint32_t f = ctx->estado[5];
    uint32_t g = ctx->estado[6];
    uint32_t h = ctx->estado[7];

    for (int i = 0; i < 64; ++i) {
        uint32_t S1 = rotr32(e, 6u) ^ rotr32(e, 11u) ^ rotr32(e, 25u);
        uint32_t ch = (e & f) ^ ((~e) & g);
        uint32_t temp1 = h + S1 + ch + K[i] + w[i];
        uint32_t S0 = rotr32(a, 2u) ^ rotr32(a, 13u) ^ rotr32(a, 22u);
        uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
        uint32_t temp2 = S0 + maj;

        h = g;
        g = f;
        f = e;
        e = d + temp1;
        d = c;
        c = b;
        b = a;
        a = temp1 + temp2;
    }

    ctx->estado[0] += a;
    ctx->estado[1] += b;
    ctx->estado[2] += c;
    ctx->estado[3] += d;
    ctx->estado[4] += e;
    ctx->estado[5] += f;
    ctx->estado[6] += g;
    ctx->estado[7] += h;
}

void cf88_sha256_init(Cf88Sha256Ctx *ctx) {
    ctx->estado[0] = 0x6a09e667u;
    ctx->estado[1] = 0xbb67ae85u;
    ctx->estado[2] = 0x3c6ef372u;
    ctx->estado[3] = 0xa54ff53au;
    ctx->estado[4] = 0x510e527fu;
    ctx->estado[5] = 0x9b05688cu;
    ctx->estado[6] = 0x1f83d9abu;
    ctx->estado[7] = 0x5be0cd19u;
    ctx->total_bits = 0u;
    ctx->usado = 0u;
}

void cf88_sha256_update(Cf88Sha256Ctx *ctx, const uint8_t *dados, size_t tamanho) {
    if (tamanho == 0u) {
        return;
    }
    ctx->total_bits += (uint64_t)tamanho * 8u;

    size_t pos = 0u;
    if (ctx->usado > 0u) {
        size_t falta = 64u - ctx->usado;
        size_t copiar = tamanho < falta ? tamanho : falta;
        memcpy(ctx->buffer + ctx->usado, dados, copiar);
        ctx->usado += copiar;
        pos += copiar;
        if (ctx->usado == 64u) {
            transformar_bloco(ctx, ctx->buffer);
            ctx->usado = 0u;
        }
    }

    while (pos + 64u <= tamanho) {
        transformar_bloco(ctx, dados + pos);
        pos += 64u;
    }

    if (pos < tamanho) {
        size_t resto = tamanho - pos;
        memcpy(ctx->buffer, dados + pos, resto);
        ctx->usado = resto;
    }
}

void cf88_sha256_final(Cf88Sha256Ctx *ctx, uint8_t resumo[32]) {
    uint64_t bits = ctx->total_bits;

    ctx->buffer[ctx->usado++] = 0x80u;
    if (ctx->usado > 56u) {
        memset(ctx->buffer + ctx->usado, 0, 64u - ctx->usado);
        transformar_bloco(ctx, ctx->buffer);
        ctx->usado = 0u;
    }
    memset(ctx->buffer + ctx->usado, 0, 56u - ctx->usado);

    for (int i = 0; i < 8; ++i) {
        ctx->buffer[56 + i] = (uint8_t)((bits >> (56 - i * 8)) & 0xffu);
    }
    transformar_bloco(ctx, ctx->buffer);

    for (int i = 0; i < 8; ++i) {
        resumo[i * 4]     = (uint8_t)((ctx->estado[i] >> 24) & 0xffu);
        resumo[i * 4 + 1] = (uint8_t)((ctx->estado[i] >> 16) & 0xffu);
        resumo[i * 4 + 2] = (uint8_t)((ctx->estado[i] >> 8) & 0xffu);
        resumo[i * 4 + 3] = (uint8_t)(ctx->estado[i] & 0xffu);
    }
}

void cf88_sha256_para_hex(const uint8_t resumo[32], char out_hex[65]) {
    static const char digitos[] = "0123456789abcdef";
    for (int i = 0; i < 32; ++i) {
        out_hex[i * 2]     = digitos[(resumo[i] >> 4) & 0x0fu];
        out_hex[i * 2 + 1] = digitos[resumo[i] & 0x0fu];
    }
    out_hex[64] = '\0';
}

int cf88_sha256_buffer_hex(const uint8_t *dados, size_t tamanho, char out_hex[65]) {
    if (!out_hex || (tamanho > 0u && !dados)) {
        return -1;
    }
    Cf88Sha256Ctx ctx;
    uint8_t resumo[32];
    cf88_sha256_init(&ctx);
    cf88_sha256_update(&ctx, dados, tamanho);
    cf88_sha256_final(&ctx, resumo);
    cf88_sha256_para_hex(resumo, out_hex);
    return 0;
}

int cf88_sha256_arquivo_hex(const char *caminho, char out_hex[65]) {
    if (!caminho || !out_hex) {
        return -1;
    }
    FILE *f = fopen(caminho, "rb");
    if (!f) {
        return -1;
    }

    Cf88Sha256Ctx ctx;
    cf88_sha256_init(&ctx);

    uint8_t bloco[65536];
    size_t lidos;
    while ((lidos = fread(bloco, 1u, sizeof(bloco), f)) > 0u) {
        cf88_sha256_update(&ctx, bloco, lidos);
    }

    int erro = ferror(f);
    fclose(f);
    if (erro) {
        return -1;
    }

    uint8_t resumo[32];
    cf88_sha256_final(&ctx, resumo);
    cf88_sha256_para_hex(resumo, out_hex);
    return 0;
}
