variable "sentinel_watchlist_items" {
  description = <<EOT
Map of sentinel_watchlist_items, attributes below
Required:
    - properties
    - watchlist_id
Optional:
    - name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    properties   = map(string)
    watchlist_id = string
    name         = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlist_items : (
        v.name == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.name)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlist_items : (
        can(regex("^(/[^/]+/[^/]+)+$", v.watchlist_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

