resource "aws_cloudwatch_dashboard" "cloudops_dashboard" {
  dashboard_name = "${var.project_name}-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          title  = "EC2 CPU Utilization"
          region = var.aws_region
          period = 300
          stat   = "Average"

          metrics = [
            ["AWS/EC2", "CPUUtilization", "InstanceId", var.instance_id]
          ]
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6

        properties = {
          title  = "EC2 Network In / Out"
          region = var.aws_region
          period = 300
          stat   = "Average"

          metrics = [
            ["AWS/EC2", "NetworkIn", "InstanceId", var.instance_id],
            ["AWS/EC2", "NetworkOut", "InstanceId", var.instance_id]
          ]
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 12
        height = 6

        properties = {
          title  = "EC2 Disk Read / Write Operations"
          region = var.aws_region
          period = 300
          stat   = "Sum"

          metrics = [
            ["AWS/EC2", "DiskReadOps", "InstanceId", var.instance_id],
            ["AWS/EC2", "DiskWriteOps", "InstanceId", var.instance_id]
          ]
        }
      },
      {
        type   = "alarm"
        x      = 12
        y      = 6
        width  = 12
        height = 6

        properties = {
          title  = "CloudWatch Alarm Status"
          alarms = [
            "arn:aws:cloudwatch:${var.aws_region}:${data.aws_caller_identity.current.account_id}:alarm:${var.cloudwatch_alarm_name}"
          ]
        }
      }
    ]
  })
}

data "aws_caller_identity" "current" {}