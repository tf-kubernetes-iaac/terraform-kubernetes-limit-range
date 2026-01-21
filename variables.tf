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
    error_message = "At least one limit must be specified."
  }

  validation {
    condition = alltrue([
      for limit in var.limits : contains(["Container", "Pod", "PersistentVolumeClaim"], limit.type)
    ])
    error_message = "Limit type must be Container, Pod, or PersistentVolumeClaim."
  }

  validation {
    condition = alltrue([
      for limit in var.limits : limit.type != "Container" || (
        limit.max != null || limit.min != null || limit.default != null ||
        limit.default_request != null || limit.max_limit_request_ratio != null
      )
    ])
    error_message = "Limit type 'Container' must have at least one of max, min, default, default_request, or max_limit_request_ratio specified."
  }

  validation {
    condition = alltrue([
      for limit in var.limits : limit.type != "Pod" || (
        limit.max != null || limit.min != null || limit.max_limit_request_ratio != null
      )
    ])
    error_message = "Limit type 'Pod' must have at least one of max, min, or max_limit_request_ratio specified."
  }

  # validation for pod must not define default or defaultrequests
  validation {
    condition = alltrue([
      for limit in var.limits : limit.type != "Pod" || (
        limit.default == null && limit.default_request == null
      )
    ])
    error_message = "Limit type 'Pod' must not define default or defaultrequests."
  }

  validation {
    condition = alltrue([
      for limit in var.limits : limit.type != "PersistentVolumeClaim" || (
        limit.max != null || limit.min != null || limit.default != null ||
        limit.default_request != null || limit.max_limit_request_ratio != null
      )
    ])
    error_message = "Limit type 'PersistentVolumeClaim' must have at least one of max, min, default, default_request, or max_limit_request_ratio specified."
  }
}
