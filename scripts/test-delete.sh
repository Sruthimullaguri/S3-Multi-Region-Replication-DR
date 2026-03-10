#!/bin/bash

PRIMARY_BUCKET=$1

aws s3 rm s3://$PRIMARY_BUCKET/critical/file1.txt