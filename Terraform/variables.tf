variable "primary_region" {
  default = "us-east-1"
}

variable "replica_region" {
  default = "us-west-1"
}

variable "primary_bucket_name" {
  description = "Primary S3 bucket name"
}

variable "replica_bucket_name" {
  description = "Replica S3 bucket name"
}