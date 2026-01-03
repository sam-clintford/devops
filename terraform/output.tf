output "ec2_instance_id" {
  description = "EC2 Instance ID"
  value       = aws_instance.lab_ec2.id
}

output "s3_bucket_name" {
  description = "S3 Bucket Name"
  value       = aws_s3_bucket.lab_bucket.bucket
}

output "iam_user_name" {
  description = "IAM User Name"
  value       = aws_iam_user.devops_user.name
}
