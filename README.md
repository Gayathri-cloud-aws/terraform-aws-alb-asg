# Highly Available AWS Infrastructure Using Terraform, ALB and Auto Scaling

## Project Overview

This project demonstrates the implementation of a highly available, scalable and monitored AWS infrastructure using Terraform as Infrastructure as Code (IaC).

The infrastructure distributes application traffic across multiple Availability Zones using an Application Load Balancer (ALB) and an Auto Scaling Group (ASG), with automated Nginx deployment, security group isolation and Amazon CloudWatch monitoring.

The project follows production-oriented infrastructure design principles, including automation, scalability, availability, security, observability and cost management.

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Implement a highly available multi-AZ architecture.
- Distribute application traffic using an Application Load Balancer.
- Configure dynamic scaling using CPU-based target tracking policies.
- Automate application deployment using EC2 user data.
- Implement infrastructure monitoring using Amazon CloudWatch.
- Troubleshoot infrastructure deployment and performance issues.
- Maintain infrastructure code using Git and GitHub.

## Architecture

```mermaid
flowchart TD
    U[End Users] --> ALB[Application Load Balancer]
    ALB --> TG[Target Group]

    subgraph VPC[AWS VPC - Mumbai Region]
        subgraph ASG[Auto Scaling Group - Min 2 / Max 4]
            subgraph AZ1[Availability Zone 1]
                EC1[EC2 - Nginx]
            end
            subgraph AZ2[Availability Zone 2]
                EC2[EC2 - Nginx]
            end
        end
    end

    TG --> EC1
    TG --> EC2
    LT[EC2 Launch Template] --> ASG
    EC1 --> CW[Amazon CloudWatch]
    EC2 --> CW
    ALB --> CW
    CW --> SP[Target Tracking Scaling Policy]
    SP --> ASG
    SSM[AWS Systems Manager] --> EC1
    SSM --> EC2
    TF[Terraform IaC] -.-> VPC
    TF -.-> ALB
    TF -.-> LT
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| Amazon EC2 | Application compute infrastructure |
| Amazon VPC | Network isolation |
| Application Load Balancer | Traffic distribution |
| Auto Scaling Group | Elastic compute capacity |
| EC2 Launch Template | Standardized instance provisioning |
| Amazon CloudWatch | Monitoring and alarms |
| AWS IAM | Identity and access management |
| AWS Systems Manager | Secure instance administration |
| Nginx | Web server |
| Bash | Automated application deployment |
| Git | Version control |
| GitHub | Source code management |
| AWS CLI | Infrastructure verification |

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| AWS Region | ap-south-1 (Mumbai) |
| Availability Zones | ap-south-1a and ap-south-1b |
| Environment | Development |
| Operating System | Amazon Linux |
| Instance Type | t3.micro |
| Minimum Capacity | 2 |
| Desired Capacity | 2 |
| Maximum Capacity | 4 |
| Scaling Policy | CPU-based target tracking |
| Target CPU Utilization | 50% |
| Instance Warm-up | 300 seconds |
| Detailed Monitoring | Enabled |
| CPU Credit Mode | Unlimited |
| Load Balancer Type | Application Load Balancer |
| Listener | HTTP Port 80 |
| Application | Nginx |

## Repository Structure

```text
terraform-aws-alb-asg/
│
├── scripts/
├── .gitignore
├── .terraform.lock.hcl
├── README.md
├── alb.tf
├── asg.tf
├── data.tf
├── iam.tf
├── launch-template.tf
├── locals.tf
├── monitoring.tf
├── network.tf
├── outputs.tf
├── providers.tf
├── security.tf
└── variables.tf
```

## Key Features

### 1. Infrastructure as Code

- Automated AWS resource provisioning using Terraform.
- Organized infrastructure configurations into separate logical files.
- Implemented reusable variables, local values and outputs.
- Managed infrastructure lifecycle using Terraform plans and state.

### 2. Highly Available Network Architecture

- Implemented a custom Amazon VPC.
- Configured subnets across two Availability Zones.
- Configured Internet Gateway and route tables.
- Distributed application instances across multiple Availability Zones.

### 3. Application Load Balancer

- Configured an internet-facing Application Load Balancer.
- Implemented HTTP listener and target group configuration.
- Configured automated application health checks.
- Verified traffic distribution across multiple EC2 instances.

### 4. Auto Scaling Group

- Configured minimum, desired and maximum instance capacity.
- Implemented CPU-based target tracking scaling policies.
- Configured instance warm-up settings.
- Integrated Auto Scaling with the ALB target group.
- Performed instance refresh to deploy updated launch template configurations.

### 5. Automated Application Deployment

- Automated Nginx installation using EC2 user data.
- Configured automatic web server startup.
- Deployed a customized application landing page.
- Displayed EC2 instance ID and Availability Zone information for load balancing verification.

### 6. Security and Access Management

- Implemented separate security groups for ALB and EC2 instances.
- Restricted application HTTP access to traffic originating from the ALB security group.
- Configured IAM roles and instance profiles.
- Used AWS Systems Manager Session Manager for instance administration without requiring inbound SSH access.

### 7. Monitoring and Observability

Implemented CloudWatch monitoring for infrastructure availability and application performance.

| Alarm | Condition |
|---|---|
| High Response Time | Target response time above 2 seconds |
| Low Healthy Targets | Healthy target count below 2 |
| Unhealthy Targets | Unhealthy target count greater than or equal to 1 |
| Target HTTP 5XX Errors | Target error count greater than or equal to 5 |
| Target Tracking High CPU | Managed scale-out alarm |
| Target Tracking Low CPU | Managed scale-in alarm |

Enabled EC2 detailed monitoring to improve CPU metric granularity from five minutes to one minute.

## Troubleshooting and Incident Analysis

### Incident 1: Auto Scaling Group Deployment Failure

**Issue:** Auto Scaling Group deployment encountered an access-denied error while attempting to assume the AWS Auto Scaling service-linked role.

**Investigation:**

- Reviewed Terraform deployment errors.
- Verified the Auto Scaling service-linked role.
- Validated IAM trust relationships.
- Reviewed attached IAM permissions.

**Resolution:** Reapplied the infrastructure using a reviewed Terraform recovery plan and successfully provisioned the Auto Scaling Group.

### Incident 2: Unhealthy ALB Targets

**Issue:** EC2 instances initially appeared unhealthy in the ALB target group.

**Investigation:**

- Connected to EC2 using AWS Systems Manager.
- Reviewed cloud-init execution logs.
- Verified Nginx installation and service status.
- Validated application listening ports.
- Tested local HTTP connectivity.

**Outcome:** Both EC2 instances subsequently registered as healthy targets and successfully served application traffic.

### Incident 3: CPU-Based Auto Scaling Investigation

**Issue:** CPU load testing did not trigger the expected automatic scale-out.

**Investigation:**

- Reviewed CloudWatch CPU utilization metrics.
- Investigated target tracking alarm thresholds.
- Verified Auto Scaling Group metric dimensions.
- Identified basic monitoring and low CPU credit balances as potential contributing factors.
- Reviewed T3 Standard and Unlimited CPU credit modes.

**Corrective Actions:**

- Enabled detailed EC2 monitoring through Terraform.
- Updated the EC2 launch template.
- Performed an Auto Scaling instance refresh.
- Configured Unlimited CPU credit mode.
- Reviewed CloudWatch alarm behavior.

**Outcome:** One-minute CPU monitoring was verified. The observed ASG average CPU utilization reached approximately 37.8%, below the configured 50% target. Automatic scale-out and scale-in were not successfully validated during the lab.

## Prerequisites

- AWS account with appropriate IAM permissions.
- Terraform installed.
- AWS CLI installed and authenticated.
- Git installed.
- Visual Studio Code or another code editor.

## Deployment Instructions

### Clone the Repository

```bash
git clone https://github.com/Gayathri-cloud-aws/terraform-aws-alb-asg.git
cd terraform-aws-alb-asg
```

### Configure AWS Authentication

Authenticate using an authorized AWS CLI profile or another supported AWS credential mechanism.

Do not hardcode AWS credentials in Terraform configuration files.

### Initialize Terraform

```bash
terraform init
```

### Format and Validate

```bash
terraform fmt -recursive
terraform validate
```

### Review the Infrastructure Plan

Configure any required input variables locally before generating the plan.

```bash
terraform plan -out=deploy.tfplan
```

### Deploy