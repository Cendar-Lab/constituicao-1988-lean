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
    unsigned int ec_inclusao; /* EC da nota "(Artigo acrescido ..." ou "(Caput do artigo acrescido ..."; 0 = sem nota */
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
    char revogacoes_info[256]; /* linha de proveniencia das revogacoes externas ('' se nenhuma) */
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

/* Resumo da extracao de dispositivos (caput, paragrafos, incisos e alineas). */
typedef struct {
    size_t total;
    size_t vigentes;
    size_t duplicados;        /* identificador repetido dentro do mesmo artigo */
    size_t nao_identificados; /* bloco reconhecido como paragrafo ou inciso sem rotulo legivel */
    char primeiro_problema[128];
} Cf88ResumoDispositivos;

/* Igual a cf88_extrair_html_buffer. Se `out_dispositivos` != NULL, grava uma linha TSV por
   dispositivo: parte, artigo, identificador, tipo, rotulo, vigente (1/0) e texto normalizado.
   O identificador segue a parte especifica da URN LexML: art60_cpt, art60_par4_inc1,
   art29-1 (art. 29-A), par1u (paragrafo unico), aliN (alinea). O cabecalho fica com quem chama. */
int cf88_extrair_html_dispositivos(
    const unsigned char *html,
    size_t tamanho,
    Cf88IndiceOficial *idx,
    FILE *out_texto,
    FILE *out_dispositivos,
    Cf88ResumoDispositivos *out_resumo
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

typedef struct {
    size_t base_permanente;
    size_t base_adct;
    size_t alvo_permanente;
    size_t alvo_adct;

    size_t inalterados;
    size_t alterados;
    size_t acrescidos_permanente;
    size_t acrescidos_adct;
    size_t revogados_no_alvo;
    size_t removidos;

    size_t base_paragrafos;
    size_t base_incisos;
    size_t base_alineas;
    size_t alvo_paragrafos;
    size_t alvo_incisos;
    size_t alvo_alineas;
} Cf88ResumoComparacao;

/* Compara dois indices oficiais (ex.: redacao original de 1988 vs. texto compilado atual).
   Se `out_md` != NULL, emite um relatorio enxuto em Markdown com as metricas e listas de artigos
   acrescidos e revogados. */
int cf88_comparar_indices(
    const Cf88IndiceOficial *base,
    const Cf88IndiceOficial *alvo,
    const char *rotulo_base,
    const char *rotulo_alvo,
    Cf88ResumoComparacao *out_resumo,
    FILE *out_md
);

/* Revogacoes que a compilacao nao anota no proprio artigo (ex.: EC 126/2022, art. 9o).
   Marca `codigo` (ex.: "106", "111-A") da `parte` como revogado pela EC `ec` e grava `resumo`.
   Retorna 0 em sucesso, -1 se o artigo nao existe no indice e -2 se a fonte ja o registra como revogado
   (a entrada externa ficou obsoleta e deve sair do arquivo de revogacoes). */
int cf88_indice_revogar(
    Cf88IndiceOficial *idx,
    Cf88Parte parte,
    const char *codigo,
    unsigned int ec,
    const char *resumo
);

/* Vigencia de um artigo no indice: 1 vigente, 0 revogado, -1 se `codigo` (ex.: "111-A") nao existe na `parte`.
   O cf88_extrair usa para que os dispositivos de um artigo revogado saiam como nao vigentes. */
int cf88_indice_artigo_vigente(const Cf88IndiceOficial *idx, Cf88Parte parte, const char *codigo);

/* Linha de dispositivo (parte, artigo, dispositivo, tipo, rotulo, vigente, texto, sem o '\n') cujo artigo esta
   revogado no indice: troca vigente "1" por "0" na propria linha. Retorna 1 se trocou, 0 se nao e -1 se
   a linha esta fora do formato ou o artigo nao existe no indice. */
int cf88_dispositivo_ajustar_vigencia(char *linha, const Cf88IndiceOficial *idx);

/* Confere no HTML de uma norma a revogacao expressa de `codigo` do ADCT: algum bloco de texto
   precisa conter "Ficam revogados", "Ato das Disposi" e o codigo como item da enumeracao
   ("111" nao casa com "111-A"). Retorna 1 se encontrou, 0 se nao, -1 em erro. */
int cf88_norma_revoga_artigo_adct(const unsigned char *html, size_t tamanho, const char *codigo);

#endif /* CF88_PARSER_LIB_H */
