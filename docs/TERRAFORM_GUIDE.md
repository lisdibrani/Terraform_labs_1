# Terraform Guide

## Overview

This guide covers how to work with the Terraform Infrastructure as Code setup.

## Prerequisites

1. **Terraform Installation**
   ```bash
   # Download from https://www.terraform.io/downloads.html
   terraform --version  # Verify installation
   ```

2. **AWS CLI Configuration**
   ```bash
   aws configure
   # Enter your AWS credentials when prompted
   ```

3. **Git**
   ```bash
   git --version
   ```

## Getting Started

### 1. Initialize Terraform

```bash
cd terraform/environments/dev
terraform init
```

This downloads required providers and sets up the working directory.

### 2. Validate Configuration

```bash
terraform validate
```

Checks syntax and consistency of configuration files.

### 3. Plan Deployment

```bash
terraform plan -out=tfplan
```

Shows what changes will be made.

### 4. Apply Configuration

```bash
terraform apply tfplan
```

Deploys the infrastructure.

### 5. Destroy Resources

```bash
terraform destroy
```

Removes all created resources.

## Directory Structure

- **modules/**: Reusable infrastructure components
  - vpc/: VPC and networking configuration
  - ec2/: EC2 instance configuration

- **environments/**: Environment-specific configurations
  - dev/: Development settings
  - prod/: Production settings

## Common Commands

```bash
# Format code
terraform fmt -recursive

# List resources
terraform state list

# Show resource details
terraform state show aws_instance.main

# Output values
terraform output

# Refresh state
terraform refresh
```

## State Management

By default, state is stored locally. For production:

1. Create S3 bucket for state
2. Uncomment backend configuration in `main.tf`
3. Run `terraform init` to migrate state

## Troubleshooting

### Provider Issues
```bash
terraform providers
terraform providers lock -platform=windows_amd64
```

### State Corruption
```bash
terraform state list
terraform state show [resource]
```

### AWS Credentials
```bash
aws sts get-caller-identity  # Verify AWS credentials
```

## Best Practices

1. Always run `terraform plan` before applying
2. Use `.tfvars` files for variables (add to .gitignore)
3. Keep state files secure
4. Use modules for reusability
5. Document custom resources
6. Use remote state for teams

## Variables

Create `terraform.tfvars` in environment directories:

```hcl
aws_region = "us-east-1"
instance_type = "t2.micro"
```

## Outputs

Access outputs with:

```bash
terraform output
terraform output instance_public_ip
```

## Resources

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Language](https://www.terraform.io/language)
- [AWS Architecture Best Practices](https://docs.aws.amazon.com/whitepapers/)
