### hcp-vault-hub-to-aws-multispokes
- PROJECT DESCRIPTION
    - Terraform + Packer project to deploy an HCP Vault hub (HVN) integrated with multiple AWS accounts and regions. The project builds a custom AMI with Packer (stored in an AWS account via HCP), creates an HCP Vault cluster, provisions multi-account/region AWS resources (VPCs, EC2, Session Manager), and wires up VPC peering between AWS VPCs and the HCP HVN VPN. All networks are configured without public internet access.

### Table of Contents
- Repository layout
- What this project does (high level)
- Architecture diagram (logical)
- Prerequisites
- File / Module descriptions
- How to run (recommended order)
- Pushing to GitLab
- Environment variables & secrets
- Verification steps
- Outputs Results

### Repository Layout (Working Files Structure)
```bash
├── backend-aws-vpc.tf
├── backend-ec2-instances.tf
├── backend-session-manager.tf
├── data.tf
├── frontend-aws-vpc.tf
├── frontend-ec2-instances.tf
├── frontend-session-manager.tf
├── frontend_to_backend_vpc_peering.tf
├── hcp_hvn.tf
├── hcp-packer-ami
│   ├── aws_linux_image.pkr.hcl
│   ├── outputs.tf
│   ├── packer-bucket.tf
│   ├── provider.tf
│   ├── terraform.tfvars
│   ├── variables.pkr.hcl
│   ├── variables.pkrvars.hcl
│   └── variables.tf
├── hcp_peering_frontend.bak
├── hcp_peering.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars
├── variables.tf
└── version.tf
```
-Note: Please keep any terraform.tfstate files out of git. They appear in this local tree; add them to .gitignore before pushing.

### What this project does (high level)
1. Builds a custom Amazon AMI using Packer (hcp-packer-ami/) and stores the artifact using to the target AWS account. The Packer build is invoked/configured to run using HCP (HashiCorp Cloud Platform) where applicable.
2. Deploys an HCP Vault cluster (HVN) and associated HVN networking ```(hcp_hvn.tf)```.
3. Creates two separate AWS environments (named backend and frontend) possibly in different AWS accounts and/or regions. Each environment contains private VPCs, private EC2 instances, and Session Manager configuration.
4. Configures VPC Peering:
    - Between ```backend ```VPC and ```frontend``` VPC (cross-account/cross-region support included).
    - Between each AWS VPC and the HCP HVN via HCP VPN/peering (so that Vault and other HCP services can be reached privately).
5. Ensures no public access: NAT/IGW/Internet-facing resources are intentionally avoided — all resources use private subnets and private routing.

### Architecture diagram (logical)
```bash
[HCP HVN / Vault Cluster]
| ^
| |
(private) | (HCP VPN peering)
| |
[AWS Account A - Backend VPC] <-----> [AWS Account B - Frontend VPC]
\ /
\-- (VPC Peering) ----------/
All subnets are private. EC2 instances use SSM Session Manager for management.
```
![alt text](hcp-vault-to-aws-multiregion-peering.png)

### Prerequisites
- Terraform (recommended >=1.5)
- Packer compatible with HCP workflows and the amazon-ebs builder
- AWS accounts for ``ami```, ```backend`` and ```frontend``` and IAM credentials with privileges to create VPCs, route tables, peering, EC2, etc.. (for AMI storage via Packer), and IAM roles where required.
- Local AWS CLI configured with named profiles (e.g. ```backend```, ```frontend``` and ```ami```)
- Git and GitLab project/repo access

### File / Module descriptions
- ```hcp-packer-ami/``` — Packer + Terraform code to produce an Amazon custom AMI and store artifacts in HCP. Contains Packer template (```aws_linux_image.pkr.hcl```), variables and provider configuration for the AMI build flow.
- ```hcp_hvn.tf``` — Terraform code to create an HCP Vault cluster (HVN) and networking in HCP.
- ```hcp_peering.tf``` — Resources to configure peering/connection between HCP HVN VPN and the AWS VPCs.
- ```backend-*.tf``` and ```frontend-*.tf``` — VPC, EC2, Session Manager and route table definitions for the backend and frontend AWS accounts.
- ```frontend_to_backend_vpc_peering.tf``` — Terraform resource(s) to set up VPC peering between the two AWS accounts/regions.
- ```provider.tf```, ```variables.tf```, ```terraform.tfvars```, ```outputs.tf```, ```version.tf``` — project-level Terraform configuration, provider aliases, variable definitions and output wiring.

### How to run (recommended order)
```bash
Important: This repo contains resources that cross accounts and providers. Run steps in the recommended order and validate provider credentials for each account. Before create AWS AMIs using by pakcer must enable HCP --> Pakcer --> Bucket via HCP Web console.
```
1. Add ```.gitignore``` — ensure ```terraform.tfstate```, ```*.tfstate.backup```, ```*.tfvars``` with secrets are ignored.
2. Packer -- Build AMI
    -  ```cd hcp-packer-ami```
    - Review Review ```variables.pkrvars.hcl``` and ```terraform.tfvars``` for correct target account, bucket, region, and HCP-related values.
    - Run ```packer init .``` (if using Packer HCL modules)
    - Run ```packer build -var-file=variables.pkrvars.hcl aws_linux_image.pkr.hcl```
- Create AWS AMI using by packer
```bash
cd hcp-packer-ami
packer init
packer build -var-file="variables.pkrvars.hcl" .
```

3. HCP — create HVN & Vault cluster
4. AWS - Provision ```ami``` , ```frontend``` and ```backend```
5. HCP Peering & VPC Peering

- terraform init
```bash
terraform init 
```
- terraform validate
```bash
terraform validate
```
- terraform plan
```bash
terraform plan
```
- terraform apply with auto-approve
```bash
terraform apply --auto-approve
```
- terraform outputs 
```bash
terraform output
```
### Verification (Terraform outputs result)
```bash
Outputs:

backend_instance_ids = {
  "instance01" = "i-0e1d3ac3ca90060d9"
  "instance02" = "i-0d8bc67c215c3f3f3"
  "instance03" = "i-013bab5b57a8c17de"
}
backend_peering_connection_id = "pcx-08b1076df04aebe17"
backend_peering_connection_status = "ACTIVE"
backend_session_manager_commands = {
  "instance01" = "aws ssm start-session --target i-0e1d3ac3ca90060d9"
  "instance02" = "aws ssm start-session --target i-0d8bc67c215c3f3f3"
  "instance03" = "aws ssm start-session --target i-013bab5b57a8c17de"
}
backend_session_manager_role_arn = "arn:aws:iam::993399330108:role/backend-session-manager-role"
backend_vpc_endpoints = {
  "ec2_messages" = "vpce-0e439da918e5d2ffb"
  "ssm" = "vpce-0be0d619df94c9a9b"
  "ssm_messages" = "vpce-0882c77c3e8b1ff1a"
}
frontend_instance_ids = {
  "instance01" = "i-049b4e29219f7a866"
  "instance02" = "i-03ad9045c121a645c"
  "instance03" = "i-0de01a1647e5b06d1"
}
frontend_peering_connection_id = "pcx-050fce9245ed28eb8"
frontend_peering_connection_status = "ACTIVE"
frontend_session_manager_commands = {
  "instance01" = "aws ssm start-session --target i-049b4e29219f7a866"
  "instance02" = "aws ssm start-session --target i-03ad9045c121a645c"
  "instance03" = "aws ssm start-session --target i-0de01a1647e5b06d1"
}
frontend_session_manager_role_arn = "arn:aws:iam::495599773202:role/frontend-session-manager-role"
frontend_vpc_endpoints = {
  "ec2_messages" = "vpce-0170b3907d63d3dd2"
  "ssm" = "vpce-083c1b8cb7c30769f"
  "ssm_messages" = "vpce-0a2524972a6170839"
}
network_info = {
  "cloud_provider" = "aws"
  "hvn_cidr" = "172.25.16.0/20"
  "hvn_id" = "main-hvn"
  "provider_account_id" = "257394489079"
  "region" = "ap-southeast-1"
}
vault_cli_commands = {
  "export_vault_namespace" = "export VAULT_NAMESPACE=admin"
  "vault_auth_help" = "vault auth -method=userpass username=<your-username>"
  "vault_status" = "vault status"
}
vault_connection_info = {
  "cluster_id" = "aws-hcp-vault-cluster"
  "region" = "ap-southeast-1"
  "vault_addr" = tostring(null)
  "vault_namespace" = "admin"
}
vault_namespace = "admin"
vault_private_endpoint_url = "https://aws-hcp-vault-cluster-private-vault-a79a0ac9.044df001.z1.hashicorp.cloud:8200"
vault_tier = "DEV"
vault_version = "v1.20.3"
vpc_peering_connection_id = "pcx-0340304ea87b2461d"
vpc_peering_status = "active"
```
### Environment variables & secrets

- Store the following in GitLab CI variables or in your local environment (never in plaintext in repo):
- AWS credentials for each account (use provider aliases in Terraform)
- HCP token and required HCP identifiers
- Packer variables that reference target AWS account/bucket

### Verification steps (quick)

- Check HCP console: Vault cluster status ```available``` and HVN created.

- Console / AWS CLI: ```aws ec2 describe-vpc-peering-connections``` for each account.

- Confirm route tables: ```aws ec2 describe-route-tables --filters Name=vpc-id,Values=<vpc-id>``` and ensure routes point to the peering connection (no IGW route).

- Session Manager: ```aws ssm start-session --target <instance-id> --profile <aws-profile-name>``` to connect to private EC2.

- From an instance in ```backend```, ```frontend``` access  curl (private IP) a test service on  ```HCP_Vault_Cluster``` private endpoint.

### Suggested improvements (Next Goals)

Each AWS account uses:
- A CloudWatch Log Group (for EC2, Session Manager, Vault audit logs, etc.)
- A KMS key to encrypt exported data
- A dedicated S3 bucket to store the logs (cross-account supported if needed)
- Data Flow
```bash 
[CloudWatch Log Group]
│
▼
[Export Task]
│
▼
[S3 Bucket (KMS Encrypted)]
```

### Clean up created resources
- terraform destroy with auto-approve
```bash
terraform destroy --auto-approve
```

