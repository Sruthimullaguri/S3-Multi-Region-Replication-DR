#!/bin/bash

PRIMARY_BUCKET=$1

dd if=/dev/zero of=largefile.bin bs=1M count=500
aws s3 cp largefile.bin s3://$PRIMARY_BUCKET/critical/largefile.bin