# Fontes oficiais da Constituição Federal de 1988

Esta pasta armazena os snapshots oficiais do texto constitucional usados como referência para a formalização em Lean 4, além do arquivo `MANIFESTO.sha256` que trava a integridade de cada arquivo.

## Regras

1. Todo arquivo de fonte oficial salvo aqui precisa ter entrada correspondente em `MANIFESTO.sha256`, gerada e verificada por `./ferramentas/bin/cf88_hash`.
2. Nunca edite um arquivo de fonte oficial depois de registrado no manifesto. Para atualizar após uma nova Emenda Constitucional (EC), adicione um novo snapshot datado (`cf88-compilada-AAAA-MM-DD-ecNNN.html` ou `.txt`) e registre a nova entrada no manifesto.
3. Os detalhes do protocolo de captura, conversão de codificação (ISO-8859-1 -> UTF-8 preservando o original bruto) e citação estão em [../docs/03-fontes-e-proveniencia.md](../docs/03-fontes-e-proveniencia.md).

## Estado atual (Onda 0)

Nenhum snapshot oficial do Planalto/Senado foi ingerido ainda. A ingestão da versão compilada vigente e da redação originária de 05/10/1988 abre a **Onda 1**.
