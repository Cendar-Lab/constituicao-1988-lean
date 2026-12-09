# Processo de formalização da CF/88 em Lean 4

Este documento define o método de trabalho para transformar dispositivos da Constituição Federal de 1988 em código formal verificável no Lean 4 sem perder fidelidade ao texto constitucional.

## Princípio central

Formalizar Direito não é substituir o intérprete por um algoritmo. É tornar **explícito e verificável**:
- o que a Constituição determina de forma objetiva (estruturas, competências, quóruns, prazos, vedações, hierarquia);
- o que depende de premissa interpretativa (princípios, conceitos abertos, jurisprudência);
- que consequências decorrem logicamente dessas normas (detecção de lacunas, colisões normativas, admissibilidade de PECs e consistência de regras).

## Ciclo de 6 etapas por unidade normativa

Cada unidade (um artigo ou grupo coeso de artigos dentro de um Capítulo/Seção) passa sempre pelas mesmas 6 etapas:

### Etapa 1 — Captura e trava da fonte oficial
- Obter o texto compilado oficial (Presidência da República / Planalto ou Senado Federal) com data e última Emenda Constitucional incorporada.
- Salvar o arquivo bruto em `fontes/` e travar seu hash em `fontes/MANIFESTO.sha256` com `./ferramentas/bin/cf88_hash --gerar`.
- Registrar explicitamente qual linha temporal está sendo modelada (redação originária de 05/10/1988 ou texto vigente após a EC `N`).

### Etapa 2 — Recorte e decomposição normativa
Antes de abrir um arquivo `.lean`, decompor cada dispositivo em uma ficha curta (no PR ou comentário estruturado):
1. **Identificação estrutural:** Título, Capítulo, Seção, Artigo, Parágrafo, Inciso, Alínea, Item.
2. **Vigência:** redação originária, alterada por EC, incluída por EC ou revogada.
3. **Natureza normativa:**
   - **Regra fechada/institucional** (ex.: quórum de 3/5 em dois turnos, competência privativa da União, rol taxativo de cláusulas pétreas);
   - **Princípio ou norma aberta** (ex.: dignidade da pessoa humana, proporcionalidade, função social);
   - **Norma de estrutura/definição** (ex.: composição dos Poderes, definição dos entes federativos).
4. **Sujeito, destinatário, condição e consequência jurídica.**
5. **Remissões internas:** outros artigos citados expressamente pelo dispositivo.

### Etapa 3 — Modelagem isomórfica em Lean 4
- Criar ou estender o módulo em `Constituicao1988/<Titulo>/<Modulo>.lean`.
- Manter **isomorfismo estrutural**: um leitor jurídico deve localizar facilmente qual definição Lean corresponde ao Art. X, § Y, inciso Z.
- Inserir a anotação canônica `-- @cf88: id=... art=... status=... ec=... fonte=...`.
- Separar **regras determinísticas** (tipos indutivos, estruturas, funções decidíveis) de **parâmetros interpretativos** (predicados passados explicitamente como hipóteses).

### Etapa 4 — Propriedades e teoremas verificáveis
Cada módulo formalizado precisa provar ao menos uma classe de propriedades úteis além de apenas "declarar tipos":
- **Invariantes estruturais:** ex. exaustividade de enumerações, unicidade de identificadores, não-contradição entre vedações e permissões.
- **Teoremas normativos:** ex. incompatibilidade entre uma PEC e uma cláusula pétrea; suficiência/insuficiência de quórum; precedência de competências; casos-teste concretos verificados por `decide` ou `omega`.
- **Contraexemplos construtivos:** provar que certas combinações de ações/normas violam a Constituição (evitando formalizações vazias onde "tudo é provável" por contradição nos axiomas!).

### Etapa 5 — Verificação automática na KVM 4
Rodar `bash scripts/ci.sh` na KVM 4. O pipeline exige:
1. Ferramentas C compiladas sem nenhum warning (`-Wall -Wextra -Werror -Wpedantic`).
2. Testes unitários C aprovados sob AddressSanitizer e UndefinedBehaviorSanitizer.
3. `lake build` completo em Lean 4.36.0 sem erros nem warnings.
4. `cf88_auditar --estrito` com **0 `sorry`**, **0 `admit`**, **0 `axiom`**, **0 `unsafe`/`partial`**, **0 `.py`** e todas as anotações `@cf88` válidas.
5. `cf88_hash --verificar fontes/MANIFESTO.sha256` íntegro.

### Etapa 6 — Revisão independente (elevação de status)
Os 4 níveis de status de cada anotação `@cf88` significam:

| Status | Critério objetivo para atingir este nível |
|---|---|
| `esboco` | Estrutura Lean compila sem `sorry`, mas o texto oficial ainda não foi travado em `fontes/MANIFESTO.sha256` ou o escopo do artigo está parcial. |
| `formalizado` | Fonte oficial travada por SHA-256, todos os incisos/parágrafos do recorte modelados, `scripts/ci.sh` verde e teoremas/exemplos provados. |
| `revisado` | Um segundo agente (em sessão limpa, sem ver o rascunho de criação) conferiu dispositivo por dispositivo contra a fonte oficial travada e registrou o parecer no PR. |
| `auditado` | Revisado com conferência humana (titular ou jurista) sobre aderência jurídica, premissas interpretativas e ausência de distorções. |

## Regras de qualidade contra "formalização de fachada"

1. **Teste de não-vacuidade:** sempre que definirmos uma restrição normativa (ex.: `pecAdmissivel`), devemos provar ao menos um exemplo **admissível** e um exemplo **inadmissível**. Isso prova que a definição não é trivialmente verdadeira nem trivialmente falsa.
2. **Sem axiomatização preguiçosa:** não usar `axiom` para pular provas difíceis. Premissas jurídicas abertas entram como hipóteses de teorema ou campos de estrutura, nunca como axiomas globais.
3. **Sem tradução literal cega:** o texto em português fica preservado nas fontes e metadados; o código Lean modela a estrutura normativa em tipos precisos e verificáveis.
