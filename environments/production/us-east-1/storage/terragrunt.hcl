terraform {
  source = "../../../../../../../../mini-elon-modules//local_storage"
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
