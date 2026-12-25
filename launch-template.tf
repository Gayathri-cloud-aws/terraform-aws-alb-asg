resource "aws_launch_template" "web" {
  name_prefix = "${local.name_prefix}-web-"

  image_id      = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  description = "Launch template for scalable Nginx application"

  update_default_version = true

  # IAM instance profile
  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  # Network configuration
  network_interfaces {
    associate_public_ip_address = true
    security_groups = [
      aws_security_group.web.id
    ]
    delete_on_termination = true
  }

  # Automated application deployment
  user_data = filebase64("${path.module}/scripts/userdata.sh")

  # Encrypted root EBS volume
  block_device_mappings {
    device_name = data.aws_ami.amazon_linux.root_device_name

    ebs {
      volume_size           = var.root_volume_size
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true
    }
  }

  # Secure instance metadata
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "disabled"
  }

  # Avoid surplus CPU credit charges
  credit_specification {
    cpu_credits = "unlimited"
  }

  # Basic EC2 monitoring
  monitoring {
    enabled = true
  }

  # EC2 instance tags
  tag_specifications {
    resource_type = "instance"

    tags = merge(local.common_tags, {
      Name = "${local.name_prefix}-web"
    })
  }

  # EBS volume tags
  tag_specifications {
    resource_type = "volume"

    tags = merge(local.common_tags, {
      Name = "${local.name_prefix}-web-volume"
    })
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-launch-template"
  })

  depends_on = [
    aws_iam_role_policy_attachment.ssm,
    aws_iam_role_policy_attachment.cloudwatch_agent
  ]
}