resource "azurerm_resource_group" "rg" {
  for_each = var.rgs
  name     = each.value.rg_name
  location = each.value.location
  tags     = lookup(each.value, "tags", {})
}
