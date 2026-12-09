resource "aws_globalaccelerator_custom_routing_listener" "globalaccelerator_custom_routing_listeners" {
  for_each = var.globalaccelerator_custom_routing_listeners

  accelerator_arn = each.value.accelerator_arn

  dynamic "port_range" {
    for_each = each.value.port_range
    content {
      from_port = port_range.value.from_port
      to_port   = port_range.value.to_port
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

