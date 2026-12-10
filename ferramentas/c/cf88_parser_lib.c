#define _POSIX_C_SOURCE 200809L

#include "cf88_parser_lib.h"

#include <ctype.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    char *dados;
    size_t len;
    size_t cap;
} StrBuf;

static int sb_garantir(StrBuf *sb, size_t extra) {
    if (sb->len + extra + 1u <= sb->cap) {
        return 0;
    }
    size_t nova = sb->cap == 0u ? 256u : sb->cap * 2u;
    while (nova < sb->len + extra + 1u) {
        nova *= 2u;
    }
    char *p = (char *)realloc(sb->dados, nova);
    if (!p) {
        return -1;
    }
    sb->dados = p;
    sb->cap = nova;
    return 0;
}

static int sb_push_char(StrBuf *sb, char c) {
    if (sb_garantir(sb, 1u) != 0) return -1;
    sb->dados[sb->len++] = c;
    sb->dados[sb->len] = '\0';
    return 0;
}

static int sb_push_utf8(StrBuf *sb, uint32_t cp) {
    if (cp == 0x00A0u || cp == '\t' || cp == '\r' || cp == '\n' || cp == ' ') {
        /* Normaliza espacos em branco para um unico espaco */
        if (sb->len > 0u && sb->dados[sb->len - 1u] != ' ') {
            return sb_push_char(sb, ' ');
        }
        return 0;
    }
    if (cp < 0x80u) {
        return sb_push_char(sb, (char)cp);
    } else if (cp < 0x800u) {
        if (sb_garantir(sb, 2u) != 0) return -1;
        sb->dados[sb->len++] = (char)(0xC0u | (cp >> 6));
        sb->dados[sb->len++] = (char)(0x80u | (cp & 0x3Fu));
        sb->dados[sb->len] = '\0';
        return 0;
    } else if (cp < 0x10000u) {
        if (sb_garantir(sb, 3u) != 0) return -1;
        sb->dados[sb->len++] = (char)(0xE0u | (cp >> 12));
        sb->dados[sb->len++] = (char)(0x80u | ((cp >> 6) & 0x3Fu));
        sb->dados[sb->len++] = (char)(0x80u | (cp & 0x3Fu));
        sb->dados[sb->len] = '\0';
        return 0;
    } else if (cp <= 0x10FFFFu) {
        if (sb_garantir(sb, 4u) != 0) return -1;
        sb->dados[sb->len++] = (char)(0xF0u | (cp >> 18));
        sb->dados[sb->len++] = (char)(0x80u | ((cp >> 12) & 0x3Fu));
        sb->dados[sb->len++] = (char)(0x80u | ((cp >> 6) & 0x3Fu));
        sb->dados[sb->len++] = (char)(0x80u | (cp & 0x3Fu));
        sb->dados[sb->len] = '\0';
        return 0;
    }
    return 0;
}

static void sb_trim_fim(StrBuf *sb) {
    while (sb->len > 0u && sb->dados[sb->len - 1u] == ' ') {
        sb->dados[--sb->len] = '\0';
    }
}

/* Tabela Windows-1252 para 0x80..0x9F (0xA0..0xFF coincide com Unicode U+00A0..U+00FF) */
static const uint32_t WIN1252_80_9F[32] = {
    0x20AC, 0x0081, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
    0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0x008D, 0x017D, 0x008F,
    0x0090, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
    0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0x009D, 0x017E, 0x0178
};

static uint32_t decodificar_proximo_cp(const unsigned char *buf, size_t tam, size_t *pos) {
    unsigned char b0 = buf[*pos];
    if (b0 < 0x80u) {
        (*pos)++;
        return b0;
    }
    /* Tenta UTF-8 valido de 2, 3 ou 4 bytes */
    if ((b0 & 0xE0u) == 0xC0u && *pos + 1u < tam) {
        unsigned char b1 = buf[*pos + 1u];
        if ((b1 & 0xC0u) == 0x80u) {
            uint32_t cp = ((uint32_t)(b0 & 0x1Fu) << 6) | (uint32_t)(b1 & 0x3Fu);
            if (cp >= 0x80u) {
                *pos += 2u;
                return cp;
            }
        }
    } else if ((b0 & 0xF0u) == 0xE0u && *pos + 2u < tam) {
        unsigned char b1 = buf[*pos + 1u];
        unsigned char b2 = buf[*pos + 2u];
        if ((b1 & 0xC0u) == 0x80u && (b2 & 0xC0u) == 0x80u) {
            uint32_t cp = ((uint32_t)(b0 & 0x0Fu) << 12) |
                          ((uint32_t)(b1 & 0x3Fu) << 6) |
                          (uint32_t)(b2 & 0x3Fu);
            if (cp >= 0x800u) {
                *pos += 3u;
                return cp;
            }
        }
    } else if ((b0 & 0xF8u) == 0xF0u && *pos + 3u < tam) {
        unsigned char b1 = buf[*pos + 1u];
        unsigned char b2 = buf[*pos + 2u];
        unsigned char b3 = buf[*pos + 3u];
        if ((b1 & 0xC0u) == 0x80u && (b2 & 0xC0u) == 0x80u && (b3 & 0xC0u) == 0x80u) {
            uint32_t cp = ((uint32_t)(b0 & 0x07u) << 18) |
                          ((uint32_t)(b1 & 0x3Fu) << 12) |
                          ((uint32_t)(b2 & 0x3Fu) << 6) |
                          (uint32_t)(b3 & 0x3Fu);
            if (cp >= 0x10000u && cp <= 0x10FFFFu) {
                *pos += 4u;
                return cp;
            }
        }
    }
    /* Fallback Windows-1252 / ISO-8859-1 */
    (*pos)++;
    if (b0 <= 0x9Fu) {
        return WIN1252_80_9F[b0 - 0x80u];
    }
    return (uint32_t)b0;
}

typedef struct {
    const char *nome;
    uint32_t cp;
} EntidadeHtml;

static const EntidadeHtml ENTIDADES[] = {
    {"nbsp", 0x00A0}, {"amp", '&'}, {"lt", '<'}, {"gt", '>'},
    {"quot", '"'}, {"apos", '\''}, {"ordm", 0x00BA}, {"ordf", 0x00AA},
    {"sect", 0x00A7}, {"deg", 0x00B0}, {"ndash", 0x2013}, {"mdash", 0x2014},
    {"lsquo", 0x2018}, {"rsquo", 0x2019}, {"ldquo", 0x201C}, {"rdquo", 0x201D},
    {"laquo", 0x00AB}, {"raquo", 0x00BB},
    {"aacute", 0x00E1}, {"Aacute", 0x00C1}, {"agrave", 0x00E0}, {"Agrave", 0x00C0},
    {"acirc",  0x00E2}, {"Acirc",  0x00C2}, {"atilde", 0x00E3}, {"Atilde", 0x00C3},
    {"eacute", 0x00E9}, {"Eacute", 0x00C9}, {"ecirc",  0x00EA}, {"Ecirc",  0x00CA},
    {"iacute", 0x00ED}, {"Iacute", 0x00CD},
    {"oacute", 0x00F3}, {"Oacute", 0x00D3}, {"ocirc",  0x00F4}, {"Ocirc",  0x00D4},
    {"otilde", 0x00F5}, {"Otilde", 0x00D5},
    {"uacute", 0x00FA}, {"Uacute", 0x00DA}, {"uuml",   0x00FC}, {"Uuml",   0x00DC},
    {"ccedil", 0x00E7}, {"Ccedil", 0x00C7}
};

static int decodificar_entidade(const unsigned char *buf, size_t tam, size_t *pos, uint32_t *out_cp) {
    /* *pos aponta para '&' */
    size_t ini = *pos + 1u;
    size_t fim = ini;
    while (fim < tam && fim - ini < 16u && buf[fim] != ';' && buf[fim] != '<' && buf[fim] != '&' && buf[fim] != ' ') {
        ++fim;
    }
    if (fim >= tam || buf[fim] != ';' || fim == ini) {
        return 0;
    }
    size_t len = fim - ini;
    if (buf[ini] == '#') {
        unsigned long val = 0ul;
        if (len >= 2u && (buf[ini + 1u] == 'x' || buf[ini + 1u] == 'X')) {
            for (size_t k = ini + 2u; k < fim; ++k) {
                unsigned char ch = buf[k];
                if (!isxdigit(ch)) return 0;
                val = val * 16ul + (unsigned long)(isdigit(ch) ? ch - '0' : (tolower(ch) - 'a' + 10));
            }
        } else {
            for (size_t k = ini + 1u; k < fim; ++k) {
                unsigned char ch = buf[k];
                if (!isdigit(ch)) return 0;
                val = val * 10ul + (unsigned long)(ch - '0');
            }
        }
        if (val > 0ul && val <= 0x10FFFFul) {
            *out_cp = (uint32_t)val;
            *pos = fim + 1u;
            return 1;
        }
        return 0;
    }

    for (size_t e = 0u; e < sizeof(ENTIDADES) / sizeof(ENTIDADES[0]); ++e) {
        if (strlen(ENTIDADES[e].nome) == len && memcmp(buf + ini, ENTIDADES[e].nome, len) == 0) {
            *out_cp = ENTIDADES[e].cp;
            *pos = fim + 1u;
            return 1;
        }
    }
    return 0;
}

static int tag_igual_ci(const char *tag, const char *alvo) {
    while (*tag && *alvo) {
        if (tolower((unsigned char)*tag) != tolower((unsigned char)*alvo)) return 0;
        ++tag;
        ++alvo;
    }
    return *tag == '\0' && *alvo == '\0';
}

static int tag_e_bloco(const char *tag) {
    return tag_igual_ci(tag, "p") || tag_igual_ci(tag, "div") ||
           tag_igual_ci(tag, "br") || tag_igual_ci(tag, "tr") ||
           tag_igual_ci(tag, "li") || tag_igual_ci(tag, "h1") ||
           tag_igual_ci(tag, "h2") || tag_igual_ci(tag, "h3") ||
           tag_igual_ci(tag, "h4") || tag_igual_ci(tag, "h5") ||
           tag_igual_ci(tag, "h6");
}

static int tag_e_ignorada(const char *tag) {
    return tag_igual_ci(tag, "head") || tag_igual_ci(tag, "style") ||
           tag_igual_ci(tag, "script") || tag_igual_ci(tag, "strike") ||
           tag_igual_ci(tag, "del") || tag_igual_ci(tag, "s");
}

/* --- Maquina de estados constitucional --- */

typedef struct {
    Cf88Parte parte;
    int em_corpo;
    int encerrado;
    char titulo_atual[16];
    int tem_artigo_atual;
    size_t idx_artigo_atual;

    /* Dispositivos (ativo apenas se out_disp != NULL) */
    FILE *out_disp;
    Cf88ResumoDispositivos resumo_disp;
    char disp_parte[16];
    char disp_cod[32];
    char disp_artigo[32];
    char disp_par[32];
    char disp_inc[32];
    int disp_artigo_vigente;
    int disp_par_vigente;
    int disp_inc_vigente;
    char (*disp_ids)[128];
    size_t disp_n_ids;
    size_t disp_cap_ids;
} EstadoParser;

void cf88_indice_init(Cf88IndiceOficial *idx) {
    memset(idx, 0, sizeof(*idx));
}

void cf88_indice_liberar(Cf88IndiceOficial *idx) {
    if (!idx) return;
    free(idx->artigos);
    memset(idx, 0, sizeof(*idx));
}

void cf88_artigo_formatar(const Cf88ArtigoIndice *art, char out[32]) {
    if (art->sufixo != '\0') {
        snprintf(out, 32u, "%u-%c", art->numero, art->sufixo);
    } else {
        snprintf(out, 32u, "%u", art->numero);
    }
}

static int adicionar_artigo(Cf88IndiceOficial *idx, const Cf88ArtigoIndice *novo) {
    if (idx->n_artigos == idx->cap_artigos) {
        size_t cap = idx->cap_artigos == 0u ? 128u : idx->cap_artigos * 2u;
        Cf88ArtigoIndice *arr = (Cf88ArtigoIndice *)realloc(idx->artigos, cap * sizeof(Cf88ArtigoIndice));
        if (!arr) return -1;
        idx->artigos = arr;
        idx->cap_artigos = cap;
    }
    idx->artigos[idx->n_artigos++] = *novo;
    if (novo->parte == CF88_PARTE_PERMANENTE) {
        idx->total_permanente++;
    } else {
        idx->total_adct++;
    }
    if (!novo->vigente) {
        idx->total_revogados++;
    }
    return 0;
}

static void copiar_resumo_utf8(char dest[160], const char *src) {
    size_t max_bytes = 140u;
    size_t len = strlen(src);
    if (len <= max_bytes) {
        memcpy(dest, src, len + 1u);
    } else {
        size_t corte = max_bytes;
        /* Nao corta no meio de um caractere UTF-8 multibyte */
        while (corte > 0u && (((unsigned char)src[corte] & 0xC0u) == 0x80u)) {
            --corte;
        }
        memcpy(dest, src, corte);
        dest[corte] = '\0';
    }
    /* Remove tabs para nao quebrar TSV */
    for (char *p = dest; *p; ++p) {
        if (*p == '\t' || *p == '\r' || *p == '\n') *p = ' ';
    }
}

static int comeca_com_ci_ascii(const char *s, const char *pref) {
    while (*pref) {
        if (tolower((unsigned char)*s) != tolower((unsigned char)*pref)) return 0;
        ++s;
        ++pref;
    }
    return 1;
}

static unsigned int extrair_maior_ec_no_bloco(const char *s) {
    unsigned int maior = 0u;
    const char *p = s;
    while (*p) {
        if (comeca_com_ci_ascii(p, "Emenda Constitucional")) {
            const char *q = p + strlen("Emenda Constitucional");
            /* Pula " de Revisao", " nº ", etc., procurando numero dentro de 30 bytes */
            int revisao = 0;
            if (comeca_com_ci_ascii(q, " de Revis")) {
                revisao = 1;
            }
            size_t passos = 0u;
            while (*q && passos < 32u && !isdigit((unsigned char)*q)) {
                ++q;
                ++passos;
            }
            if (!revisao && isdigit((unsigned char)*q)) {
                unsigned int num = 0u;
                while (isdigit((unsigned char)*q) && num < 10000u) {
                    num = num * 10u + (unsigned int)(*q - '0');
                    ++q;
                }
                /* Filtra anos como 1998/2026: ECs brasileiras estao abaixo de 1000 */
                if (num > 0u && num < 1000u && num > maior) {
                    maior = num;
                }
            }
            p = q;
            continue;
        }
        ++p;
    }
    return maior;
}

/* EC que acrescentou o artigo, lida da primeira nota de inclusao do proprio artigo:
   "(Artigo acrescido pela Emenda Constitucional nº N" ou "Caput do artigo acrescido pela ...".
   Notas de paragrafo, inciso ou alinea nao contam. Retorna 0 se nao houver nota. */
static unsigned int extrair_ec_inclusao_artigo(const char *s) {
    static const char *const marcas[] = {
        "(Artigo acrescido pela Emenda Constitucional",
        " do artigo acrescido pela Emenda Constitucional"
    };
    for (const char *p = s; *p; ++p) {
        for (size_t m = 0u; m < sizeof(marcas) / sizeof(marcas[0]); ++m) {
            if (!comeca_com_ci_ascii(p, marcas[m])) continue;
            const char *q = p + strlen(marcas[m]);
            size_t passos = 0u;
            while (*q && passos < 16u && !isdigit((unsigned char)*q)) {
                ++q;
                ++passos;
            }
            unsigned int num = 0u;
            while (isdigit((unsigned char)*q) && num < 10000u) {
                num = num * 10u + (unsigned int)(*q - '0');
                ++q;
            }
            if (num > 0u && num < 1000u) return num;
        }
    }
    return 0u;
}

static int parse_titulo_linha(const char *s, char out_titulo[16]) {
    /* Casa "TÍTULO I" .. "TÍTULO IX" (UTF-8: T\xC3\x8DTULO) */
    const char *p = NULL;
    if (strncmp(s, "T\xC3\x8DTULO ", 8u) == 0) {
        p = s + 8;
    } else if (strncmp(s, "TITULO ", 7u) == 0) {
        p = s + 7;
    } else {
        return 0;
    }
    while (*p == ' ') ++p;
    size_t n = 0u;
    while (p[n] && (p[n] == 'I' || p[n] == 'V' || p[n] == 'X') && n < 8u) {
        ++n;
    }
    if (n == 0u || (p[n] != '\0' && p[n] != ' ' && p[n] != '-')) {
        return 0;
    }
    memcpy(out_titulo, p, n);
    out_titulo[n] = '\0';
    return 1;
}

static int e_cabecalho_adct(const char *s) {
    size_t len = strlen(s);
    if (len < 30u || len > 70u) return 0;
    return strcmp(s, "Ato das Disposições Constitucionais Transitórias") == 0 ||
           strncmp(s, "ATO DAS DISPOSI", 15u) == 0;
}

static int parse_inicio_artigo(const char *s, unsigned int *out_num, char *out_suf, const char **out_resto) {
    /* Casa exatamente inicio de bloco: "Art. <num>[-<A>][º|°|.] <resto>" */
    if (strncmp(s, "Art.", 4u) != 0) {
        return 0;
    }
    const char *p = s + 4;
    while (*p == ' ') ++p;
    if (!isdigit((unsigned char)*p)) {
        return 0;
    }
    unsigned int num = 0u;
    while (isdigit((unsigned char)*p) && num < 10000u) {
        num = num * 10u + (unsigned int)(*p - '0');
        ++p;
    }
    if (num == 0u || num > 500u) {
        return 0;
    }

    char suf = '\0';
    if (*p == '-' && isupper((unsigned char)p[1])) {
        suf = p[1];
        p += 2;
    }

    /* Consome ordinal º (\xC2\xBA), ° (\xC2\xB0) e/ou ponto '.' */
    if ((unsigned char)p[0] == 0xC2u && ((unsigned char)p[1] == 0xBAu || (unsigned char)p[1] == 0xB0u)) {
        p += 2;
    }
    if (*p == '.') {
        ++p;
    }
    if ((unsigned char)p[0] == 0xC2u && ((unsigned char)p[1] == 0xBAu || (unsigned char)p[1] == 0xB0u)) {
        p += 2;
    }
    if (*p != ' ' && *p != '\0') {
        return 0;
    }
    while (*p == ' ') ++p;

    *out_num = num;
    *out_suf = suf;
    *out_resto = p;
    return 1;
}

static int e_paragrafo_inicio(const char *s) {
    /* § (\xC2\xA7) ou "Parágrafo único" */
    if ((unsigned char)s[0] == 0xC2u && (unsigned char)s[1] == 0xA7u) {
        return 1;
    }
    if (strncmp(s, "Par\xC3\xA1grafo \xC3\xBAnico", 17u) == 0 ||
        strncmp(s, "Paragrafo unico", 15u) == 0) {
        return 1;
    }
    return 0;
}

static int e_inciso_inicio(const char *s) {
    size_t i = 0u;
    while (s[i] && (s[i] == 'I' || s[i] == 'V' || s[i] == 'X' || s[i] == 'L' || s[i] == 'C')) {
        ++i;
    }
    if (i == 0u || i > 8u) return 0;
    while (s[i] == ' ') ++i;
    if (s[i] == '-') return 1;
    /* en-dash \xE2\x80\x93 ou em-dash \xE2\x80\x94 */
    if ((unsigned char)s[i] == 0xE2u && (unsigned char)s[i + 1u] == 0x80u &&
        ((unsigned char)s[i + 2u] == 0x93u || (unsigned char)s[i + 2u] == 0x94u)) {
        return 1;
    }
    return 0;
}

static int e_alinea_inicio(const char *s) {
    return islower((unsigned char)s[0]) && s[1] == ')' && (s[2] == ' ' || s[2] == '\0');
}

static int texto_e_revogado(const char *resto) {
    if (comeca_com_ci_ascii(resto, "(Revogad") ||
        comeca_com_ci_ascii(resto, "(Suprimid") ||
        comeca_com_ci_ascii(resto, "(Vetad")) {
        return 1;
    }

    /* No ADCT, a Camara conserva notas de inclusao e revogacao no mesmo bloco. */
    const char *inicio = "(Artigo acrescido pela Emenda Constitucional ";
    const char *revogacao = ", e revogado pela Emenda Constitucional ";
    if (!comeca_com_ci_ascii(resto, inicio)) return 0;
    const char *fim = strchr(resto, ')');
    if (!fim || fim[1] != '\0') return 0;
    for (const char *p = resto + strlen(inicio); p < fim; ++p) {
        if (comeca_com_ci_ascii(p, revogacao)) return 1;
    }
    return 0;
}

/* --- Dispositivos: identificadores no padrao da parte especifica da URN LexML --- */

/* Paragrafo, inciso ou alinea cujo texto inteiro e uma nota de inclusao e revogacao, como
   "(Inciso acrescido pela Emenda Constitucional nº 86, de 2015, e revogado pela ...)". */
static int dispositivo_revogado(const char *resto) {
    if (texto_e_revogado(resto)) return 1;
    if (resto[0] != '(') return 0;
    const char *fim = strchr(resto, ')');
    if (!fim || fim[1] != '\0') return 0;
    for (const char *p = resto + 1; p < fim; ++p) {
        if (comeca_com_ci_ascii(p, ", e revogad")) return 1;
    }
    return 0;
}

static int romano_valor(char c) {
    switch (c) {
        case 'I': return 1;
        case 'V': return 5;
        case 'X': return 10;
        case 'L': return 50;
        case 'C': return 100;
        default: return 0;
    }
}

/* Numeral romano de ate 8 caracteres; 0 se invalido. */
static unsigned int romano_para_uint(const char *s, size_t n) {
    int total = 0;
    for (size_t k = 0u; k < n; ++k) {
        int v = romano_valor(s[k]);
        int prox = (k + 1u < n) ? romano_valor(s[k + 1u]) : 0;
        if (v == 0) return 0u;
        total += (v < prox) ? -v : v;
    }
    return total > 0 ? (unsigned int)total : 0u;
}

/* Sufixo de letra apos hifen ("-A" -> 1, "-B" -> 2), como em "§ 4º-A" ou "XLVI-A". */
static unsigned int ler_sufixo_letra(const char **p) {
    const char *q = *p;
    if (q[0] == '-' && isupper((unsigned char)q[1]) &&
        (q[2] == ' ' || q[2] == '.' || q[2] == '-' || q[2] == '\0')) {
        *p = q + 2;
        return (unsigned int)(q[1] - 'A' + 1);
    }
    return 0u;
}

static void copiar_rotulo(char dest[32], const char *ini, size_t len) {
    if (len > 31u) len = 31u;
    memcpy(dest, ini, len);
    dest[len] = '\0';
}

/* "§ 4º", "§ 10.", "§ 4º-A." ou "Parágrafo único." */
static int parse_rotulo_paragrafo(const char *s, char id[32], char rotulo[32], const char **resto) {
    const char *p = NULL;
    if ((unsigned char)s[0] == 0xC2u && (unsigned char)s[1] == 0xA7u) {
        p = s + 2;
        while (*p == ' ') ++p;
        if (!isdigit((unsigned char)*p)) return 0;
        unsigned int num = 0u;
        while (isdigit((unsigned char)*p) && num < 1000u) {
            num = num * 10u + (unsigned int)(*p - '0');
            ++p;
        }
        if ((unsigned char)p[0] == 0xC2u && ((unsigned char)p[1] == 0xBAu || (unsigned char)p[1] == 0xB0u)) {
            p += 2;
        }
        unsigned int suf = ler_sufixo_letra(&p);
        copiar_rotulo(rotulo, s, (size_t)(p - s));
        if (*p == '.') ++p;
        if (*p != ' ' && *p != '\0') return 0;
        while (*p == ' ') ++p;
        if (suf) {
            snprintf(id, 32u, "par%u-%u", num, suf);
        } else {
            snprintf(id, 32u, "par%u", num);
        }
        *resto = p;
        return 1;
    }
    if (strncmp(s, "Par\xC3\xA1grafo \xC3\xBAnico", 17u) == 0) {
        p = s + 17;
    } else if (strncmp(s, "Paragrafo unico", 15u) == 0) {
        p = s + 15;
    } else {
        return 0;
    }
    copiar_rotulo(rotulo, s, (size_t)(p - s));
    if (*p == '.') ++p;
    while (*p == ' ') ++p;
    snprintf(id, 32u, "par1u");
    *resto = p;
    return 1;
}

/* "IV - texto", "XLVI-A - texto" (hifen, meia-risca ou travessao) */
static int parse_rotulo_inciso(const char *s, char id[32], char rotulo[32], const char **resto) {
    size_t n = 0u;
    while (s[n] == 'I' || s[n] == 'V' || s[n] == 'X' || s[n] == 'L' || s[n] == 'C') ++n;
    if (n == 0u || n > 8u) return 0;
    unsigned int num = romano_para_uint(s, n);
    if (num == 0u) return 0;
    const char *p = s + n;
    unsigned int suf = ler_sufixo_letra(&p);
    copiar_rotulo(rotulo, s, (size_t)(p - s));
    while (*p == ' ') ++p;
    if (*p == '-') {
        ++p;
    } else if ((unsigned char)p[0] == 0xE2u && (unsigned char)p[1] == 0x80u &&
               ((unsigned char)p[2] == 0x93u || (unsigned char)p[2] == 0x94u)) {
        p += 3;
    } else {
        return 0;
    }
    while (*p == ' ') ++p;
    if (suf) {
        snprintf(id, 32u, "inc%u-%u", num, suf);
    } else {
        snprintf(id, 32u, "inc%u", num);
    }
    *resto = p;
    return 1;
}

static void disp_registrar_problema(EstadoParser *est, const char *motivo, const char *detalhe) {
    if (est->resumo_disp.primeiro_problema[0] == '\0') {
        snprintf(est->resumo_disp.primeiro_problema, sizeof(est->resumo_disp.primeiro_problema),
                 "%s %s art. %s: %.40s", motivo, est->disp_parte, est->disp_cod, detalhe);
    }
}

static int disp_emitir(EstadoParser *est, const char *id, const char *tipo, const char *rotulo,
                       int vigente, const char *texto) {
    for (size_t k = 0u; k < est->disp_n_ids; ++k) {
        if (strcmp(est->disp_ids[k], id) == 0) {
            est->resumo_disp.duplicados++;
            disp_registrar_problema(est, "duplicado", id);
            break;
        }
    }
    if (est->disp_n_ids == est->disp_cap_ids) {
        size_t nova = est->disp_cap_ids ? est->disp_cap_ids * 2u : 64u;
        char (*novo)[128] = realloc(est->disp_ids, nova * sizeof(*novo));
        if (!novo) return -1;
        est->disp_ids = novo;
        est->disp_cap_ids = nova;
    }
    snprintf(est->disp_ids[est->disp_n_ids], sizeof(est->disp_ids[0]), "%s", id);
    est->disp_n_ids++;

    est->resumo_disp.total++;
    if (vigente) est->resumo_disp.vigentes++;
    fprintf(est->out_disp, "%s\t%s\t%s\t%s\t%s\t%d\t", est->disp_parte, est->disp_cod, id, tipo, rotulo,
            vigente ? 1 : 0);
    for (const char *p = texto; *p; ++p) {
        fputc((*p == '\t' || *p == '\r' || *p == '\n') ? ' ' : *p, est->out_disp);
    }
    fputc('\n', est->out_disp);
    return 0;
}

static int disp_iniciar_artigo(EstadoParser *est, const Cf88ArtigoIndice *art, const char *bloco) {
    snprintf(est->disp_parte, sizeof(est->disp_parte), "%s",
             art->parte == CF88_PARTE_ADCT ? "adct" : "permanente");
    cf88_artigo_formatar(art, est->disp_cod);
    if (art->sufixo) {
        snprintf(est->disp_artigo, sizeof(est->disp_artigo), "art%u-%u", art->numero,
                 (unsigned int)(art->sufixo - 'A' + 1));
    } else {
        snprintf(est->disp_artigo, sizeof(est->disp_artigo), "art%u", art->numero);
    }
    snprintf(est->disp_par, sizeof(est->disp_par), "cpt");
    est->disp_inc[0] = '\0';
    est->disp_artigo_vigente = art->vigente;
    est->disp_par_vigente = art->vigente;
    est->disp_inc_vigente = art->vigente;
    est->disp_n_ids = 0u;

    char id[128];
    snprintf(id, sizeof(id), "%s_cpt", est->disp_artigo);
    return disp_emitir(est, id, "caput", "caput", art->vigente, bloco);
}

static int disp_paragrafo(EstadoParser *est, const char *bloco) {
    char rel[32], rotulo[32], id[128];
    const char *resto = NULL;
    if (!parse_rotulo_paragrafo(bloco, rel, rotulo, &resto)) {
        est->resumo_disp.nao_identificados++;
        disp_registrar_problema(est, "paragrafo sem rotulo", bloco);
        return 0;
    }
    snprintf(est->disp_par, sizeof(est->disp_par), "%s", rel);
    est->disp_inc[0] = '\0';
    est->disp_par_vigente = est->disp_artigo_vigente && !dispositivo_revogado(resto);
    est->disp_inc_vigente = est->disp_par_vigente;
    snprintf(id, sizeof(id), "%s_%s", est->disp_artigo, est->disp_par);
    return disp_emitir(est, id, "paragrafo", rotulo, est->disp_par_vigente, bloco);
}

static int disp_inciso(EstadoParser *est, const char *bloco) {
    char rel[32], rotulo[32], id[128];
    const char *resto = NULL;
    if (!parse_rotulo_inciso(bloco, rel, rotulo, &resto)) {
        est->resumo_disp.nao_identificados++;
        disp_registrar_problema(est, "inciso sem rotulo", bloco);
        return 0;
    }
    snprintf(est->disp_inc, sizeof(est->disp_inc), "%s", rel);
    est->disp_inc_vigente = est->disp_par_vigente && !dispositivo_revogado(resto);
    snprintf(id, sizeof(id), "%s_%s_%s", est->disp_artigo, est->disp_par, est->disp_inc);
    return disp_emitir(est, id, "inciso", rotulo, est->disp_inc_vigente, bloco);
}

static int disp_alinea(EstadoParser *est, const char *bloco) {
    char id[128], rotulo[32];
    unsigned int ordem = (unsigned int)(bloco[0] - 'a' + 1);
    copiar_rotulo(rotulo, bloco, 1u);
    const char *resto = bloco + 2;
    while (*resto == ' ') ++resto;
    int pai_vigente = est->disp_inc[0] ? est->disp_inc_vigente : est->disp_par_vigente;
    int vigente = pai_vigente && !dispositivo_revogado(resto);
    if (est->disp_inc[0]) {
        snprintf(id, sizeof(id), "%s_%s_%s_ali%u", est->disp_artigo, est->disp_par, est->disp_inc, ordem);
    } else {
        snprintf(id, sizeof(id), "%s_%s_ali%u", est->disp_artigo, est->disp_par, ordem);
    }
    return disp_emitir(est, id, "alinea", rotulo, vigente, bloco);
}

static int processar_bloco(EstadoParser *est, Cf88IndiceOficial *idx, const char *bloco, FILE *out_texto) {
    if (out_texto) {
        fprintf(out_texto, "%s\n", bloco);
    }
    if (est->encerrado) {
        return 0;
    }

    unsigned int ec_bloco = extrair_maior_ec_no_bloco(bloco);
    if (ec_bloco > idx->ec_max) {
        idx->ec_max = ec_bloco;
    }

    /* Aceita tambem a publicacao autonoma do ADCT original. */
    if (est->parte == CF88_PARTE_PERMANENTE && e_cabecalho_adct(bloco)) {
        est->parte = CF88_PARTE_ADCT;
        snprintf(est->titulo_atual, sizeof(est->titulo_atual), "ADCT");
        est->tem_artigo_atual = 0;
        return 0;
    }

    /* Encerramento apos o ultimo artigo do ADCT (promulgacao e assinaturas) */
    if (est->parte == CF88_PARTE_ADCT && est->tem_artigo_atual &&
        (strncmp(bloco, "Bras\xC3\xADlia, 5 de outubro de 1988", 31u) == 0 ||
         strncmp(bloco, "Ulysses Guimar", 14u) == 0)) {
        est->encerrado = 1;
        return 0;
    }

    char tit[16];
    if (est->parte == CF88_PARTE_PERMANENTE && parse_titulo_linha(bloco, tit)) {
        est->em_corpo = 1;
        snprintf(est->titulo_atual, sizeof(est->titulo_atual), "%s", tit);
        return 0;
    }

    unsigned int num = 0u;
    char suf = '\0';
    const char *resto = NULL;
    if (parse_inicio_artigo(bloco, &num, &suf, &resto)) {
        /* Ignora eventuais referencias no preambulo antes do Art. 1 */
        if (!est->em_corpo && num != 1u) {
            return 0;
        }
        est->em_corpo = 1;
        if (est->titulo_atual[0] == '\0') {
            snprintf(est->titulo_atual, sizeof(est->titulo_atual),
                     est->parte == CF88_PARTE_ADCT ? "ADCT" : "I");
        }

        Cf88ArtigoIndice art;
        memset(&art, 0, sizeof(art));
        art.parte = est->parte;
        art.numero = num;
        art.sufixo = suf;
        snprintf(art.titulo, sizeof(art.titulo), "%s", est->titulo_atual);
        art.vigente = texto_e_revogado(resto) ? 0 : 1;
        art.ec_ref = ec_bloco;
        art.ec_inclusao = extrair_ec_inclusao_artigo(resto);
        copiar_resumo_utf8(art.resumo, resto);

        if (adicionar_artigo(idx, &art) != 0) {
            return -1;
        }
        est->tem_artigo_atual = 1;
        est->idx_artigo_atual = idx->n_artigos - 1u;
        if (est->out_disp && disp_iniciar_artigo(est, &art, bloco) != 0) {
            return -1;
        }
        return 0;
    }

    if (est->tem_artigo_atual) {
        Cf88ArtigoIndice *atual = &idx->artigos[est->idx_artigo_atual];
        if (atual->ec_inclusao == 0u) {
            atual->ec_inclusao = extrair_ec_inclusao_artigo(bloco);
        }
        if (ec_bloco > atual->ec_ref) {
            atual->ec_ref = ec_bloco;
        }
        int rc_disp = 0;
        if (e_paragrafo_inicio(bloco)) {
            atual->paragrafos++;
            if (est->out_disp) rc_disp = disp_paragrafo(est, bloco);
        } else if (e_inciso_inicio(bloco)) {
            atual->incisos++;
            if (est->out_disp) rc_disp = disp_inciso(est, bloco);
        } else if (e_alinea_inicio(bloco)) {
            atual->alineas++;
            if (est->out_disp) rc_disp = disp_alinea(est, bloco);
        }
        if (rc_disp != 0) {
            return -1;
        }
    }

    return 0;
}

int cf88_extrair_html_buffer(
    const unsigned char *html,
    size_t tamanho,
    Cf88IndiceOficial *idx,
    FILE *out_texto
) {
    return cf88_extrair_html_dispositivos(html, tamanho, idx, out_texto, NULL, NULL);
}

static int extrair_com_estado(
    const unsigned char *html,
    size_t tamanho,
    Cf88IndiceOficial *idx,
    FILE *out_texto,
    EstadoParser *pest
);

int cf88_extrair_html_dispositivos(
    const unsigned char *html,
    size_t tamanho,
    Cf88IndiceOficial *idx,
    FILE *out_texto,
    FILE *out_dispositivos,
    Cf88ResumoDispositivos *out_resumo
) {
    EstadoParser est;
    memset(&est, 0, sizeof(est));
    est.parte = CF88_PARTE_PERMANENTE;
    est.out_disp = out_dispositivos;
    int rc = extrair_com_estado(html, tamanho, idx, out_texto, &est);
    free(est.disp_ids);
    if (out_resumo) {
        *out_resumo = est.resumo_disp;
    }
    return rc;
}

static int extrair_com_estado(
    const unsigned char *html,
    size_t tamanho,
    Cf88IndiceOficial *idx,
    FILE *out_texto,
    EstadoParser *pest
) {
    StrBuf bloco = {0};

    int nivel_ignorado = 0;
    size_t i = 0u;

    while (i < tamanho) {
        if (html[i] == '<') {
            /* Comentario HTML <!-- ... --> */
            if (i + 3u < tamanho && html[i + 1u] == '!' && html[i + 2u] == '-' && html[i + 3u] == '-') {
                i += 4u;
                while (i + 2u < tamanho && !(html[i] == '-' && html[i + 1u] == '-' && html[i + 2u] == '>')) {
                    ++i;
                }
                i = (i + 2u < tamanho) ? (i + 3u) : tamanho;
                continue;
            }

            size_t j = i + 1u;
            int fechamento = 0;
            if (j < tamanho && html[j] == '/') {
                fechamento = 1;
                ++j;
            }
            char nome_tag[32];
            size_t nt = 0u;
            while (j < tamanho && (isalnum(html[j]) || html[j] == '!')) {
                if (nt + 1u < sizeof(nome_tag)) {
                    nome_tag[nt++] = (char)html[j];
                }
                ++j;
            }
            nome_tag[nt] = '\0';

            /* Avanca ate '>' respeitando aspas em atributos */
            int em_aspas = 0;
            char qch = 0;
            int auto_fechada = 0;
            while (j < tamanho) {
                if (em_aspas) {
                    if (html[j] == (unsigned char)qch) em_aspas = 0;
                } else {
                    if (html[j] == '"' || html[j] == '\'') {
                        em_aspas = 1;
                        qch = (char)html[j];
                    } else if (html[j] == '>') {
                        if (j > i + 1u && html[j - 1u] == '/') {
                            auto_fechada = 1;
                        }
                        ++j;
                        break;
                    }
                }
                ++j;
            }
            i = j;

            if (tag_e_ignorada(nome_tag)) {
                if (!fechamento && !auto_fechada) {
                    ++nivel_ignorado;
                } else if (fechamento && nivel_ignorado > 0) {
                    --nivel_ignorado;
                }
                continue;
            }

            if (nivel_ignorado == 0 && tag_e_bloco(nome_tag)) {
                sb_trim_fim(&bloco);
                if (bloco.len > 0u) {
                    if (processar_bloco(pest, idx, bloco.dados, out_texto) != 0) {
                        free(bloco.dados);
                        return -1;
                    }
                    bloco.len = 0u;
                    bloco.dados[0] = '\0';
                }
            }
            continue;
        }

        if (nivel_ignorado > 0) {
            ++i;
            continue;
        }

        if (html[i] == '&') {
            uint32_t cp = 0u;
            if (decodificar_entidade(html, tamanho, &i, &cp)) {
                if (sb_push_utf8(&bloco, cp) != 0) {
                    free(bloco.dados);
                    return -1;
                }
                continue;
            }
        }

        uint32_t cp = decodificar_proximo_cp(html, tamanho, &i);
        if (sb_push_utf8(&bloco, cp) != 0) {
            free(bloco.dados);
            return -1;
        }
    }

    sb_trim_fim(&bloco);
    if (bloco.len > 0u) {
        if (processar_bloco(pest, idx, bloco.dados, out_texto) != 0) {
            free(bloco.dados);
            return -1;
        }
    }

    free(bloco.dados);
    return 0;
}

int cf88_indice_escrever_tsv(
    const Cf88IndiceOficial *idx,
    const char *caminho_fonte,
    const char *sha256_fonte,
    FILE *out
) {
    if (!idx || !out) return -1;
    fprintf(out, "# Indice estruturado oficial da CF/88 (gerado por cf88_extrair em C11)\n");
    fprintf(out, "# fonte=%s sha256=%s ec_max=%u permanente=%zu adct=%zu revogados=%zu\n",
            caminho_fonte ? caminho_fonte : "desconhecida",
            sha256_fonte ? sha256_fonte : "desconhecido",
            idx->ec_max, idx->total_permanente, idx->total_adct, idx->total_revogados);
    if (idx->revogacoes_info[0] != '\0') {
        fprintf(out, "# %s\n", idx->revogacoes_info);
    }
    fprintf(out, "parte\tartigo\ttitulo\tvigente\tparagrafos\tincisos\talineas\tec_ref\tresumo\n");

    for (size_t i = 0u; i < idx->n_artigos; ++i) {
        const Cf88ArtigoIndice *a = &idx->artigos[i];
        char cod[32];
        cf88_artigo_formatar(a, cod);
        char ec_str[16];
        if (a->ec_ref > 0u) {
            snprintf(ec_str, sizeof(ec_str), "EC-%u", a->ec_ref);
        } else {
            snprintf(ec_str, sizeof(ec_str), "original");
        }
        fprintf(out, "%s\t%s\t%s\t%d\t%u\t%u\t%u\t%s\t%s\n",
                a->parte == CF88_PARTE_PERMANENTE ? "permanente" : "adct",
                cod,
                a->titulo,
                a->vigente,
                a->paragrafos,
                a->incisos,
                a->alineas,
                ec_str,
                a->resumo);
    }
    return ferror(out) ? -1 : 0;
}

static const Cf88ArtigoIndice *buscar_artigo_no_indice(
    const Cf88IndiceOficial *idx,
    Cf88Parte parte,
    unsigned int numero,
    char sufixo
) {
    for (size_t i = 0u; i < idx->n_artigos; ++i) {
        const Cf88ArtigoIndice *a = &idx->artigos[i];
        if (a->parte == parte && a->numero == numero && a->sufixo == sufixo) {
            return a;
        }
    }
    return NULL;
}

int cf88_comparar_indices(
    const Cf88IndiceOficial *base,
    const Cf88IndiceOficial *alvo,
    const char *rotulo_base,
    const char *rotulo_alvo,
    Cf88ResumoComparacao *out_resumo,
    FILE *out_md
) {
    if (!base || !alvo) return -1;
    /* Ausencia no indice pode indicar fonte incompleta ou falha de extracao. */
    if ((base->total_adct == 0u) != (alvo->total_adct == 0u)) return -2;

    Cf88ResumoComparacao r;
    memset(&r, 0, sizeof(r));
    r.base_permanente = base->total_permanente;
    r.base_adct = base->total_adct;
    r.alvo_permanente = alvo->total_permanente;
    r.alvo_adct = alvo->total_adct;

    for (size_t i = 0u; i < base->n_artigos; ++i) {
        const Cf88ArtigoIndice *b = &base->artigos[i];
        r.base_paragrafos += b->paragrafos;
        r.base_incisos += b->incisos;
        r.base_alineas += b->alineas;
        if (!buscar_artigo_no_indice(alvo, b->parte, b->numero, b->sufixo)) {
            r.removidos++;
        }
    }

    for (size_t i = 0u; i < alvo->n_artigos; ++i) {
        const Cf88ArtigoIndice *a = &alvo->artigos[i];
        r.alvo_paragrafos += a->paragrafos;
        r.alvo_incisos += a->incisos;
        r.alvo_alineas += a->alineas;

        if (!a->vigente) {
            r.revogados_no_alvo++;
        }

        const Cf88ArtigoIndice *b = buscar_artigo_no_indice(base, a->parte, a->numero, a->sufixo);
        if (!b) {
            if (a->parte == CF88_PARTE_PERMANENTE) {
                r.acrescidos_permanente++;
            } else {
                r.acrescidos_adct++;
            }
        } else if (a->vigente == b->vigente &&
                   a->ec_ref == b->ec_ref &&
                   a->paragrafos == b->paragrafos &&
                   a->incisos == b->incisos &&
                   a->alineas == b->alineas &&
                   strcmp(a->resumo, b->resumo) == 0) {
            r.inalterados++;
        } else {
            r.alterados++;
        }
    }

    if (out_resumo) {
        *out_resumo = r;
    }

    if (out_md) {
        fprintf(out_md, "# Comparacao diacronica oficial da CF/88\n\n");
        fprintf(out_md, "- **Base:** `%s`\n", rotulo_base ? rotulo_base : "base");
        fprintf(out_md, "- **Alvo:** `%s` (maior EC detectada: EC-%u)\n\n",
                rotulo_alvo ? rotulo_alvo : "alvo", alvo->ec_max);

        fprintf(out_md, "| Metrica | Base | Alvo | Variacao |\n");
        fprintf(out_md, "|---|---:|---:|---:|\n");
        fprintf(out_md, "| Artigos (Parte Permanente) | %zu | %zu | %+ld |\n",
                r.base_permanente, r.alvo_permanente, (long)r.alvo_permanente - (long)r.base_permanente);
        fprintf(out_md, "| Artigos (ADCT) | %zu | %zu | %+ld |\n",
                r.base_adct, r.alvo_adct, (long)r.alvo_adct - (long)r.base_adct);
        fprintf(out_md, "| Paragrafos | %zu | %zu | %+ld |\n",
                r.base_paragrafos, r.alvo_paragrafos, (long)r.alvo_paragrafos - (long)r.base_paragrafos);
        fprintf(out_md, "| Incisos | %zu | %zu | %+ld |\n",
                r.base_incisos, r.alvo_incisos, (long)r.alvo_incisos - (long)r.base_incisos);
        fprintf(out_md, "| Alineas | %zu | %zu | %+ld |\n\n",
                r.base_alineas, r.alvo_alineas, (long)r.alvo_alineas - (long)r.base_alineas);

        fprintf(out_md, "## Classificacao dos artigos no alvo\n\n");
        fprintf(out_md, "- Inalterados estruturalmente: **%zu**\n", r.inalterados);
        fprintf(out_md, "- Alterados por Emenda Constitucional (ou revogados): **%zu**\n", r.alterados);
        fprintf(out_md, "- Acrescidos na Parte Permanente: **%zu**\n", r.acrescidos_permanente);
        fprintf(out_md, "- Acrescidos no ADCT: **%zu**\n", r.acrescidos_adct);
        fprintf(out_md, "- Total de artigos integralmente revogados no alvo: **%zu**\n", r.revogados_no_alvo);
        fprintf(out_md, "- Removidos da numeracao: **%zu**\n\n", r.removidos);

        fprintf(out_md, "## Artigos acrescidos na Parte Permanente\n\n");
        for (size_t i = 0u; i < alvo->n_artigos; ++i) {
            const Cf88ArtigoIndice *a = &alvo->artigos[i];
            if (a->parte != CF88_PARTE_PERMANENTE) continue;
            if (!buscar_artigo_no_indice(base, a->parte, a->numero, a->sufixo)) {
                char cod[32];
                cf88_artigo_formatar(a, cod);
                if (a->ec_inclusao > 0u) {
                    fprintf(out_md, "- `Art. %s` (Titulo %s, incluido pela EC-%u)\n", cod, a->titulo, a->ec_inclusao);
                } else {
                    fprintf(out_md, "- `Art. %s` (Titulo %s, sem nota de inclusao; maior EC citada: EC-%u)\n",
                            cod, a->titulo, a->ec_ref);
                }
            }
        }

        fprintf(out_md, "\n## Artigos integralmente revogados no alvo\n\n");
        for (size_t i = 0u; i < alvo->n_artigos; ++i) {
            const Cf88ArtigoIndice *a = &alvo->artigos[i];
            if (a->vigente) continue;
            char cod[32];
            cf88_artigo_formatar(a, cod);
            fprintf(out_md, "- `%s:%s` (Titulo %s, EC-%u)\n",
                    a->parte == CF88_PARTE_PERMANENTE ? "permanente" : "adct",
                    cod, a->titulo, a->ec_ref);
        }

        if (ferror(out_md)) return -1;
    }

    return 0;
}

int cf88_indice_revogar(
    Cf88IndiceOficial *idx,
    Cf88Parte parte,
    const char *codigo,
    unsigned int ec,
    const char *resumo
) {
    if (!idx || !codigo || !resumo) return -1;
    for (size_t i = 0u; i < idx->n_artigos; ++i) {
        Cf88ArtigoIndice *a = &idx->artigos[i];
        if (a->parte != parte) continue;
        char cod[32];
        cf88_artigo_formatar(a, cod);
        if (strcmp(cod, codigo) != 0) continue;
        if (!a->vigente) return -2;
        a->vigente = 0;
        a->ec_ref = ec;
        copiar_resumo_utf8(a->resumo, resumo);
        idx->total_revogados++;
        return 0;
    }
    return -1;
}

int cf88_indice_artigo_vigente(const Cf88IndiceOficial *idx, Cf88Parte parte, const char *codigo) {
    if (!idx || !codigo) return -1;
    for (size_t i = 0u; i < idx->n_artigos; ++i) {
        const Cf88ArtigoIndice *a = &idx->artigos[i];
        if (a->parte != parte) continue;
        char cod[32];
        cf88_artigo_formatar(a, cod);
        if (strcmp(cod, codigo) == 0) return a->vigente ? 1 : 0;
    }
    return -1;
}

int cf88_dispositivo_ajustar_vigencia(char *linha, const Cf88IndiceOficial *idx) {
    char *col[7];
    size_t n = 0u;
    char *p = linha;
    col[n++] = p;
    while (n < 7u && (p = strchr(p, '\t')) != NULL) {
        col[n++] = ++p;
    }
    if (n != 7u) return -1;
    char artigo[32];
    size_t tam_art = (size_t)(col[2] - col[1] - 1);
    if (tam_art == 0u || tam_art >= sizeof(artigo)) return -1;
    memcpy(artigo, col[1], tam_art);
    artigo[tam_art] = '\0';
    Cf88Parte parte;
    if (strncmp(col[0], "adct\t", 5u) == 0) {
        parte = CF88_PARTE_ADCT;
    } else if (strncmp(col[0], "permanente\t", 11u) == 0) {
        parte = CF88_PARTE_PERMANENTE;
    } else {
        return -1;
    }
    int vig = cf88_indice_artigo_vigente(idx, parte, artigo);
    if (vig < 0) return -1;
    if (vig == 0 && col[5][0] == '1' && col[5][1] == '\t') {
        col[5][0] = '0';
        return 1;
    }
    return 0;
}

static int item_de_enumeracao(const char *inicio, const char *pos, size_t len) {
    if (pos == inicio || pos[-1] != ' ') return 0;
    char depois = pos[len];
    return depois == ',' || depois == ' ' || depois == '\0';
}

static int linha_revoga_codigo(const char *linha, const char *codigo) {
    const char *rev = strstr(linha, "Ficam revogados");
    if (!rev || !strstr(rev, "Ato das Disposi")) return 0;
    size_t len = strlen(codigo);
    if (len == 0u) return 0;
    for (const char *p = strstr(rev, codigo); p; p = strstr(p + 1, codigo)) {
        if (item_de_enumeracao(rev, p, len)) return 1;
    }
    return 0;
}

int cf88_norma_revoga_artigo_adct(const unsigned char *html, size_t tamanho, const char *codigo) {
    if (!html || !codigo) return -1;
    FILE *tmp = tmpfile();
    if (!tmp) return -1;
    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    int rc = cf88_extrair_html_buffer(html, tamanho, &idx, tmp);
    cf88_indice_liberar(&idx);
    if (rc != 0 || fseek(tmp, 0L, SEEK_SET) != 0) {
        fclose(tmp);
        return -1;
    }
    StrBuf linha = {0};
    int achou = 0;
    int ch;
    while (!achou && (ch = fgetc(tmp)) != EOF) {
        if (ch == '\n') {
            if (linha.dados && linha_revoga_codigo(linha.dados, codigo)) achou = 1;
            linha.len = 0u;
            if (linha.dados) linha.dados[0] = '\0';
            continue;
        }
        if (sb_garantir(&linha, 1u) != 0) {
            free(linha.dados);
            fclose(tmp);
            return -1;
        }
        linha.dados[linha.len++] = (char)ch;
        linha.dados[linha.len] = '\0';
    }
    if (!achou && linha.dados && linha.len > 0u && linha_revoga_codigo(linha.dados, codigo)) achou = 1;
    free(linha.dados);
    fclose(tmp);
    return achou;
}
