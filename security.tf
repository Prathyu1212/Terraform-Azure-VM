resource "azurerm_public_ip" "publicip" {

  name = "pip-linuxvm"

  location = var.location

  resource_group_name = azurerm_resource_group.rg.name

  allocation_method = "Static"

  sku = "Standard"

}
resource "azurerm_network_security_group" "nsg" {

  name = "nsg-linuxvm"

  location = var.location

  resource_group_name = azurerm_resource_group.rg.name

}
resource "azurerm_network_security_rule" "allow_ssh" {

  name = "Allow-SSH"

  priority = 100

  direction = "Inbound"

  access = "Allow"

  protocol = "Tcp"

  source_port_range = "*"

  destination_port_range = "22"

  source_address_prefix = "*"

  destination_address_prefix = "*"

  resource_group_name = azurerm_resource_group.rg.name

  network_security_group_name = azurerm_network_security_group.nsg.name

}
resource "azurerm_network_interface" "nic" {

  name = "nic-linuxvm"

  location = var.location

  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {

    name = "internal"

    subnet_id = azurerm_subnet.subnet.id

    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = azurerm_public_ip.publicip.id

  }

}
resource "azurerm_network_interface_security_group_association" "nic_nsg" {

  network_interface_id = azurerm_network_interface.nic.id

  network_security_group_id = azurerm_network_security_group.nsg.id

}