resource "aws_oam_sink_policy" "oam_sink_policies" {
  for_each = var.oam_sink_policies

  policy          = each.value.policy
  sink_identifier = each.value.sink_identifier
  region          = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

