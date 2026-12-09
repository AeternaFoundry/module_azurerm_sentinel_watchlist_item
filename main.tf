resource "azurerm_sentinel_watchlist_item" "sentinel_watchlist_items" {
  for_each = var.sentinel_watchlist_items

  properties   = each.value.properties
  watchlist_id = each.value.watchlist_id
  name         = each.value.name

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

