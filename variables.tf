variable "oam_sink_policies" {
  description = <<EOT
Map of oam_sink_policies, attributes below
Required:
    - policy
    - sink_identifier
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    policy          = string
    sink_identifier = string
    region          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

