# AWS VPC + EC2 + Route53 Terraform Configuration

This Terraform project provisions a simple but complete AWS environment that includes a VPC, subnet, internet gateway, route table, security group, and a public EC2 instance.
It also integrates with Route53, creating the A records needed to route web traffic to the EC2 instance.

This configuration is ideal as a minimal infrastructure template or a starting point for deploying a web application.

## Resources

### Networking
- A new **VPC**
- A **public subnet**
- An **Internet gateway**
- A **route table** with a 0.0.0.0/0 default route
- A **security group** allowing:
    - HTTP (port 80)
    - HTTPS (port 443)
    - SSH (port 22)
- Automatic association between subnet and route table

### Compute
- A single **EC2 instance** running in the public subnet
- Public IP enabled for SSH access
- Customizable instance type and SSH key

### DNS
- Integrates with an existing **Route53 hosted zone**
- Requires you to provide your domain name
- Terraform creates DNS records

## Project Structure

```
.
├── provider.tf        # AWS provider + region
├── main.tf            # VPC, subnet, IGW, RT, SG, EC2, Route53
├── variables.tf       # Input variables
└── outputs.tf         # Outputs instance IP address
```

## Requirements Before You Begin

You **must** already have:
- A registered domain name
- A hosted zone for that domain in Route53

This project references your existing hosted zone using the domain name you supply. If you have not created a hosted zone yet, do so in AWS Route53 before running Terraform.

## Getting Started

### 1. Install Terraform

[https://www.terraform.io/downloads](https://www.terraform.io/downloads)


### 2. Configure AWS Credentials

Either via environment variables:

```bash
export AWS_ACCESS_KEY_ID="your_key"
export AWS_SECRET_ACCESS_KEY="your_secret"
export AWS_DEFAULT_REGION="us-east-1"
```

Or AWS CLI:

```bash
aws configure
```

## Required Variables

The following variables **must** be provided (either via `terraform.tfvars`, CLI arguments, or environment variables).

- `region` - (string) The region in which to create the resources
- `instance_type` - (string) The type of EC2 instance to create
- `domain_name` - (string) The domain name of the EC2 instance
- `ssh_key_name` - (string) The name of the SSH key
- `ssh_public_key` - (string) The content of the SSH public key file
- `tag_name` - (string) The name used to tag each resource

### Example `terraform.tfvars`

```h
region         = "us-east-1"
instance_type  = "t2.micro"
domain_name    = "example.com"
ssh_key_name   = "secret_key"
ssh_public_key = "ssh-rsa AAAB... your_key_here"
tag_name       = "web-application"
```

## Usage

### Initialize Terraform

```bash
terraform init
```

### Preview Changes

```bash
terraform plan
```

### Apply Configuration

```bash
terraform apply
```

You will be prompted to confirm.

Once deployed, Terraform will output the public IP address of the EC2 instance. You can connect to this instance using SSH (replace `public_ip_address` with the actual output value):

```bash
ssh -i your_private_key_file.pem ubuntu@public_ip_address
```

## Cleanup

To destroy all resources:

```bash
terraform destroy
```

## License

This project is open source and available under the [MIT License](LICENSE).
                                                         
## Author                                                 

Zack Young
