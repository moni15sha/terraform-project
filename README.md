# Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions

## Workflow
GitHub -> GitHub Actions -> Format -> Init -> Validate -> Plan -> Plan Artifact -> Approval -> Apply -> AWS Infrastructure -> Outputs -> Validation

## Resources Provisioned
- VPC (10.0.0.0/16)
- Two Public Subnets (10.0.1.0/24, 10.0.2.0/24) in 2 Availability Zones
- Internet Gateway
- Route Table and Associations
- Security Group (HTTP port 80 only)
- EC2 Instance (Amazon Linux 2023 + Nginx via User Data)
- Elastic IP
- S3 Bucket (Versioning, AES256 Encryption, Block Public Access)
- IAM Role and Instance Profile (least privilege - app bucket only)

## Project Structure
    .github/workflows/terraform.yml   - CI/CD pipeline
    modules/networking/               - VPC, Subnets, IGW, Route Table
    modules/compute/                  - Security Group, EC2, Elastic IP, User Data
    backend.tf                        - S3 remote state + state locking
    providers.tf                      - AWS provider
    main.tf                           - Modules + S3 bucket + IAM
    variables.tf / terraform.tfvars   - Configurable values
    outputs.tf                        - Deployment outputs
    .gitignore                        - Excludes state and plan files

## Remote State & Locking
- State stored in S3 bucket: project03-tfstate-monisha2026 (versioned, encrypted, private)
- State locking: Terraform S3 native lockfile (use_lockfile = true)
- State files are never committed (see .gitignore)

## Variables
aws_region, environment, vpc_cidr, public_subnet_cidrs, instance_type, ami_id

## Outputs
vpc_id, ec2_instance_id, elastic_ip, application_url, s3_bucket_name, security_group_id, iam_role_name

## Security
- No hardcoded AWS credentials (GitHub encrypted secrets)
- EC2 IAM role limited to the application S3 bucket only
- Security Group allows only HTTP (port 80)
- IMDSv2 enforced and encrypted root volume
- Protected remote state

## CI/CD Pipeline (on push to main)
1. Checkout
2. Terraform Format
3. Terraform Init
4. Terraform Validate
5. Terraform Plan
6. Upload Plan as Artifact
7. Manual Approval (production environment)
8. Terraform Apply
9. Terraform Outputs
10. Infrastructure Validation

## Application URL
http://13.207.218.209

## Commands
    terraform init
    terraform validate
    terraform plan -out=tfplan
    terraform apply tfplan
    terraform output
    terraform destroy
