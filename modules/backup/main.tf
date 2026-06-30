resource "aws_iam_role" "lambda_backup_role" {
  name = "${var.project_name}-lambda-backup-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "lambda.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-lambda-backup-role"
    Environment = var.environment
    Owner       = var.owner
    CreatedBy   = "Terraform"
  }
}
resource "aws_iam_policy" "lambda_backup_policy" {
  name = "${var.project_name}-lambda-backup-policy"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "ec2:DescribeInstances",
          "ec2:DescribeVolumes",
          "ec2:CreateSnapshot",
          "ec2:CreateTags"
        ]

        Resource = "*"
      },
      {
        Effect = "Allow"

        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]

        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_backup_attach" {
  role       = aws_iam_role.lambda_backup_role.name
  policy_arn = aws_iam_policy.lambda_backup_policy.arn
}
resource "aws_lambda_function" "backup_lambda" {
  function_name = "${var.project_name}-backup"

  filename         = "${path.root}/lambda/backup_lambda.zip"
  source_code_hash = filebase64sha256("${path.root}/lambda/backup_lambda.zip")

  role    = aws_iam_role.lambda_backup_role.arn
  handler = "lambda_function.lambda_handler"
  runtime = "python3.12"

  timeout = 60

  environment {
    variables = {
      INSTANCE_ID = var.instance_id
    }
  }

  tags = {
    Name        = "${var.project_name}-backup"
    Environment = var.environment
    Owner       = var.owner
    CreatedBy   = "Terraform"
  }
}
resource "aws_cloudwatch_event_rule" "backup_schedule" {
  name                = "${var.project_name}-backup-schedule"
  description         = "Daily schedule to trigger Lambda backup"
  schedule_expression = "rate(1 day)"

 
}

resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.backup_schedule.name
  target_id = "TriggerBackupLambda"
  arn       = aws_lambda_function.backup_lambda.arn
}

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.backup_lambda.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.backup_schedule.arn
}