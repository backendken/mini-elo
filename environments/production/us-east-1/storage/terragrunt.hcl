terraform {
  source = "git@github.com:backendken/mini-mod.git//local_storage"
}

include {
  path = find_in_parent_folders()
}

inputs = {
  storage_name = "production-data-bucket"
  environment  = "production"
  versioning   = true
  tags = {
    Team        = "platform"
    Environment = "production"
    Critical    = "true"
  }
}

# Production change - requires approval
