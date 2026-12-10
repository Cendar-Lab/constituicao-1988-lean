# Art. 60: da proposta à promulgação

Leitura técnica de 09/12/2026 no commit `e91e737`. Base: [publicação original da Câmara, art. 60](../fontes/camara-cf88-original-1988-10-05.html), [tramitação](../Constituicao1988/TituloIV/ProcessoLegislativo/EmendaConstitucional.lean), [quóruns](../Constituicao1988/TituloIV/ProcessoLegislativo/Quoruns.lean) e [limites materiais](../Constituicao1988/Nucleo/ClausulasPetreas.lean). Não é parecer jurídico nem promoção das tags para `revisado`.

| Dispositivo | O que o Lean verifica | O que recebe pronto ou não representa |
|---|---|---|
| Caput, I | `iniciativaPECValida` exige ao menos um terço dos membros de uma das Casas. | Recebe o total e a contagem de assinaturas, não autentica membros. |
| II | A iniciativa do Presidente é aceita. | O construtor identifica o proponente; não autentica o ato. |
| III | Exige mais da metade das Assembleias. | A contagem já pressupõe maioria relativa em cada Assembleia favorável; o modelo não apura as votações locais. |
| § 1º | Cada uma das três circunstâncias (intervenção federal, estado de defesa ou de sítio) impede a validade modelada. | Os três fatos são entradas booleanas, não inferências sobre a situação do país. |
| § 2º | `aprovadaBicameralPEC` exige três quintos dos membros nas quatro votações. O exemplo positivo usa 308/513 e 49/81; no negativo, só o segundo turno da Câmara cai a 307. | Modela o resultado numérico, não a realização da discussão nem a cronologia dos atos. |
| § 3º | `OrgaoPromulgacaoEC` dá nome às Mesas da Câmara e do Senado. | `TramitacaoPEC` não contém ato de promulgação nem número de ordem. `emendaConstitucionalValida` pode ser provado sem esses dados. Não atesta promulgação. |
| § 4º, I–IV | Enumera forma federativa, voto direto/secreto/universal/periódico, separação dos Poderes e direitos e garantias individuais. Classificar o efeito como tendente a abolir qualquer um deles impede a admissibilidade material. | `PropostaEmenda.efeito` é uma entrada interpretativa. O teorema não classifica o texto de uma PEC real. |
| § 5º | Rejeição ou prejuízo na mesma sessão impedem nova proposta no modelo. | `SituacaoMateriaSessaoPEC` é fornecida; não compara textos nem determina identidade de matéria ou sessão. |

> **Atualização de 10/12/2026 (PR #4).** A tabela acima descreve o commit `e91e737`. Depois do PR #4, `OrgaoPromulgacaoEC` saiu do modelo, e `emendaConstitucionalValida` passou a se chamar `pecAprovadaNoModelo`, que verifica só a aprovação. `emendaPromulgadaNoModelo` exige também um `RegistroPromulgacaoEC` com as duas Mesas. Os critérios do incremento abaixo estão em teoremas de [EmendaConstitucional.lean](../Constituicao1988/TituloIV/ProcessoLegislativo/EmendaConstitucional.lean):
>
> - aprovada sem registro não é promulgada: `exemplo_aprovada_sem_promulgacao`;
> - as duas Mesas são exigidas: `promulgacao_exige_ambas_mesas`;
> - o registro não supre os 307 votos: `exemplo_registro_nao_supre_307_votos`.
>
> O comparativo com o art. 69 está em [testes/Processo6069.lean](../testes/Processo6069.lean) e na [matriz PEC × lei complementar](matriz-pec-lei-complementar.md). A base histórica do ADCT veio da publicação original do Senado ([fontes](../fontes/README.md)); o comparador agora recusa base sem ADCT. Continua sem verificação: o número de ordem é aceito como informado (qualquer valor, inclusive 0), e o modelo não confere a sequência entre emendas.

## Primeiro incremento proposto

Separar o predicado de aprovação do registro de promulgação. Critérios: uma PEC com quatro votações suficientes pode estar aprovada sem estar promulgada; o registro da promulgação deve representar as duas Mesas e o número de ordem; sua ausência não deve invalidar a votação já realizada. Preservar o contraexemplo de 307 votos. Não inferir validade jurídica geral a partir desses testes.

Depois disso, confrontar os arts. 60 e 69 no mesmo cenário: 257/513 satisfaz maioria absoluta, mas não três quintos. A comparação é entre quóruns, não entre procedimentos completos.

## ADCT: limite da comparação histórica

A [nota metodológica](07-comparacao-cruzada-e-evolucao.md) registra que o HTML original arquivado contém a parte permanente, sem o ADCT originário. Portanto `ADCT 0→150` é diferença entre arquivos, não quantidade de artigos introduzidos por emenda. Não há base histórica do ADCT validada nesta revisão.

Para aceitar essa base: localizar a publicação oficial original do Ato, registrar URL, edição e hash; conferir o primeiro e o último artigo e a sequência intermediária; reproduzir o índice; comparar com a edição vigente por identificador. Até lá, o comparador deve reportar **base ausente** em vez de classificar esses artigos como acréscimos históricos.
