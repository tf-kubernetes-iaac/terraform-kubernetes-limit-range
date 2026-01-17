resource "kubernetes_limit_range_v1" "this" {
  metadata {
    name        = var.name
    namespace   = var.namespace
    labels      = var.labels
    annotations = var.annotations
  }
  spec {
    dynamic "limit" {
      for_each = var.limits
      content {
        type                    = limit.value.type
        max                     = try(limit.value.max, null)
        min                     = try(limit.value.min, null)
        default                 = try(limit.value.default, null)
        default_request         = try(limit.value.default_request, null)
        max_limit_request_ratio = try(limit.value.max_limit_request_ratio, null)
      }
    }
  }
}
