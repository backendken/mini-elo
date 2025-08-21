terraform {
  source = "git@github.com:backendken/mini-mod.git//local_storage"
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

# Demo: Adding monitoring configuration
# This change will trigger Atlantis to run terragrunt plan
# Modified at $(date +"%Y-%m-%d %H:%M:%S")
