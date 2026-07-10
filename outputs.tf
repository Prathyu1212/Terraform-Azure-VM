output "resource_group_name" {

  value = azurerm_resource_group.rg.name

}

output "virtual_network_name" {

  value = azurerm_virtual_network.vnet.name

}

output "subnet_name" {

  value = azurerm_subnet.subnet.name

}
output "public_ip" {

  value = azurerm_public_ip.publicip.ip_address

}