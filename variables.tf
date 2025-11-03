######################################################
# HCP Provider Variables
######################################################

variable "hcp_project_id" {
  description = "hcp project id"
  type        = string
  default     = ""
}

variable "hcp_client_id" {
  description = "hcp client id"
  type        = string
  default     = ""
}

variable "hcp_client_secret" {
  description = "hcp client secret"
  type        = string
  default     = ""
}

######################################################
# HCP HVN Variables
######################################################

variable "hvn_id" {
  description = "The ID of the HCP HVN"
  type        = string
  default     = "main-hvn"
}

variable "cloud_provider" {
  description = "The cloud provider for the HCP HVN"
  type        = string
  default     = "aws"
  validation {
    condition     = contains(["aws", "azure"], var.cloud_provider)
    error_message = "Cloud provider must be either 'aws' or 'azure'."
  }
}

variable "region" {
  description = "The region for the HCP HVN"
  type        = string
  default     = "ap-southeast-1"
}

variable "hvn_cidr_block" {
  description = "The CIDR block for the HCP HVN"
  type        = string
  default     = "172.25.16.0/20"
}

######################################################
# HCP Vault Cluster Variables
######################################################

variable "cluster_id" {
  description = "The ID of the HCP Vault cluster"
  type        = string
  default     = "aws-hcp-vault-cluster"
}

variable "tier" {
  description = "Tier of the HCP Vault cluster. Valid options for tiers (starter_small is deprecated)"
  type        = string
  default     = "dev"
  validation {
    condition = contains([
      "dev",
      "standard_small",
      "standard_medium",
      "standard_large",
      "plus_small",
      "plus_medium",
      "plus_large"
    ], var.tier)
    error_message = "Tier must be one of: dev, standard_small, standard_medium, standard_large, plus_small, plus_medium, plus_large. Note: starter_small is deprecated."
  }
}

variable "public_endpoint" {
  description = "Whether to enable public endpoint for the Vault cluster"
  type        = bool
  default     = true
}

######################################################
# Packer Variables
######################################################

variable "packer_bucket_name" {
  description = "HCP Packer Registry Bucket Name for EC2 instances AMI"
  default     = ""
}

variable "packer_bucket_channel" {
  description = "HCP Packer Registry Bucket Channel for EC2 instances AMI"
  default     = ""
}

######################################################
# Common AWS Variables
######################################################

variable "instance_type" {
  description = "Specifies the AWS instance type."
  default     = "t2.micro"
}

variable "vault_ami_id" {
  type    = string
  default = ""
}

variable "ami_aws_region" {
  description = "AWS region to access AMI"
  type        = string
  default     = ""
}

variable "ami_aws_profile" {
  description = "AWS CLI profile to use for authentication"
  type        = string
  default     = ""
}

######################################################
# Frontend AWS Variables
######################################################
variable "frontend_aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = ""
}

variable "frontend_aws_profile" {
  description = "AWS CLI profile to use for authentication"
  type        = string
  default     = ""
}

variable "frontend_account_id" {
  type    = string
  default = ""
}
#############################################################
# Frontend VPC Variables
#############################################################

variable "frontend_vpc_address_space" {
  description = "The CIDR block for the frontend VPC."
  default     = "10.0.0.0/16"
}

variable "frontend_prefix" {
  description = "The prefix for the frontend resources."
  default     = "frontend"
}

variable "frontend_environment" {
  description = "The environment for the frontend resources."
  default     = "development"
}

variable "frontend_public_subnet_cidr" {
  description = "The CIDR block for the frontend public subnets."
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "frontend_private_subnet_cidr" {
  description = "The CIDR block for the frontend private subnets."
  default     = ["10.0.253.0/24", "10.0.254.0/24", "10.0.255.0/24"]
}

######################################################
# Backend AWS Variables
######################################################
variable "backend_aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = ""
}

variable "backend_aws_profile" {
  description = "AWS CLI profile to use for authentication"
  type        = string
  default     = ""
}

#############################################################
# Backend VPC Variables
#############################################################

variable "backend_vpc_address_space" {
  description = "The CIDR block for the frontend VPC."
  default     = "172.16.0.0/16"
}

variable "backend_prefix" {
  description = "The prefix for the frontend resources."
  default     = "backend"
}

variable "backend_environment" {
  description = "The environment for the frontend resources."
  default     = "staging"
}

variable "backend_public_subnet_cidr" {
  description = "The CIDR block for the frontend public subnets."
  default     = ["172.16.1.0/24", "172.16.2.0/24", "172.16.3.0/24"]
}

variable "backend_private_subnet_cidr" {
  description = "The CIDR block for the frontend private subnets."
  default     = ["172.16.253.0/24", "172.16.254.0/24", "172.16.255.0/24"]
}