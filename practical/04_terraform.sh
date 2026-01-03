#!/bin/bash

set -e

############################################
# TERRAFORM PRACTICAL SCRIPT
# Creates standard exam Terraform files
# Region: ap-south-1
# Instance type: t3.micro
############################################

echo "===== Terraform Practical Started ====="

############################################
# 1. Verify Terraform
############################################

terraform -version # verification

############################################
# 2. Create Working Directory
############################################

WORKDIR=~/terraform_exam
mkdir -p "$WORKDIR"
cd "$WORKDIR"

pwd # verification

############################################
# 3. config.tf
# - Terraform settings
# - AWS provider
############################################

cat <<EOF > config.tf
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# EDIT HERE if examiner asks for different region
provider "aws" {
  region = var.aws_region
}
EOF

############################################
# 4. variable.tf
# - All input variables
############################################

cat <<EOF > variable.tf
# EDIT HERE if region needs to change
variable "aws_region" {
  default = "ap-south-1"
}

# EDIT HERE if instance type changes
variable "instance_type" {
  default = "t3.micro"
}

# EDIT HERE if instance name changes
variable "instance_name" {
  default = "terraform-exam-instance"
}

# EDIT HERE to make bucket name UNIQUE
variable "bucket_name" {
  default = "terraform-exam-bucket-12345"
}
EOF

############################################
# 5. instance1.tf
# - EC2 instance resource
############################################

cat <<EOF > instance1.tf
resource "aws_instance" "exam_instance" {

  # EDIT HERE if AMI is different
  # This AMI is valid for ap-south-1 (Amazon Linux)
  ami           = "ami-0c02fb55956c7d316"

  instance_type = var.instance_type

  tags = {
    Name = var.instance_name
  }
}
EOF

############################################
# 6. bucket1.tf
# - S3 bucket resource
############################################

cat <<EOF > bucket1.tf
resource "aws_s3_bucket" "exam_bucket" {

  # EDIT HERE - bucket name MUST be globally unique
  bucket = var.bucket_name

  tags = {
    Name = "terraform-exam-bucket"
  }
}
EOF

############################################
# 7. output.tf
# - Outputs after apply
############################################

cat <<EOF > output.tf
output "ec2_instance_id" {
  value = aws_instance.exam_instance.id
}

output "ec2_public_ip" {
  value = aws_instance.exam_instance.public_ip
}

output "s3_bucket_name" {
  value = aws_s3_bucket.exam_bucket.bucket
}
EOF

############################################
# 8. Terraform Init
############################################

terraform init # verification

############################################
# 9. Terraform Validate
############################################

terraform validate # verification

############################################
# 10. Terraform Plan
############################################

terraform plan

############################################
# NOTE:
# Run terraform apply MANUALLY in exam
############################################

echo "Terraform Practical Successfully Finished."
