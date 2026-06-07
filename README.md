# AgenDoc Agent Kit

Documentação pública para agentes de IA operarem o AgenDoc pela Web CLI.

Este repositório não contém segredos, tokens, dados de pacientes, URLs privadas de clínicas ou credenciais. Ele é um runbook aberto para LLMs entenderem como fazer setup, orientar login do usuário e operar comandos seguros dentro do AgenDoc.

## Para Quem É

- Agentes de IA que precisam operar o AgenDoc em nome de um usuário autenticado.
- Usuários avançados que querem conectar seu próprio assistente ao fluxo operacional do consultório.
- Desenvolvedores que querem entender o contrato público da Web CLI.

## Como Usar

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
| `docs/commands.md` | Referência de comandos da Web CLI |
| `docs/security.md` | Regras de segurança e privacidade |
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

## O Que Este Kit Não Faz

- Não fornece token.
- Não pede API key.
- Não armazena credencial.
- Não permite escolher `clinicId`.
- Não substitui as permissões do usuário no AgenDoc.
- Não implementa pagamentos.

## Licença

MIT. Veja `LICENSE`.
