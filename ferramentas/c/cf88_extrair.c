#include "cf88_parser_lib.h"
#include "cf88_sha256.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void imprimir_uso(const char *prog) {
    fprintf(stderr,
            "Uso:\n"
            "  %s --entrada <fonte.html> --saida <indice.tsv> [--dispositivos <dispositivos.tsv>] [--texto-utf8 <texto.txt>]\n"
            "      [--revogacoes <revogacoes.tsv>]\n"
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

/* Divide `linha` em ate `max` campos separados por TAB (modifica a linha). */
static size_t dividir_tab(char *linha, char **campos, size_t max) {
    size_t n = 0u;
    char *p = linha;
    while (n < max) {
        campos[n++] = p;
        char *tab = strchr(p, '\t');
        if (!tab) break;
        *tab = '\0';
        p = tab + 1;
    }
    return n;
}

/* Aplica fontes/revogacoes-sem-nota.tsv: parte, artigo, ec, fonte, resumo.
   Cada revogacao precisa estar expressa na fonte citada e o artigo precisa constar vigente no indice. */
static int aplicar_revogacoes(Cf88IndiceOficial *idx, const char *caminho) {
    unsigned char *bytes = NULL;
    size_t tam = 0u;
    if (carregar_bytes(caminho, &bytes, &tam) != 0) {
        fprintf(stderr, "cf88_extrair: erro ao ler revogacoes '%s'\n", caminho);
        return -1;
    }
    char sha256[65];
    if (cf88_sha256_buffer_hex(bytes, tam, sha256) != 0) {
        free(bytes);
        return -1;
    }
    size_t aplicadas = 0u;
    int rc = 0;
    char *cursor = (char *)bytes;
    unsigned int num_linha = 0u;
    while (rc == 0 && cursor && *cursor) {
        char *fim = strchr(cursor, '\n');
        if (fim) *fim = '\0';
        char *linha = cursor;
        cursor = fim ? fim + 1 : NULL;
        ++num_linha;
        size_t len = strlen(linha);
        if (len > 0u && linha[len - 1u] == '\r') linha[--len] = '\0';
        if (len == 0u || linha[0] == '#') continue;

        char *c[5];
        if (dividir_tab(linha, c, 5u) != 5u) {
            fprintf(stderr, "cf88_extrair: %s:%u: esperava 5 colunas\n", caminho, num_linha);
            rc = -1;
            break;
        }
        if (strcmp(c[0], "adct") != 0) {
            fprintf(stderr, "cf88_extrair: %s:%u: so o ADCT e suportado\n", caminho, num_linha);
            rc = -1;
            break;
        }
        char *fim_ec = NULL;
        unsigned long ec = strtoul(c[2], &fim_ec, 10);
        if (!fim_ec || *fim_ec != '\0' || ec == 0ul || ec > 9999ul) {
            fprintf(stderr, "cf88_extrair: %s:%u: EC invalida '%s'\n", caminho, num_linha, c[2]);
            rc = -1;
            break;
        }
        unsigned char *norma = NULL;
        size_t tam_norma = 0u;
        if (carregar_bytes(c[3], &norma, &tam_norma) != 0) {
            fprintf(stderr, "cf88_extrair: %s:%u: fonte '%s' ausente\n", caminho, num_linha, c[3]);
            rc = -1;
            break;
        }
        int expressa = cf88_norma_revoga_artigo_adct(norma, tam_norma, c[1]);
        free(norma);
        if (expressa != 1) {
            fprintf(stderr, "cf88_extrair: %s:%u: '%s' nao revoga expressamente o art. %s do ADCT\n",
                    caminho, num_linha, c[3], c[1]);
            rc = -1;
            break;
        }
        int r = cf88_indice_revogar(idx, CF88_PARTE_ADCT, c[1], (unsigned int)ec, c[4]);
        if (r == -1) {
            fprintf(stderr, "cf88_extrair: %s:%u: art. %s do ADCT nao existe na fonte\n", caminho, num_linha, c[1]);
            rc = -1;
        } else if (r == -2) {
            fprintf(stderr, "cf88_extrair: %s:%u: a fonte ja registra o art. %s do ADCT como revogado; "
                            "retire a linha\n", caminho, num_linha, c[1]);
            rc = -1;
        } else {
            ++aplicadas;
        }
    }
    free(bytes);
    if (rc == 0) {
        snprintf(idx->revogacoes_info, sizeof(idx->revogacoes_info),
                 "revogacoes=%s sha256=%s aplicadas=%zu", caminho, sha256, aplicadas);
    }
    return rc;
}

/* Le uma linha de `f` (sem o '\n') para `*buf`, que cresce conforme preciso.
   Retorna 1 se leu uma linha, 0 no fim do arquivo e -1 sem memoria. */
static int ler_linha(FILE *f, char **buf, size_t *cap) {
    size_t n = 0u;
    int c;
    while ((c = fgetc(f)) != EOF && c != '\n') {
        if (n + 1u >= *cap) {
            size_t novo = *cap ? *cap * 2u : 512u;
            char *p = (char *)realloc(*buf, novo);
            if (!p) return -1;
            *buf = p;
            *cap = novo;
        }
        (*buf)[n++] = (char)c;
    }
    if (c == EOF && n == 0u) return 0;
    if (!*buf) {
        *buf = (char *)malloc(1u);
        if (!*buf) return -1;
        *cap = 1u;
    }
    (*buf)[n] = '\0';
    return 1;
}

/* Grava o TSV de dispositivos: cabecalho com fonte, hash e totais, seguido das linhas em `tmp`.
   Dispositivo de artigo revogado no indice (inclusive por --revogacoes) sai como nao vigente. */
static int gravar_dispositivos(const char *caminho, const char *fonte, const char *sha256,
                               Cf88ResumoDispositivos *r, FILE *tmp, const Cf88IndiceOficial *idx) {
    char *linha = NULL;
    size_t cap = 0u;
    int lido;
    size_t trocas = 0u;
    rewind(tmp);
    while ((lido = ler_linha(tmp, &linha, &cap)) == 1) {
        int t = cf88_dispositivo_ajustar_vigencia(linha, idx);
        if (t < 0) {
            fprintf(stderr, "cf88_extrair: linha de dispositivo fora do formato: %.80s\n", linha);
            free(linha);
            return -1;
        }
        trocas += (size_t)t;
    }
    if (lido < 0 || ferror(tmp) || trocas > r->vigentes) {
        free(linha);
        return -1;
    }
    r->vigentes -= trocas;

    FILE *f = fopen(caminho, "wb");
    if (!f) {
        free(linha);
        return -1;
    }
    fprintf(f, "# Dispositivos da CF/88 (gerado por cf88_extrair em C11): caput, paragrafos, incisos e alineas\n");
    fprintf(f, "# Identificador: parte especifica da URN LexML (art60_par4_inc1; art29-1 = art. 29-A; "
               "cpt = caput; par1u = paragrafo unico; aliN = alinea). ADCT: mesma forma, com parte=adct\n");
    fprintf(f, "# fonte=%s sha256=%s total=%zu vigentes=%zu duplicados=%zu nao_identificados=%zu\n",
            fonte, sha256, r->total, r->vigentes, r->duplicados, r->nao_identificados);
    fprintf(f, "parte\tartigo\tdispositivo\ttipo\trotulo\tvigente\ttexto\n");
    rewind(tmp);
    int erro = 0;
    while ((lido = ler_linha(tmp, &linha, &cap)) == 1) {
        if (cf88_dispositivo_ajustar_vigencia(linha, idx) < 0 || fprintf(f, "%s\n", linha) < 0) {
            erro = 1;
            break;
        }
    }
    if (lido < 0 || ferror(tmp)) erro = 1;
    free(linha);
    if (fclose(f) != 0) erro = 1;
    return erro ? -1 : 0;
}

int main(int argc, char **argv) {
    const char *entrada = NULL;
    const char *saida = NULL;
    const char *dispositivos = NULL;
    const char *texto_utf8 = NULL;
    const char *revogacoes = NULL;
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
        } else if (strcmp(argv[i], "--revogacoes") == 0 && i + 1 < argc) {
            revogacoes = argv[++i];
        } else if (strcmp(argv[i], "--dispositivos") == 0 && i + 1 < argc) {
            dispositivos = argv[++i];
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

    FILE *f_disp_tmp = NULL;
    if (dispositivos) {
        f_disp_tmp = tmpfile();
        if (!f_disp_tmp) {
            free(bytes);
            if (f_texto) fclose(f_texto);
            fprintf(stderr, "cf88_extrair: erro ao criar arquivo temporario de dispositivos\n");
            return 1;
        }
    }

    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    Cf88ResumoDispositivos resumo_disp;
    memset(&resumo_disp, 0, sizeof(resumo_disp));
    int rc = cf88_extrair_html_dispositivos(bytes, tam, &idx, f_texto, f_disp_tmp, &resumo_disp);
    free(bytes);
    if (f_texto) fclose(f_texto);

    if (rc != 0) {
        if (f_disp_tmp) fclose(f_disp_tmp);
        cf88_indice_liberar(&idx);
        fprintf(stderr, "cf88_extrair: erro durante parsing HTML\n");
        return 1;
    }
    if (revogacoes && aplicar_revogacoes(&idx, revogacoes) != 0) {
        if (f_disp_tmp) fclose(f_disp_tmp);
        cf88_indice_liberar(&idx);
        return 1;
    }

    if (f_disp_tmp) {
        rc = gravar_dispositivos(dispositivos, entrada, sha256, &resumo_disp, f_disp_tmp, &idx);
        fclose(f_disp_tmp);
        if (rc != 0) {
            cf88_indice_liberar(&idx);
            fprintf(stderr, "cf88_extrair: erro ao gravar dispositivos em '%s'\n", dispositivos);
            return 1;
        }
        printf("cf88_extrair: %zu dispositivos (%zu vigentes, %zu duplicados, %zu nao identificados) -> %s\n",
               resumo_disp.total, resumo_disp.vigentes, resumo_disp.duplicados,
               resumo_disp.nao_identificados, dispositivos);
        if (resumo_disp.primeiro_problema[0] != '\0') {
            fprintf(stderr, "cf88_extrair: primeiro problema: %s\n", resumo_disp.primeiro_problema);
        }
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
