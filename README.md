🌍 Multi-Region S3 Replication with Failover (Active–Passive DR)
📌 Project Overview

This project demonstrates an Active–Passive Disaster Recovery (DR) architecture using Amazon S3 Cross-Region Replication (CRR), provisioned entirely with Terraform.

Primary Region: us-east-1
Replica Region: us-west-1

The goal was to ensure critical data is automatically replicated to a secondary region and can be accessed during a simulated primary region failure.

🏗 Architecture Components

S3 Primary Bucket (us-east-1)

S3 Replica Bucket (us-west-1)

Versioning enabled on both buckets

Cross-Region Replication (CRR)

Prefix-based replication for critical/ objects

Delete marker replication enabled

IAM role for replication permissions

Disaster recovery validation and RTO measurement

This setup simulates a production-ready DR design.

⚙️ Infrastructure Provisioning (Terraform)

All infrastructure was created using Terraform.

Resources Created

Primary S3 bucket

Replica S3 bucket

S3 bucket versioning

IAM replication role and policy

Replication configuration with prefix filter

Delete marker replication rule

Deployment steps:

terraform init
terraform apply
🔁 Replication Configuration

Replication Rule:

Source: Primary bucket (us-east-1)

Destination: Replica bucket (us-west-1)

Prefix filter: critical/

Delete Marker Replication: Enabled

Storage Class: STANDARD

Replication status was verified using:

aws s3api head-object \
--bucket sruthi-primary-866934333672 \
--key critical/file1.txt

Output confirmed:

"ReplicationStatus": "COMPLETED"
🧪 Validation Performed
✅ Object Replication

Uploaded files to primary bucket under critical/ prefix and verified automatic replication to replica bucket.

✅ Delete Marker Replication

Deleted an object in primary bucket and confirmed delete marker replication to replica bucket.

✅ Version Handling

Deleted and re-uploaded an object to validate versioned replication behavior.

✅ Cross-Region Access

Successfully accessed objects directly from replica bucket to simulate primary region failure.

🔄 Disaster Recovery Testing

A simulated primary region outage was performed to validate recovery capability.

📏 RTO Calculation

Recovery Time Objective (RTO) was measured using system timestamps before and after replica access.

Commands executed:

date
aws s3 cp s3://sruthi-replica-866934333672/critical/file1.txt .
date
🕒 Observed Timestamps

Failure Simulation Time:
Tue Mar 10 13:29:59 EDT 2026

Recovery Access Time:
Tue Mar 10 13:30:09 EDT 2026

✅ RTO Result

RTO = Recovery Time − Failure Time
RTO = 13:30:09 − 13:29:59
RTO = 10 seconds

This demonstrates near-instant recovery capability. Since replication had already completed, the replica bucket was immediately accessible during simulated primary failure.

⏱ Replication Performance (RPO Insight)

Large object replication (500MB test file) was performed to evaluate replication lag. Replication completed within AWS SLA limits (under 15 minutes).

This indicates a low Recovery Point Objective (RPO), dependent on replication delay.

🎯 Success Criteria Achieved

✔ Replication completed within 15 minutes
✔ Delete markers replicated correctly
✔ Objects accessible from replica during simulated failure
✔ Versioning enabled and validated
✔ Prefix-based replication verified

📚 Key Learnings

Difference between High Availability and Disaster Recovery

Importance of versioning for S3 replication

How delete markers behave in versioned buckets

IAM permissions required for Cross-Region Replication

How region restrictions affect infrastructure provisioning

Practical measurement of RTO and understanding of RPO

🧹 Cleanup

To destroy infrastructure:

terraform destroy

Note: Since versioning is enabled, all object versions must be deleted before bucket deletion.

This project demonstrates a real-world Disaster Recovery implementation using Infrastructure as Code and cross-region data protection principles.