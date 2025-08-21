terraform {
  source = "../../../../../../../../mini-elon-modules//local_database"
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
