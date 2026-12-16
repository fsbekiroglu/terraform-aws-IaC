# AWS Infrastructure with Terraform

## About the Project

I created this project to improve my Terraform and AWS skills. My main goal was to learn how to create reusable Terraform modules and manage different environments independently.

In this project, I created two environments (DEV and PROD) using the same Terraform modules.

Both environments have their own network infrastructure, security group, and EC2 instance running an Nginx web server.

## Technologies Used

- Terraform
- AWS
- Amazon EC2
- Amazon VPC
- Amazon S3
- AWS IAM
- Amazon Linux 2023
- Nginx
- Bash
- Git

## Project Structure

```text
.
├── environments/
│   ├── dev/
│   └── prod/
├── modules/
│   ├── network/
│   ├── security/
│   └── compute/
│       └── scripts/
├── .gitignore
└── README.md
```

## Terraform Modules

### Network Module

This module creates the network infrastructure.

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Route Table Association

### Security Module

This module manages the security group and network access rules.

- HTTP access is allowed on port 80.
- SSH access is not allowed.
- All outbound IPv4 traffic is allowed.

### Compute Module

This module creates and configures an EC2 instance.

- Amazon Linux 2023
- t3.micro instance type
- Encrypted gp3 EBS volume
- IMDSv2 enabled and required
- Automatic Nginx installation using a Bash script and user data

## Environments

Both environments use the same modules but have different configurations and state files.

| Configuration | DEV | PROD |
|---|---|---|
| Region | eu-north-1 | eu-north-1 |
| VPC CIDR | 10.10.0.0/16 | 10.20.0.0/16 |
| Subnet CIDR | 10.10.1.0/24 | 10.20.1.0/24 |
| Instance Type | t3.micro | t3.micro |

The PROD environment is a simulation created for learning purposes.

## Remote State Management

I used Amazon S3 as a remote backend to store Terraform state files.

Each environment has its own state file. I also enabled state locking to prevent concurrent operations on the same state.

The original backend configuration is not included in this repository. Example backend files are provided instead.

## How to Run

Before running the project:

- Install Terraform and AWS CLI.
- Configure your AWS credentials.
- Create an S3 bucket for remote state.
- Copy the example backend configuration to backend.tf and update the bucket information.
- Update the AWS profile in the provider and backend configurations if necessary.

Navigate to the environment directory:

```bash
cd environments/dev
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Create the infrastructure:

```bash
terraform apply
```

You can follow the same steps for the PROD environment.

## Validation

I successfully deployed and tested both environments.

- Verified network and security group configurations.
- Checked EC2 instance configurations.
- Tested HTTP and SSH port access.
- Verified that Nginx was installed automatically.
- Received HTTP 200 responses from both web servers.
- Verified that both environments had separate resources and state files.
- Confirmed that Terraform reported no changes after deployment.

## What I Learned

During this project, I learned how to:

- Create reusable Terraform modules.
- Use variables, outputs, and data sources.
- Manage dependencies between modules.
- Provision AWS infrastructure using Terraform.
- Manage multiple environments.
- Configure remote state and state locking.
- Automatically configure EC2 instances using user data.
- Inspect infrastructure using Terraform CLI.
- Troubleshoot Terraform configuration errors.

## Cleanup

To avoid unnecessary AWS costs, the infrastructure can be removed by running the following command separately in each environment:

```bash
terraform destroy
```

## Author

Fatih Bekiroğlu

This project was created as part of my Cloud and DevOps learning journey.