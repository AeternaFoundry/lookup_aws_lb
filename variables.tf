variable "lb_lookup" {
  description = <<EOT
Map of lb_lookup, attributes below
Optional:
    - arn
    - name
    - region
    - tags
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    arn    = optional(string)
    name   = optional(string)
    region = optional(string)
    tags   = optional(map(string))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

