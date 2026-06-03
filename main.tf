resource "azurerm_resource_group" "name1" {
  name     = var.single_rg
  location = "westeurope"

}
resource "azurerm_resource_group" "name111" {
  for_each = toset(var.two_rg)
  name     = each.value
  location = "eastus"

}
resource "azurerm_resource_group" "name122" {
  for_each = var.map_rg
  name     = each.value
  location = each.key

}
resource "azurerm_storage_account" "name13" {
  for_each                 = var.nested_rg
  name                     = each.value.name
  location                 = each.value.loc
  resource_group_name      = each.value.rg
  account_tier             = each.value.tier
  account_replication_type = each.value.acc_rep
}