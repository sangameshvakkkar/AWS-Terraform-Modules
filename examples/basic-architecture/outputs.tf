output "project_name" {
  description = "The name of the project"
  value       = var.project_name
}

output "aws_region" {
  description = "The AWS region where resources are deployed"
  value       = var.aws_region
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.networking.vpc_id
}

output "instance_public_ip" {
  description = "The public IP of the EC2 instance"
  value       = module.compute.instance_public_ip
}

output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = module.compute.instance_id
}
