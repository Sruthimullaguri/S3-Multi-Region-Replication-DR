#!/bin/bash

PRIMARY_BUCKET=$1

for i in {1..20}
do
  echo "Test file $i" > file$i.txt
  aws s3 cp file$i.txt s3://$PRIMARY_BUCKET/critical/file$i.txt --tagging "replicate=true"
done