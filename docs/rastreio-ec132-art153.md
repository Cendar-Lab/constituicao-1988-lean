# EC 132: do § 6º proposto ao promulgado

Conferência documental de 09/12/2026. Foram comparados todos os incisos do § 6º do art. 153, não toda a EC. Para reproduzir, use a página **5 do PDF** do [Parecer 174/2023 do Senado](https://legis.senado.leg.br/sdleg-getter/dadosabertos/documento/9d2807ff-1674-4a98-b7e8-891824660e3a) e o art. 1º da [publicação original da EC 132 na Câmara](https://www2.camara.leg.br/legin/fed/emecon/2023/emendaconstitucional-132-20-dezembro-2023-795084-publicacaooriginal-170513-pl.html). SHA-256 dos arquivos, respectivamente: `871908315cb31f7a7433b2aeab949c71cd27804358d70d2c3faec9b6e53abb0d` e `b3f04a7a01b6c5aef661656f68ab3d0920dc49b8ce07e9ec376146613e18eefc`.

| Senado | EC | Objeto |
|---|---|---|
| I | I | Exportações, energia elétrica e telecomunicações |
| II | — | Armas e munições; destaque 29 suprimiu o inciso |
| III | II | Incidência única |
| IV | III | Não integração da própria base |
| V | IV | Integração da base de outros tributos |
| VI | V | Coincidência de fato gerador e base de cálculo |
| VII | VI | Fixação das alíquotas |
| VIII | VII | Extração e teto de 1% |

As sete correspondências conservam o texto após retirar rótulos romanos, marcação HTML, diferenças de espaço e pontuação terminal. **A frase introdutória não é idêntica:** no Senado, “terá finalidade extrafiscal e:”; no texto promulgado, “do caput deste artigo:”. O teste de igualdade das listas não inclui essa frase nem estabelece por que mudou.

No [despacho da Câmara de 15/12/2023](https://dadosabertos.camara.leg.br/api/v2/proposicoes/2403910/tramitacoes?dataInicio=2023-12-15&dataFim=2023-12-20), o DTQ 25 não cita apenas “extração” no inciso VIII do **caput**: cita também, **por consequência**, o inciso VIII do **§ 6º**. Foi uma votação (333 sim, 154 não), não dois placares independentes. Já no DTQ 29 houve 293 sim, 198 não e uma abstenção; o despacho registra supressão. O inciso II promulgado não corresponde ao II destacado.

O [teste Lean](../testes/Rastreio153.lean) compara duas transcrições em ordem, sem buscar documentos na rede. Não autentica fontes, não faz juízo de constitucionalidade e não substitui revisão por outro revisor.
