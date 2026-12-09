resource "azurerm_servicebus_topic_authorization_rule" "servicebus_topic_authorization_rules" {
  for_each = var.servicebus_topic_authorization_rules

  name     = each.value.name
  topic_id = each.value.topic_id
  listen   = each.value.listen
  manage   = each.value.manage
  send     = each.value.send

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

