# Instalação Local

Este kit pode ser instalado no computador do usuário para que uma LLM leia os arquivos localmente e faça o setup da Web CLI do AgenDoc.

## Comando Rápido

```bash
curl -fsSL https://raw.githubusercontent.com/gabrielMalonso/agendoc-agent-kit/main/install.sh | bash -s -- --app-url "https://agendoc-red.vercel.app"
```

O script clona ou atualiza o repositório em:

```text
~/.agendoc-agent-kit
```

Ele também cria:

```text
~/.agendoc-agent-kit/setup-prompt.local.md
```

Esse arquivo é o prompt inicial que o usuário deve colar na LLM/agente.

## Opções

```bash
install.sh --dir "$HOME/agendoc-agent-kit"
install.sh --app-url "https://agendoc-red.vercel.app"
install.sh --no-copy
install.sh --help
```

## O Que O Script Faz

- verifica se `git` existe;
- clona este repositório se ainda não existir;
- roda `git pull --ff-only` se já existir;
- gera um prompt local com a URL correta do AgenDoc;
- tenta copiar o prompt para a área de transferência em macOS, Linux Wayland ou Linux com X11.

## O Que O Script Não Faz

- não roda a LLM sozinho;
- não abre sessão no AgenDoc;
- não coleta senha;
- não cria token;
- não grava segredo;
- não escolhe clínica manualmente.

O login continua acontecendo no navegador, pelo usuário, dentro do AgenDoc. A Web CLI usa essa sessão autenticada.

## Teste Manual Esperado

Depois de colar o prompt na LLM, o agente deve:

1. ler `AGENTS.md`;
2. abrir o AgenDoc;
3. pedir login, se necessário;
4. abrir `/cli`;
5. rodar `auth status`;
6. rodar `system health`;
7. confirmar que está pronto para operar.
