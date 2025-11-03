output "packer_bucket_name" {
  description = "The name of the HCP Packer bucket"
  value       = hcp_packer_bucket.pkr_bucket.name
}

output "packer_channel_name" {
  description = "The name of the HCP Packer channel"
  value       = hcp_packer_channel.pkr_channel.name
}
