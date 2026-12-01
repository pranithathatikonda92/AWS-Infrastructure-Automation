
output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the two public subnets"
  value       = module.networking.public_subnet_ids
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.compute.ec2_instance_id
}

output "elastic_ip" {
  description = "Elastic IP of the web server"
  value       = module.compute.public_ip
}

output "application_url" {
  description = "URL of the deployed Nginx application"
  value       = "http://${module.compute.public_ip}"
}

output "s3_bucket_name" {
  description = "Application S3 bucket name"
  value       = aws_s3_bucket.application.bucket
}

output "iam_role_name" {
  description = "IAM role attached to the EC2 instance"
  value       = module.compute.iam_role_name
}
