import boto3
import os
from datetime import datetime

ec2 = boto3.client("ec2")

INSTANCE_ID = os.environ["INSTANCE_ID"]

def lambda_handler(event, context):

    reservations = ec2.describe_instances(
        InstanceIds=[INSTANCE_ID]
    )["Reservations"]

    for reservation in reservations:
        for instance in reservation["Instances"]:

            for volume in instance["BlockDeviceMappings"]:

                volume_id = volume["Ebs"]["VolumeId"]

                snapshot = ec2.create_snapshot(
                    VolumeId=volume_id,
                    Description=f"Automatic backup {datetime.utcnow()}"
                )

                ec2.create_tags(
                    Resources=[snapshot["SnapshotId"]],
                    Tags=[
                        {
                            "Key": "CreatedBy",
                            "Value": "Terraform Lambda"
                        },
                        {
                            "Key": "Project",
                            "Value": "AWS CloudOps Governance"
                        }
                    ]
                )

                print(f"Snapshot created: {snapshot['SnapshotId']}")

    return {
        "statusCode": 200,
        "body": "Snapshot created successfully"
    }