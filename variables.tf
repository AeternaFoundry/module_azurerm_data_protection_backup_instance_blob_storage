variable "data_protection_backup_instance_blob_storages" {
  description = <<EOT
Map of data_protection_backup_instance_blob_storages, attributes below
Required:
    - backup_policy_id
    - location
    - name
    - storage_account_id
    - vault_id
Optional:
    - storage_account_container_names
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    backup_policy_id                = string
    location                        = string
    name                            = string
    storage_account_id              = string
    vault_id                        = string
    storage_account_container_names = optional(list(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

