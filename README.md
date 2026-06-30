# AWS CloudOps Governance & Monitoring Platform

## Overview

The AWS CloudOps Governance & Monitoring Platform is a production-inspired Infrastructure as Code (IaC) project built using Terraform and AWS services.

The project automates the provisioning of AWS infrastructure while implementing monitoring, governance, auditing, automated backups, and operational visibility. It demonstrates how CloudOps engineers deploy and manage production environments using Terraform instead of manual AWS Console configurations.

---

## Project Objectives

- Provision AWS infrastructure using Terraform
- Monitor EC2 resources using Amazon CloudWatch
- Generate alerts using Amazon SNS
- Enable auditing with AWS CloudTrail
- Automate EBS backups using AWS Lambda
- Schedule backups using Amazon EventBridge
- Follow Infrastructure as Code (IaC) best practices
- Build reusable Terraform modules

---

## AWS Services Used

- Amazon EC2
- Amazon VPC
- Amazon CloudWatch
- Amazon SNS
- AWS Lambda
- Amazon EventBridge
- AWS CloudTrail
- Amazon S3
- AWS IAM
- Amazon EBS
- Terraform

---

## Architecture

```
                   Internet
                       │
                       ▼
                  Amazon VPC
                       │
                EC2 Instance
                       │
        ┌──────────────┴──────────────┐
        ▼                             ▼
 CloudWatch                    CloudTrail
        │                             │
        ▼                             ▼
   SNS Alerts                  S3 Log Bucket

 EventBridge
        │
        ▼
 AWS Lambda
        │
        ▼
 Automated EBS Snapshots
```

---

## Features

✔ Automated Infrastructure Deployment

✔ Custom VPC Networking

✔ EC2 Instance Provisioning

✔ CloudWatch Dashboard

✔ CPU Monitoring

✔ CloudWatch Alarm

✔ SNS Email Notifications

✔ CloudTrail Logging

✔ IAM Roles and Policies

✔ Lambda Automated Backup

✔ Scheduled EventBridge Rule

✔ Automated EBS Snapshots

✔ Modular Terraform Code

---

## Folder Structure

```
aws-cloudops-governance-platform/

├── lambda/
│   └── lambda_function.py
│
├── modules/
│   ├── networking/
│   ├── compute/
│   ├── monitoring/
│   ├── compliance/
│   ├── backup/
│   ├── dashboard/
│   └── eventbridge/
│
├── providers.tf
├── variables.tf
├── outputs.tf
├── main.tf
├── terraform.tfvars.example
└── README.md
```

---

## Deployment

Clone the repository

```bash
git clone https://github.com/<your-username>/aws-cloudops-governance-platform.git
```

Initialize Terraform

```bash
terraform init
```

Review the execution plan

```bash
terraform plan
```

Deploy the infrastructure

```bash
terraform apply
```

Destroy resources

```bash
terraform destroy
```

---

## Monitoring

The CloudWatch Dashboard provides:

- EC2 CPU Utilization
- Network In
- Network Out
- Disk Read Operations
- Disk Write Operations
- CloudWatch Alarm Status

---

## Automated Backup Workflow

EventBridge Schedule

↓

AWS Lambda Function

↓

Create EBS Snapshot

↓

Snapshot stored in AWS

---

## CloudTrail Auditing

CloudTrail records:

- API Calls
- Console Login Events
- Resource Changes
- IAM Activity

Logs are securely stored in an Amazon S3 bucket.

---

## Skills Demonstrated

- AWS Cloud Operations
- Infrastructure as Code (Terraform)
- Cloud Monitoring
- Cloud Governance
- Infrastructure Automation
- Cloud Security
- IAM
- Serverless Computing
- Backup & Disaster Recovery
- Event-Driven Architecture
- Git & GitHub

---

## Future Enhancements

- AWS Config
- GuardDuty
- AWS Config Rules
- AWS Systems Manager
- Auto Scaling
- Application Load Balancer
- CloudWatch Log Insights
- Cost Monitoring Dashboard

---
