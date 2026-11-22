output "resource_group_name" {
  description = "The name of the created Resource Group"
  value       = azurerm_resource_group.hub_rg.name
}

output "vnet_id" {
  description = "The unique Azure Resource ID of the Hub VNET"
  value       = azurerm_virtual_network.hub_vnet.id
}