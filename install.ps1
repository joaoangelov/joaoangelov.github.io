# Instalador de uma linha do Hallmark (https://github.com/Nutlope/hallmark) para Windows.
#
#   irm https://joaoangelov.github.io/install.ps1 | iex
#
# O Hallmark e uma skill de design para Claude Code, Codex, Cursor e OpenCode.
# Ele nao tem binario: a instalacao oficial e "npx skills add nutlope/hallmark -g",
# que precisa de Node 18 ou mais novo. Este script confere isso e roda o comando.
#
# Variavel opcional (defina antes de rodar):
#   $env:HALLMARK_AGENT  instala so para um agente, ex. claude-code (padrao: todos os detectados)

& {
  $ErrorActionPreference = 'Stop'

  $Repo = 'nutlope/hallmark'

  function Info($msg) { Write-Host "==> $msg" -ForegroundColor Cyan }
  function Fail($msg) { Write-Host "erro: $msg" -ForegroundColor Red; throw $msg }

  if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Fail 'o Hallmark precisa do Node 18 ou mais novo. Instale em https://nodejs.org (ou: winget install OpenJS.NodeJS.LTS) e rode de novo.'
  }
  if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
    Fail 'o npx nao foi encontrado. Ele vem com o Node: reinstale em https://nodejs.org.'
  }

  $nodeVersion = (node -v).Trim()
  $major = [int]((node -p "process.versions.node.split('.')[0]").Trim())
  if ($major -lt 18) {
    Fail "o Hallmark precisa do Node 18 ou mais novo (voce tem $nodeVersion). Atualize em https://nodejs.org."
  }

  $npxArgs = @('-y', 'skills', 'add', $Repo, '-g')
  if ($env:HALLMARK_AGENT) { $npxArgs += @('--agent', $env:HALLMARK_AGENT) }

  Info "Instalando o Hallmark ($Repo) com o Node $nodeVersion..."
  & npx @npxArgs
  if ($LASTEXITCODE -ne 0) { Fail "a instalacao falhou (codigo $LASTEXITCODE)." }

  Info 'Pronto. Reinicie o seu agente (Claude Code, Codex, Cursor ou OpenCode) para carregar o Hallmark.'
}
