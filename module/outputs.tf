output "policy_arns" {
  description = "Map de policy name -> ARN."
  value       = { for k, v in aws_iot_policy.this : k => v.arn }
}

output "domain_configuration_arns" {
  description = "Map de domain configuration name -> ARN."
  value       = { for k, v in aws_iot_domain_configuration.this : k => v.arn }
}

output "domain_configuration_endpoints" {
  description = "Map de domain configuration name -> endpoint (URL MQTT)."
  value       = { for k, v in aws_iot_domain_configuration.this : k => v.domain_name }
}
