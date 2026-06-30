output "vpc_id" {
  value = module.networking.vpc_id
}

output "public_subnet_id" {
  value = module.networking.public_subnet_id
}

output "internet_gateway_id" {
  value = module.networking.internet_gateway_id
}

output "route_table_id" {
  value = module.networking.route_table_id
}
output "instance_id" {
  value = module.compute.instance_id
}

output "public_ip" {
  value = module.compute.public_ip
}
output "sns_topic_arn" {
  value = module.monitoring.sns_topic_arn
}

output "cloudwatch_alarm_name" {
  value = module.monitoring.cloudwatch_alarm_name
}
output "cloudtrail_name" {
  value = module.compliance.cloudtrail_name
}

output "cloudtrail_bucket" {
  value = module.compliance.cloudtrail_bucket
}
output "lambda_backup_role_name" {
  value = module.backup.lambda_backup_role_name
}
output "lambda_backup_policy_arn" {
  value = module.backup.lambda_backup_policy_arn
}
output "lambda_function_name" {
  value = module.backup.lambda_function_name
}
output "backup_schedule_name" {
  value = module.backup.backup_schedule_name
}
output "dashboard_name" {
  value = module.dashboard.dashboard_name
}