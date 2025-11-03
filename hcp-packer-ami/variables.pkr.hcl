# variables.pkr.hcl
######################################################
# AWS Packer Build Variables
######################################################

variable "owner" {
  type        = string
  description = "Owner tag to which the artifacts belong"
  default     = "min"
}

# variable "aws_region_sg" {
#   type        = string
#   description = "AWS Region for image"
#   default     = ""
# }

# variable "aws_region_jp" {
#   type        = string
#   description = "AWS Region for image"
#   default     = ""
# }

variable "aws_instance_type" {
  type        = string
  description = "Instance Type for Image"
  default     = "t2.small"
}

variable "vault_version" {
  description = "Version of Vault CLI to install"
  type        = string
  default     = "1.19.10+ent"
}

variable "ami_owner_id" {
  description = "AWS Account ID that owns the base AMI (099720109477 = Canonical for Ubuntu)"
  type        = string
  default     = "099720109477"
}

variable "bucket_name" {
  description = "Name of the Packer Registry Bucket"
  type        = string
  default     = ""
}

variable "channel_name" {
  description = "Channel for Packer Bucket"
  type        = string
  default     = ""
}

variable "aws_profile" {
  description = "AWS default Profile for usable"
  type        = string
  default     = ""
}
variable "aws_region" {
  description = "AWS default Region for usable"
  type        = string
  default     = ""
}