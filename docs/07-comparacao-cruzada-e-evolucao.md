# Comparação Cruzada Inter-Títulos e Evolução Diacrônica (1988 ↔ EC 142/2026)

Este documento reúne os dois eixos de **verificação cruzada** do projeto:
1. **Eixo sincrônico (inter-títulos):** consistência lógica entre dispositivos espalhados pelos 9 Títulos da Parte Permanente e o ADCT, provada em `Constituicao1988/AuditoriaTransversal.lean`.
2. **Eixo diacrônico (1988 ↔ 2026):** medição automática em C11 (`cf88_extrair --comparar`) e provas formais em Lean 4 (`Constituicao1988/EvolucaoDiacronica.lean`) sobre a transformação da CF/88 da promulgação (05/10/1988) até a EC 142 (03/12/2026).

---

## Parte 1 — Matriz de Comparação Cruzada Inter-Títulos (`AuditoriaTransversal.lean`)

Cada teorema abaixo liga formalmente módulos de Títulos diferentes e é verificado pelo kernel do Lean 4.36 a cada execução de `bash scripts/ci.sh`:

| Eixo constitucional | Dispositivos cruzados | Teorema verificado em Lean 4 | O que fica garantido |
|---|---|---|---|
| **Limitações circunstanciais** | Art. 34 (T. III) + Arts. 136–137 (T. V) ↔ Art. 60, § 1º (T. IV) | `qualquer_regime_excecao_bloqueia_emenda_constitucional` e `sem_limitacao_circunstancial_iff_nenhuma_excecao` | Caracterização bicondicional (`↔`): qualquer dos 3 estados de exceção invalida PEC. |
| **Cláusulas pétreas** | Arts. 1º–2º (T. I) + Arts. 5º e 14 (T. II) ↔ Art. 60, § 4º (T. IV) | `quatro_clausulas_petreas_protegidas_transversalmente` | Abolir Federação, voto, separação de Poderes ou direitos individuais torna a PEC inadmissível. |
| **Escada dos 7 quóruns** | Arts. 29, 51, 52, 58, 60, 69, 103-A, 136, 223 + ADCT 114 | `escada_universal_sete_quoruns_cf88` | Para todo `v` e `t`: `2/3 → 3/5 → maioria absoluta → 2/5 → 1/3 → 1/5 → 1/10`. |
| **Escalas numéricas monotônicas** | Art. 27 ↔ Art. 45; Art. 29, IV (24 faixas); Art. 100, § 23 (9 faixas) | `deputados_estaduais_art27_monotono`, `vereadores_art29IV_monotono_universal`, `precatorios_ec136_monotono_universal` | Monotonicidade universal (`∀ x ≤ y`): mais população ou maior estoque de mora jamais reduz o teto/limite. |
| **Nacionalidade originária** | Art. 12, § 3º + Art. 14, § 3º (T. II) ↔ Arts. 80 e 101 (T. IV) | `nao_nato_barrado_em_toda_cadeia_privativa_cf88` | Qualquer não-nato, de qualquer idade, é simultaneamente barrado nos 7 cargos privativos, na Presidência e no STF. |
| **Tributário + MP + Orçamento** | Art. 62, § 1º I "d" e § 2º (T. IV) ↔ Art. 150, § 1º e Art. 167, § 3º (T. VI) | `coerencia_tributaria_e_orcamentaria_titulo4_titulo6` | Exceções de anterioridade da MP coincidem exatamente com o Art. 150 § 1º; crédito extraordinário coincide com o Art. 167 § 3º. |
| **Gatilhos fiscais** | Art. 167-A, caput e § 1º (T. VI) | `gatilho_fiscal_95_implica_supera_85` | Todo ente no gatilho crítico (`> 95%`) já ultrapassou o patamar facultativo (`> 85%`). |
| **Permanente ↔ ADCT** | Art. 212-A V + Art. 144 § 12 ↔ ADCT Arts. 60, 76 § 6º, 128–131, 139–140 | `coerencia_permanente_e_adct_emendas_estruturantes` | Convergência do Fundeb em 23% (2026), extinção ICMS/ISS (2033), zeramento IBS (2078+) e blindagem FNSP/FUNPEN (50%, sem DRU). |
| **Revogações históricas** | Arts. 117, 171 e 233 + ADCT Arts. 91 e 108 | `todos_artigos_revogados_cf88_marcados_nao_vigentes` | Todos os artigos integralmente revogados têm `vigente = false`. |

---

## Parte 2 — Comparação Diacrônica Automática (05/10/1988 → EC 142, de 03/12/2026)

Os números abaixo são reproduzidos deterministicamente na KVM 4 pelo utilitário em C11 sobre os dois snapshots travados em `fontes/MANIFESTO.sha256`:

```bash
./ferramentas/bin/cf88_extrair --comparar \
  fontes/camara-cf88-original-1988-10-05.html \
  fontes/camara-cf88-atualizada-2026-12-09-ec142.html
```

| Métrica estrutural | CF/88 Original (05/10/1988) | CF/88 Atualizada (EC 142/2026) | Variação |
|---|---:|---:|---:|
| Artigos (Parte Permanente) | 245 | 278 | **+33** (+13,5%) |
| Artigos (ADCT)* | — | 150 | 150 no snapshot compilado |
| Parágrafos | 474 | 1.119 | **+645** (+136,1%) |
| Incisos | 898 | 1.572 | **+674** (+75,1%) |
| Alíneas | 201 | 379 | **+178** (+88,6%) |

*\*Nota metodológica transparente:* o snapshot original da Câmara dos Deputados (`camara-cf88-original-1988-10-05.html`) publica a Parte Permanente originária (Arts. 1º a 245, sem o texto do ADCT originário de 70 artigos). Por isso, a comparação diacrônica direta incide sobre os **245 artigos originários da Parte Permanente**:
- **97 artigos** permanecem estruturalmente inalterados;
- **148 artigos** foram alterados (ou revogados) por Emendas Constitucionais;
- **33 novos artigos** foram acrescidos à Parte Permanente (`Arts. 246–250` e 28 artigos com letra — sendo **17 apenas no Título VI**, refletindo a expansão fiscal e da Reforma Tributária);
- **3 artigos da Parte Permanente** foram integralmente revogados (`Art. 117` EC 24/1999, `Art. 171` EC 6/1995 e `Art. 233` EC 28/2000), além dos `Arts. 91` (EC 109/2021) e `108` (EC 113/2021) no ADCT.

### Mutações estruturais provadas em `Constituicao1988/EvolucaoDiacronica.lean`

| Tema | Redação de 1988 | Redação vigente (até EC 142) | Teorema provado |
|---|---|---|---|
| Jornada semanal (Art. 7º, XIII) | Máx. `44h` | Máx. `40h` (EC 141/2026) | `jornada_ec141_mais_protetiva_que_1988` (`∀ h ≤ 40 → h ≤ 44`) |
| Renúncia de nacionalidade (Art. 12, § 4º) | Sem cláusula expressa anti-apatridia | Vedada se gerar apatridia (EC 131/2023) | `ec131_renuncia_iff_sem_apatridia` (`↔`) |
| Posse Executiva (Arts. 28 e 82) | `1º/jan` (PR e Governadores empatados) | `5/jan` (PR) `< 6/jan` (Gov., EC 111/2021) | `posse_ec111_desempata_presidente_e_governador` |
| Idade Tribunais Superiores | `> 35` e `< 65` anos | `> 35` e `< 70` anos (EC 122/2022) | `idade_tribunais_ec122_amplia_estritamente_1988` (`∀ idade`) |
| Segurança Pública (Art. 144) | PFF prevista; sem Polícia Municipal | PFF revogada; Polícias Municipais + 50% FNSP/FUNPEN (EC 142/2026) | `seguranca_publica_ec142_mutacao_estrutural` |
| Transição do IBS (ADCT Art. 131) | Inexistente (ICMS/ISS) | Retenção cai `2%/ano` entre 2033–2077 e zera em 2078+ (EC 132/2023) | `reforma_tributaria_retencao_ibs_queda_linear_universal` (`∀ ano`) |
| PIS/PASEP ao BNDES (Art. 239, § 1º) | Mín. `40%` | Mín. `28%` (EC 103/2019) | `pis_bndes_ec103_reducao_piso` |
| Zona Franca de Manaus (ADCT 40/92/92-A) | `25` anos (até 2013) | `85` anos acumulados (até 2073, EC 42 e EC 83) | `zona_franca_manaus_extensao_estrita` |
