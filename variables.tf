variable "data" {
  description = "Naming data for the resource"
  type = object({
    client  = optional(string, "null")
    project = string
    type    = string
  })
}

variable "role" {
  description = "The role of the resource"
  type        = string
  default     = null
}

variable "environment" {
  description = "The environment of the project (e.g., d, s, t, p)"
  type        = string

  validation {
    condition     = contains(["d", "s", "t", "p"], var.environment)
    error_message = "Environment must be one of: d, s, t, p"
  }
}

variable "use-separator" {
  description = "Whether to use a separator in the naming convention"
  type        = bool
  default     = true
}