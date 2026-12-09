#define _POSIX_C_SOURCE 200809L

#include "cf88_auditor_lib.h"

#include <ctype.h>
#include <dirent.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>

static const char *TOKENS_PROIBIDOS[] = {
    "sorry",
    "admit",
    "axiom",
    "native_decide",
    "unsafe",
    "partial"
};

static const char *KEYWORDS_DECLARACAO[] = {
    "def",
    "theorem",
    "lemma",
    "structure",
    "inductive",
    "class",
    "abbrev",
    "instance"
};

static char *duplicar_str(const char *s) {
    size_t n = strlen(s);
    char *copia = (char *)malloc(n + 1u);
    if (!copia) {
        return NULL;
    }
    memcpy(copia, s, n + 1u);
    return copia;
}

static char *duplicar_faixa(const char *s, size_t n) {
    char *copia = (char *)malloc(n + 1u);
    if (!copia) {
        return NULL;
    }
    memcpy(copia, s, n);
    copia[n] = '\0';
    return copia;
}

static int termina_com(const char *s, const char *sufixo) {
    size_t ns = strlen(s);
    size_t nf = strlen(sufixo);
    if (ns < nf) {
        return 0;
    }
    return strcmp(s + (ns - nf), sufixo) == 0;
}

static int comeca_com(const char *s, const char *prefixo) {
    return strncmp(s, prefixo, strlen(prefixo)) == 0;
}

void cf88_relatorio_init(Cf88Relatorio *rel) {
    memset(rel, 0, sizeof(*rel));
}

void cf88_relatorio_liberar(Cf88Relatorio *rel) {
    if (!rel) {
        return;
    }
    for (size_t i = 0u; i < rel->n_tags; ++i) {
        free(rel->tags[i].caminho);
        free(rel->tags[i].id);
        free(rel->tags[i].art);
        free(rel->tags[i].ec);
        free(rel->tags[i].fonte);
    }
    free(rel->tags);

    for (size_t i = 0u; i < rel->n_ocorrencias; ++i) {
        free(rel->ocorrencias[i].caminho);
        free(rel->ocorrencias[i].codigo);
        free(rel->ocorrencias[i].mensagem);
    }
    free(rel->ocorrencias);
    memset(rel, 0, sizeof(*rel));
}

const char *cf88_status_nome(Cf88Status st) {
    switch (st) {
        case CF88_STATUS_ESBOCO:      return "esboco";
        case CF88_STATUS_FORMALIZADO: return "formalizado";
        case CF88_STATUS_REVISADO:    return "revisado";
        case CF88_STATUS_AUDITADO:    return "auditado";
        default:                      return "invalido";
    }
}

static Cf88Status parse_status(const char *s) {
    if (strcmp(s, "esboco") == 0)      return CF88_STATUS_ESBOCO;
    if (strcmp(s, "formalizado") == 0) return CF88_STATUS_FORMALIZADO;
    if (strcmp(s, "revisado") == 0)    return CF88_STATUS_REVISADO;
    if (strcmp(s, "auditado") == 0)    return CF88_STATUS_AUDITADO;
    return CF88_STATUS_INVALIDO;
}

static int registrar_ocorrencia(
    Cf88Relatorio *rel,
    const char *caminho,
    size_t linha,
    const char *codigo,
    const char *mensagem,
    int e_aviso
) {
    if (rel->n_ocorrencias == rel->cap_ocorrencias) {
        size_t nova_cap = rel->cap_ocorrencias == 0u ? 16u : rel->cap_ocorrencias * 2u;
        Cf88Ocorrencia *novo = (Cf88Ocorrencia *)realloc(rel->ocorrencias, nova_cap * sizeof(Cf88Ocorrencia));
        if (!novo) {
            return -1;
        }
        rel->ocorrencias = novo;
        rel->cap_ocorrencias = nova_cap;
    }

    Cf88Ocorrencia *oc = &rel->ocorrencias[rel->n_ocorrencias];
    oc->caminho = duplicar_str(caminho);
    oc->codigo = duplicar_str(codigo);
    oc->mensagem = duplicar_str(mensagem);
    oc->linha = linha;
    oc->e_aviso = e_aviso;
    if (!oc->caminho || !oc->codigo || !oc->mensagem) {
        free(oc->caminho);
        free(oc->codigo);
        free(oc->mensagem);
        return -1;
    }
    rel->n_ocorrencias++;
    if (e_aviso) {
        rel->total_avisos++;
    } else {
        rel->total_erros++;
    }
    return 0;
}

static int registrar_tag(
    Cf88Relatorio *rel,
    const char *caminho,
    size_t linha,
    const char *id,
    const char *art,
    Cf88Status status,
    const char *ec,
    const char *fonte
) {
    if (rel->n_tags == rel->cap_tags) {
        size_t nova_cap = rel->cap_tags == 0u ? 16u : rel->cap_tags * 2u;
        Cf88Tag *novo = (Cf88Tag *)realloc(rel->tags, nova_cap * sizeof(Cf88Tag));
        if (!novo) {
            return -1;
        }
        rel->tags = novo;
        rel->cap_tags = nova_cap;
    }

    Cf88Tag *tag = &rel->tags[rel->n_tags];
    tag->caminho = duplicar_str(caminho);
    tag->id = duplicar_str(id);
    tag->art = duplicar_str(art);
    tag->ec = duplicar_str(ec);
    tag->fonte = duplicar_str(fonte);
    tag->linha = linha;
    tag->status = status;
    if (!tag->caminho || !tag->id || !tag->art || !tag->ec || !tag->fonte) {
        free(tag->caminho);
        free(tag->id);
        free(tag->art);
        free(tag->ec);
        free(tag->fonte);
        return -1;
    }
    rel->n_tags++;
    return 0;
}

static int processar_linha_tag(
    Cf88Relatorio *rel,
    const char *caminho,
    size_t linha,
    const char *texto,
    size_t tamanho,
    size_t *tags_no_arquivo
) {
    size_t pos = 0u;
    while (pos < tamanho && (texto[pos] == ' ' || texto[pos] == '\t')) {
        ++pos;
    }
    if (tamanho - pos < 6u || strncmp(texto + pos, "@cf88:", 6u) != 0) {
        return 0;
    }
    pos += 6u;

    char *id = NULL;
    char *art = NULL;
    char *status_str = NULL;
    char *ec = NULL;
    char *fonte = NULL;
    int erro_sintaxe = 0;

    while (pos < tamanho) {
        while (pos < tamanho && (texto[pos] == ' ' || texto[pos] == '\t' || texto[pos] == '\r')) {
            ++pos;
        }
        if (pos >= tamanho) {
            break;
        }
        size_t ini = pos;
        while (pos < tamanho && texto[pos] != ' ' && texto[pos] != '\t' && texto[pos] != '\r') {
            ++pos;
        }
        size_t tok_len = pos - ini;
        const char *igual = (const char *)memchr(texto + ini, '=', tok_len);
        if (!igual || igual == texto + ini || igual == texto + ini + tok_len - 1u) {
            erro_sintaxe = 1;
            continue;
        }
        size_t chave_len = (size_t)(igual - (texto + ini));
        const char *val = igual + 1;
        size_t val_len = tok_len - chave_len - 1u;

        if (chave_len == 2u && strncmp(texto + ini, "id", 2u) == 0) {
            free(id);
            id = duplicar_faixa(val, val_len);
        } else if (chave_len == 3u && strncmp(texto + ini, "art", 3u) == 0) {
            free(art);
            art = duplicar_faixa(val, val_len);
        } else if (chave_len == 6u && strncmp(texto + ini, "status", 6u) == 0) {
            free(status_str);
            status_str = duplicar_faixa(val, val_len);
        } else if (chave_len == 2u && strncmp(texto + ini, "ec", 2u) == 0) {
            free(ec);
            ec = duplicar_faixa(val, val_len);
        } else if (chave_len == 5u && strncmp(texto + ini, "fonte", 5u) == 0) {
            free(fonte);
            fonte = duplicar_faixa(val, val_len);
        } else {
            erro_sintaxe = 1;
        }
    }

    (*tags_no_arquivo)++;

    if (erro_sintaxe || !id || !art || !status_str || !ec || !fonte) {
        registrar_ocorrencia(rel, caminho, linha, "TAG_CF88_INCOMPLETA",
                             "Tag @cf88 exige os 5 campos validos: id, art, status, ec e fonte.", 0);
        goto limpar;
    }

    Cf88Status st = parse_status(status_str);
    if (st == CF88_STATUS_INVALIDO) {
        registrar_ocorrencia(rel, caminho, linha, "TAG_CF88_STATUS_INVALIDO",
                             "Status invalido em @cf88 (use esboco, formalizado, revisado ou auditado).", 0);
        goto limpar;
    }

    if (st != CF88_STATUS_ESBOCO && comeca_com(fonte, "pendente")) {
        registrar_ocorrencia(rel, caminho, linha, "FONTE_PENDENTE_COM_STATUS_AVANCADO",
                             "Status acima de 'esboco' exige fonte oficial travada (nao 'pendente*').", 0);
        goto limpar;
    }

    if (registrar_tag(rel, caminho, linha, id, art, st, ec, fonte) != 0) {
        free(id);
        free(art);
        free(status_str);
        free(ec);
        free(fonte);
        return -1;
    }

limpar:
    free(id);
    free(art);
    free(status_str);
    free(ec);
    free(fonte);
    return 0;
}

static int e_char_ident_inicio(unsigned char c) {
    return isalpha(c) || c == '_' || c >= 0x80u;
}

static int e_char_ident_cont(unsigned char c) {
    return isalnum(c) || c == '_' || c == '\'' || c >= 0x80u;
}

static int e_token_em_lista(const char *tok, size_t len, const char *const *lista, size_t n) {
    for (size_t i = 0u; i < n; ++i) {
        if (strlen(lista[i]) == len && memcmp(tok, lista[i], len) == 0) {
            return 1;
        }
    }
    return 0;
}

int cf88_auditar_buffer_lean(
    Cf88Relatorio *rel,
    const char *caminho_relativo,
    const char *conteudo,
    size_t tamanho,
    int exigir_tag
) {
    size_t i = 0u;
    size_t linha = 1u;
    int profundidade_bloco = 0;
    size_t tags_no_arquivo = 0u;
    size_t declaracoes_no_arquivo = 0u;
    int prev_foi_ident = 0;

    while (i < tamanho) {
        unsigned char c = (unsigned char)conteudo[i];

        if (c == '\n') {
            ++linha;
            ++i;
            prev_foi_ident = 0;
            continue;
        }

        if (profundidade_bloco > 0) {
            if (c == '/' && i + 1u < tamanho && conteudo[i + 1u] == '-') {
                ++profundidade_bloco;
                i += 2u;
                continue;
            }
            if (c == '-' && i + 1u < tamanho && conteudo[i + 1u] == '/') {
                --profundidade_bloco;
                i += 2u;
                continue;
            }
            ++i;
            continue;
        }

        /* Comentário de bloco /- ... -/ */
        if (c == '/' && i + 1u < tamanho && conteudo[i + 1u] == '-') {
            profundidade_bloco = 1;
            i += 2u;
            prev_foi_ident = 0;
            continue;
        }

        /* Comentário de linha -- ... */
        if (c == '-' && i + 1u < tamanho && conteudo[i + 1u] == '-') {
            size_t ini_com = i + 2u;
            size_t fim_com = ini_com;
            while (fim_com < tamanho && conteudo[fim_com] != '\n') {
                ++fim_com;
            }
            if (processar_linha_tag(rel, caminho_relativo, linha,
                                    conteudo + ini_com, fim_com - ini_com,
                                    &tags_no_arquivo) != 0) {
                return -1;
            }
            i = fim_com;
            prev_foi_ident = 0;
            continue;
        }

        /* Literal de string "..." */
        if (c == '"') {
            ++i;
            while (i < tamanho) {
                if (conteudo[i] == '\\' && i + 1u < tamanho) {
                    if (conteudo[i + 1u] == '\n') {
                        ++linha;
                    }
                    i += 2u;
                    continue;
                }
                if (conteudo[i] == '\n') {
                    ++linha;
                }
                if (conteudo[i] == '"') {
                    ++i;
                    break;
                }
                ++i;
            }
            prev_foi_ident = 0;
            continue;
        }

        /* Literal de caractere 'a' ou '\n' (somente quando não sucede identificador) */
        if (c == '\'' && !prev_foi_ident) {
            size_t j = i + 1u;
            if (j < tamanho && conteudo[j] == '\\') {
                j += 2u;
                while (j < tamanho && conteudo[j] != '\'' && conteudo[j] != '\n') {
                    ++j;
                }
            } else if (j < tamanho && conteudo[j] != '\n') {
                ++j;
            }
            if (j < tamanho && conteudo[j] == '\'') {
                i = j + 1u;
                prev_foi_ident = 0;
                continue;
            }
        }

        /* Identificador ou palavra-chave */
        if (e_char_ident_inicio(c)) {
            size_t ini = i;
            ++i;
            while (i < tamanho && e_char_ident_cont((unsigned char)conteudo[i])) {
                ++i;
            }
            size_t tok_len = i - ini;
            const char *tok = conteudo + ini;

            if (e_token_em_lista(tok, tok_len, TOKENS_PROIBIDOS,
                                 sizeof(TOKENS_PROIBIDOS) / sizeof(TOKENS_PROIBIDOS[0]))) {
                char msg[256];
                snprintf(msg, sizeof(msg),
                         "Token proibido em codigo Lean 4: '%.*s' (zero sorry/admit/axiom/unsafe/partial).",
                         (int)(tok_len > 64u ? 64u : tok_len), tok);
                if (registrar_ocorrencia(rel, caminho_relativo, linha, "LEAN_TOKEN_PROIBIDO", msg, 0) != 0) {
                    return -1;
                }
            }

            if (e_token_em_lista(tok, tok_len, KEYWORDS_DECLARACAO,
                                 sizeof(KEYWORDS_DECLARACAO) / sizeof(KEYWORDS_DECLARACAO[0]))) {
                ++declaracoes_no_arquivo;
            }

            prev_foi_ident = 1;
            continue;
        }

        prev_foi_ident = isdigit(c) ? 1 : 0;
        ++i;
    }

    if (profundidade_bloco > 0) {
        if (registrar_ocorrencia(rel, caminho_relativo, linha, "LEAN_COMENTARIO_NAO_FECHADO",
                                 "Comentario de bloco '/-' sem fechamento '-/' correspondente.", 0) != 0) {
            return -1;
        }
    }

    if (exigir_tag && declaracoes_no_arquivo > 0u && tags_no_arquivo == 0u) {
        if (registrar_ocorrencia(rel, caminho_relativo, 1u, "TAG_CF88_AUSENTE",
                                 "Modulo normativo em Constituicao1988/ exige tag '-- @cf88: ...'.", 0) != 0) {
            return -1;
        }
    }

    return 0;
}

static int carregar_arquivo(const char *caminho, char **out_buf, size_t *out_tam) {
    FILE *f = fopen(caminho, "rb");
    if (!f) {
        return -1;
    }
    if (fseek(f, 0, SEEK_END) != 0) {
        fclose(f);
        return -1;
    }
    long pos = ftell(f);
    if (pos < 0) {
        fclose(f);
        return -1;
    }
    if (fseek(f, 0, SEEK_SET) != 0) {
        fclose(f);
        return -1;
    }

    size_t tam = (size_t)pos;
    char *buf = (char *)malloc(tam + 1u);
    if (!buf) {
        fclose(f);
        return -1;
    }
    if (tam > 0u && fread(buf, 1u, tam, f) != tam) {
        free(buf);
        fclose(f);
        return -1;
    }
    buf[tam] = '\0';
    fclose(f);
    *out_buf = buf;
    *out_tam = tam;
    return 0;
}

static int ignorar_diretorio(const char *nome, const char *relativo) {
    if (strcmp(nome, ".") == 0 || strcmp(nome, "..") == 0) return 1;
    if (strcmp(nome, ".git") == 0 || strcmp(nome, ".lake") == 0) return 1;
    if (strcmp(nome, "build") == 0 || strcmp(nome, "tmp") == 0 || strcmp(nome, "runs") == 0) return 1;
    if (strcmp(relativo, "ferramentas/bin") == 0) return 1;
    return 0;
}

static int juntar_caminho(char *dest, size_t cap, const char *a, const char *b) {
    size_t la = strlen(a);
    size_t lb = strlen(b);
    if (la == 0u) {
        if (lb + 1u > cap) return -1;
        memcpy(dest, b, lb + 1u);
        return 0;
    }
    if (lb == 0u) {
        if (la + 1u > cap) return -1;
        memcpy(dest, a, la + 1u);
        return 0;
    }
    if (la + 1u + lb + 1u > cap) {
        return -1;
    }
    memcpy(dest, a, la);
    dest[la] = '/';
    memcpy(dest + la + 1u, b, lb + 1u);
    return 0;
}

static int varrer_recursivo(Cf88Relatorio *rel, const char *raiz, const char *sub) {
    char caminho_dir[4096];
    if (juntar_caminho(caminho_dir, sizeof(caminho_dir), raiz, sub) != 0) {
        return -1;
    }

    DIR *dir = opendir(caminho_dir);
    if (!dir) {
        return -1;
    }

    struct dirent *ent;
    while ((ent = readdir(dir)) != NULL) {
        if (strcmp(ent->d_name, ".") == 0 || strcmp(ent->d_name, "..") == 0) {
            continue;
        }

        char rel_item[4096];
        if (juntar_caminho(rel_item, sizeof(rel_item), sub, ent->d_name) != 0) {
            closedir(dir);
            return -1;
        }

        char full_item[4096];
        if (juntar_caminho(full_item, sizeof(full_item), raiz, rel_item) != 0) {
            closedir(dir);
            return -1;
        }

        struct stat st;
        if (lstat(full_item, &st) != 0) {
            continue;
        }

        if (S_ISDIR(st.st_mode)) {
            if (ignorar_diretorio(ent->d_name, rel_item)) {
                continue;
            }
            if (varrer_recursivo(rel, raiz, rel_item) != 0) {
                closedir(dir);
                return -1;
            }
            continue;
        }

        if (!S_ISREG(st.st_mode)) {
            continue;
        }

        if (termina_com(ent->d_name, ".py") ||
            strcmp(ent->d_name, "requirements.txt") == 0 ||
            strcmp(ent->d_name, "pyproject.toml") == 0) {
            rel->arquivos_python++;
            if (registrar_ocorrencia(rel, rel_item, 1u, "PYTHON_PROIBIDO",
                                     "Arquivo Python detectado: este projeto usa C11 ao inves de Python.", 0) != 0) {
                closedir(dir);
                return -1;
            }
            continue;
        }

        if (termina_com(ent->d_name, ".c") || termina_com(ent->d_name, ".h")) {
            rel->arquivos_c++;
            continue;
        }

        if (termina_com(ent->d_name, ".lean")) {
            rel->arquivos_lean++;
            char *buf = NULL;
            size_t tam = 0u;
            if (carregar_arquivo(full_item, &buf, &tam) != 0) {
                closedir(dir);
                return -1;
            }
            int exigir_tag = comeca_com(rel_item, "Constituicao1988/");
            int rc = cf88_auditar_buffer_lean(rel, rel_item, buf, tam, exigir_tag);
            free(buf);
            if (rc != 0) {
                closedir(dir);
                return -1;
            }
        }
    }

    closedir(dir);
    return 0;
}

void cf88_verificar_ids_duplicados(Cf88Relatorio *rel) {
    for (size_t i = 0u; i < rel->n_tags; ++i) {
        for (size_t j = i + 1u; j < rel->n_tags; ++j) {
            if (strcmp(rel->tags[i].id, rel->tags[j].id) == 0) {
                char msg[256];
                snprintf(msg, sizeof(msg),
                         "ID '%s' duplicado (ja declarado em %s:%zu).",
                         rel->tags[j].id, rel->tags[i].caminho, rel->tags[i].linha);
                registrar_ocorrencia(rel, rel->tags[j].caminho, rel->tags[j].linha,
                                     "TAG_CF88_ID_DUPLICADO", msg, 0);
            }
        }
    }
}

static int comparar_tags(const void *pa, const void *pb) {
    const Cf88Tag *a = (const Cf88Tag *)pa;
    const Cf88Tag *b = (const Cf88Tag *)pb;
    int cmp = strcmp(a->caminho, b->caminho);
    if (cmp != 0) return cmp;
    if (a->linha < b->linha) return -1;
    if (a->linha > b->linha) return 1;
    return strcmp(a->id, b->id);
}

void cf88_ordenar_tags(Cf88Relatorio *rel) {
    if (rel->n_tags > 1u) {
        qsort(rel->tags, rel->n_tags, sizeof(Cf88Tag), comparar_tags);
    }
}

int cf88_auditar_diretorio(Cf88Relatorio *rel, const char *raiz) {
    if (varrer_recursivo(rel, raiz, "") != 0) {
        return -1;
    }
    cf88_verificar_ids_duplicados(rel);
    cf88_ordenar_tags(rel);
    return 0;
}
