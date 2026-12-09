variable "resource_group_lookup" {
  description = <<EOT
Map of resource_group_lookup, attributes below
Required:
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_group_lookup : (
        length(v.name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_group_lookup : (
        !endswith(v.name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_group_lookup : (
        length(v.name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_group_lookup : (
        can(regex("^[-\\w._()]+$", v.name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

