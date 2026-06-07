# JSON @input

Na Web CLI, comandos com JSON não leem arquivos locais. Eles usam o painel `JSON @input`.

## Como Usar

1. Digite o comando com `--json @input`.
2. Cole o payload no painel `JSON @input`.
3. Execute.

Exemplo:

```text
patients plan-create --json @input
```

Painel JSON:

```json
{
  "fullName": "Maria Silva"
}
```

## Paciente Mínimo

```json
{
  "fullName": "Maria Silva",
  "contacts": [
    {
      "kind": "phone",
      "value": "+55 11 99999-9999",
      "isPrimary": true
    }
  ]
}
```

## Agendamento Mínimo

```json
{
  "patientId": "patient-id",
  "professionalMembershipId": "membership-id",
  "date": "2026-06-08",
  "time": "09:30",
  "durationMinutes": 30,
  "roomResolution": "auto"
}
```

## Fluxo Composto

```json
{
  "patient": {
    "patientId": "patient-id"
  },
  "appointment": {
    "professionalMembershipId": "membership-id",
    "date": "2026-06-08",
    "time": "09:30",
    "durationMinutes": 30,
    "roomResolution": "auto"
  },
  "record": {
    "enabled": true,
    "content": "Resumo operacional"
  },
  "communication": {
    "templateId": "template-id",
    "context": "appointment"
  }
}
```
