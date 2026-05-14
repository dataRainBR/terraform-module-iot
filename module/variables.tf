variable "policies" {
  type = map(object({
    policy_document = string
  }))
  default     = {}
  description = "Mapa de policies IoT a criar (key = nome da policy, value = documento JSON). Ex: { all_access = { policy_document = data.aws_iam_policy_document.all_access.json } }."
}

variable "domain_configurations" {
  type = map(object({
    service_type                 = optional(string, "DATA")
    status                       = optional(string, "ENABLED")
    domain_name                  = optional(string)
    server_certificate_arns      = optional(list(string), [])
    validation_certificate_arn   = optional(string)
    authorizer_name              = optional(string)
    default_authorizer_override  = optional(bool, false)
    allow_authorizer_override    = optional(bool, false)
  }))
  default     = {}
  description = "Mapa de Domain Configurations IoT (custom domains). O endpoint default `iot:Data-ATS` é gerenciado pela AWS automaticamente — só declarar aqui se for custom domain."

  validation {
    condition = alltrue([
      for k, v in var.domain_configurations : contains(["DATA", "CREDENTIAL_PROVIDER", "JOBS"], v.service_type)
    ])
    error_message = "service_type deve ser 'DATA', 'CREDENTIAL_PROVIDER' ou 'JOBS'."
  }

  validation {
    condition = alltrue([
      for k, v in var.domain_configurations : contains(["ENABLED", "DISABLED"], v.status)
    ])
    error_message = "status deve ser 'ENABLED' ou 'DISABLED'."
  }
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags aplicadas aos recursos criados pelo módulo."
}
