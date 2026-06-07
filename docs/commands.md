# Referência de Comandos

Todos os comandos abaixo são executados na Web CLI do AgenDoc, em `/cli`.

## Envelope de Resposta

A resposta segue este formato:

```json
{
  "ok": true,
  "command": "agenda day",
  "mode": "read",
  "data": {},
  "meta": {
    "schemaVersion": "agendoc-cli.v1",
    "generatedAt": "2026-06-07T12:00:00.000Z",
    "sanitized": true
  }
}
```

`mode` pode ser:

- `auth`
- `read`
- `plan`
- `write`
- `verify`

## Escritas

Todo comando `write` no Web CLI exige confirmação explícita:

```text
--confirm --reason "motivo operacional"
```

Sem esses argumentos, a CLI retorna `write_guard_failed`.

## Autenticação e Sistema

### `auth status`

Valida a sessão do usuário no backend.

```text
auth status
```

Use no setup inicial.

### `system health`

Verifica estado operacional básico da clínica ativa.

```text
system health
```

Pode indicar falta de ambientes, tipos de consulta, disponibilidade ou templates.

## Pacientes

### `patients search`

Busca pacientes.

```text
patients search --query "Maria" --limit 10
```

### `patients get`

Carrega detalhe do paciente.

```text
patients get --patient-id "..."
```

### `patients activity`

Carrega atividade do paciente, incluindo registros e documentos permitidos.

```text
patients activity --patient-id "..."
```

### `patients plan-create`

Normaliza payload e planeja cadastro sem escrever.

```text
patients plan-create --json @input
```

### `patients create`

Cria paciente.

```text
patients create --json @input --confirm --reason "cadastro solicitado"
```

### `patients update`

Atualiza base do paciente.

```text
patients update --patient-id "..." --json @input --confirm --reason "correcao cadastral"
```

### `patients archive`

Arquiva paciente.

```text
patients archive --patient-id "..." --confirm --reason "cadastro duplicado"
```

## Prontuário Operacional

### `records list`

Lista atividade/prontuário permitido do paciente.

```text
records list --patient-id "..."
```

### `records create`

Cria registro textual.

```text
records create --patient-id "..." --text "Resumo operacional" --confirm --reason "registro solicitado"
```

### `records update`

Atualiza registro textual.

```text
records update --patient-id "..." --record-id "..." --text "Resumo atualizado" --confirm --reason "correcao de registro"
```

## Agenda

### `agenda day`

Carrega agenda diária.

```text
agenda day --date YYYY-MM-DD
```

### `agenda range`

Carrega intervalo de agenda.

```text
agenda range --from YYYY-MM-DD --to YYYY-MM-DD
```

### `agenda slots`

Lista slots de agenda do dia.

```text
agenda slots --date YYYY-MM-DD --membership-id "..."
```

### `agenda appointment`

Carrega um agendamento.

```text
agenda appointment --appointment-id "..."
```

### `agenda plan-create`

Planeja criação de agendamento.

```text
agenda plan-create --json @input
```

### `agenda create`

Cria agendamento.

```text
agenda create --json @input --confirm --reason "solicitado pelo paciente"
```

### `agenda plan-reschedule`

Planeja remarcação.

```text
agenda plan-reschedule --appointment-id "..." --date YYYY-MM-DD --time HH:mm
```

### `agenda reschedule`

Executa remarcação.

```text
agenda reschedule --appointment-id "..." --date YYYY-MM-DD --time HH:mm --confirm --reason "remarcacao solicitada"
```

### `agenda status`

Altera status do agendamento.

```text
agenda status --appointment-id "..." --to confirmed --confirm --reason "paciente confirmou"
```

Status comuns:

- `scheduled`
- `confirmed`
- `waiting`
- `calling`
- `in_progress`
- `completed`
- `cancelled`
- `no_show`

### `agenda cancel`

Cancela agendamento.

```text
agenda cancel --appointment-id "..." --confirm --reason "paciente cancelou"
```

### `agenda verify`

Verifica se agendamento está onde deveria.

```text
agenda verify --appointment-id "..." --date YYYY-MM-DD --patient-id "..."
```

Use depois de criação ou remarcação.

## Comunicação

### `communication templates`

Lista modelos de WhatsApp.

```text
communication templates --context appointment
```

### `communication launch-options`

Verifica opções de abertura/envio para WhatsApp.

```text
communication launch-options --appointment-id "..."
```

### `communication template-draft`

Renderiza rascunho de template.

```text
communication template-draft --template-id "..." --appointment-id "..."
```

## Fluxo Composto

### `schedule plan`

Planeja fluxo composto.

```text
schedule plan --json @input
```

### `schedule run`

Executa fluxo composto: paciente opcional, agendamento, registro opcional, verificação e comunicação.

```text
schedule run --json @input --confirm --reason "fluxo validado"
```

Se o payload pedir pagamento, o fluxo deve parar com `payments_unsupported`.

## Configurações

```text
settings snapshot
settings rooms
settings consultation-types
settings availability
```
