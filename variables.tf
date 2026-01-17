variable "name" {
  description = "The name of the LimitRange."
  type        = string
}

variable "namespace" {
  description = "The namespace in which to create the LimitRange."
  type        = string
}

variable "labels" {
  description = "The labels for LimitRange"
  default     = {}
  type        = map(string)
}

variable "annotations" {
  description = "The annotations for LimitRange"
  default     = {}
  type        = map(string)
}
variable "limits" {
  description = "List of limit configurations for the LimitRange"
  type = list(object({
    type                    = string
    max                     = optional(map(string))
    min                     = optional(map(string))
    default                 = optional(map(string))
    default_request         = optional(map(string))
    max_limit_request_ratio = optional(map(string))
  }))

  validation {
    condition     = length(var.limits) > 0
    error_message = "At least one limit must be specified"
  }
}
