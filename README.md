# terraform-module-iot

Módulo Terraform para AWS IoT Core — gerencia Policies e Custom Domain Configurations.

## Uso

```hcl
data "aws_iam_policy_document" "iot_all_access" {
  statement {
    effect    = "Allow"
    actions   = ["iot:*"]
    resources = ["*"]
  }
}

module "iot" {
  source = "git::https://github.com/dataRainBR/terraform-module-iot.git//module?ref=main"

  policies = {
    all_access = {
      policy_document = data.aws_iam_policy_document.iot_all_access.json
    }
  }

  tags = {
    Environment = "prod"
    ManagedBy   = "terraform"
  }
}
```

## Inputs

| Nome | Tipo | Default | Descrição |
|------|------|---------|-----------|
| `policies` | `map(object)` | `{}` | Mapa de policies IoT (key = nome, value.policy_document = JSON). |
| `domain_configurations` | `map(object)` | `{}` | Custom Domain Configurations. Endpoint default `iot:Data-ATS` é gerenciado pela AWS. |
| `tags` | `map(string)` | `{}` | Tags aplicadas aos recursos. |

## Outputs

| Nome | Descrição |
|------|-----------|
| `policy_arns` | Map de policy name → ARN. |
| `domain_configuration_arns` | Map de domain config name → ARN. |
| `domain_configuration_endpoints` | Map de domain config name → endpoint MQTT. |

## Notas

- O endpoint MQTT default `iot:Data-ATS` (ex: `*.iot.<region>.amazonaws.com`) existe automaticamente em cada região e **não precisa** ser declarado no Terraform.
- `domain_configurations` é só para casos de domínio customizado (ex: `mqtt.example.com`).
- A policy `all_access` é usada pelo backend para criar policies e certificados por cliente sob demanda.
