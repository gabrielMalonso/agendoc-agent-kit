# ChatGPT Actions

O AgenDoc agora separa tres trilhas para agentes:

```text
Web CLI local -> agente usa sessao real do navegador
GPT Actions   -> ChatGPT usa OAuth + token opaco do gateway
MCP/App       -> futuro, reaproveitando o mesmo registry de tools
```

## Endpoint Publico

Use a especificacao OpenAPI do ambiente:

```text
https://SEU_APP/agent/openapi.json
```

## OAuth

O fluxo esperado e authorization code com PKCE `S256`.

| Campo | Valor |
| --- | --- |
| Authorization URL | `/agent/oauth/authorize` |
| Token URL | `/agent/oauth/token` |
| Client ID inicial | `chatgpt-actions` |

O ChatGPT nunca recebe token Convex. Ele recebe um token opaco do gateway AgenDoc.

## Scopes

- `auth:status`
- `system:read`
- `patients:read`
- `agenda:read`
- `agenda:write`
- `settings:read`

## Tools P0

- `auth_status`
- `system_health`
- `patients_search`
- `agenda_day`
- `agenda_plan_create`
- `agenda_create`
- `agenda_verify`
- `settings_snapshot`

## Regras

- Nunca envie `clinicId`, `clinic_id`, `clinic-id`, `tenantId`, `tenant_id` ou `tenant-id`.
- Escrita critica deve seguir `plan -> confirm -> write -> verify`.
- Use `Idempotency-Key` em retries de escrita.
- Se o gateway pedir confirmacao de clinica, confirme pelo nome da clinica exibido por `auth_status`.
