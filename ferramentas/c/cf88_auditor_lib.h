#ifndef CF88_AUDITOR_LIB_H
#define CF88_AUDITOR_LIB_H

#include <stddef.h>

typedef enum {
    CF88_STATUS_INVALIDO = 0,
    CF88_STATUS_ESBOCO,
    CF88_STATUS_FORMALIZADO,
    CF88_STATUS_REVISADO,
    CF88_STATUS_AUDITADO
} Cf88Status;

typedef struct {
    char *caminho;
    size_t linha;
    char *id;
    char *art;
    Cf88Status status;
    char *ec;
    char *fonte;
} Cf88Tag;

typedef struct {
    char *caminho;
    size_t linha;
    char *codigo;
    char *mensagem;
    int e_aviso;
} Cf88Ocorrencia;

typedef struct {
    char parte[16];     /* "permanente" ou "adct" */
    char artigo[32];    /* "1", "60", "156-A" */
    int vigente;
    Cf88Status melhor_status;
    int parcial;        /* 1 se apenas um paragrafo/inciso (ex.: art-60-p4) */
} Cf88ArtigoCobertura;

typedef struct {
    size_t arquivos_lean;
    size_t arquivos_c;
    size_t arquivos_python;

    size_t total_teoremas;
    size_t total_definicoes;
    size_t total_tipos;

    Cf88Tag *tags;
    size_t n_tags;
    size_t cap_tags;

    Cf88Ocorrencia *ocorrencias;
    size_t n_ocorrencias;
    size_t cap_ocorrencias;

    char **fontes_manifesto;
    size_t n_fontes_manifesto;
    int manifesto_carregado;

    Cf88ArtigoCobertura *indice;
    size_t n_indice;
    size_t total_perm_indice;
    size_t total_adct_indice;
    int indice_carregado;

    size_t total_erros;
    size_t total_avisos;
} Cf88Relatorio;

void cf88_relatorio_init(Cf88Relatorio *rel);
void cf88_relatorio_liberar(Cf88Relatorio *rel);
const char *cf88_status_nome(Cf88Status st);

/* Carrega entradas de fontes/MANIFESTO.sha256 para validar o campo `fonte=` das tags @cf88. */
int cf88_carregar_manifesto(Cf88Relatorio *rel, const char *caminho_manifesto);

/* Carrega fontes/indice-oficial.tsv para validar referencias `art=` e calcular cobertura. */
int cf88_carregar_indice_tsv(Cf88Relatorio *rel, const char *caminho_tsv);

/* Audita um buffer de codigo Lean 4 em memoria. */
int cf88_auditar_buffer_lean(
    Cf88Relatorio *rel,
    const char *caminho_relativo,
    const char *conteudo,
    size_t tamanho,
    int exigir_tag
);

/* Audita recursivamente um diretorio do repositorio. */
int cf88_auditar_diretorio(Cf88Relatorio *rel, const char *raiz);

/* Verifica IDs duplicados, fontes contra manifesto e artigos contra indice oficial. */
void cf88_verificar_consistencia_global(Cf88Relatorio *rel);

/* Ordena as tags por caminho e linha para emissao deterministica. */
void cf88_ordenar_tags(Cf88Relatorio *rel);

#endif /* CF88_AUDITOR_LIB_H */
