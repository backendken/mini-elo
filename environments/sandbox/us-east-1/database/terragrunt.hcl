terraform {
  source = "git@github.com:backendken/mini-mod.git//local_database"
}

include {
  path = find_in_parent_folders()
}

inputs = {
  table_name  = "sandbox-user-table"
  environment = "sandbox"
  hash_key    = "user_id"
  range_key   = "timestamp"
  tags = {
    Team        = "platform"
    Environment = "sandbox"
  }
}

# Enable point-in-time recovery
