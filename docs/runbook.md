# Runbook de Setup

Este runbook orienta uma LLM a preparar o uso da Web CLI do AgenDoc.

## 1. Carregar a Skill

Leia:

- `AGENTS.md`
- `docs/security.md`
- `docs/commands.md`
- `docs/json-input.md`

Se o seu ambiente suportar skills persistentes, salve `AGENTS.md` como skill/instrução do projeto.

## 2. Abrir o AgenDoc

Peça ao usuário:

```text
Abra o AgenDoc no navegador e faça login, se ainda não estiver logado.
```

Depois acesse:

```text
/cli
```

Use a URL do ambiente do usuário. Exemplos:

```text
https://agendoc-red.vercel.app/cli
http://localhost:3000/cli
```

## 3. Validar Sessão

Rode:

```text
auth status
```

Critério esperado:

```json
{
  "ok": true,
  "mode": "auth"
}
```

Se falhar:

- peça para o usuário confirmar login;
- recarregue a página;
- se persistir, peça para sair e entrar novamente.

## 4. Validar Saúde Operacional

Rode:

```text
system health
settings snapshot
```

Use `system health` para saber se faltam catálogos, horários, ambientes ou templates.

## 5. Operar

Depois do setup, aguarde a tarefa do usuário.

Exemplos de pedidos naturais:

- "Veja minha agenda de amanhã."
- "Procure a paciente Maria."
- "Monte um resumo dos agendamentos da semana."
- "Planeje um cadastro com esses dados."
- "Remarque essa consulta para terça às 10h."

Traduza o pedido para comandos da Web CLI.

Para escrita, confirme a intenção do usuário em linguagem natural e inclua:

```text
--confirm --reason "motivo operacional"
```

## 6. Encerrar

Ao final, explique:

- comandos importantes usados;
- resultado;
- se houve escrita;
- se houve verificação;
- qualquer bloqueio.
