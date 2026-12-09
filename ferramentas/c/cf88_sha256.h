#ifndef CF88_SHA256_H
#define CF88_SHA256_H

#include <stddef.h>
#include <stdint.h>

typedef struct {
    uint32_t estado[8];
    uint64_t total_bits;
    uint8_t buffer[64];
    size_t usado;
} Cf88Sha256Ctx;

void cf88_sha256_init(Cf88Sha256Ctx *ctx);
void cf88_sha256_update(Cf88Sha256Ctx *ctx, const uint8_t *dados, size_t tamanho);
void cf88_sha256_final(Cf88Sha256Ctx *ctx, uint8_t resumo[32]);
void cf88_sha256_para_hex(const uint8_t resumo[32], char out_hex[65]);
int cf88_sha256_buffer_hex(const uint8_t *dados, size_t tamanho, char out_hex[65]);
int cf88_sha256_arquivo_hex(const char *caminho, char out_hex[65]);

#endif /* CF88_SHA256_H */
