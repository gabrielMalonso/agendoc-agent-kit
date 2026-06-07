#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${AGENDOC_AGENT_KIT_REPO_URL:-https://github.com/gabrielMalonso/agendoc-agent-kit.git}"
INSTALL_DIR="${AGENDOC_AGENT_KIT_DIR:-$HOME/.agendoc-agent-kit}"
APP_URL="${AGENDOC_APP_URL:-https://agendoc-red.vercel.app}"
COPY_TO_CLIPBOARD=1

usage() {
  cat <<'USAGE'
AgenDoc Agent Kit installer

Uso:
  install.sh [--dir CAMINHO] [--app-url URL] [--no-copy]

Opções:
  --dir CAMINHO     Diretório local do kit. Padrão: ~/.agendoc-agent-kit
  --app-url URL     URL do AgenDoc que o agente deve abrir. Padrão: https://agendoc-red.vercel.app
  --no-copy         Não copiar o prompt final para a área de transferência
  --help            Mostra esta ajuda

Exemplo remoto:
  curl -fsSL https://raw.githubusercontent.com/gabrielMalonso/agendoc-agent-kit/main/install.sh | bash -s -- --app-url "https://agendoc-red.vercel.app"
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dir)
      if [[ $# -lt 2 ]]; then
        echo "Erro: --dir precisa de um caminho." >&2
        exit 2
      fi
      INSTALL_DIR="$2"
      shift 2
      ;;
    --app-url)
      if [[ $# -lt 2 ]]; then
        echo "Erro: --app-url precisa de uma URL." >&2
        exit 2
      fi
      APP_URL="$2"
      shift 2
      ;;
    --no-copy)
      COPY_TO_CLIPBOARD=0
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Erro: opção desconhecida: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if ! command -v git >/dev/null 2>&1; then
  echo "Erro: git não encontrado. Instale o Git e rode novamente." >&2
  exit 1
fi

case "$APP_URL" in
  http://*|https://*) ;;
  *)
    echo "Erro: --app-url precisa começar com http:// ou https://." >&2
    exit 2
    ;;
esac

parent_dir="$(dirname "$INSTALL_DIR")"
mkdir -p "$parent_dir"

if [[ -d "$INSTALL_DIR/.git" ]]; then
  echo "Atualizando AgenDoc Agent Kit em: $INSTALL_DIR"
  git -C "$INSTALL_DIR" pull --ff-only
elif [[ -e "$INSTALL_DIR" ]]; then
  if [[ -n "$(find "$INSTALL_DIR" -mindepth 1 -maxdepth 1 2>/dev/null)" ]]; then
    echo "Erro: $INSTALL_DIR já existe e não é um repositório Git vazio." >&2
    echo "Use --dir para escolher outro diretório." >&2
    exit 1
  fi
  rmdir "$INSTALL_DIR"
  echo "Clonando AgenDoc Agent Kit em: $INSTALL_DIR"
  git clone "$REPO_URL" "$INSTALL_DIR"
else
  echo "Clonando AgenDoc Agent Kit em: $INSTALL_DIR"
  git clone "$REPO_URL" "$INSTALL_DIR"
fi

PROMPT_FILE="$INSTALL_DIR/setup-prompt.local.md"

cat > "$PROMPT_FILE" <<PROMPT
Você vai configurar sua capacidade de operar o AgenDoc para este usuário.

Existe um kit local de documentação para agentes neste computador:

$INSTALL_DIR

Use esse diretório como fonte principal. Leia, nesta ordem:

1. $INSTALL_DIR/AGENTS.md
2. $INSTALL_DIR/docs/runbook.md
3. $INSTALL_DIR/docs/commands.md
4. $INSTALL_DIR/docs/security.md
5. $INSTALL_DIR/docs/json-input.md

Depois faça o setup operacional:

1. Abra o AgenDoc em:
   $APP_URL
2. Peça ao usuário para fazer login no navegador se ainda não estiver logado.
3. Acesse a Web CLI em:
   $APP_URL/cli
4. Rode:
   auth status
5. Rode:
   system health
6. Se os dois comandos responderem ok, diga que o agente está pronto para operar.
7. Depois aguarde a tarefa do usuário e use os comandos documentados no kit.

Regras obrigatórias:

- Nunca peça token, API key ou segredo.
- Nunca envie clinicId, clinic_id, clinic-id, tenantId, tenant_id, tenant-id ou qualquer identificador manual de clínica.
- Antes de escrita clínica, leia o estado atual e confirme a intenção do usuário em linguagem natural.
- Toda escrita no Web CLI exige --confirm e --reason "motivo operacional".
- Para comandos com JSON, use --json @input e preencha o painel JSON da Web CLI.
- Pagamentos estão fora de escopo. Se aparecer payments_unsupported, pare e explique.

Referência pública do kit:
https://github.com/gabrielMalonso/agendoc-agent-kit
PROMPT

copy_status="não copiado"
if [[ "$COPY_TO_CLIPBOARD" -eq 1 ]]; then
  if command -v pbcopy >/dev/null 2>&1; then
    pbcopy < "$PROMPT_FILE"
    copy_status="copiado para a área de transferência"
  elif command -v wl-copy >/dev/null 2>&1; then
    wl-copy < "$PROMPT_FILE"
    copy_status="copiado para a área de transferência"
  elif command -v xclip >/dev/null 2>&1; then
    xclip -selection clipboard < "$PROMPT_FILE"
    copy_status="copiado para a área de transferência"
  fi
fi

echo
echo "AgenDoc Agent Kit pronto."
echo "Diretório: $INSTALL_DIR"
echo "Prompt:    $PROMPT_FILE ($copy_status)"
echo
echo "Próximos passos:"
echo "1. Abra sua LLM/agente."
echo "2. Cole o conteúdo de $PROMPT_FILE."
echo "3. Deixe o agente conduzir login, validação e uso da Web CLI."
