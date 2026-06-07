# Troubleshooting

## `auth status` falhou

Possíveis causas:

- usuário não está logado;
- sessão expirou;
- ambiente errado;
- Convex recusou o token.

Ação:

1. Peça para o usuário recarregar.
2. Se persistir, peça para sair e entrar novamente.
3. Rode `auth status` outra vez.

## `forbidden_option`

Você provavelmente enviou `clinicId` ou `clinic-id`.

Remova esse parâmetro. O backend resolve a clínica automaticamente.

## `unknown_command`

O comando não existe ou foi digitado errado.

Consulte `docs/commands.md`.

## `payments_unsupported`

O fluxo tentou usar pagamento. Pare e explique que pagamentos ainda não estão implementados.

## `revision_conflict`

Alguém alterou o recurso antes da escrita.

Ação:

1. Recarregue o recurso.
2. Mostre o conflito ao usuário.
3. Só tente novamente depois de confirmação.

## Agenda fora da disponibilidade

Se o backend recusar horário:

1. Rode `agenda day` ou `agenda slots`.
2. Mostre horários possíveis.
3. Peça escolha ao usuário.
