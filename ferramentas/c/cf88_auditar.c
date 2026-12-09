#include "cf88_auditor_lib.h"

#include <stdio.h>
#include <string.h>

static void imprimir_uso(const char *prog) {
    fprintf(stderr,
            "Uso:\n"
            "  %s [--estrito] [--tabela] [diretorio]\n",
            prog);
}

static void imprimir_tabela(const Cf88Relatorio *rel) {
    size_t c_esboco = 0u, c_form = 0u, c_rev = 0u, c_aud = 0u;
    printf("| ID | Dispositivo | Status | EC | Fonte | Arquivo |\n");
    printf("|---|---|---|---|---|---|\n");
    for (size_t i = 0u; i < rel->n_tags; ++i) {
        const Cf88Tag *t = &rel->tags[i];
        switch (t->status) {
            case CF88_STATUS_ESBOCO:      ++c_esboco; break;
            case CF88_STATUS_FORMALIZADO: ++c_form;   break;
            case CF88_STATUS_REVISADO:    ++c_rev;    break;
            case CF88_STATUS_AUDITADO:    ++c_aud;    break;
            default: break;
        }
        printf("| `%s` | %s | `%s` | %s | %s | `%s:%zu` |\n",
               t->id, t->art, cf88_status_nome(t->status), t->ec, t->fonte, t->caminho, t->linha);
    }
    printf("\nResumo: %zu unidades (@cf88) — esboco: %zu, formalizado: %zu, revisado: %zu, auditado: %zu.\n",
           rel->n_tags, c_esboco, c_form, c_rev, c_aud);
}

int main(int argc, char **argv) {
    int estrito = 0;
    int tabela = 0;
    const char *raiz = ".";

    for (int i = 1; i < argc; ++i) {
        if (strcmp(argv[i], "--estrito") == 0) {
            estrito = 1;
        } else if (strcmp(argv[i], "--tabela") == 0) {
            tabela = 1;
        } else if (strcmp(argv[i], "-h") == 0 || strcmp(argv[i], "--help") == 0) {
            imprimir_uso(argv[0]);
            return 0;
        } else if (argv[i][0] == '-') {
            fprintf(stderr, "cf88_auditar: opcao desconhecida '%s'\n", argv[i]);
            imprimir_uso(argv[0]);
            return 2;
        } else {
            raiz = argv[i];
        }
    }

    Cf88Relatorio rel;
    cf88_relatorio_init(&rel);

    if (cf88_auditar_diretorio(&rel, raiz) != 0) {
        fprintf(stderr, "cf88_auditar: falha ao varrer '%s'\n", raiz);
        cf88_relatorio_liberar(&rel);
        return 2;
    }

    if (tabela) {
        imprimir_tabela(&rel);
    } else {
        for (size_t i = 0u; i < rel.n_ocorrencias; ++i) {
            const Cf88Ocorrencia *oc = &rel.ocorrencias[i];
            fprintf(stderr, "[%s] %s:%zu (%s): %s\n",
                    oc->e_aviso ? "AVISO" : "ERRO",
                    oc->caminho, oc->linha, oc->codigo, oc->mensagem);
        }
        printf("cf88_auditar: %zu .lean, %zu .c/.h, %zu .py, %zu tags @cf88, %zu erros, %zu avisos\n",
               rel.arquivos_lean, rel.arquivos_c, rel.arquivos_python,
               rel.n_tags, rel.total_erros, rel.total_avisos);
    }

    int falhou = (rel.total_erros > 0u) || (estrito && rel.total_avisos > 0u);
    cf88_relatorio_liberar(&rel);
    return falhou ? 1 : 0;
}
