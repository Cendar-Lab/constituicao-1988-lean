#include "cf88_parser_lib.h"
#include "cf88_sha256.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void imprimir_uso(const char *prog) {
    fprintf(stderr,
            "Uso:\n"
            "  %s --entrada <fonte.html> --saida <indice.tsv> [--texto-utf8 <texto.txt>]\n"
            "  %s --comparar <base.html> <alvo.html> [--relatorio <relatorio.md>]\n",
            prog, prog);
}

static int carregar_bytes(const char *caminho, unsigned char **out_buf, size_t *out_tam) {
    FILE *f = fopen(caminho, "rb");
    if (!f) return -1;
    if (fseek(f, 0, SEEK_END) != 0) {
        fclose(f);
        return -1;
    }
    long tam = ftell(f);
    if (tam < 0) {
        fclose(f);
        return -1;
    }
    if (fseek(f, 0, SEEK_SET) != 0) {
        fclose(f);
        return -1;
    }
    unsigned char *buf = (unsigned char *)malloc((size_t)tam + 1u);
    if (!buf) {
        fclose(f);
        return -1;
    }
    if (tam > 0 && fread(buf, 1u, (size_t)tam, f) != (size_t)tam) {
        free(buf);
        fclose(f);
        return -1;
    }
    buf[(size_t)tam] = 0u;
    fclose(f);
    *out_buf = buf;
    *out_tam = (size_t)tam;
    return 0;
}

static int carregar_indice_de_html(const char *caminho, Cf88IndiceOficial *idx) {
    unsigned char *bytes = NULL;
    size_t tam = 0u;
    if (carregar_bytes(caminho, &bytes, &tam) != 0) {
        fprintf(stderr, "cf88_extrair: erro ao ler '%s'\n", caminho);
        return -1;
    }
    int rc = cf88_extrair_html_buffer(bytes, tam, idx, NULL);
    free(bytes);
    if (rc != 0) {
        fprintf(stderr, "cf88_extrair: erro durante parsing HTML de '%s'\n", caminho);
        return -1;
    }
    return 0;
}

static int executar_comparacao(const char *base_path, const char *alvo_path, const char *relatorio_path) {
    Cf88IndiceOficial base, alvo;
    cf88_indice_init(&base);
    cf88_indice_init(&alvo);

    if (carregar_indice_de_html(base_path, &base) != 0 ||
        carregar_indice_de_html(alvo_path, &alvo) != 0) {
        cf88_indice_liberar(&base);
        cf88_indice_liberar(&alvo);
        return 1;
    }

    FILE *f_md = NULL;
    if (relatorio_path) {
        f_md = fopen(relatorio_path, "wb");
        if (!f_md) {
            fprintf(stderr, "cf88_extrair: erro ao abrir '%s' para escrita\n", relatorio_path);
            cf88_indice_liberar(&base);
            cf88_indice_liberar(&alvo);
            return 1;
        }
    }

    Cf88ResumoComparacao r;
    int rc = cf88_comparar_indices(&base, &alvo, base_path, alvo_path, &r, f_md);
    if (f_md) fclose(f_md);

    if (rc != 0) {
        if (rc == -2)
            fprintf(stderr, "cf88_extrair: ADCT ausente em um dos indices; comparacao historica indisponivel\n");
        else
            fprintf(stderr, "cf88_extrair: erro ao comparar indices\n");
        cf88_indice_liberar(&base);
        cf88_indice_liberar(&alvo);
        return 1;
    }

    printf("cf88_extrair --comparar: perm %zu->%zu (+%zu acrescidos), ADCT %zu->%zu (+%zu acrescidos), "
           "inalterados=%zu, alterados=%zu, revogados=%zu, paragrafos %zu->%zu, incisos %zu->%zu, alineas %zu->%zu\n",
           r.base_permanente, r.alvo_permanente, r.acrescidos_permanente,
           r.base_adct, r.alvo_adct, r.acrescidos_adct,
           r.inalterados, r.alterados, r.revogados_no_alvo,
           r.base_paragrafos, r.alvo_paragrafos,
           r.base_incisos, r.alvo_incisos,
           r.base_alineas, r.alvo_alineas);

    cf88_indice_liberar(&base);
    cf88_indice_liberar(&alvo);
    return 0;
}

int main(int argc, char **argv) {
    const char *entrada = NULL;
    const char *saida = NULL;
    const char *texto_utf8 = NULL;
    const char *comp_base = NULL;
    const char *comp_alvo = NULL;
    const char *relatorio_md = NULL;

    for (int i = 1; i < argc; ++i) {
        if (strcmp(argv[i], "--entrada") == 0 && i + 1 < argc) {
            entrada = argv[++i];
        } else if (strcmp(argv[i], "--saida") == 0 && i + 1 < argc) {
            saida = argv[++i];
        } else if (strcmp(argv[i], "--texto-utf8") == 0 && i + 1 < argc) {
            texto_utf8 = argv[++i];
        } else if (strcmp(argv[i], "--comparar") == 0 && i + 2 < argc) {
            comp_base = argv[++i];
            comp_alvo = argv[++i];
        } else if (strcmp(argv[i], "--relatorio") == 0 && i + 1 < argc) {
            relatorio_md = argv[++i];
        } else if (strcmp(argv[i], "-h") == 0 || strcmp(argv[i], "--help") == 0) {
            imprimir_uso(argv[0]);
            return 0;
        } else {
            fprintf(stderr, "cf88_extrair: argumento invalido '%s'\n", argv[i]);
            imprimir_uso(argv[0]);
            return 2;
        }
    }

    if (comp_base && comp_alvo) {
        return executar_comparacao(comp_base, comp_alvo, relatorio_md);
    }

    if (!entrada || !saida) {
        imprimir_uso(argv[0]);
        return 2;
    }

    unsigned char *bytes = NULL;
    size_t tam = 0u;
    if (carregar_bytes(entrada, &bytes, &tam) != 0) {
        fprintf(stderr, "cf88_extrair: erro ao ler '%s'\n", entrada);
        return 1;
    }

    char sha256[65];
    if (cf88_sha256_buffer_hex(bytes, tam, sha256) != 0) {
        free(bytes);
        fprintf(stderr, "cf88_extrair: erro ao calcular SHA-256\n");
        return 1;
    }

    FILE *f_texto = NULL;
    if (texto_utf8) {
        f_texto = fopen(texto_utf8, "wb");
        if (!f_texto) {
            free(bytes);
            fprintf(stderr, "cf88_extrair: erro ao abrir '%s' para escrita\n", texto_utf8);
            return 1;
        }
    }

    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    int rc = cf88_extrair_html_buffer(bytes, tam, &idx, f_texto);
    free(bytes);
    if (f_texto) fclose(f_texto);

    if (rc != 0) {
        cf88_indice_liberar(&idx);
        fprintf(stderr, "cf88_extrair: erro durante parsing HTML\n");
        return 1;
    }

    FILE *f_out = fopen(saida, "wb");
    if (!f_out) {
        cf88_indice_liberar(&idx);
        fprintf(stderr, "cf88_extrair: erro ao abrir '%s' para escrita\n", saida);
        return 1;
    }

    rc = cf88_indice_escrever_tsv(&idx, entrada, sha256, f_out);
    fclose(f_out);
    if (rc != 0) {
        cf88_indice_liberar(&idx);
        fprintf(stderr, "cf88_extrair: erro ao gravar TSV em '%s'\n", saida);
        return 1;
    }

    printf("cf88_extrair: OK — %zu artigos permanente, %zu artigos ADCT (%zu revogados), maior EC=%u -> %s\n",
           idx.total_permanente, idx.total_adct, idx.total_revogados, idx.ec_max, saida);

    cf88_indice_liberar(&idx);
    return 0;
}
