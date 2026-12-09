#include "cf88_auditor_lib.h"
#include "cf88_sha256.h"

#include <stdio.h>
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

    /* Vetor 1: string vazia */
    VERIFICAR(cf88_sha256_buffer_hex((const uint8_t *)"", 0u, hex) == 0, "sha256 vazio retorna 0");
    VERIFICAR(strcmp(hex, "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855") == 0,
              "sha256 vetor NIST vazio");

    /* Vetor 2: "abc" */
    const char *v2 = "abc";
    VERIFICAR(cf88_sha256_buffer_hex((const uint8_t *)v2, strlen(v2), hex) == 0, "sha256 abc retorna 0");
    VERIFICAR(strcmp(hex, "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad") == 0,
              "sha256 vetor NIST abc");

    /* Vetor 3: 448 bits */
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
    /* Status formalizado com fonte pendente deve falhar */
    const char *cod1 =
        "-- @cf88: id=t1 art=art-1 status=formalizado ec=original fonte=pendente-captura-oficial\n"
        "def a : Nat := 1\n";
    Cf88Relatorio rel;
    cf88_relatorio_init(&rel);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/T1.lean", cod1, strlen(cod1), 1);
    VERIFICAR(rel.total_erros == 1u, "formalizado com fonte pendente deve falhar");
    cf88_relatorio_liberar(&rel);

    /* Modulo normativo sem tag deve falhar */
    const char *cod2 = "def semTag : Nat := 2\n";
    cf88_relatorio_init(&rel);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/T2.lean", cod2, strlen(cod2), 1);
    VERIFICAR(rel.total_erros == 1u, "modulo com declaracao sem tag @cf88 deve falhar");
    cf88_relatorio_liberar(&rel);

    /* IDs duplicados devem falhar */
    const char *cod3 =
        "-- @cf88: id=dup art=art-1 status=esboco ec=original fonte=pendente-captura-oficial\n"
        "-- @cf88: id=dup art=art-2 status=esboco ec=original fonte=pendente-captura-oficial\n"
        "def d : Nat := 3\n";
    cf88_relatorio_init(&rel);
    cf88_auditar_buffer_lean(&rel, "Constituicao1988/T3.lean", cod3, strlen(cod3), 1);
    cf88_verificar_ids_duplicados(&rel);
    VERIFICAR(rel.total_erros == 1u, "IDs duplicados devem gerar erro");
    cf88_relatorio_liberar(&rel);
}

int main(void) {
    testar_sha256_nist();
    testar_lexer_lean_limpo();
    testar_lexer_lean_proibidos();
    testar_tag_regras();

    if (falhas > 0) {
        fprintf(stderr, "test_ferramentas: %d falha(s)\n", falhas);
        return 1;
    }
    printf("test_ferramentas: todos os testes passaram (SHA-256 NIST + auditor Lean/C)\n");
    return 0;
}
