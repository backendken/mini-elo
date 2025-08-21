terraform {
  source = "../../../../../../../../mini-elon-modules//local_storage"
}

include {
  path = find_in_parent_folders()
}

inputs = {
  storage_name = "sandbox-data-bucket"
  environment  = "sandbox"
  versioning   = true
  tags = {
    Team        = "platform"
    Environment = "sandbox"
    ManagedBy   = "Terragrunt"
  }
}
