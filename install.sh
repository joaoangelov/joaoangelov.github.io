#!/bin/sh
# Instalador de uma linha do Hallmark (https://github.com/Nutlope/hallmark) para Linux e macOS.
#
#   curl -fsSL https://joaoangelov.github.io/install.sh | sh
#
# O Hallmark é uma skill de design para Claude Code, Codex, Cursor e OpenCode.
# Ele não tem binário: a instalação oficial é "npx skills add nutlope/hallmark -g",
# que precisa de Node 18 ou mais novo. Este script confere isso e roda o comando.
#
# Variáveis opcionais:
#   HALLMARK_AGENT  instala só para um agente, ex. claude-code (padrão: todos os detectados)

set -eu

REPO="nutlope/hallmark"
AGENT="${HALLMARK_AGENT:-}"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
fail() { printf '\033[1;31merro:\033[0m %s\n' "$*" >&2; exit 1; }

case "$(uname -s)" in
  Linux|Darwin) ;;
  *) fail "sistema não suportado: $(uname -s). No Windows use install.ps1." ;;
esac

command -v node >/dev/null 2>&1 || fail "o Hallmark precisa do Node 18 ou mais novo. Instale em https://nodejs.org e rode de novo."
command -v npx  >/dev/null 2>&1 || fail "o npx não foi encontrado. Ele vem com o Node: reinstale em https://nodejs.org."

NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
[ "$NODE_MAJOR" -ge 18 ] 2>/dev/null || fail "o Hallmark precisa do Node 18 ou mais novo (você tem $(node -v)). Atualize em https://nodejs.org."

info "Instalando o Hallmark ($REPO) com o Node $(node -v)..."
set -- skills add "$REPO" -g
[ -n "$AGENT" ] && set -- "$@" --agent "$AGENT"
# O script chega por um pipe; se houver terminal, o npx lê as respostas dele.
if [ -t 1 ] && [ -r /dev/tty ]; then
  npx -y "$@" </dev/tty
else
  npx -y "$@"
fi

info "Pronto. Reinicie o seu agente (Claude Code, Codex, Cursor ou OpenCode) para carregar o Hallmark."
