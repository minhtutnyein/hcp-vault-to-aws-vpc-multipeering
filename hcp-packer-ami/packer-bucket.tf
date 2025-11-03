resource "hcp_packer_bucket" "pkr_bucket" {
  name = var.packer_bucket_name
}

resource "hcp_packer_channel" "pkr_channel" {
  name        = var.packer_channel_name
  bucket_name = hcp_packer_bucket.pkr_bucket.name
  restricted  = true
}

