# Vault Cluster Outputs
output "vault_public_endpoint_url" {
  description = "The public endpoint URL of the HCP Vault cluster"
  value       = hcp_vault_cluster.aws_hcp_vault_cluster.vault_public_endpoint_url
}

output "vault_private_endpoint_url" {
  description = "The private endpoint URL of the HCP Vault cluster"
  value       = hcp_vault_cluster.aws_hcp_vault_cluster.vault_private_endpoint_url
}

output "vault_version" {
  description = "The current Vault version of the cluster"
  value       = hcp_vault_cluster.aws_hcp_vault_cluster.vault_version
}

output "vault_tier" {
  description = "Tier of the HCP Vault cluster"
  value       = hcp_vault_cluster.aws_hcp_vault_cluster.tier
}

output "vault_namespace" {
  description = "The namespace of the HCP Vault cluster"
  value       = hcp_vault_cluster.aws_hcp_vault_cluster.namespace
}

# Connection Information (Formatted for easy use)
output "vault_connection_info" {
  description = "Formatted connection information for the Vault cluster"
  value = {
    vault_addr      = hcp_vault_cluster.aws_hcp_vault_cluster.vault_public_endpoint_url
    vault_namespace = hcp_vault_cluster.aws_hcp_vault_cluster.namespace
    cluster_id      = hcp_vault_cluster.aws_hcp_vault_cluster.cluster_id
    region          = hcp_hvn.aws_hcp_vault_hvn.region
  }
}

# CLI Commands (for easy copy-paste)
output "vault_cli_commands" {
  description = "Ready-to-use Vault CLI commands"
  value = {
    # export_vault_addr      = "export VAULT_ADDR=${hcp_vault_cluster.aws_hcp_vault_cluster.vault_public_endpoint_url}"
    export_vault_namespace = "export VAULT_NAMESPACE=${hcp_vault_cluster.aws_hcp_vault_cluster.namespace}"
    vault_status           = "vault status"
    vault_auth_help        = "vault auth -method=userpass username=<your-username>"
  }
}

# Network Information
output "network_info" {
  description = "Network configuration details"
  value = {
    hvn_id              = hcp_hvn.aws_hcp_vault_hvn.hvn_id
    hvn_cidr            = hcp_hvn.aws_hcp_vault_hvn.cidr_block
    cloud_provider      = hcp_hvn.aws_hcp_vault_hvn.cloud_provider
    region              = hcp_hvn.aws_hcp_vault_hvn.region
    provider_account_id = hcp_hvn.aws_hcp_vault_hvn.provider_account_id
  }
}
#############################################################
# Outputs for Frontend Session Manager Resources
#############################################################

output "frontend_instance_ids" {
  description = "Instance IDs for Session Manager access"
  value = {
    instance01 = aws_instance.frontend_private_instance01.id
    instance02 = aws_instance.frontend_private_instance02.id
    instance03 = aws_instance.frontend_private_instance03.id
  }
}

output "frontend_session_manager_role_arn" {
  description = "ARN of the Session Manager IAM role"
  value       = aws_iam_role.frontend_session_manager_role.arn
}

output "frontend_vpc_endpoints" {
  description = "VPC Endpoints for Session Manager"
  value = {
    ssm          = aws_vpc_endpoint.frontend_ssm.id
    ssm_messages = aws_vpc_endpoint.frontend_ssm_messages.id
    ec2_messages = aws_vpc_endpoint.frontend_ec2_messages.id
  }
}

output "frontend_session_manager_commands" {
  description = "AWS CLI commands to connect to instances via Session Manager"
  # Install SessionManager Plugin
  # https://docs.aws.amazon.com/systems-manager/latest/userguide/install-plugin-macos-overview.html
  value = {
    instance01 = "aws ssm start-session --target ${aws_instance.frontend_private_instance01.id}"
    instance02 = "aws ssm start-session --target ${aws_instance.frontend_private_instance02.id}"
    instance03 = "aws ssm start-session --target ${aws_instance.frontend_private_instance03.id}"
  }
}
# # Frontend VPC Peering Outputs
output "frontend_peering_connection_id" {
  description = "HCP to AWS VPC Peering Connection ID"
  value       = hcp_aws_network_peering.hcp_to_frontend_aws.provider_peering_id
}

output "frontend_peering_connection_status" {
  description = "HCP to AWS VPC Peering Connection Status"
  value       = hcp_aws_network_peering.hcp_to_frontend_aws.state
}

#############################################################
# Outputs for Backend Session Manager Resources
#############################################################

output "backend_instance_ids" {
  description = "Instance IDs for Session Manager access"
  value = {
    instance01 = aws_instance.backend_private_instance01.id
    instance02 = aws_instance.backend_private_instance02.id
    instance03 = aws_instance.backend_private_instance03.id
  }
}

output "backend_session_manager_role_arn" {
  description = "ARN of the Session Manager IAM role"
  value       = aws_iam_role.backend_session_manager_role.arn
}

output "backend_vpc_endpoints" {
  description = "VPC Endpoints for Session Manager"
  value = {
    ssm          = aws_vpc_endpoint.backend_ssm.id
    ssm_messages = aws_vpc_endpoint.backend_ssm_messages.id
    ec2_messages = aws_vpc_endpoint.backend_ec2_messages.id
  }
}

output "backend_session_manager_commands" {
  description = "AWS CLI commands to connect to instances via Session Manager"
  # Install SessionManager Plugin
  # https://docs.aws.amazon.com/systems-manager/latest/userguide/install-plugin-macos-overview.html
  value = {
    instance01 = "aws ssm start-session --target ${aws_instance.backend_private_instance01.id}"
    instance02 = "aws ssm start-session --target ${aws_instance.backend_private_instance02.id}"
    instance03 = "aws ssm start-session --target ${aws_instance.backend_private_instance03.id}"
  }
}
# # backend VPC Peering Outputs
output "backend_peering_connection_id" {
  description = "HCP to AWS VPC Peering Connection ID"
  value       = hcp_aws_network_peering.hcp_to_backend_aws.provider_peering_id
}

output "backend_peering_connection_status" {
  description = "HCP to AWS VPC Peering Connection Status"
  value       = hcp_aws_network_peering.hcp_to_backend_aws.state
}

# #############################################################
# # Backend to Frontend Peering Outputs
# #############################################################

output "vpc_peering_connection_id" {
  description = "ID of the VPC peering connection"
  value       = aws_vpc_peering_connection.backend_to_frontend.id
}

output "vpc_peering_status" {
  description = "Status of the VPC peering connection"
  value       = aws_vpc_peering_connection.backend_to_frontend.accept_status
}