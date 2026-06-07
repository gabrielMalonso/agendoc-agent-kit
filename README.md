# AgenDoc Agent Kit

Documentação pública para agentes de IA operarem o AgenDoc pela Web CLI, GPT Actions e futura trilha MCP/App.

Este repositório não contém segredos, tokens, dados de pacientes, URLs privadas de clínicas ou credenciais. Ele é um runbook aberto para LLMs entenderem como fazer setup, orientar login do usuário e operar comandos seguros dentro do AgenDoc.

## Para Quem É

- Agentes de IA que precisam operar o AgenDoc em nome de um usuário autenticado.
- Usuários avançados que querem conectar seu próprio assistente ao fluxo operacional do consultório.
- Desenvolvedores que querem entender o contrato público da Web CLI.

## Como Usar

### Instalação Local Rápida

Rode este comando no terminal do computador onde o agente de IA será usado:

```bash
curl -fsSL https://raw.githubusercontent.com/gabrielMalonso/agendoc-agent-kit/main/install.sh | bash -s -- --app-url "https://agendoc-red.vercel.app"
```

O instalador:

- clona ou atualiza este repositório em `~/.agendoc-agent-kit`;
- gera `setup-prompt.local.md` com a URL do AgenDoc;
- tenta copiar o prompt para a área de transferência;
- não pede token, API key, senha ou qualquer segredo.

Depois, cole o prompt gerado na sua LLM/agente. A própria LLM deve ler o kit local, orientar o login do usuário no AgenDoc e validar a Web CLI com `auth status` e `system health`.

Para escolher outro diretório ou outra URL:

```bash
curl -fsSL https://raw.githubusercontent.com/gabrielMalonso/agendoc-agent-kit/main/install.sh | bash -s -- --dir "$HOME/agendoc-agent-kit" --app-url "https://agendoc-red.vercel.app"
```

### Prompt Manual

Cole este prompt inicial na LLM/agente:

```text
Você vai configurar sua capacidade de operar o AgenDoc para este usuário.

Primeiro, acesse esta documentação pública:
https://github.com/gabrielMalonso/agendoc-agent-kit

Leia o AGENTS.md e siga o runbook de setup.

Depois:
1. Peça ao usuário para abrir o AgenDoc e fazer login, se ainda não estiver logado.
2. Acesse a Web CLI do AgenDoc em /cli no ambiente do usuário.
3. Rode auth status e system health.
4. Confirme que a sessão está válida.
5. Avise que está pronto para operar.

Após o setup, aguarde a tarefa do usuário.
```

## Arquivos Principais

| Arquivo | Uso |
| --- | --- |
| `AGENTS.md` | Instruções principais para agentes de IA |
| `CLAUDE.md` | Symlink para `AGENTS.md`, para clientes que procuram esse nome |
| `docs/runbook.md` | Setup, login, validação e fluxo operacional |
| `docs/local-install.md` | Instalação local do kit por terminal |
| `docs/commands.md` | Referência de comandos da Web CLI |
| `docs/security.md` | Regras de segurança e privacidade |
| `docs/chatgpt-actions.md` | Configuração de GPT Actions com OAuth e token opaco |
| `docs/json-input.md` | Como usar `--json @input` |
| `docs/troubleshooting.md` | Erros comuns e como reagir |
| `command-reference.json` | Catálogo estruturado de comandos |
| `examples/` | Payloads JSON de exemplo |

## Modelo Mental

```text
usuário logado no AgenDoc
  -> agente abre /cli
  -> agente roda comandos textuais
  -> Web CLI chama Convex com a sessão real do usuário
  -> backend resolve clínica ativa, membership e permissões
  -> resposta volta em JSON sanitizado
```

Para ChatGPT Actions:

```text
ChatGPT
  -> OAuth com PKCE
  -> token opaco do gateway AgenDoc
  -> /agent/tools/:tool
  -> backend aplica scopes, tenancy, idempotência e planos
```

## O Que Este Kit Não Faz

- Não fornece token.
- Não pede API key.
- Não armazena credencial.
- Não permite escolher `clinicId`, `tenantId` ou variantes.
- Não entrega token Convex ao ChatGPT.
- Não substitui as permissões do usuário no AgenDoc.
- Não implementa pagamentos.

## Licença

MIT. Veja `LICENSE`.
