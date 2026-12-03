variable "name" {
  type        = string
  description = "Caller-selected resource name; never silently truncated."
  validation {
    condition     = length(var.name) >= 2 && length(var.name) <= 64 && can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]+$", var.name))
    error_message = "Use 2–64 letters, numbers, or hyphens, starting with a letter or number."
  }
}
variable "owners" {
  type        = set(string)
  description = "Existing directory object IDs of application owners."
  validation {
    condition     = length(var.owners) > 0
    error_message = "At least one accountable owner is required."
  }
}
variable "scopes" {
  type        = map(object({ id = string, description = string }))
  description = "Delegated scopes with stable UUIDs."
  default     = {}

}
variable "roles" {
  type        = map(object({ id = string, description = string, allowed_member_types = set(string) }))
  description = "App roles with stable UUIDs."
  default     = {}

}
variable "api_access" {
  type        = map(object({ client_id = string, permissions = map(object({ id = string, type = string })) }))
  description = "Declared downstream permissions. Consent is a separate caller-owned operation."
  default     = {}

}
variable "redirect_uris" {
  type        = list(string)
  description = "Exact native client callback URIs; use PKCE."
  default     = []

}
