# IoT Policies — backend usa policy `all_access` para criar policies/certs por cliente
resource "aws_iot_policy" "this" {
  for_each = var.policies

  name   = each.key
  policy = each.value.policy_document

  tags = merge(var.tags, { Name = each.key })
}

# Custom Domain Configurations — só pra custom domain endpoint
# (o endpoint default `iot:Data-ATS` da região é gerenciado pela AWS, não precisa declarar)
resource "aws_iot_domain_configuration" "this" {
  for_each = var.domain_configurations

  name                        = each.key
  service_type                = each.value.service_type
  status                      = each.value.status
  domain_name                 = each.value.domain_name
  server_certificate_arns     = each.value.server_certificate_arns
  validation_certificate_arn  = each.value.validation_certificate_arn

  dynamic "authorizer_config" {
    for_each = each.value.authorizer_name != null ? [1] : []
    content {
      default_authorizer_name      = each.value.authorizer_name
      allow_authorizer_override    = each.value.allow_authorizer_override
    }
  }

  tags = merge(var.tags, { Name = each.key })
}
