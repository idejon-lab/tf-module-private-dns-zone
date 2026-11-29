variable "context" {
  type        = object({ resource_group_name = string, location = string, tags = map(string) })
  description = "Existing resource group placement and caller-owned tags."
  validation {
    condition     = try(var.context.tags.managed_by == "terraform" && length(var.context.tags.environment) > 0 && length(var.context.tags.repo) > 0, false)
    error_message = "Tags must include environment, managed_by=terraform, and repo."
  }
}
variable "zone_name" {
  type        = string
  description = "Environment-specific private DNS suffix."
  validation {
    condition     = can(regex("^[a-z0-9-]+(\\.[a-z0-9-]+)+$", var.zone_name))
    error_message = "Use a lowercase DNS suffix with at least two labels."
  }
}
variable "networks" {
  type        = map(object({ id = string }))
  description = "Existing VNets keyed by stable names."

}
variable "records" {
  type        = map(list(string))
  description = "Explicit A records keyed by DNS label."
  default     = {}

}
