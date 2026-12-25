variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "aws_profile" {
  description = "AWS CLI authentication profile"
  type        = string
  default     = "devops-lab"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "gayathri-devops-alb-asg"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "root_volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 8
}

variable "asg_min_size" {
  description = "Minimum ASG capacity"
  type        = number
  default     = 2
}

variable "asg_desired_capacity" {
  description = "Desired ASG capacity"
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Maximum ASG capacity"
  type        = number
  default     = 3
}

variable "cpu_target_value" {
  description = "Target average CPU utilization"
  type        = number
  default     = 50
}