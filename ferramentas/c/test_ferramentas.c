#include "cf88_auditor_lib.h"
#include "cf88_parser_lib.h"
#include "cf88_sha256.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int falhas = 0;

#define VERIFICAR(cond, desc)                                                    \
    do {                                                                         \
        if (!(cond)) {                                                           \
            fprintf(stderr, "FALHA [%s:%d]: %s\n", __FILE__, __LINE__, (desc));  \
            ++falhas;                                                            \
        }                                                                        \
    } while (0)

static void testar_sha256_nist(void) {
    char hex[65];

    VERIFICAR(cf88_sha256_buffer_hex((const uint8_t *)"", 0u, hex) == 0, "sha256 vazio retorna 0");
    VERIFICAR(strcmp(hex, "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855") == 0,
              "sha256 vetor NIST vazio");

    const char *v2 = "abc";
    VERIFICAR(cf88_sha256_buffer_hex((const uint8_t *)v2, strlen(v2), hex) == 0, "sha256 abc retorna 0");
    VERIFICAR(strcmp(hex, "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad") == 0,
              "sha256 vetor NIST abc");

    const char *v3 = "abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq";
    VERIFICAR(cf88_sha256_buffer_hex((const uint8_t *)v3, strlen(v3), hex) == 0, "sha256 448 bits retorna 0");
    VERIFICAR(strcmp(hex, "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1") == 0,
              "sha256 vetor NIST 448 bits");
}

static void testar_lexer_lean_limpo(void) {
    const char *codigo =
        "-- @cf88: id=teste-ok art=art-1 status=esboco ec=original fonte=pendente-captura-oficial\n"
        "-- comentario com sorry, admit e axiom deve ser ignorado\n"
        "/- comentario de bloco\n"
        "   /- aninhado com sorry e unsafe -/\n"
        "   ainda no bloco: partial native_decide\n"
        "-/\n"
        "def texto : String := \"string com \\\"sorry\\\" e axiom\"\n"
        "def letra : Char := 'a'\n"
        "def sorry_nao_e_token : Nat := 1\n"
        "def x' : Nat := sorry_nao_e_token\n";

    Cf88Relatorio rel;
    cf88_relatorio_init(&rel);
    VERIFICAR(cf88_auditar_buffer_lean(&rel, "Constituicao1988/Teste.lean", codigo, strlen(codigo), 1) == 0,
              "auditoria de codigo limpo retorna 0");
    VERIFICAR(rel.total_erros == 0u, "codigo limpo nao deve gerar erros");
    VERIFICAR(rel.n_tags == 1u, "deve extrair exatamente 1 tag @cf88");
    VERIFICAR(rel.total_definicoes == 4u && rel.total_teoremas == 0u && rel.total_tipos == 0u,
              "deve contabilizar exatamente 4 definicoes no exemplo limpo");
    cf88_relatorio_liberar(&rel);
}

static void testar_lexer_lean_proibidos(void) {
    const char *codigo =
        "-- @cf88: id=teste-falha art=art-2 status=esboco ec=original fonte=pendente-captura-oficial\n"
        "def f (x' : Nat) : Nat := sorry\n"
        "axiom falso_global : False\n";

    Cf88Relatorio rel;
    cf88_relatorio_init(&rel);
    VERIFICAR(cf88_auditar_buffer_lean(&rel, "Constituicao1988/Falha.lean", codigo, strlen(codigo), 1) == 0,
              "auditoria de codigo com proibidos executa");
    VERIFICAR(rel.total_erros == 2u, "deve acusar exatamente sorry e axiom mesmo apos identificador com apostrofo");
    cf88_relatorio_liberar(&rel);
}

static void testar_tag_regras(void) {
    const char *cod1 =
        "-- @cf88: id=t1 art=art-1 status=formalizado ec=original fonte=pendente-captura-oficial\n"
        "def a : Nat := 1\n";
    Cf88Relatorio rel;
    cf88_relatorio_init(&rel);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/T1.lean", cod1, strlen(cod1), 1);
    VERIFICAR(rel.total_erros == 1u, "formalizado com fonte pendente deve falhar");
    cf88_relatorio_liberar(&rel);

    const char *cod2 = "def semTag : Nat := 2\n";
    cf88_relatorio_init(&rel);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/T2.lean", cod2, strlen(cod2), 1);
    VERIFICAR(rel.total_erros == 1u, "modulo com declaracao sem tag @cf88 deve falhar");
    cf88_relatorio_liberar(&rel);

    const char *cod3 =
        "-- @cf88: id=dup art=art-1 status=esboco ec=original fonte=pendente-captura-oficial\n"
        "-- @cf88: id=dup art=art-2 status=esboco ec=original fonte=pendente-captura-oficial\n"
        "def d : Nat := 3\n";
    cf88_relatorio_init(&rel);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/T3.lean", cod3, strlen(cod3), 1);
    cf88_verificar_consistencia_global(&rel);
    VERIFICAR(rel.total_erros == 1u, "IDs duplicados devem gerar erro");
    cf88_relatorio_liberar(&rel);
}

static void testar_parser_html_constitucional(void) {
    /* Mistura tags HTML, entidades, bloco ignorado (<style>/<strike>), sufixo -A, revogado e ADCT */
    const char *html =
        "<html><head><style>Art. 999. ignorar</style></head><body>"
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 1&ordm; A Rep&uacute;blica Federativa do Brasil:</p>"
        "<p>I - a soberania;</p>"
        "<p>II - a cidadania;</p>"
        "<p>Par&aacute;grafo &uacute;nico. Todo o poder emana do povo.</p>"
        "<p><strike>Art. 99. texto tachado ignorado</strike></p>"
        "<p>Art. 156-A. Lei complementar (Inclu&iacute;do pela Emenda Constitucional n&ordm; 132, de 2023)</p>"
        "<p>&sect; 1&ordm; Normas gerais:</p>"
        "<p>a) primeira alinea;</p>"
        "<p>Art. 171. (Revogado pela Emenda Constitucional n&#186; 6, de 1995)</p>"
        "<h1>ATO DAS DISPOSI\xC3\x87\xC3\x95" "ES CONSTITUCIONAIS TRANSIT\xC3\x93" "RIAS</h1>"
        "<p>Art. 1&ordm; O Presidente da Rep&uacute;blica prestar&aacute; compromisso.</p>"
        "<p>Bras\xC3\xAD" "lia, 5 de outubro de 1988.</p>"
        "<p>Art. 999. nao deve ser lido apos encerramento</p>"
        "</body></html>";

    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)html, strlen(html), &idx, NULL) == 0,
              "parser HTML executa sem erro");
    VERIFICAR(idx.total_permanente == 3u, "deve extrair exatamente 3 artigos na parte permanente");
    VERIFICAR(idx.total_adct == 1u, "deve extrair exatamente 1 artigo no ADCT");
    VERIFICAR(idx.total_revogados == 1u, "deve detectar 1 artigo revogado (Art. 171)");
    VERIFICAR(idx.ec_max == 132u, "deve detectar EC maxima = 132");

    if (idx.n_artigos >= 4u) {
        VERIFICAR(idx.artigos[0].numero == 1u && idx.artigos[0].paragrafos == 1u && idx.artigos[0].incisos == 2u,
                  "Art. 1 deve ter 1 paragrafo unico e 2 incisos");
        VERIFICAR(idx.artigos[1].numero == 156u && idx.artigos[1].sufixo == 'A' &&
                  idx.artigos[1].paragrafos == 1u && idx.artigos[1].alineas == 1u && idx.artigos[1].ec_ref == 132u,
                  "Art. 156-A deve preservar sufixo 'A', 1 paragrafo, 1 alinea e EC-132");
        VERIFICAR(idx.artigos[2].numero == 171u && idx.artigos[2].vigente == 0 && idx.artigos[2].ec_ref == 6u,
                  "Art. 171 deve estar marcado como revogado com EC-6");
        VERIFICAR(idx.artigos[3].parte == CF88_PARTE_ADCT && idx.artigos[3].numero == 1u,
                  "Art. 1 do ADCT deve estar na parte ADCT");
    }
    cf88_indice_liberar(&idx);
}

static void testar_notas_de_revogacao_adct(void) {
    const char *html =
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 91. Dispositivo permanente com o mesmo numero.</p>"
        "<h1>ATO DAS DISPOSI&Ccedil;&Otilde;ES CONSTITUCIONAIS TRANSIT&Oacute;RIAS</h1>"
        "<p>Art. 1&ordm; Caput vigente.</p>"
        "<p>&sect; 1&ordm; (Par&aacute;grafo acrescido pela Emenda Constitucional "
        "n&ordm; 99, de 2017, e revogado pela Emenda Constitucional n&ordm; 109, de 2021)</p>"
        "<p>I - (Revogado pela Emenda Constitucional n&ordm; 113, de 2021)</p>"
        "<p>Art. 91. <i>(Artigo\nacrescido pela Emenda Constitucional "
        "n&ordm; 42, de 2003,</i> <b>e</b> <a>revogado\npela Emenda Constitucional "
        "n&ordm; 109, de 2021)</a></p>"
        "<p>Art. 92. (Artigo acrescido pela Emenda Constitucional n&ordm; 42, de 2003)</p>"
        "<p>Art. 108. <i>(Artigo acrescido pela Emenda Constitucional "
        "n&ordm; 95, de 2016,</i> <b>e</b> <a>revogado pela Emenda Constitucional "
        "n&ordm; 113, de 2021)</a></p>";
    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)html, strlen(html), &idx, NULL) == 0,
              "deve ler notas compostas do ADCT");
    VERIFICAR(idx.n_artigos == 5u && idx.total_permanente == 1u && idx.total_adct == 4u,
              "deve manter artigos revogados no indice e distinguir as duas partes");
    VERIFICAR(idx.total_revogados == 2u, "apenas ADCT 91 e 108 foram integralmente revogados");
    if (idx.n_artigos == 5u) {
        VERIFICAR(idx.artigos[0].numero == 91u && idx.artigos[0].vigente == 1,
                  "art. 91 permanente permanece vigente");
        VERIFICAR(idx.artigos[1].numero == 1u && idx.artigos[1].vigente == 1,
                  "revogacao de paragrafo ou inciso nao revoga o caput");
        VERIFICAR(idx.artigos[2].parte == CF88_PARTE_ADCT && idx.artigos[2].numero == 91u &&
                  idx.artigos[2].vigente == 0 && idx.artigos[2].ec_ref == 109u,
                  "ADCT 91 deve apontar a revogacao pela EC 109");
        VERIFICAR(idx.artigos[3].numero == 92u && idx.artigos[3].vigente == 1,
                  "nota de acrescimo sem revogacao nao altera a vigencia");
        VERIFICAR(idx.artigos[4].parte == CF88_PARTE_ADCT && idx.artigos[4].numero == 108u &&
                  idx.artigos[4].vigente == 0 && idx.artigos[4].ec_ref == 113u,
                  "ADCT 108 deve apontar a revogacao pela EC 113");
    }
    cf88_indice_liberar(&idx);
}

static void testar_revogacoes_sem_nota(void) {
    const char *cf =
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 111. Artigo permanente com o mesmo numero.</p>"
        "<h1>ATO DAS DISPOSI&Ccedil;&Otilde;ES CONSTITUCIONAIS TRANSIT&Oacute;RIAS</h1>"
        "<p>Art. 111. Texto vigente na compilacao.</p>"
        "<p>Art. 111-A. Texto vigente na compilacao.</p>"
        "<p>Art. 113. Controle que continua vigente.</p>"
        "<p>Art. 114. (Revogado pela Emenda Constitucional n&ordm; 126, de 2022)</p>";
    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)cf, strlen(cf), &idx, NULL) == 0,
              "le o ADCT de teste");
    VERIFICAR(idx.total_revogados == 1u, "so o art. 114 traz nota de revogacao");
    VERIFICAR(cf88_indice_revogar(&idx, CF88_PARTE_ADCT, "111-A", 126u, "(Revogado)") == 0,
              "revoga 111-A sem tocar no 111");
    VERIFICAR(idx.n_artigos == 5u && idx.artigos[1].vigente == 1 && idx.artigos[2].vigente == 0 &&
              idx.artigos[2].ec_ref == 126u && strcmp(idx.artigos[2].resumo, "(Revogado)") == 0,
              "111 continua vigente e 111-A passa a revogado pela EC 126");
    VERIFICAR(idx.total_revogados == 2u, "contagem de revogados inclui a revogacao externa");
    VERIFICAR(cf88_indice_revogar(&idx, CF88_PARTE_ADCT, "114", 126u, "x") == -2,
              "entrada obsoleta: a fonte ja anota a revogacao");
    VERIFICAR(cf88_indice_revogar(&idx, CF88_PARTE_ADCT, "999", 126u, "x") == -1,
              "artigo inexistente e erro");
    VERIFICAR(cf88_indice_revogar(&idx, CF88_PARTE_PERMANENTE, "113", 126u, "x") == -1,
              "a parte permanente nao e confundida com o ADCT");
    VERIFICAR(idx.artigos[0].vigente == 1, "o art. 111 permanente segue vigente");
    VERIFICAR(cf88_indice_artigo_vigente(&idx, CF88_PARTE_ADCT, "111-A") == 0, "consulta: 111-A revogado");
    VERIFICAR(cf88_indice_artigo_vigente(&idx, CF88_PARTE_ADCT, "113") == 1, "consulta: 113 do ADCT vigente");
    VERIFICAR(cf88_indice_artigo_vigente(&idx, CF88_PARTE_PERMANENTE, "111") == 1,
              "consulta: 111 permanente vigente");
    VERIFICAR(cf88_indice_artigo_vigente(&idx, CF88_PARTE_ADCT, "999") == -1, "consulta: artigo inexistente");
    char l1[] = "adct\t111-A\tart111-1_cpt\tcaput\tcaput\t1\tArt. 111-A. Texto.";
    VERIFICAR(cf88_dispositivo_ajustar_vigencia(l1, &idx) == 1 && strstr(l1, "\t0\tArt. 111-A") != NULL,
              "dispositivo de artigo revogado sai como nao vigente");
    char l2[] = "adct\t113\tart113_cpt\tcaput\tcaput\t1\tArt. 113. Controle.";
    VERIFICAR(cf88_dispositivo_ajustar_vigencia(l2, &idx) == 0 && strstr(l2, "\t1\tArt. 113") != NULL,
              "dispositivo de artigo vigente nao muda");
    char l3[] = "permanente\t111\tart111_cpt\tcaput\tcaput\t1\tArt. 111.";
    VERIFICAR(cf88_dispositivo_ajustar_vigencia(l3, &idx) == 0, "o 111 permanente nao herda a revogacao do ADCT");
    char l4[] = "adct\t999\tart999_cpt\tcaput\tcaput\t1\tx";
    VERIFICAR(cf88_dispositivo_ajustar_vigencia(l4, &idx) == -1, "artigo fora do indice e erro");
    char l5[] = "adct\t111-A\tsem colunas";
    VERIFICAR(cf88_dispositivo_ajustar_vigencia(l5, &idx) == -1, "linha fora do formato e erro");
    cf88_indice_liberar(&idx);

    const char *ec =
        "<p>Art. 9&ordm; Ficam revogados os arts. 106, 107, 109, 110, 111, 111-A, 112 e 114 do "
        "Ato das Disposi&ccedil;&otilde;es Constitucionais Transit&oacute;rias ap&oacute;s a "
        "san&ccedil;&atilde;o da lei complementar prevista no art. 6&ordm; desta Emenda.</p>"
        "<p>Art. 10. Remete aos arts. 113 e 115 sem revogar.</p>";
    size_t n = strlen(ec);
    const unsigned char *u = (const unsigned char *)ec;
    VERIFICAR(cf88_norma_revoga_artigo_adct(u, n, "106") == 1, "106 esta na enumeracao");
    VERIFICAR(cf88_norma_revoga_artigo_adct(u, n, "111") == 1, "111 seguido de virgula");
    VERIFICAR(cf88_norma_revoga_artigo_adct(u, n, "111-A") == 1, "111-A esta na enumeracao");
    VERIFICAR(cf88_norma_revoga_artigo_adct(u, n, "114") == 1, "114 seguido de espaco");
    VERIFICAR(cf88_norma_revoga_artigo_adct(u, n, "113") == 0, "113 so aparece fora da revogacao");
    VERIFICAR(cf88_norma_revoga_artigo_adct(u, n, "11") == 0, "11 nao casa dentro de 111");
    VERIFICAR(cf88_norma_revoga_artigo_adct(u, n, "107-A") == 0, "107-A nao foi revogado");
}

static void testar_ec_de_inclusao(void) {
    const char *base =
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 1&ordm; Artigo original.</p>";
    const char *alvo =
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 1&ordm; Artigo original. (Par&aacute;grafo &uacute;nico acrescido pela Emenda "
        "Constitucional n&ordm; 39, de 2002)</p>"
        "<p>Art. 29-A. Caput. (&ldquo;Caput&rdquo; do artigo acrescido pela Emenda Constitucional "
        "n&ordm; 25, de 2000, e com nova reda&ccedil;&atilde;o dada pela Emenda Constitucional "
        "n&ordm; 109, de 2021)</p>"
        "<p>Art. 156-A. Caput sem nota.</p>"
        "<p>&sect; 1&ordm; Paragrafo. (Par&aacute;grafo acrescido pela Emenda Constitucional n&ordm; 133, de 2024)</p>"
        "<p>(Artigo acrescido pela Emenda Constitucional n&ordm; 132, de 2023)</p>";
    Cf88IndiceOficial b, a;
    cf88_indice_init(&b);
    cf88_indice_init(&a);
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)base, strlen(base), &b, NULL) == 0, "le base");
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)alvo, strlen(alvo), &a, NULL) == 0, "le alvo");
    if (a.n_artigos == 3u) {
        VERIFICAR(a.artigos[0].ec_inclusao == 0u, "nota de paragrafo nao e inclusao do artigo");
        VERIFICAR(a.artigos[1].ec_inclusao == 25u && a.artigos[1].ec_ref == 109u,
                  "29-A: incluido pela EC 25, maior EC citada 109");
        VERIFICAR(a.artigos[2].ec_inclusao == 132u && a.artigos[2].ec_ref == 133u,
                  "156-A: nota de inclusao em bloco posterior vale; nota de paragrafo nao");
    } else {
        VERIFICAR(0, "alvo deve ter 3 artigos");
    }
    FILE *md = tmpfile();
    VERIFICAR(md != NULL, "tmpfile");
    if (md) {
        VERIFICAR(cf88_comparar_indices(&b, &a, "base", "alvo", NULL, md) == 0, "compara");
        char buf[4096];
        size_t n = 0u;
        if (fseek(md, 0L, SEEK_SET) == 0) n = fread(buf, 1u, sizeof(buf) - 1u, md);
        buf[n] = '\0';
        VERIFICAR(strstr(buf, "`Art. 29-A` (Titulo I, incluido pela EC-25)") != NULL,
                  "relatorio usa a EC de inclusao, nao a maior EC citada");
        VERIFICAR(strstr(buf, "`Art. 156-A` (Titulo I, incluido pela EC-132)") != NULL,
                  "relatorio usa a nota de inclusao do fim do artigo");
        fclose(md);
    }
    cf88_indice_liberar(&b);
    cf88_indice_liberar(&a);
}

/* Le todo o conteudo de um FILE* temporario para um buffer terminado em '\0'. */
static char *ler_tmpfile(FILE *f) {
    if (fseek(f, 0, SEEK_END) != 0) return NULL;
    long tam = ftell(f);
    if (tam < 0) return NULL;
    rewind(f);
    char *buf = (char *)malloc((size_t)tam + 1u);
    if (!buf) return NULL;
    size_t lidos = fread(buf, 1u, (size_t)tam, f);
    buf[lidos] = '\0';
    return buf;
}

static void testar_dispositivos_lexml(void) {
    const char *html =
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 29-A. Caput com faixas:</p>"
        "<p>I - primeiro;</p>"
        "<p>XLVI-A - inciso com letra;</p>"
        "<p>&sect; 1&ordm; Paragrafo um:</p>"
        "<p>a) alinea direta;</p>"
        "<p>&sect; 4&ordm;-A. Paragrafo com letra.</p>"
        "<p>&sect; 10. Paragrafo dez:</p>"
        "<p>II - (Inciso acrescido pela Emenda Constitucional n&ordm; 86, de 2015, "
        "e revogado pela Emenda Constitucional n&ordm; 100, de 2019)</p>"
        "<p>III - inciso vigente:</p>"
        "<p>b) (Revogada pela Emenda Constitucional n&ordm; 40, de 2003)</p>"
        "<p>Subse&ccedil;&atilde;o II</p>"
        "<p>Art. 62. Caput.</p>"
        "<p>&sect; 3&ordm; (Revogado pela Emenda Constitucional n&ordm; 1, de 1992)</p>"
        "<p>&sect; s. sem numero</p>"
        "<p>Par&aacute;grafo &uacute;nico. Unico.</p>"
        "<h1>ATO DAS DISPOSI&Ccedil;&Otilde;ES CONSTITUCIONAIS TRANSIT&Oacute;RIAS</h1>"
        "<p>Art. 1&ordm; Caput do ADCT.</p>"
        "<p>I - inciso do ADCT;</p>"
        "<p>I - inciso repetido;</p>";

    /* Linhas esperadas, na ordem: parte, artigo, identificador, tipo, rotulo, vigente. */
    const char *esperadas[] = {
        "permanente\t29-A\tart29-1_cpt\tcaput\tcaput\t1\tArt. 29-A.",
        "permanente\t29-A\tart29-1_cpt_inc1\tinciso\tI\t1\t",
        "permanente\t29-A\tart29-1_cpt_inc46-1\tinciso\tXLVI-A\t1\t",
        "permanente\t29-A\tart29-1_par1\tparagrafo\t\xC2\xA7 1\xC2\xBA\t1\t",
        "permanente\t29-A\tart29-1_par1_ali1\talinea\ta\t1\t",
        "permanente\t29-A\tart29-1_par4-1\tparagrafo\t\xC2\xA7 4\xC2\xBA-A\t1\t",
        "permanente\t29-A\tart29-1_par10\tparagrafo\t\xC2\xA7 10\t1\t",
        "permanente\t29-A\tart29-1_par10_inc2\tinciso\tII\t0\t",
        "permanente\t29-A\tart29-1_par10_inc3\tinciso\tIII\t1\t",
        "permanente\t29-A\tart29-1_par10_inc3_ali2\talinea\tb\t0\t",
        "permanente\t62\tart62_cpt\tcaput\tcaput\t1\t",
        "permanente\t62\tart62_par3\tparagrafo\t\xC2\xA7 3\xC2\xBA\t0\t",
        "permanente\t62\tart62_par1u\tparagrafo\tPar\xC3\xA1grafo \xC3\xBAnico\t1\t",
        "adct\t1\tart1_cpt\tcaput\tcaput\t1\t",
        "adct\t1\tart1_cpt_inc1\tinciso\tI\t1\t",
        "adct\t1\tart1_cpt_inc1\tinciso\tI\t1\t",
    };
    const size_t n_esperadas = sizeof(esperadas) / sizeof(esperadas[0]);

    FILE *tmp = tmpfile();
    VERIFICAR(tmp != NULL, "tmpfile para dispositivos");
    if (!tmp) return;

    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    Cf88ResumoDispositivos r;
    memset(&r, 0, sizeof(r));
    VERIFICAR(cf88_extrair_html_dispositivos((const unsigned char *)html, strlen(html), &idx, NULL, tmp, &r) == 0,
              "extracao de dispositivos executa sem erro");
    VERIFICAR(r.total == n_esperadas, "um dispositivo por caput, paragrafo, inciso e alinea legiveis");
    VERIFICAR(r.vigentes == n_esperadas - 3u, "tres dispositivos revogados (nota simples e composta)");
    VERIFICAR(r.duplicados == 1u, "inciso repetido no mesmo artigo deve ser contado como duplicado");
    VERIFICAR(r.nao_identificados == 1u, "paragrafo sem numero deve ser contado, nao inventado");

    char *saida = ler_tmpfile(tmp);
    VERIFICAR(saida != NULL, "leitura do TSV de dispositivos");
    if (saida) {
        const char *pos = saida;
        for (size_t k = 0u; k < n_esperadas; ++k) {
            const char *achado = strstr(pos, esperadas[k]);
            VERIFICAR(achado != NULL && (achado == saida || achado[-1] == '\n'),
                      "linha de dispositivo esperada, na ordem do texto");
            if (achado) pos = achado + 1;
        }
        VERIFICAR(strstr(saida, "Subse") == NULL, "titulo de subsecao nao e dispositivo");
        free(saida);
    }
    fclose(tmp);

    /* A extracao de dispositivos nao altera o indice por artigo. */
    Cf88IndiceOficial idx2;
    cf88_indice_init(&idx2);
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)html, strlen(html), &idx2, NULL) == 0,
              "indice sem dispositivos executa sem erro");
    VERIFICAR(idx.n_artigos == idx2.n_artigos && idx.n_artigos == 3u, "mesmos artigos com ou sem dispositivos");
    if (idx.n_artigos == 3u && idx2.n_artigos == 3u) {
        for (size_t k = 0u; k < 3u; ++k) {
            VERIFICAR(idx.artigos[k].paragrafos == idx2.artigos[k].paragrafos &&
                      idx.artigos[k].incisos == idx2.artigos[k].incisos &&
                      idx.artigos[k].alineas == idx2.artigos[k].alineas &&
                      idx.artigos[k].vigente == idx2.artigos[k].vigente,
                      "contagens do indice iguais com ou sem dispositivos");
        }
    }
    cf88_indice_liberar(&idx2);
    cf88_indice_liberar(&idx);
}

static void testar_parser_win1252(void) {
    /* Bytes Windows-1252: 0xBA = º, 0xE7 = ç, 0xE3 = ã, 0xA7 = § */
    const unsigned char raw[] =
        "<p>Art. 1\xBA Constitui\xE7\xE3o</p><p>\xA7 1\xBA Regra</p>";
    Cf88IndiceOficial idx;
    cf88_indice_init(&idx);
    VERIFICAR(cf88_extrair_html_buffer(raw, sizeof(raw) - 1u, &idx, NULL) == 0,
              "parser Windows-1252 executa sem erro");
    VERIFICAR(idx.n_artigos == 1u && idx.artigos[0].numero == 1u && idx.artigos[0].paragrafos == 1u,
              "parser Windows-1252 extrai Art. 1 e § 1 corretamente");
    VERIFICAR(strstr(idx.artigos[0].resumo, "Constitui\xC3\xA7\xC3\xA3o") != NULL,
              "parser Windows-1252 converte ç e ã para UTF-8 valido");
    cf88_indice_liberar(&idx);
}

static void testar_auditor_manifesto_e_indice(void) {
    Cf88Relatorio rel;
    cf88_relatorio_init(&rel);

    /* Simula manifesto e indice carregados em memoria via arquivos temporarios? Nao precisa: testa campos diretos */
    const char *cod_ok =
        "-- @cf88: id=ok-art1 art=arts-1-2 status=formalizado ec=original fonte=fonte-oficial.html\n"
        "def ok : Nat := 1\n";
    const char *cod_bad =
        "-- @cf88: id=bad-art art=art-999 status=formalizado ec=original fonte=fonte-falsa.html\n"
        "def bad : Nat := 2\n";

    /* Preenche manifesto e indice sinteticos */
    rel.manifesto_carregado = 1;
    rel.n_fontes_manifesto = 1u;
    rel.fontes_manifesto = (char **)malloc(sizeof(char *));
    rel.fontes_manifesto[0] = (char *)malloc(32u);
    strcpy(rel.fontes_manifesto[0], "fontes/fonte-oficial.html");

    rel.indice_carregado = 1;
    rel.n_indice = 2u;
    rel.total_perm_indice = 2u;
    rel.indice = (Cf88ArtigoCobertura *)calloc(2u, sizeof(Cf88ArtigoCobertura));
    strcpy(rel.indice[0].parte, "permanente"); strcpy(rel.indice[0].artigo, "1"); rel.indice[0].vigente = 1;
    strcpy(rel.indice[1].parte, "permanente"); strcpy(rel.indice[1].artigo, "2"); rel.indice[1].vigente = 1;

    cf88_auditar_buffer_lean(&rel, "Constituicao1988/Ok.lean", cod_ok, strlen(cod_ok), 1);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/Bad.lean", cod_bad, strlen(cod_bad), 1);
    cf88_verificar_consistencia_global(&rel);

    VERIFICAR(rel.total_erros == 2u, "deve acusar fonte fora do manifesto e artigo 999 inexistente no indice");
    VERIFICAR(rel.indice[0].melhor_status == CF88_STATUS_FORMALIZADO &&
              rel.indice[1].melhor_status == CF88_STATUS_FORMALIZADO,
              "arts-1-2 deve marcar artigos 1 e 2 como formalizados");
    cf88_relatorio_liberar(&rel);
}

static void testar_comparacao_diacronica_e_metricas(void) {
    const char *html_base =
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 1&ordm; Texto original.</p>"
        "<p>Art. 2&ordm; Texto que sera alterado.</p>"
        "<p>Art. 3&ordm; Texto que sera revogado.</p>";

    const char *html_alvo =
        "<p>T&Iacute;TULO I</p>"
        "<p>Art. 1&ordm; Texto original.</p>"
        "<p>Art. 2&ordm; Texto alterado. (Reda&ccedil;&atilde;o dada pela Emenda Constitucional n&ordm; 45, de 2004)</p>"
        "<p>&sect; 1&ordm; Novo paragrafo.</p>"
        "<p>Art. 2-A. Artigo acrescido. (Inclu&iacute;do pela Emenda Constitucional n&ordm; 132, de 2023)</p>"
        "<p>Art. 3&ordm; (Revogado pela Emenda Constitucional n&ordm; 28, de 2000)</p>";

    Cf88IndiceOficial base, alvo;
    cf88_indice_init(&base);
    cf88_indice_init(&alvo);
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)html_base, strlen(html_base), &base, NULL) == 0,
              "parse base comparacao");
    VERIFICAR(cf88_extrair_html_buffer((const unsigned char *)html_alvo, strlen(html_alvo), &alvo, NULL) == 0,
              "parse alvo comparacao");

    Cf88ResumoComparacao r;
    VERIFICAR(cf88_comparar_indices(&base, &alvo, "base.html", "alvo.html", &r, NULL) == 0,
              "comparacao diacronica retorna 0");
    VERIFICAR(r.inalterados == 1u, "Art. 1 deve constar inalterado");
    VERIFICAR(r.alterados == 2u, "Art. 2 (alterado) e Art. 3 (revogado) devem constar alterados");
    VERIFICAR(r.acrescidos_permanente == 1u, "Art. 2-A deve constar acrescido na permanente");
    VERIFICAR(r.revogados_no_alvo == 1u, "Art. 3 deve constar revogado no alvo");
    VERIFICAR(r.base_paragrafos == 0u && r.alvo_paragrafos == 1u, "deve contabilizar expansao de paragrafos");

    cf88_indice_liberar(&base);
    cf88_indice_liberar(&alvo);

    const char *cod_metricas =
        "-- @cf88: id=m1 art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html\n"
        "inductive A | x\n"
        "structure B where v : Nat\n"
        "def f : Nat := 1\n"
        "theorem t1 : f = 1 := rfl\n"
        "lemma t2 : f = 1 := rfl\n";
    Cf88Relatorio rel;
    cf88_relatorio_init(&rel);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/Metricas.lean", cod_metricas, strlen(cod_metricas), 1);
    VERIFICAR(rel.total_tipos == 2u && rel.total_definicoes == 1u && rel.total_teoremas == 2u,
              "metricas Lean devem contar 2 tipos, 1 definicao e 2 teoremas/lemas");
    cf88_relatorio_liberar(&rel);
}

int main(void) {
    testar_sha256_nist();
    testar_lexer_lean_limpo();
    testar_lexer_lean_proibidos();
    testar_tag_regras();
    testar_parser_html_constitucional();
    testar_notas_de_revogacao_adct();
    testar_revogacoes_sem_nota();
    testar_ec_de_inclusao();
    testar_dispositivos_lexml();
    testar_parser_win1252();
    testar_auditor_manifesto_e_indice();
    testar_comparacao_diacronica_e_metricas();

    if (falhas > 0) {
        fprintf(stderr, "test_ferramentas: %d falha(s)\n", falhas);
        return 1;
    }
    printf("test_ferramentas: todos os testes passaram (SHA-256 NIST + lexer Lean + metricas + parser HTML/Win1252 + comparador + auditor)\n");
    return 0;
}
