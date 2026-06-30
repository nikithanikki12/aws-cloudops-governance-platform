output "lambda_backup_role_name" {
  value = aws_iam_role.lambda_backup_role.name
}

output "lambda_backup_policy_arn" {
  value = aws_iam_policy.lambda_backup_policy.arn
}
output "lambda_function_name" {
  value = aws_lambda_function.backup_lambda.function_name
}
output "backup_schedule_name" {
  value = aws_cloudwatch_event_rule.backup_schedule.name
}