# Fontes oficiais da Constituição Federal de 1988

Esta pasta armazena os snapshots oficiais do texto constitucional usados como referência para a formalização em Lean 4, o manifesto de integridade `MANIFESTO.sha256` e o índice estruturado `indice-oficial.tsv` gerado pelo utilitário em C11 `cf88_extrair`.

## Snapshots travados (Onda 1 — 09/12/2026)

| Arquivo | Origem oficial | Escopo |
|---|---|---|
| `camara-cf88-atualizada-2026-12-09-ec142.html` | Câmara dos Deputados (`www2.camara.leg.br/legin/fed/consti/1988/constituicao-1988-5-outubro-1988-322142-normaatualizada-pl.html`) | Texto compilado vigente até a **EC 142 (03/12/2026)**: 278 artigos na Parte Permanente (Arts. 1º a 250 + 28 artigos com letra; 3 revogados) + 150 artigos no ADCT (2 revogados por nota no próprio texto: arts. 91 e 108; outros 8 revogados pela EC 126/2022 sem nota nesta compilação, ver abaixo). |
| `camara-cf88-original-1988-10-05.html` | Câmara dos Deputados (`www2.camara.leg.br/legin/fed/consti/1988/constituicao-1988-5-outubro-1988-322142-publicacaooriginal-1-pl.html`) | Publicação original promulgada em **05/10/1988** (245 artigos da Parte Permanente). |
| `indice-oficial.tsv` | Gerado de forma determinística por `cf88_extrair` em C11 | Catálogo de todos os 428 artigos da versão vigente (EC 142) usado pelo `cf88_auditar` para validar tags `-- @cf88:` e calcular cobertura. |
| `dispositivos.tsv` | Gerado pelo mesmo `cf88_extrair --dispositivos` | Um dispositivo por linha (3.498: caput, parágrafos, incisos e alíneas), com identificador LexML (`art62_par6`, `art61_par1_inc2_ali1`), vigência e texto normalizado. Dispositivo de artigo revogado no índice, inclusive pelas revogações sem nota, sai como não vigente (3.384 vigentes). É o denominador da cobertura por dispositivo do inventário em Lean. Itens numerados não ocorrem no texto compilado. |
| `camara-ec126-2022-12-21-original.html` | Câmara dos Deputados, publicação original da EC 126/2022 | Art. 9º: revoga os arts. 106, 107, 109, 110, 111, 111-A, 112 e 114 do ADCT após a sanção da LC do art. 6º. |
| `camara-lc200-2023-08-30-original.html` | Câmara dos Deputados, publicação original da LC 200/2023 | Sancionada em 30/08/2023, com fundamento no art. 6º da EC 126: cumpre a condição da revogação. |
| `camara-ec141-2026-10-16-original.html` | Câmara dos Deputados, publicação original da EC 141/2026 (`www2.camara.leg.br/legin/fed/emecon/2026/emendaconstitucional-141-16-outubro-2026-800062-publicacaooriginal-181622-pl.html`) | Art. 6º: transição da jornada semanal (42h 2 meses após a publicação; 40h 1 ano depois). Art. 10: vigência. |
| `revogacoes-sem-nota.tsv` | Mantido à mão, conferido pelo `cf88_extrair --revogacoes` | Revogações que a compilação não anota. Cada linha exige que a fonte citada enumere o artigo e que a compilação ainda o traga vigente. |

## ADCT original (05/10/1988)

O [cadastro do Senado](https://legis.senado.leg.br/norma/604119) identifica a [publicação original do ADCT, SIGEN 15759613](https://legis.senado.leg.br/norma/604119/publicacao/15759613), DOU de 05/10/1988. Não é a compilação monovigente 16434816. `senado-adct-original-1988.html` conserva o documento HTML interno (do marcador `<html xmlns:o=` ao primeiro `</html>` seguinte), sem a interface de navegação. O hash do manifesto é desses bytes, não da página externa.

O art. 1º trata do compromisso de cumprir a Constituição na promulgação; o art. 70 mantém a competência dos tribunais estaduais até sua definição pela Constituição do Estado. O CI verifica também os 68 identificadores intermediários. Fonte + procedimento: [comparação histórica](../docs/07-comparacao-cruzada-e-evolucao.md).

## Regras

1. Todo snapshot bruto salvo aqui precisa ter entrada correspondente em `MANIFESTO.sha256`, gerada e verificada por `./ferramentas/bin/cf88_hash`.
2. Nunca edite um arquivo de fonte oficial depois de registrado no manifesto. Para atualizar após nova Emenda Constitucional, adicione novo snapshot datado e atualize o manifesto, `indice-oficial.tsv` e `dispositivos.tsv` com o mesmo comando da etapa 4 do `scripts/ci.sh` (`--revogacoes` e `--dispositivos`).
3. Os detalhes do protocolo constam em [../docs/03-fontes-e-proveniencia.md](../docs/03-fontes-e-proveniencia.md).
