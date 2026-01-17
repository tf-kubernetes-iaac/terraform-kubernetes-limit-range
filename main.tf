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
        max                     = limit.value.max
        min                     = limit.value.min
        default                 = limit.value.default
        default_request         = limit.value.default_request
        max_limit_request_ratio = limit.value.max_limit_request_ratio
      }
    }
  }
}
