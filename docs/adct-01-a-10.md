# ADCT 1º–10: texto, aplicação e prova

Conferência documental de 09/12/2026 sobre `67839ae`, sem promoção para revisão jurídica independente. Comparei os **dez artigos completos**, incluindo parágrafos, incisos e alíneas, do [Senado, publicação original](../fontes/senado-adct-original-1988.html) e da [Câmara, compilação até a EC 142](../fontes/camara-cf88-atualizada-2026-12-09-ec142.html), não só os resumos do índice. Removi marcação HTML, decodifiquei entidades e uniformizei espaços. “Igual” abaixo significa igualdade textual após esse tratamento, não que uma regra transitória continue aplicável hoje.

Todos estão no índice. Na última coluna, comentário e tag por faixa não contam como definição. Busquei declarações e referências específicas no [módulo ADCT](../Constituicao1988/ADCT/DisposicoesTransitorias.lean) e no restante da biblioteca: uma definição sobre plebiscito em geral ou anistia penal não demonstra a regra transitória.

| Art. | Publicação original de 1988: objeto | Edição da Câmara: confronto com o original | Representação específica encontrada no Lean |
|---|---|---|---|
| 1º | Compromisso do Presidente da República, Presidente do STF e membros do Congresso no ato e data da promulgação. | Igual. | Só índice; sem regra para sujeitos, ato ou data. |
| 2º | Plebiscito sobre forma e sistema de governo, previsto para 7/9/1993; divulgação gratuita e regulamentação pelo TSE. | Mantém a data no corpo; explicita as alternativas entre parênteses. Ver EC 2 abaixo. | Índice e comentário; sem regra que distinga a data prevista da fixada depois. |
| 3º | Revisão após cinco anos da promulgação, por maioria absoluta dos membros do Congresso em sessão unicameral. | Igual. | Índice e comentário; sem predicado que combine tempo, quórum e sessão. As provas de PEC bicameral não se aplicam. |
| 4º | Fim dos mandatos de transição, primeira eleição presidencial e garantia da representação na Câmara. | Igual. | Só índice; não há verificação específica das datas ou da garantia. |
| 5º | Eleições de 1988: exceções aos arts. 16 e 77; domicílio, competência do TSE/TRE, mandatos e inelegibilidades. | Varia a inicial de “Município/município”. | Só índice; sem testes das condições e ressalvas. |
| 6º | Registro de novo partido: mínimo de 30 parlamentares federais, pedido nos seis meses posteriores, documentos; §§ 1º–2º tratam de participação e registro definitivo. | Igual. | Só índice; sem regra que separe requerimento, registro provisório e perda do registro. |
| 7º | O Brasil propugnará pela formação de tribunal internacional dos direitos humanos. | Igual. | Só índice. O comando não atesta que um tribunal foi criado. |
| 8º | Anistia, hipóteses de abrangência, efeitos financeiros, reparação e readmissão. | Varia a grafia de referências numéricas e de “Vereador/vereador”. | Índice e comentário; sem modelo de beneficiários ou dos efeitos dos §§ 1º–5º. |
| 9º | Requerimento ao STF por cassados ou suspensos nas condições do caput; decisão em 120 dias a contar do pedido. | Diferença de espaço antes do ponto em “Parágrafo único”. | Só índice; sem regra de prazo nem predicado para o vício grave alegado. |
| 10 | Proteção transitória contra dispensa, garantias do representante eleito e da gestante, licença-paternidade e regras rurais. | Varia a grafia de “nº/n.º”. | Duas definições numéricas: `mesesEstabilidadeGestantePosPartoADCT10IIb` e `diasLicencaPaternidadeProvisoriaADCT10P1`. Não há teorema específico ligando os números aos fatos geradores e à vigência. |

## Art. 2º: duas fontes respondem a perguntas distintas

O texto do ADCT nos dois arquivos registra **7 de setembro de 1993**. A [EC 2/1992, publicação original, art. 1º](https://www2.camara.leg.br/legin/fed/emecon/1992/emendaconstitucional-2-25-agosto-1992-354965-publicacaooriginal-1-pl.html) determina que o plebiscito se realize em **21 de abril de 1993**. Não atribuí a essa emenda a diferença dos parênteses entre as transcrições. Uma prova histórica precisará distinguir texto de 1988, comando posterior e evidência de realização; a data no índice não resolve as três questões.

## Incremento posterior à conferência

A matriz acima registra a situação em `67839ae`. Depois dela, o [módulo dos arts. 3º e 6º](../Constituicao1988/ADCT/RevisaoEPartidos.lean) acrescentou quatro teoremas nomeados e doze exemplos de fronteira:

- **Art. 3º:** cinco anos completos desde a promulgação, maioria absoluta do total de membros do Congresso e sessão unicameral. Não certifica uma votação histórica nem autoriza revisões sucessivas.
- **Art. 6º:** distingue o requerimento dirigido ao TSE com documentos assinados e 30 parlamentares do registro provisório efetivamente concedido. Os seis meses do pedido contam da promulgação; os doze meses para as eleições sob legenda própria e os vinte e quatro para obter registro definitivo contam da formação do partido. O recorte não esgota os demais direitos, deveres e prerrogativas do § 1º.
- **Hipóteses:** contagens distintas e assinaturas válidas são entradas, não verificações de identidade. Os intervalos são meses civis completos mais dias residuais fornecidos a partir do marco correto. A convenção do modelo exclui o dia inicial e inclui o vencimento; não converte datas nem resolve controvérsias sobre contagem de prazos. A falta de registro definitivo no prazo não produz perda antes do vencimento.

Situação após o incremento dos arts. 3º e 6º, antes do lote do art. 10: dos dez artigos, dois têm regras e provas específicas, um tem constantes e sete seguem apenas indexados ou descritos. Não houve revisão jurídica independente.

## Art. 10 e ponto de pausa — 09/12/2026

O [módulo trabalhista](../Constituicao1988/ADCT/ProtecoesTrabalhistas.lean) cobre o inciso II, alíneas a/b, e a duração provisória do § 1º. Distingue confirmação da gravidez e parto, registro da candidatura e fim do mandato do empregado eleito, e a disciplina legal superveniente da licença-paternidade. Dois teoremas e 12 verificações de fronteira. O § 1º não fornece ali um dia inicial expresso: não foi inventado um. O inciso I e os §§ 2º–3º não foram modelados. Os prazos são do texto histórico, não instrução trabalhista atual.

**Saldo do recorte 1º–10:** arts. 3º, 6º e 10 com regras e provas específicas (não cobertura integral); os outros sete apenas indexados ou descritos. Sem revisão independente atribuída.

### Fila de retomada (não agendada para execução)

1. **Outra revisão, sem alterar código:** cotejar os três módulos/recortes com as fontes e registrar divergências sobre marcos temporais. Para o art. 10, distinguir texto, legislação superveniente e jurisprudência datada. Aceite: parecer com fontes e limites, sem presumir aplicabilidade presente.
2. **Completar a triagem do art. 10:** matriz para inciso I e §§ 2º–3º, remissões e vigência; só depois decidir quais propriedades têm enunciado verificável.
3. **ADCT 11–20, incluindo 18-A na compilação:** confrontar original, edição atual e declarações Lean. Entregar uma linha por identificador; separar acréscimo, renumeração e ausência de prova.
4. **Git e divulgação:** revisar em conjunto os PRs privados #3 e #4, mantendo o corte histórico de cada documento. Não abrir o repo nem preparar blog antes da revisão do histórico, fontes, licenças e autorização do titular.

Pausa sem robô, publicação ou merge. Retomar pela etapa 1.

## Prioridades definidas na conferência inicial

1. **Art. 3º:** representar o procedimento de revisão, sem reutilizar o de PEC. Testar data anterior ao prazo, maioria insuficiente e sessão não unicameral. Não derivar dessas condições que uma revisão real ocorreu.
2. **Art. 6º:** testar 29 contra 30 parlamentares e distinguir o relógio do pedido (desde a promulgação) do prazo do registro definitivo (desde a formação do partido).
3. **Art. 10:** ligar cada prazo ao sujeito, evento inicial e condição transitória. Antes de afirmar aplicabilidade presente, verificar legislação superveniente e a data do caso.
