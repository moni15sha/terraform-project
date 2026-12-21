output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "Elastic IP of the web server"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "Landing page URL"
  value       = "http://${module.compute.elastic_ip}"
}

output "security_group_id" {
  description = "Web security group ID"
  value       = module.compute.security_group_id
}

output "s3_bucket_name" {
  description = "Application S3 bucket name"
  value       = aws_s3_bucket.app.bucket
}

output "iam_role_name" {
  description = "IAM role attached to EC2"
  value       = aws_iam_role.ec2.name
}
