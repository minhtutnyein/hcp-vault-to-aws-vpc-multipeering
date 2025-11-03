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

variable "packer_bucket_name" {
  description = "Packer Bucket Name for AWS AMI"
  type        = string
  default     = "vault-ubuntu-ami"
}

variable "packer_channel_name" {
  description = "Channel for Packer Bucket"
  type        = string
  default     = "stable"
}