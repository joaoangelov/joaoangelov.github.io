# joaoangelov.github.io

Site do GitHub Pages que serve instaladores de uma linha do
[Hallmark](https://github.com/Nutlope/hallmark).

- Linux/macOS: `curl -fsSL https://joaoangelov.github.io/install.sh | sh`
- Windows: `irm https://joaoangelov.github.io/install.ps1 | iex`

Os scripts conferem se há Node 18 ou mais novo e rodam
`npx skills add nutlope/hallmark -g`. Para instalar só para um agente, defina
`HALLMARK_AGENT` (ex. `claude-code`).
