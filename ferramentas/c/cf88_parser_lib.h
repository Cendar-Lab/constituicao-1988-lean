#ifndef CF88_PARSER_LIB_H
#define CF88_PARSER_LIB_H

#include <stddef.h>
#include <stdio.h>

typedef enum {
    CF88_PARTE_PERMANENTE = 0,
    CF88_PARTE_ADCT = 1
} Cf88Parte;

typedef struct {
    Cf88Parte parte;
    unsigned int numero;
    char sufixo;       /* '\0' se sem sufixo, ou 'A'..'Z' (ex.: Art. 156-A) */
    char titulo[16];   /* "I".."IX" ou "ADCT" */
    int vigente;       /* 1 = vigente, 0 = revogado */
    unsigned int paragrafos;
    unsigned int incisos;
    unsigned int alineas;
    unsigned int ec_ref; /* maior numero de EC citado no artigo (0 = original) */
    char resumo[160];  /* inicio do caput normalizado em UTF-8 */
} Cf88ArtigoIndice;

typedef struct {
    Cf88ArtigoIndice *artigos;
    size_t n_artigos;
    size_t cap_artigos;
    size_t total_permanente;
    size_t total_adct;
    size_t total_revogados;
    unsigned int ec_max;
} Cf88IndiceOficial;

void cf88_indice_init(Cf88IndiceOficial *idx);
void cf88_indice_liberar(Cf88IndiceOficial *idx);

/* Converte HTML (UTF-8 ou Windows-1252/ISO-8859-1) em blocos de texto UTF-8 normalizados
   (um bloco por linha) e extrai o indice constitucional estruturado.
   Se `out_texto` != NULL, grava cada bloco normalizado nesse stream. */
int cf88_extrair_html_buffer(
    const unsigned char *html,
    size_t tamanho,
    Cf88IndiceOficial *idx,
    FILE *out_texto
);

/* Formata codigo do artigo (ex.: "1", "60", "156-A"). */
void cf88_artigo_formatar(const Cf88ArtigoIndice *art, char out[32]);

/* Escreve o indice em formato TSV deterministico. */
int cf88_indice_escrever_tsv(
    const Cf88IndiceOficial *idx,
    const char *caminho_fonte,
    const char *sha256_fonte,
    FILE *out
);

#endif /* CF88_PARSER_LIB_H */
