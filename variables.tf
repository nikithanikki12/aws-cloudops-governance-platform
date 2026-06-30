variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "aws-cloudops-governance"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Resource owner"
  type        = string
  default     = "student-cloudops-intern"
}
variable "my_ip" {
  description = "75.4.55.221/32"
  type        = string
}
variable "email" {
  description = "Email address for SNS notifications"
  type        = string
}
