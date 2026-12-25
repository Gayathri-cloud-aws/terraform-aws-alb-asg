# VPC ID

output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.main.id
}

# Public Subnets

output "public_subnet_ids" {
  description = "Public subnet IDs across Availability Zones"
  value       = aws_subnet.public[*].id
}

# Application Load Balancer DNS

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.web.dns_name
}

# Application URL

output "application_url" {
  description = "URL to access the deployed application"
  value       = "http://${aws_lb.web.dns_name}"
}

# Target Group ARN

output "target_group_arn" {
  description = "ARN of the ALB target group"
  value       = aws_lb_target_group.web.arn
}

# Auto Scaling Group

output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.web.name
}

# Launch Template

output "launch_template_id" {
  description = "ID of the EC2 launch template"
  value       = aws_launch_template.web.id
}

output "launch_template_version" {
  description = "Latest launch template version"
  value       = aws_launch_template.web.latest_version
}

# Load Balancer ARN

output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = aws_lb.web.arn
}