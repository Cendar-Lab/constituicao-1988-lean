# Fontes oficiais, proveniência e versionamento temporal

A Constituição Federal de 1988 foi promulgada em **05/10/1988** e já passou por mais de uma centena de Emendas Constitucionais (além das 6 Emendas Constitucionais de Revisão de 1994). Sem controle rígido de fonte e linha temporal, qualquer formalização mistura redações de épocas diferentes.

## Fontes oficiais aceitas

Apenas fontes primárias oficiais da República Federativa do Brasil podem embasar o status `formalizado`, `revisado` ou `auditado`:

1. **Fonte primária compilada:** Portal da Legislação da Presidência da República (Planalto) — texto compilado da Constituição da República Federativa do Brasil de 1988 (`ConstituicaoCompilado.htm`) e textos individuais das Emendas Constitucionais.
2. **Fonte primária de conferência cruzada:** Portal de Legislação do Senado Federal / Câmara dos Deputados (usado para conferência cruzada de redação, numeração e notas de revogação).
3. **Diário Oficial da União (DOU):** critério de desempate em caso de divergência tipográfica entre Planalto e Senado.

Textos de sites comerciais, apostilas, blogs ou lembrados de memória **nunca** valem como fonte.

## Protocolo de captura e trava (Onda 1)

1. Baixar o snapshot oficial completo sem alterar seu conteúdo bruto (ex.: `fontes/planalto-cf88-compilada-AAAA-MM-DD-ecNNN.htm`).
2. Registrar no mesmo instante os metadados da captura (URL oficial, data UTC, última EC presente, codificação original — normalmente ISO-8859-1 no Planalto).
3. Gerar o hash SHA-256 do arquivo bruto usando a ferramenta em C do projeto:
   ```bash
   ./ferramentas/bin/cf88_hash --gerar fontes/planalto-cf88-compilada-AAAA-MM-DD-ecNNN.htm >> fontes/MANIFESTO.sha256
   ```
4. Se for necessária uma cópia normalizada em UTF-8 para parsing, ela é gerada de forma determinística por ferramenta C a partir do arquivo bruto — o arquivo bruto original continua intocado e travado no manifesto.
5. Validar com `./ferramentas/bin/cf88_hash --verificar fontes/MANIFESTO.sha256`.

## Modelo de vigência temporal no Lean 4

Em `Constituicao1988/Nucleo/Estrutura.lean`, cada norma carrega seu estado temporal (`EstadoVigencia`):
- `redacaoOriginal` — texto promulgado em 05/10/1988;
- `alteradaPor ec` — redação modificada por Emenda Constitucional identificada por número e ano;
- `incluidaPor ec` — dispositivo acrescentado posteriormente por Emenda Constitucional;
- `revogadaPor ec` — dispositivo suprimido por Emenda Constitucional (mantido no histórico quando relevante para consultas temporais).

### Estratégia de alvo temporal
- **Linha principal:** texto constitucional **compilado vigente** na data do snapshot travado (declarando explicitamente `ateEC = NNN`).
- **Linha histórica (seletiva):** para artigos alterados por emendas relevantes (ex.: Art. 5º, Art. 6º, Art. 37, Art. 60, sistema tributário), o histórico de redações pode ser versionado sem apagar a redação anterior.

## Política de erratas

Quando uma revisão detectar divergência entre o código Lean e o texto oficial:
1. Criar ou atualizar `docs/erratas.md` com data, dispositivo afetado, descrição do erro, impacto em teoremas e commit da correção.
2. Rebaixar temporariamente o status do dispositivo se necessário até nova revisão independente.
3. Nunca reescrever o histórico Git para esconder erro metodológico ou jurídico.
