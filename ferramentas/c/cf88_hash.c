#include "cf88_sha256.h"

#include <ctype.h>
#include <stdio.h>
#include <string.h>

static void imprimir_uso(const char *prog) {
    fprintf(stderr,
            "Uso:\n"
            "  %s --gerar <arquivo> [arquivo...]\n"
            "  %s --verificar <manifesto.sha256>\n",
            prog, prog);
}

static int hex_valido_64(const char *s, char norm[65]) {
    for (int i = 0; i < 64; ++i) {
        unsigned char c = (unsigned char)s[i];
        if (!isxdigit(c)) {
            return 0;
        }
        norm[i] = (char)tolower(c);
    }
    norm[64] = '\0';
    return 1;
}

static int caminho_seguro(const char *caminho) {
    if (!caminho || caminho[0] == '\0' || caminho[0] == '/') {
        return 0;
    }
    const char *p = caminho;
    while (*p != '\0') {
        if (p[0] == '.' && p[1] == '.' && (p[2] == '/' || p[2] == '\0')) {
            return 0;
        }
        while (*p != '\0' && *p != '/') {
            ++p;
        }
        if (*p == '/') {
            ++p;
        }
    }
    return 1;
}

static int modo_gerar(int argc, char **argv) {
    if (argc < 3) {
        imprimir_uso(argv[0]);
        return 2;
    }
    int falhas = 0;
    for (int i = 2; i < argc; ++i) {
        char hex[65];
        if (cf88_sha256_arquivo_hex(argv[i], hex) != 0) {
            fprintf(stderr, "cf88_hash: erro ao ler '%s'\n", argv[i]);
            ++falhas;
            continue;
        }
        printf("%s  %s\n", hex, argv[i]);
    }
    return falhas == 0 ? 0 : 1;
}

static int modo_verificar(const char *manifesto) {
    FILE *f = fopen(manifesto, "rb");
    if (!f) {
        fprintf(stderr, "cf88_hash: nao foi possivel abrir manifesto '%s'\n", manifesto);
        return 1;
    }

    char linha[4096];
    size_t num_linha = 0u;
    size_t total = 0u;
    size_t falhas = 0u;

    while (fgets(linha, sizeof(linha), f) != NULL) {
        ++num_linha;
        size_t len = strlen(linha);
        while (len > 0u && (linha[len - 1u] == '\n' || linha[len - 1u] == '\r')) {
            linha[--len] = '\0';
        }
        if (len == 0u || linha[0] == '#') {
            continue;
        }

        ++total;
        if (len < 67u || linha[64] != ' ' || linha[65] != ' ') {
            fprintf(stderr, "cf88_hash: %s:%zu: formato invalido (esperado '<64-hex>  <caminho>')\n",
                    manifesto, num_linha);
            ++falhas;
            continue;
        }

        char esperado[65];
        if (!hex_valido_64(linha, esperado)) {
            fprintf(stderr, "cf88_hash: %s:%zu: hash SHA-256 invalido\n", manifesto, num_linha);
            ++falhas;
            continue;
        }

        const char *caminho = linha + 66;
        if (!caminho_seguro(caminho)) {
            fprintf(stderr, "cf88_hash: %s:%zu: caminho rejeitado por seguranca ('%s')\n",
                    manifesto, num_linha, caminho);
            ++falhas;
            continue;
        }

        char calculado[65];
        if (cf88_sha256_arquivo_hex(caminho, calculado) != 0) {
            fprintf(stderr, "cf88_hash: %s:%zu: arquivo ausente ou ilegivel ('%s')\n",
                    manifesto, num_linha, caminho);
            ++falhas;
            continue;
        }

        if (strcmp(esperado, calculado) != 0) {
            fprintf(stderr, "cf88_hash: DIVERGENCIA em '%s'\n  esperado : %s\n  calculado: %s\n",
                    caminho, esperado, calculado);
            ++falhas;
        }
    }

    fclose(f);

    if (falhas > 0u) {
        fprintf(stderr, "cf88_hash: FALHA (%zu/%zu entradas com erro)\n", falhas, total);
        return 1;
    }

    printf("cf88_hash: OK (%zu/%zu entradas verificadas em %s)\n", total, total, manifesto);
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 3) {
        imprimir_uso(argv[0]);
        return 2;
    }
    if (strcmp(argv[1], "--gerar") == 0) {
        return modo_gerar(argc, argv);
    }
    if (strcmp(argv[1], "--verificar") == 0 && argc == 3) {
        return modo_verificar(argv[2]);
    }
    imprimir_uso(argv[0]);
    return 2;
}
