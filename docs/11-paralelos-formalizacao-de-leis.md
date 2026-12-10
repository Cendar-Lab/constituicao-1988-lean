# Paralelos: formalização de leis em Lean e em outros provadores

Pesquisa de 10/12/2026. Cada linha diz o que o projeto faz e o que este repositório adota, adapta ou rejeita.
As decisões respeitam as regras do [AGENTS.md](../AGENTS.md): zero Python, zero `axiom`, fonte oficial travada.

## Em Lean 4

| Projeto | O que formaliza | Como | Decisão aqui |
|---|---|---|---|
| [lean-us-law](https://github.com/lexifina/lean-us-law) (Lexifina, 2026; Lean 4.35, só core) | Direito federal e estadual dos EUA, gerado das fontes oficiais | Quatro camadas: **estrutura**; **referências**, cada lista com teorema do kernel de que toda remissão aponta para dispositivo existente e em vigor; **falhas** em cinco famílias (remissão, numeração, redação, lógica, desatualização), cada uma com a evidência (provada, mecânica ou leitura); **regras** como `Norm` tipada (dever, proibição, permissão, poder, direito, isenção, definição, pena, efeito), com citação exata | Adotar a camada de referências com teorema de resolução (Onda 8), as famílias de falhas com evidência (Onda 11) e a `Norm` tipada (Onda 10). Rejeitar os geradores em Python |
| [lean-brazilian-civil-code](https://github.com/renoirvieir4/lean-brazilian-civil-code) (2026) | Código Civil (Lei 10.406/2002): 2.092 artigos e 3.866 unidades como valores Lean | Sete camadas: estrutura, referências, numeração pela LC 95/1998, números escritos por extenso ("16 (dezesseis)") lidos pelo kernel, regras, modelos e falhas. O kernel confere que toda citação ocorre palavra por palavra no dispositivo. Regras com campos quem, o quê, condição, exceção, prazo, valor, alcance, remissões e citação. O que não é prova só entra com duas leituras independentes concordando | Adotar a conferência de citação e a de números por extenso (Onda 9), os campos de regra (Onda 10), a numeração pela LC 95/1998 (Onda 11) e a regra das duas leituras (Onda 12). Adaptar o parser para C11 |
| [lean-qc-law](https://github.com/andrewkoumoudjian/lean-qc-law) (2026) | Direito do Québec em vigor | Usa o mesmo kernel do lean-us-law | Referência |
| [Legalean](https://github.com/mehdievaltimes/legalean) (2026) | Trechos de leis como regras deônticas; conflitos provados com `omega` e `decide` | Permitido, proibido e obrigatório como `axiom` opacos com exclusão mútua | Aproveitar a ideia de provar conflitos. Rejeitar os axiomas: aqui modalidades são definições |
| [Law And Order](https://arxiv.org/abs/2610.02792) (Han, Takashima, Wei, Li, Genesereth; 2026) | Formulários de imposto de renda, mais de 10 mil linhas de Lean | Autoformalização por LLM com verificação célula a célula e reparo localizado: 51 de 51 declarações certas, contra 66% do melhor LLM sozinho | Adaptar como método de trabalho dos agentes: unidade pequena, conferida pelo kernel, corrigida no ponto que falhou |

## Direito brasileiro em Lean 4

Levantamento de 10/12/2026. Todos surgiram entre setembro e dezembro de 2026, quase todos depois do lean-us-law;
os números são dos próprios autores.

| Projeto | O que formaliza | Relação com este repositório |
|---|---|---|
| [lean-brazil-law](https://github.com/lexifina/lean-brazil-law) (Lexifina) | Direito federal em vigor: CF e ADCT até a EC 142, 12.797 normas em quatro camadas (estrutura, remissões, regras, falhas) | Fonte de conferência. Acusa na CF as remissões do art. 29, XIV e do art. 96, I, "e" a "parágrafo único" renumerado pela EC 19/1998, e marca fora de vigor os dispositivos do ADCT com prazo vencido |
| [leis-formais](https://github.com/brenorb/leis-formais) | CF a partir do acervo [ctresb/leis](https://github.com/ctresb/leis): texto integral como dado, quóruns e processo legislativo (arts. 44–69) | O mais próximo deste repositório. Candidato a colaboração |
| [lean-br-law](https://github.com/bruno-lambreht/lean-br-law) | 208 normas federais, estaduais e das capitais; `ClausulasPetreas/` modela o art. 60 | Prova a dupla revisão do art. 60 (ver [validação do art. 60](08-validacao-art60.md)) |
| [LeanDRO](https://github.com/franklinbaldo/leandro) | Art. 60, § 2º e LINDB, art. 2º, § 3º | Checagem `#hypotheses_consumed`: reprova teorema com hipótese que a prova não usa. Adotar |
| [CompilaLei](https://github.com/themrzmaster/compilalei) | 170 normas federais, com decisões do STF | Referência para o cruzamento com o controle concentrado |
| [direito-em-lean](https://github.com/gdavidss/direito-em-lean) | Remissões quebradas no direito federal e o IRPF 2026 (Lei 15.270/2025) | Referência para provas sobre faixas e alíquotas (art. 29-A) |

## Fora do Lean

| Projeto | O que formaliza | Lição | Decisão aqui |
|---|---|---|---|
| [Catala](https://arxiv.org/abs/2103.03198) (Merigoux, Chataing, Protzenko; ICFP 2021) | Seção 121 do código tributário dos EUA e benefícios familiares franceses | Exceção como prioridade explícita (lógica de *default*); achou erro em implementação oficial | Adaptar na camada de regras: exceção com prioridade nomeada |
| [LogiKEy](https://arxiv.org/abs/1903.10187) (Benzmüller, Parent, van der Torre; Isabelle/HOL) | Lógicas deônticas embutidas em lógica de ordem superior; caso do GDPR | Dever contrário ao dever (o que fazer quando o dever primário foi violado) | Referência para a Onda 10 |
| [Haeusler e Rademaker](https://arxiv.org/abs/1803.07543) (2018, lógica iALC) | Normas no sentido de Kelsen | Norma como indivíduo, não como proposição, evita o paradoxo de Chisholm | Referência para a Onda 10 |
| [Hudson de Martim](https://arxiv.org/abs/2506.07853) (Senado, 2025, modelo LRMoo) | Evolução da CF/88 por componente | Cada dispositivo tem versões datadas por evento de emenda | Adaptar para a vigência por dispositivo e data (F8 do [diagnóstico](09-diagnostico-2026-12-10.md)) |
| Contagem STV verificada em Coq (ANU, 2015 a 2017) | Regras de apuração de votos | Prova como sequência de regras aplicadas; programa extraído da prova | Referência para ritos (PEC em dois turnos, promulgação) |
| [Ergo](https://arxiv.org/abs/2112.07064) (Accord Project) | Contratos | Linguagem própria com obrigação jurídica; compilador em Coq | Referência |

## Decisões consolidadas

| Lição | Decisão | Onda |
|---|---|---|
| Remissões como dado, com teorema de que todas resolvem | Adotar | 8 |
| Citação conferida pelo kernel contra a fonte travada | Adotar | 9 |
| Número escrito por extenso conferido com o algarismo ("3/5 (três quintos)") | Adotar | 9 |
| Vigência por dispositivo e por data | Adaptar | 9 |
| Regras tipadas com campos (quem, o quê, condição, exceção, prazo) | Adotar | 10 |
| Exceção com prioridade explícita | Adaptar | 10 |
| Famílias de falhas com evidência (provada, mecânica, leitura) | Adotar | 11 |
| Numeração conferida pela LC 95/1998 | Adotar | 11 |
| Duas leituras independentes para o que não é prova | Adotar | 12 |
| Hipótese não consumida reprova o teorema (`#hypotheses_consumed`, LeanDRO) | Adotar | 10 |
| Modalidades deônticas como `axiom` | Rejeitar | — |
| Geradores, exportadores ou blueprint em Python | Rejeitar | — |

## Identificadores LexML

Fonte: LexML Brasil, [Parte 2 (URN)](https://projeto.lexml.gov.br/documentacao/Parte-2-LexML-URN.pdf), e o XSD rígido do projeto.

| Elemento | Forma | Exemplo |
|---|---|---|
| Norma | `urn:lex:br:federal:constituicao:1988-10-05;1988` | CF/88 |
| Artigo | `artN` | `!art60` |
| Artigo com letra | `artN-M` (A = 1, B = 2...) | `!art29-1` (art. 29-A) |
| Caput | `cpt` | `!art29-1_cpt_inc6` |
| Parágrafo | `parN` | `!art60_par4` |
| Parágrafo único | `par1u` | `!art1_par1u` |
| Inciso | `incN` | `!art60_par4_inc1` |
| Alínea | `aliN` | `!art5_cpt_inc47_ali1` |
| Item | `iteN` | `..._ali2_ite1` (forma genérica da Parte 3) |

A documentação consultada não traz a URN do ADCT. Até conferir no portal LexML, o ADCT fica com chave própria do projeto (`adct:N`), definida na Onda 8 junto com a chave de remissão que distingue as duas partes.
