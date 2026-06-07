# Segurança e Privacidade

## Regra de Ouro

Nunca envie `clinicId`, `clinic_id`, `clinic-id`, `tenantId`, `tenant_id`, `tenant-id` ou qualquer identificador de tenant manual.

O AgenDoc é multi-tenant. O backend resolve a clínica correta pela sessão do usuário e pela membership ativa.

## Não Peça Segredos

Nunca peça:

- token;
- API key;
- cookie;
- senha;
- JWT;
- segredo do Clerk;
- URL privada de backend.

O usuário faz login no navegador. A Web CLI usa essa sessão.

## Dados de Paciente

Trate todos os dados de paciente como sensíveis.

- Não copie payload bruto para fora se não for necessário.
- Não exponha CPF, telefone, e-mail ou conteúdo clínico em resumo final sem motivo.
- Use a saída sanitizada padrão.
- O Web CLI rejeita `--raw`; não tente desativar a sanitização no navegador.

## Escritas

Antes de escrever:

1. Entenda a intenção do usuário.
2. Leia o estado atual.
3. Use comando `plan-*` quando houver ambiguidade.
4. Inclua `--confirm` e `--reason "motivo operacional"` no comando de escrita.
5. Execute somente a operação pedida.
6. Verifique resultado quando for agenda.

## Pagamentos

Pagamentos ainda não estão implementados.

Se aparecer:

```text
payments_unsupported
```

pare e explique ao usuário.
