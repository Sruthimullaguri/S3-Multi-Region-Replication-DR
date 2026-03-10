# Multi-Region S3 Replication with Failover

This project sets up active-passive S3 replication:

Primary Region: us-east-1  
Replica Region: eu-west-1  

Features:
- Versioning enabled
- Cross Region Replication (CRR)
- Delete marker replication
- Prefix-based replication (critical/)
- Replication lag testing (500MB file)
- RTO simulation testing

## Deploy

terraform init
terraform apply

## Test

./scripts/upload-files.sh <primary-bucket-name>
./scripts/test-delete.sh <primary-bucket-name>
./scripts/test-large-file.sh <primary-bucket-name>

## Success Criteria
- Replication within 15 minutes
- Delete markers replicate
- Objects accessible from replica during primary failure