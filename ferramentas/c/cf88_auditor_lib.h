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
    size_t arquivos_lean;
    size_t arquivos_c;
    size_t arquivos_python;

    Cf88Tag *tags;
    size_t n_tags;
    size_t cap_tags;

    Cf88Ocorrencia *ocorrencias;
    size_t n_ocorrencias;
    size_t cap_ocorrencias;

    size_t total_erros;
    size_t total_avisos;
} Cf88Relatorio;

void cf88_relatorio_init(Cf88Relatorio *rel);
void cf88_relatorio_liberar(Cf88Relatorio *rel);
const char *cf88_status_nome(Cf88Status st);

/* Audita um buffer de código Lean 4 em memória (útil para arquivos e testes unitários). */
int cf88_auditar_buffer_lean(
    Cf88Relatorio *rel,
    const char *caminho_relativo,
    const char *conteudo,
    size_t tamanho,
    int exigir_tag
);

/* Audita recursivamente um diretório do repositório. */
int cf88_auditar_diretorio(Cf88Relatorio *rel, const char *raiz);

/* Verifica IDs duplicados nas tags coletadas. */
void cf88_verificar_ids_duplicados(Cf88Relatorio *rel);

/* Ordena as tags por caminho e linha para emissão determinística. */
void cf88_ordenar_tags(Cf88Relatorio *rel);

#endif /* CF88_AUDITOR_LIB_H */
